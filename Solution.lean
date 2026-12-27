module

public import Frankl78.Check78

public section

/-- The same expanded statement, derived from the migrated V54 proof. -/
theorem PalomarFrankl.frankl78 {α : Type*} [DecidableEq α] (F : Finset (Finset α))
    (hu : ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F)
    (hne : ∃ A ∈ F, A.Nonempty)
    (hc : F.card ≤ 78) :
    ∃ x ∈ F.biUnion id, F.card ≤ 2 * (F.filter (fun A => x ∈ A)).card := by
  exact frankl78_expanded F hu hne hc
