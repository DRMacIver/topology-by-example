/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinConstruction
public import TopologyByExample.Spaces.IsolatedTwinSpread

/-!
# Retaining the lower markers

The lower marked points and the reserved countable sequence lie
in every deletion. The reserved lower points are still isolated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins

open Set Topology TopologicalSpace TwinPatches BernsteinRecursion Cardinal

theorem restricted_marked (A : Set Code) : (restricted A).Marked := by
  refine ⟨restricted_free A, fun t ↦ ?_⟩
  obtain ⟨q, hq, hi⟩ := request_branch t
  refine ⟨updated A q, ?_, fun n ↦ ?_⟩
  · change assigned A _ = _
    rw [assigned, hq]
    rfl
  obtain ⟨i, he⟩ := hi n
  change move A (q.child (false, n)) ∈ range seed
  rw [← he, move_fixed A (x := seed i) (Or.inl rfl)]
  exact mem_range_self i

variable {T : Forest} (h : T.Marked) {A : Set Code} (ha : A ⊆ range reserve)

/-- The same operation on any forest supporting the marker construction. -/
def retained : Data where
  system := T.system
  extra := A
  free a e b := by
    obtain ⟨d, rfl⟩ := ha e
    exact T.singleton (h.free d)

theorem many_lower : (retained h ha).ManyIsolated := by
  let D := retained h ha
  let e : Code ≃ Index := (Cardinal.eq.mp (code_size.trans cardinal_index.symm)).some
  let f := fun t ↦ D.lower (reserve (e t))
  refine ⟨f, D.lower_injective.comp (reserve_injective.comp e.injective), fun t ↦ ?_⟩
  have ho := T.system.open_sheet (reserve (e t), false)
  change IsOpen (T.system.point '' T.patch (reserve (e t), false)) at ho
  rw [T.singleton (h.free (e t)), image_singleton] at ho
  have ht : ({f t} : Set D.Space) = Subtype.val ⁻¹' {T.system.point (reserve (e t), false)} := by
    ext x
    exact ⟨fun e ↦ congrArg Subtype.val e, fun e ↦ Subtype.ext e⟩
  rw [ht]
  exact ho.preimage continuous_subtypeVal

theorem lower_markers : (retained h ha).LargeSample := by
  let S := range (T.system.point ∘ seed)
  let K := S ∪ T.marks
  have hi : S ⊆ K := subset_union_left
  have : Countable S := (countable_range _).to_subtype
  have hc : K ⊆ closure S := union_subset subset_closure h.marks_subset
  have hd : DenseRange (inclusion hi) := (denseRange_inclusion_iff hi).mpr hc
  refine ⟨K, ?_, hd.separableSpace (continuous_inclusion _), T.marks, subset_union_right,
    h.discrete, T.marks_size⟩
  rintro _ (⟨i, rfl⟩ | ⟨t, rfl⟩) <;> exact Or.inl rfl

end TopologyByExample.IsolatedTwins
