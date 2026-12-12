-- trureturing-ref: 127a4c4469f9961df7d842b65d95551a569210a7
import Target
import D5.S3.Quantum.Measurement.PureLossIncompatibility

open D5.S3.Quantum.QuantumChannels.FockAttenuator.BeamSplitter
  (beamSplitter beamUnitary_fock fockPair fockExpansion)
open D5.S3.Quantum.Measurement.PureLossIncompatibility (inverseTransmissivity result)

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  let τ := inverseTransmissivity n hn
  refine ⟨beamSplitter τ.1 τ.2, ?_, ?_⟩
  · intro m k
    change beamSplitter τ.1 τ.2 (fockPair m k) =
      fockExpansion (Real.sqrt τ.1) (Real.sqrt (1 - τ.1)) m k
    unfold beamSplitter
    exact beamUnitary_fock _ _ _ m k
  · exact result n hn
