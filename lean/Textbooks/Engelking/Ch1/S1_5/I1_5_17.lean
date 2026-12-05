import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_5.I1_5_15
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.17. A countable regular space is normal. -/
theorem isNormalSpace_of_countable_of_isRegularSpace (X : Type u) [TopologicalSpace X]
    (hX₁ : Countable X) (hX₂ : IsRegularSpace X) :
    IsNormalSpace X := by
  -- A regular space is `T₁` and Mathlib-regular; we use both.
  have hT1 : T1Space X := (isRegularSpace_iff.1 hX₂).1
  have : RegularSpace X := (isRegularSpace_iff.1 hX₂).2
  -- By Lemma 1.5.15 it suffices to produce the sequences of open sets.
  refine isNormalSpace_of_forall_exists_seq_closure_subset hT1 ?_
  intro F W hF hW hFW
  -- Every point gets an open set whose closure lies in `W`; points outside `W`
  -- get the empty set, which is harmless.
  have key : ∀ x : X, ∃ U : Set X, IsOpen U ∧ closure U ⊆ W ∧ (x ∈ W → x ∈ U) := by
    intro x
    by_cases hx : x ∈ W
    · obtain ⟨t, ht, htc, htW⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hx)
      exact ⟨interior t, isOpen_interior, (closure_minimal interior_subset htc).trans htW,
        fun _ => mem_interior_iff_mem_nhds.2 ht⟩
    · exact ⟨∅, isOpen_empty, by simp, fun h => absurd h hx⟩
  choose V hVo hVW hVx using key
  rcases isEmpty_or_nonempty X with hE | hNE
  · -- The empty space: take the constant empty sequence.
    refine ⟨fun _ => ∅, fun _ => isOpen_empty, fun x => isEmptyElim x,
      fun _ => by simp⟩
  · -- Countability gives a surjection `ℕ → X`; the sets `V (e n)` cover `F`.
    obtain ⟨e, he⟩ := exists_surjective_nat X
    refine ⟨fun n => V (e n), fun n => hVo (e n), ?_, fun n => hVW (e n)⟩
    intro x hx
    obtain ⟨n, rfl⟩ := he x
    exact Set.mem_iUnion.2 ⟨n, hVx (e n) (hFW hx)⟩

end Engelking
