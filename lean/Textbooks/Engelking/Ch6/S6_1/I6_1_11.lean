import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_9
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.11. If a subspace `C` of `X` is connected, then every subspace `A` with
`C ⊆ A ⊆ cl C` is connected. Here `IsPreconnected` is connectedness of a subspace, and `closure` is
the closure in `X`. -/
theorem isPreconnected_of_between_connected_closure {X : Type u} [TopologicalSpace X]
    {C A : Set X} (hC : IsPreconnected C) (hCA : C ⊆ A) (hAC : A ⊆ closure C) :
    IsPreconnected A := by
  -- If `C` is empty, then so is `A`, which is trivially connected.
  by_cases hCne : C.Nonempty
  · -- The family consists of `C` together with the singletons `{x}` for `x ∈ A`,
    -- indexed by `Option A` (`none` gives `C`, `some x` gives `{x}`).
    let F : Option A → Set X := fun o => Option.elim o C (fun x => {x.1})
    have hF : ∀ o, IsPreconnected (F o) := by
      intro o
      cases o with
      | none => exact hC
      | some x => exact isPreconnected_singleton
    -- `C` is not separated from any `{x}` with `x ∈ A ⊆ cl C`.
    have hs : ∀ o, ¬ AreSeparated (F none) (F o) := by
      intro o
      cases o with
      | none =>
        -- `C` is not separated from itself since `C ≠ ∅`.
        rintro ⟨h1, _⟩
        change C ∩ closure C = ∅ at h1
        obtain ⟨c, hc⟩ := hCne
        have hmem : c ∈ C ∩ closure C := ⟨hc, subset_closure hc⟩
        rw [h1] at hmem
        exact notMem_empty c hmem
      | some x =>
        rintro ⟨_, h2⟩
        have hmem : x.1 ∈ closure C ∩ {x.1} := ⟨hAC x.2, rfl⟩
        change closure C ∩ {x.1} = ∅ at h2
        rw [h2] at hmem
        exact notMem_empty x.1 hmem
    -- The union of the family is exactly `A`.
    have hunion : (⋃ o, F o) = A := by
      ext x
      constructor
      · intro hx
        obtain ⟨o, ho⟩ := mem_iUnion.1 hx
        cases o with
        | none => exact hCA (show x ∈ C from ho)
        | some y =>
          have hxy : x = y.1 := show x ∈ {y.1} from ho
          rw [hxy]
          exact y.2
      · intro hx
        exact mem_iUnion.2 ⟨some ⟨x, hx⟩, Set.mem_singleton x⟩
    rw [← hunion]
    exact isPreconnected_iUnion_of_exists_not_areSeparated F hF ⟨none, hs⟩
  · have hCe : C = ∅ := Set.not_nonempty_iff_eq_empty.1 hCne
    subst hCe
    rw [closure_empty] at hAC
    have hAe : A = ∅ := Set.subset_empty_iff.1 hAC
    subst hAe
    exact isPreconnected_empty

end Engelking
