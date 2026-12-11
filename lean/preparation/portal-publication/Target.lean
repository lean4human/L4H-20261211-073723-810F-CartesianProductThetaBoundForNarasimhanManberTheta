import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) (k : ℝ),
    1 ≤ k → k ≤ (Fintype.card V : ℝ) →
    let sumEntries (A : Matrix V V ℝ) : ℝ :=
      Finset.sum Finset.univ (fun i : V => Finset.sum Finset.univ (fun j : V => A i j))
    let symmetric (A : Matrix V V ℝ) : Prop := ∀ i j, A i j = A j i
    let productValues : Set ℝ :=
      {r : ℝ | ∃ X Y : Matrix V V ℝ,
        symmetric X ∧ symmetric Y ∧
        Matrix.PosSemidef (X - Y) ∧ Matrix.PosSemidef (X + (k - 1) • Y) ∧
        (∀ i j, G.Adj i j → X i j = 0) ∧
        (∀ i, Y i i = 0) ∧
        k * Matrix.trace X = 1 ∧
        r = k * sumEntries X + k * (k - 1) * sumEntries Y}
    let narasimhanManberValues : Set ℝ :=
      {r : ℝ | ∃ Z : Matrix V V ℝ,
        symmetric Z ∧ Matrix.PosSemidef Z ∧ Matrix.PosSemidef (1 - Z) ∧
        (∀ i j, G.Adj i j → Z i j = 0) ∧
        Matrix.trace Z = k ∧
        r = sumEntries Z}
    sSup productValues ≤ sSup narasimhanManberValues
