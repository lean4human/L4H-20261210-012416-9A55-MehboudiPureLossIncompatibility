import Mathlib

open scoped BigOperators InnerProductSpace ENNReal NNReal ComplexOrder
open Filter Topology

noncomputable abbrev SingleModePureLoss.H := lp (fun _ : ℕ => ℂ) 2
noncomputable abbrev SingleModePureLoss.K := lp (fun _ : ℕ => SingleModePureLoss.H) 2
abbrev SingleModePureLoss.Op := SingleModePureLoss.H →L[ℂ] SingleModePureLoss.H

noncomputable def SingleModePureLoss.fock (n : ℕ) : SingleModePureLoss.H :=
  lp.single 2 n 1

noncomputable def SingleModePureLoss.tensor (v w : SingleModePureLoss.H) :
    SingleModePureLoss.K := by
  exact ⟨fun n => w n • v, by
    apply memℓp_gen
    simp only [ENNReal.toReal_ofNat, Real.rpow_two]
    have hs := lp.hasSum_norm (p := (2 : ℝ≥0∞)) (by norm_num) w
    simp only [ENNReal.toReal_ofNat, Real.rpow_two] at hs
    exact (hs.summable.mul_right (‖v‖ ^ 2)).congr (fun n => by rw [norm_smul, mul_pow])⟩

noncomputable def SingleModePureLoss.fockPair (m k : ℕ) : SingleModePureLoss.K :=
  SingleModePureLoss.tensor (SingleModePureLoss.fock m) (SingleModePureLoss.fock k)

-- Number-state action of a beam splitter with amplitude parameters t and r.
noncomputable def SingleModePureLoss.fockExpansion (t r : ℝ) (m k : ℕ) :
    SingleModePureLoss.K :=
  ∑ i : Fin (m + 1), ∑ j : Fin (k + 1),
    (((m.choose i : ℝ) * (k.choose j : ℝ) * t ^ (i : ℕ) * r ^ (m - i) *
        (-r) ^ (j : ℕ) * t ^ (k - j) *
        Real.sqrt ((i + j : ℕ).factorial : ℝ) *
        Real.sqrt ((m - i + (k - j) : ℕ).factorial : ℝ) /
        (Real.sqrt (m.factorial : ℝ) * Real.sqrt (k.factorial : ℝ)) : ℝ) : ℂ) •
      SingleModePureLoss.fockPair (i + j) (m - i + (k - j))

-- Sum over the number basis of the discarded mode.
noncomputable def SingleModePureLoss.reducedState (w : SingleModePureLoss.K) :
    SingleModePureLoss.Op :=
  ∑' k : ℕ, InnerProductSpace.rankOne ℂ (w k) (w k)

noncomputable def SingleModePureLoss.IsLossDual
    (U : SingleModePureLoss.K ≃ₗᵢ[ℂ] SingleModePureLoss.K)
    (M N : SingleModePureLoss.Op) : Prop :=
  ∀ ψ : SingleModePureLoss.H, HasSum (fun k : ℕ =>
    ⟪SingleModePureLoss.fock k,
      (M ∘L SingleModePureLoss.reducedState
        (U (SingleModePureLoss.tensor ψ (SingleModePureLoss.fock 0))))
          (SingleModePureLoss.fock k)⟫_ℂ)
    ⟪ψ, N ψ⟫_ℂ

def SingleModePureLoss.IsBinaryPOVM (M : Fin 2 → SingleModePureLoss.Op) : Prop :=
  (∀ b, (M b).IsPositive) ∧ M 0 + M 1 = 1

def SingleModePureLoss.HasParent {m : ℕ}
    (F : Fin m → Fin 2 → SingleModePureLoss.Op) : Prop :=
  ∃ G : (Fin m → Fin 2) → SingleModePureLoss.Op,
    (∀ a, (G a).IsPositive) ∧
    (∑ a, G a) = 1 ∧
    ∀ j b,
      (∑ a ∈ Finset.univ.filter (fun a : Fin m → Fin 2 => a j = b), G a) = F j b

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    let τ : ℝ := 1 / (n : ℝ)
    ∃ U : SingleModePureLoss.K ≃ₗᵢ[ℂ] SingleModePureLoss.K,
      (∀ m k : ℕ, U (SingleModePureLoss.fockPair m k) =
        SingleModePureLoss.fockExpansion (Real.sqrt τ) (Real.sqrt (1 - τ)) m k) ∧
      ∃ M : Fin (n + 1) → Fin 2 → SingleModePureLoss.Op,
        (∀ j, SingleModePureLoss.IsBinaryPOVM (M j)) ∧
        (∃ N : Fin (n + 1) → Fin 2 → SingleModePureLoss.Op,
          ∀ j b, SingleModePureLoss.IsLossDual U (M j b) (N j b)) ∧
        ∀ N : Fin (n + 1) → Fin 2 → SingleModePureLoss.Op,
          (∀ j b, SingleModePureLoss.IsLossDual U (M j b) (N j b)) →
            ¬ SingleModePureLoss.HasParent N
