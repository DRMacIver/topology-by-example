import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.1.14. If the weight of `X` is at most `m`, then for every indexed family of
open sets there is a subfamily, indexed by a subset `S₀` of the index set with `|S₀| ≤ m`,
having the same union. -/
theorem exists_subset_card_le_iUnion_eq_iUnion_of_weight_le {X : Type u} [TopologicalSpace X]
    {m : Cardinal.{u}} (hw : weight X ≤ m) {S : Type u} (U : S → Set X)
    (hU : ∀ s, IsOpen (U s)) :
    ∃ S₀ : Set S, Cardinal.mk S₀ ≤ m ∧ ⋃ s ∈ S₀, U s = ⋃ s, U s := by
  classical
  -- Take a base `B` of size at most `m`. Each basic set `V` lying inside some `U s` is
  -- assigned one such index `s`; the indices assigned form `S₀`.
  obtain ⟨B, hB, hcard⟩ := weight_le_iff.1 hw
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
        _ ≤ m := hcard
    · ext x
      constructor
      · intro hx
        obtain ⟨s, _, hxs⟩ := mem_iUnion₂.1 hx
        exact mem_iUnion.2 ⟨s, hxs⟩
      · intro hx
        obtain ⟨s, hxs⟩ := mem_iUnion.1 hx
        obtain ⟨V, hVB, hxV, hVs⟩ :=
          ((isBase_iff_forall_isNbhd.1 hB).2 x (U s)) ⟨hU s, hxs⟩
        have hV₀ : V ∈ B₀ := ⟨hVB, s, hVs⟩
        exact mem_iUnion₂.2 ⟨f V, mem_image_of_mem f hV₀, hf V ⟨s, hVs⟩ hxV⟩
