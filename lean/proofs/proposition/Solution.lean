-- trureturing-ref: 6c7958c1a9364a81a5d84f1ec67bd3484a2915ea
import Target
import D5.S3.Combinatorics.SpectralGraph.ArizmendiEnergyGameShapleyRefutation

open D5.S3.Combinatorics.SpectralGraph
open D5.S3.Combinatorics.Graph.SubgroupGenerating.CyclicExtensionRefutation

private theorem worth_eq_upstream {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) :
    ArizmendiEnergyGame.worth G = ArizmendiEnergyGameShapleyRefutation.worth G := by
  funext S
  simp [ArizmendiEnergyGame.worth, ArizmendiEnergyGameShapleyRefutation.worth,
    graphEnergy, graphSpectrum, sourceMatrix, Finset.sum]
  rfl

private theorem target_iff_upstream :
    wishpool_target_prop ↔ ArizmendiEnergyGameShapleyRefutation.claim := by
  unfold wishpool_target_prop ArizmendiEnergyGameShapleyRefutation.claim
  simp only [worth_eq_upstream]
  rfl

theorem wishpool_disproof : ¬ wishpool_target_prop :=
  fun h => ArizmendiEnergyGameShapleyRefutation.result (target_iff_upstream.mp h)
