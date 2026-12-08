import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.LapMatrix

open scoped BigOperators

/-- The energy of the subgraph induced by a coalition, with eigenvalues counted
with multiplicity. -/
noncomputable def ArizmendiEnergyGame.worth {V : Type} [Fintype V]
    (G : SimpleGraph V) (S : Finset V) : ℝ := by
  classical
  let H := G.induce (S : Set V)
  exact ∑ j, |(H.isHermitian_adjMatrix ℝ).eigenvalues j|

/-- The Shapley payoff, summing over every predecessor coalition of the player. -/
noncomputable def ArizmendiEnergyGame.shapley {V : Type} [Fintype V] [DecidableEq V]
    (w : Finset V → ℝ) (i : V) : ℝ :=
  ∑ S ∈ (Finset.univ.erase i).powerset,
    ((Nat.factorial S.card : ℝ) *
      (Nat.factorial (Fintype.card V - S.card - 1) : ℝ) /
      (Nat.factorial (Fintype.card V) : ℝ)) * (w (insert i S) - w S)

/-- Every coalition receives at least its worth and the total payoff equals
the worth of the grand coalition. -/
def ArizmendiEnergyGame.InCore {V : Type} [Fintype V]
    (w : Finset V → ℝ) (x : V → ℝ) : Prop :=
  (∀ S : Finset V, w S ≤ ∑ i ∈ S, x i) ∧
    (∑ i, x i) = w Finset.univ

/-- Arizmendi–Arizmendi, arXiv:2012.14114v2, Conjecture 3.10. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
    ArizmendiEnergyGame.InCore (ArizmendiEnergyGame.worth G)
      (ArizmendiEnergyGame.shapley (ArizmendiEnergyGame.worth G))
