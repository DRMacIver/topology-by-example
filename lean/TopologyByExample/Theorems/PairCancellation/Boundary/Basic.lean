/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Prepared

/-!
# Both tails of an accelerated graph

In the original coordinates the axis maps onto the extended
graph. Both end portions are common to these arcs. The active
parts are carried past the disk in the appropriate directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open Crossing Tent

variable {X : Type} [MetricSpace X] {e : Space → X} {f g : X ≃ₜ X}
  {a b : ℝ} {l : ℝ → ℝ} {O : Set X}

theorem Patch.off (h : Patch f e O) : MapsTo f (offEnds e O) (offEnds e O) := by
  intro x hx
  refine ⟨h.invariant hx.1, ?_⟩
  rintro (he | he)
  · exact hx.2 (Or.inl (f.injective (he.trans h.radial.zero.symm)))
  exact hx.2 (Or.inr (f.injective ((mem_singleton_iff.mp he).trans h.radial.one.symm)))

theorem Patch.off_symm (h : Patch f e O) (hi : MapsTo f.symm O O) :
    MapsTo f.symm (offEnds e O) (offEnds e O) := by
  intro x hx
  refine ⟨hi hx.1, ?_⟩
  rintro (he | he)
  · exact hx.2 (Or.inl ((f.symm_apply_eq.mp he).trans h.radial.zero))
  exact hx.2 (Or.inr ((f.symm_apply_eq.mp (mem_singleton_iff.mp he)).trans h.radial.one))

namespace Tent

theorem image_source (T : Tent f e O a b l) (h : Patch f e O) :
    f '' source e = edge e 0 1 l := by
  apply Subset.antisymm
  · rintro _ ⟨_, ⟨s, hs, rfl⟩, rfl⟩
    obtain ⟨t, ht, he, _⟩ := T.image s hs
    exact ⟨t, ht, he.symm⟩
  rintro _ ⟨t, ht, rfl⟩
  obtain ⟨s, hs, he⟩ := T.parameter_surjective h.chart h.radial t ht
  exact ⟨_, ⟨s, hs, rfl⟩, he⟩

theorem tails_forward (T : Tent f e O a b l) (h : Patch f e O) :
    source e ⊆ edge e a b 0 ∪ f '' source e := by
  rw [T.image_source h]
  rintro _ ⟨s, hs, rfl⟩
  by_cases ht : s ∈ Ioo a b
  · exact Or.inl ⟨s, Ioo_subset_Icc_self ht, rfl⟩
  right
  refine ⟨s, hs, ?_⟩
  dsimp only
  rw [T.zero s ht]
  rfl

theorem tails_backward (T : Tent f e O a b l) (h : Patch f e O) :
    edge e 0 1 l ⊆ edge e a b l ∪ f.symm '' edge e 0 1 l := by
  have he : f.symm '' edge e 0 1 l = source e := by
    rw [← T.image_source h, image_image]
    simp
  rw [he]
  rintro _ ⟨s, hs, rfl⟩
  by_cases ht : s ∈ Ioo a b
  · exact Or.inl ⟨s, Ioo_subset_Icc_self ht, rfl⟩
  right
  refine ⟨s, hs, ?_⟩
  dsimp only
  rw [T.zero s ht]
  rfl

theorem fast_forward (T : Tent f e O a b l) (he : IsOpenEmbedding e)
    (hfast : Fast f e a b) : Disjoint (f '' edge e a b 0) (disk e a b l) := by
  apply disjoint_left.mpr
  rintro _ ⟨_, ⟨s, hs, rfl⟩, rfl⟩ hh
  obtain ⟨t, ht, heq⟩ := hfast s ⟨hs.1, hs.2.trans T.right.le⟩
  exact ht.not_ge (disk_parameter he (heq ▸ hh)).2

theorem fast_backward (T : Tent f e O a b l) (h : Patch f e O)
    (hfast : Fast f e a b) : Disjoint (f.symm '' edge e a b l) (disk e a b l) := by
  apply disjoint_left.mpr
  rintro _ ⟨_, ⟨t, ht, rfl⟩, rfl⟩ hh
  obtain ⟨s, hs, heq⟩ := T.parameter_surjective h.chart h.radial t
    ⟨T.left.le.trans ht.1, ht.2.trans T.right.le⟩
  dsimp only at hh
  rw [← heq, f.symm_apply_apply] at hh
  obtain ⟨u, hu, hu'⟩ := hfast s ⟨(disk_parameter h.chart hh).1, hs.2⟩
  have hut : u = t := congrArg Prod.fst (h.chart.injective (hu'.symm.trans heq))
  exact hu.not_ge (hut.symm ▸ ht.2)

theorem of_agree (T : Tent f e O a b l) (he : EqOn g f (source e)) :
    Tent g e O a b l := by
  refine ⟨T.left, T.lt, T.right, T.cont, T.zero, T.pos, T.inside,
    fun s hs ↦ ?_, T.span⟩
  rw [he (show e (s, 0) ∈ source e from ⟨s, hs, rfl⟩)]
  exact T.image s hs

theorem Fast.of_agree (H : Fast f e a b) (ha : 0 ≤ a) (he : EqOn g f (source e)) :
    Fast g e a b := by
  intro s hs
  rw [he (show e (s, 0) ∈ source e from ⟨s, ⟨ha.trans hs.1, hs.2⟩, rfl⟩)]
  exact H s hs

end Tent

end TopologyByExample.FixedPointIndex.Cancellation.Three
