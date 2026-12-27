/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Crossing

/-!
# Section boundaries have no isolated points

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

variable {L R : Set (X × Y)} {U : Set X} {V : Set Y} {x : X} {y : Y}

open BiconnectedGroups

variable [AddCommGroup X] [IsTopologicalAddGroup X] {f : X → ℝ}

omit [TopologicalSpace Y] in
/-- Near a boundary point, the section boundary contains a second point.
The argument only uses one good section. -/
private theorem split_point (w : Wall f) (hl : IsOpen (fibre L y)) (hr : IsOpen (fibre R y))
    (hs : (x, y) ∈ seam L R) (hu : IsOpen U) (hx : x ∈ U) :
    ∃ z ∈ U, (z, y) ∈ seam L R ∧ z ≠ x := by
  obtain ⟨t, ht⟩ := w.hit
  let h := x + t
  have hx0 : f (x + h) = 0 := by rw [show x + h = t by simp [h, ← add_assoc, w.twice], ht]
  obtain ⟨D, hd, hdx, hdu, hj⟩ := w.joins_shift h hx0 hu hx
  obtain ⟨c, hcd, hc, hcx⟩ : ∃ c ∈ D, f (c + h) = 0 ∧ c ≠ x := by
    let e := fun a ↦ a + h
    have he : Continuous e := continuous_id.add continuous_const
    obtain ⟨z, hz, hf, hn⟩ := w.crowded _ hx0 _ (hd.preimage he)
      (by change x + h + h ∈ D; rwa [w.cancel])
    exact ⟨z + h, hz, by rwa [w.cancel], fun he ↦ hn (by rw [← he, w.cancel])⟩
  have one (A B : Set X) (ho : IsOpen A) (hcl : x ∈ closure A)
      (hb : c ∉ closure A) (hcov : ∀ z, z ∈ closure A ∪ closure B) :
      ∃ z ∈ U, z ∈ closure A ∧ z ∈ closure B ∧ z ≠ x := by
    obtain ⟨b, a, ⟨ha, ha'⟩, hba⟩ := w.off_shift h (hd.inter ho)
      (mem_closure_iff.mp hcl _ hd hdx)
    obtain ⟨v, ⟨hv, hv'⟩, hbv⟩ := w.signs_shift h hc
      (hd.inter isClosed_closure.isOpen_compl) ⟨hcd, hb⟩ b
    obtain ⟨M, hm, hma, hmv, hmu, hms⟩ := hj a ha v hv b hba hbv
    obtain ⟨z, hz, hz'⟩ := isPreconnected_closed_iff.mp hm _ _ isClosed_closure
      isClosed_closure (fun z _ ↦ hcov z) ⟨a, hma, subset_closure ha'⟩
      ⟨v, hmv, (hcov v).resolve_left hv'⟩
    refine ⟨z, hmu hz, hz'.1, hz'.2, ?_⟩
    rintro rfl
    have h' := hms z hz
    cases b <;> simp [Sign, hx0] at h'
  by_cases hL : c ∈ closure (fibre L y)
  · by_cases hR : c ∈ closure (fibre R y)
    · exact ⟨c, hdu hcd, ⟨hs.1, hL, hR⟩, hcx⟩
    obtain ⟨z, hz, hr', hl', hne⟩ := one _ (fibre L y) hr hs.2.2 hR
      fun z ↦ (covers hs.1 z).symm
    exact ⟨z, hz, ⟨hs.1, hl', hr'⟩, hne⟩
  obtain ⟨z, hz, hl', hr', hne⟩ := one _ (fibre R y) hl hs.2.1 hL (covers hs.1)
  exact ⟨z, hz, ⟨hs.1, hl', hr'⟩, hne⟩

theorem first_ne (w : Wall f) (t : X) (hl : IsOpen L) (hr : IsOpen R)
    {W : Set ↥(closure (seam L R))} (ho : IsOpen W) (hn : W.Nonempty) :
    ∃ p ∈ W, p.val.1 ≠ t := by
  obtain ⟨x, y, U, V, hu, _, hx, hy, hs, hw⟩ := rectangle ho hn
  by_cases he : x = t
  · subst t
    obtain ⟨z, hz, h, hne⟩ :=
      split_point w (open_fibre hl y) (open_fibre hr y) hs hu hx
    exact ⟨⟨(z, y), subset_closure h⟩, hw _ ⟨hz, hy⟩, hne⟩
  · exact ⟨⟨(x, y), subset_closure hs⟩, hw _ ⟨hx, hy⟩, he⟩

end TopologyByExample.BooleanLipham
