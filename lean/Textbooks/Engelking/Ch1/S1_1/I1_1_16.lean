import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_14
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.1.16. The covering lemma of 1.1.14 holds under a weaker hypothesis: instead of
`weight X ≤ m`, it suffices to have a family `B` of at most `m` sets (not required to be open)
such that every neighbourhood of every point contains a member of `B` that contains the point. -/
theorem exists_subset_card_le_iUnion_eq_iUnion_of_card_le_of_forall_isNbhd_exists_mem
    {X : Type u} [TopologicalSpace X] {m : Cardinal.{u}} {B : Set (Set X)}
    (hBcard : Cardinal.mk B ≤ m)
    (hB : ∀ (x : X) (V : Set X), IsNbhd x V → ∃ U ∈ B, x ∈ U ∧ U ⊆ V)
    {S : Type u} (U : S → Set X) (hU : ∀ s, IsOpen (U s)) :
    ∃ S₀ : Set S, Cardinal.mk S₀ ≤ m ∧ ⋃ s ∈ S₀, U s = ⋃ s, U s := by
  -- As in 1.1.14, keep the members of `B` that fit inside some `U s` and index each one by a
  -- chosen such `s`. Openness of the members of `B` is never used.
  classical
  rcases isEmpty_or_nonempty S with hS | hS
  · -- No indices at all: the empty subfamily works.
    refine ⟨∅, by simp, ?_⟩
    ext x
    simp
  · let B₀ : Set (Set X) := {V | V ∈ B ∧ ∃ s, V ⊆ U s}
    let f : Set X → S := fun V => if h : ∃ s, V ⊆ U s then h.choose else hS.some
    have hf : ∀ V, (∃ s, V ⊆ U s) → V ⊆ U (f V) := by
      intro V h
      simp only [f, h, dite_true]
      exact h.choose_spec
    refine ⟨f '' B₀, ?_, ?_⟩
    · calc Cardinal.mk (f '' B₀) ≤ Cardinal.mk B₀ := Cardinal.mk_image_le
        _ ≤ Cardinal.mk B := Cardinal.mk_le_mk_of_subset (fun V hV => hV.1)
        _ ≤ m := hBcard
    · ext x
      constructor
      · intro hx
        obtain ⟨s, _, hxs⟩ := mem_iUnion₂.1 hx
        exact mem_iUnion.2 ⟨s, hxs⟩
      · intro hx
        obtain ⟨s, hxs⟩ := mem_iUnion.1 hx
        obtain ⟨V, hVB, hxV, hVs⟩ := hB x (U s) ⟨hU s, hxs⟩
        have hV₀ : V ∈ B₀ := ⟨hVB, s, hVs⟩
        exact mem_iUnion₂.2 ⟨f V, mem_image_of_mem f hV₀, hf V ⟨s, hVs⟩ hxV⟩

end Engelking
