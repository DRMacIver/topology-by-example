/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Segments
public import TopologyByExample.Theorems.ArcPathTools

/-!
# Injective paths with prescribed support

We combine paths only after checking that their supports can
intersect only at the joining point. A restriction of a route
gives a path through any two of its points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

variable {Y : Type*} [TopologicalSpace Y] {x y z : Y} {S T : Set Y}

/-- An injective path from x to y supported by S. -/
def Passage (x y : Y) (S : Set Y) : Prop :=
  ∃ p : Path x y, Injective p ∧ ∀ t, p t ∈ S

theorem Passage.mono (h : Passage x y S) (hs : S ⊆ T) : Passage x y T := by
  obtain ⟨p, hp, ht⟩ := h
  exact ⟨p, hp, fun t ↦ hs (ht t)⟩

theorem Passage.flip (h : Passage x y S) : Passage y x S := by
  obtain ⟨p, hp, ht⟩ := h
  refine ⟨p.symm, ?_, fun t ↦ ht _⟩
  intro u v he
  exact Subtype.ext (sub_right_inj.mp (congrArg Subtype.val (hp he)))

theorem Passage.append (h : Passage x y S) (k : Passage y z T)
    (meet : ∀ w ∈ S, w ∈ T → w = y) : Passage x z (S ∪ T) := by
  obtain ⟨p, hp, ht⟩ := h
  obtain ⟨q, hq, hu⟩ := k
  have hm (s t) (he : p s = q t) : s = 1 ∧ t = 0 := by
    have hh := meet _ (ht s) (he.symm ▸ hu t)
    exact ⟨hp (hh.trans p.target.symm), hq (he.symm.trans (hh.trans q.source.symm))⟩
  refine ⟨p.trans q, injective_path_trans p q hp hq hm, fun t ↦ ?_⟩
  rw [Path.trans_apply]
  split_ifs
  · exact .inl (ht _)
  exact .inr (hu _)

theorem Passage.joined (h : Passage x y S) : Passage x y univ :=
  h.mono (subset_univ S)

theorem interval {a b : ℝ} (hab : a < b) {g : ℝ → Y} (hg : ContinuousOn g (Icc a b))
    (hi : InjOn g (Icc a b)) : Passage (g a) (g b) (g '' Icc a b) := by
  let c := stretch hab
  have hc : MapsTo c (Icc 0 1) (Icc a b) := by
    intro t ht
    exact ⟨(stretch_start hab).symm.trans_le (c.monotone ht.1),
      (c.monotone ht.2).trans_eq (stretch_end hab)⟩
  let p : Path (g a) (g b) :=
    ⟨⟨(Icc (0 : ℝ) 1).domRestrict (g ∘ c), continuousOn_iff_continuous_domRestrict.mp
      (hg.comp c.toHomeomorph.continuous.continuousOn hc)⟩,
      congrArg g (stretch_start hab), congrArg g (stretch_end hab)⟩
  refine ⟨p, ?_, fun t ↦ ⟨_, hc t.property, rfl⟩⟩
  exact fun u v eq ↦ Subtype.ext (c.injective (hi (hc u.property) (hc v.property) eq))

theorem subroute {r : Route Y} (hr : ContinuousOn r.run (Icc 0 1))
    (hx : x ∈ r.track) (hy : y ∈ r.track) (hne : x ≠ y) : Passage x y r.track := by
  obtain ⟨u, hu, rfl⟩ := hx
  obtain ⟨v, hv, rfl⟩ := hy
  rcases lt_or_gt_of_ne (ne_of_apply_ne r.run hne) with h | h
  · have hs := Icc_subset_Icc hu.1 hv.2
    exact (interval h (hr.mono hs) (r.inj.mono hs)).mono (image_mono hs)
  have hs := Icc_subset_Icc hv.1 hu.2
  exact ((interval h (hr.mono hs) (r.inj.mono hs)).mono (image_mono hs)).flip

end Paths

end TopologyByExample.HalfLineBridges
