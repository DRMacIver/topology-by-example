/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Charts
public import TopologyByExample.Theorems.NormalSurface.Saturation

/-!
# Closure over the late rays

A countable set is listed, its projection is bounded in the chart
order, and its projected closure is detected on late rays of the
surface. After those three stages the lifted requirements detect
closure over the entire ray, including every value of the new label.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

/-- The projection that forgets both the translation coordinate and
the nonnegative ray parameter. -/
def forget (p : Total NormalSurface.Point) := NormalSurface.collapse p.base

open NormalSurface SpecialAronszajn

namespace Atlas

-- The topology on the labels comes from the chosen plan.
set_option linter.concreteInstances false
variable [t : TopologicalSpace Point] {e : Plan} (ht : t = e.space)
variable (A : Atlas e) [u : TopologicalSpace (Total Point)]
  (hu : u = (A.bundle ht).space)

include hu

/-- Beyond one stage membership of a point in the closure of a given
countable set can be tested in the collapsed plane. -/
theorem late (D : Set (Total Point)) (hd : D.Countable) :
    ∃ i : Stage, ∀ p : Total Point, p.base ∉ (e.row i).domain →
      forget p ∈ closure (forget '' D) → p ∈ closure D := by
  rcases D.eq_empty_or_nonempty with rfl | hn
  · exact ⟨e.rank 0, by simp⟩
  obtain ⟨a, ha⟩ := listed e hd hn
  obtain ⟨b, hb⟩ := e.bound (hd.image Total.base)
  obtain ⟨c, hc⟩ := e.late ht _ (hd.image Total.base)
  refine ⟨max (max a b) c, fun p hp hf ↦ ?_⟩
  rw [(e.entry _).domain] at hp
  obtain ⟨hy, hx⟩ := not_or.mp hp
  have hy' : 0 ≤ p.base.y := le_of_not_gt hy
  let j := e.rank p.base.x
  have hj : max (max a b) c < j := lt_of_not_ge hx
  have hj' : max a b < j := (le_max_left _ _).trans_lt hj
  have hc' : c < j := (le_max_right _ _).trans_lt hj
  have he : p.base.x = origin e j := (e.rank.symm_apply_apply _).symm
  have ho (q) (hq : q ∈ D) : e.rank q.base.x < j :=
    (hb _ (mem_image_of_mem _ hq)).trans ((le_max_right a b).trans_lt hj')
  refine A.enter ht hu (ha j ((le_max_left _ _).trans_lt hj')) ⟨?_, ?_⟩ ?_ he hy'
  · intro q hq hq'
    exact (ho q hq).ne (congrArg e.rank (hq'.trans he.symm))
  · intro r hr
    apply hc
    · rw [(e.entry _).domain, ← he]
      exact fun h ↦ h.elim hr.not_gt hc'.not_ge
    rw [edge (p := ⟨origin e j, r⟩) hr, ← he, image_image]
    change (p.base.x, (1 : ℝ)) ∈ closure (forget '' D)
    rwa [← edge hy']
  intro q hq
  rw [(e.entry _).domain]
  exact Or.inr (ho q hq).le

/-- Arbitrary sets admit countably many witnesses for all sufficiently
late closure tests. -/
theorem saturation (B : Set (Total Point)) :
    ∃ D ⊆ B, D.Countable ∧ ∃ i : Stage, ∀ p : Total Point, p.base ∉ (e.row i).domain →
      forget p ∈ closure (forget '' B) → p ∈ closure D := by
  obtain ⟨S, hs, hS, hd⟩ := TopologicalSpace.exists_countable_dense_subset (forget '' B)
  have : Countable S := hs.to_subtype
  choose k hk he using (fun s : S ↦ show ∃ p ∈ B, forget p = s from hS s.property)
  obtain ⟨i, hi⟩ := A.late ht hu _ (countable_range k)
  have h : closure (forget '' B) ⊆ closure (forget '' range k) := by
    apply closure_minimal (hd.trans (closure_mono _)) isClosed_closure
    exact fun s h ↦ ⟨_, mem_range_self ⟨s, h⟩, he ⟨s, h⟩⟩
  exact ⟨range k, range_subset_iff.mpr hk, countable_range _, i, fun p hp hx ↦ hi p hp (h hx)⟩

end Atlas

end TopologyByExample.ChartDiagonal
