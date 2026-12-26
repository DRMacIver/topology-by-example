/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpokedCircle
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Homotopy.Basic

/-!
# Shrinking the marked arcs of the spoked circle

The marked arcs can be shrunk simultaneously after precomposition with
any continuous map from a locally connected space. A connected image which
meets the core and an arc contains every intermediate point of that arc
away from the root, by the intermediate value theorem on its marker.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval

namespace TopologyByExample.SpokedCircle

/-- Every residue occurs on an unmarked path. -/
theorem core_mem (z : A) : (z, fun _ ↦ (0 : I)) ∈ range point := by
  let w := AddCircle.equivIco (1 : ℝ) (-1 / 2) z
  let r : heights := ⟨1 / 2, by norm_num [heights]⟩
  let a : I := ⟨1 / 3, by norm_num, by norm_num⟩
  let b : I := ⟨2 / 3, by norm_num, by norm_num⟩
  have hab : a ≤ b := by norm_num [a, b]
  have hc : Continuous (angle r) := continuous_angle.comp (continuous_const.prodMk continuous_id)
  have hw : w.val ∈ Icc (angle r b) (angle r a) := by
    rw [show angle r b = r.val - 1 from angle_second r, show angle r a = r.val from angle_first r]
    obtain ⟨hw₁, hw₂⟩ := w.property
    change w.val ∈ Icc (1 / 2 - 1 : ℝ) (1 / 2)
    constructor <;> linarith
  obtain ⟨t, -, ht⟩ := intermediate_value_Icc' hab hc.continuousOn hw
  refine ⟨(unmarked r, t), Prod.ext ?_ rfl⟩
  change (angle r t : A) = z
  rw [ht]
  exact AddCircle.coe_equivIco

/-- The inclusion of the unmarked core circle. -/
def core : C(A, Space) :=
  ⟨fun z ↦ ⟨(z, fun _ ↦ 0), core_mem z⟩,
    (continuous_id.prodMk continuous_const).subtype_mk _⟩

/-- The angular projection, as a continuous map. -/
def project : C(Space, A) := ⟨projection, continuous_projection⟩

/-- Projecting a core point recovers its angle. -/
@[simp] theorem project_core (z : A) : project (core z) = z := rfl

/-- None of the rational coordinates is marked on the core. -/
@[simp] theorem marker_core (q : ℚ) (z : A) : marker q (core z) = 0 := rfl

/-- The common starting point lies over zero on the core. -/
theorem core_zero : core 0 = base := by
  apply Subtype.ext
  change ((0 : A), fun _ ↦ (0 : I)) = point (unmarked _, 0)
  simp [point, unmarked, angle_zero]

/-- A nonzero marker determines the entire point. -/
theorem eq_spoke_of_marker (q : Label) {x : Space} (h : marker q.val x ≠ 0) :
    x = spoke (marked q, marker q.val x) := by
  obtain ⟨⟨d, t⟩, rfl⟩ := surjective_spoke x
  change (if d.val.2 q.val then t else 0) ≠ 0 at h
  rcases index_cases d with ⟨s, rfl⟩ | ⟨p, rfl⟩
  · exact (h rfl).elim
  have he : p = q := by
    by_contra hn
    exact h (ite_eq_right (by simp [marked, show p.val ≠ q.val from mt Subtype.ext hn]))
  subst p
  have ht : marker q.val (spoke (marked q, t)) = t := by
    change (if decide (q.val = q.val) then t else 0) = t
    simp
  rw [ht]

private theorem marker_eq_label (p q : Label) {x : Space}
    (hp : marker p.val x ≠ 0) (hq : marker q.val x ≠ 0) : p = q := by
  by_contra hn
  rw [eq_spoke_of_marker p hp] at hq
  change (if decide (p.val = q.val) then marker p.val x else 0) ≠ 0 at hq
  exact hq (ite_eq_right (by simp [show p.val ≠ q.val from mt Subtype.ext hn]))

open Classical in
/-- Multiply the parameter of each marked arc by the given factor,
leaving the core alone. -/
def radial (t : I) (x : Space) : Space :=
  if h : ∃ q : Label, marker q.val x ≠ 0 then
    spoke (marked h.choose, t * marker h.choose.val x)
  else x

/-- The radial formula on an arc away from the root. -/
theorem radial_of_marker (t : I) (q : Label) {x : Space} (h : marker q.val x ≠ 0) :
    radial t x = spoke (marked q, t * marker q.val x) := by
  have he : ∃ p : Label, marker p.val x ≠ 0 := ⟨q, h⟩
  rw [radial, dite_eq_left he, marker_eq_label he.choose q he.choose_spec h]

/-- The radial formula fixes every core point. -/
@[simp] theorem radial_core (t : I) (z : A) : radial t (core z) = core z := by
  simp [radial]

/-- At factor one the formula is the identity. -/
@[simp] theorem radial_one (x : Space) : radial 1 x = x := by
  by_cases h : ∃ q : Label, marker q.val x ≠ 0
  · obtain ⟨q, hq⟩ := h
    rw [radial_of_marker _ _ hq, one_mul, ← eq_spoke_of_marker _ hq]
  exact dite_eq_right h

/-- At factor zero every point belongs to the core. -/
theorem radial_zero (x : Space) : core (project (radial 0 x)) = radial 0 x := by
  obtain ⟨⟨d, t⟩, rfl⟩ := surjective_spoke x
  rcases index_cases d with ⟨s, rfl⟩ | ⟨q, rfl⟩
  · change core (project (radial 0 (core (angle s t)))) = radial 0 (core (angle s t))
    rw [radial_core, project_core]
  by_cases ht : t = 0
  · rw [ht, spoke_zero, ← core_zero, radial_core, project_core]
  have h : marker q.val (spoke (marked q, t)) ≠ 0 := by
    change (if decide (q.val = q.val) then t else 0) ≠ 0
    simpa
  rw [radial_of_marker _ _ h, zero_mul, spoke_zero, ← core_zero, project_core]

/-- Connected subsets meeting the core contain the positive radial
contractions of all their points. -/
theorem radial_mem {S : Set Space} (hs : IsPreconnected S) {x y : Space} (hx : x ∈ S)
    (hm : ∀ q : Label, marker q.val x = 0) (hy : y ∈ S) {t : I} (ht : 0 < t) :
    radial t y ∈ S := by
  by_cases h : ∃ q : Label, marker q.val y ≠ 0
  · obtain ⟨q, hq⟩ := h
    have hi : t * marker q.val y ∈ Icc (marker q.val x) (marker q.val y) := by
      rw [hm]
      exact ⟨(t * marker q.val y).property.1, unitInterval.mul_le_right⟩
    obtain ⟨z, hz, he⟩ := hs.intermediate_value hx hy (continuous_marker q.val).continuousOn hi
    have hn : marker q.val z ≠ 0 := by
      rw [he]
      exact mul_ne_zero ht.ne' hq
    rwa [radial_of_marker _ _ hq, ← he, ← eq_spoke_of_marker _ hn]
  rwa [radial, dite_eq_right h]

variable {D : Type*} [TopologicalSpace D] [LocallyConnectedSpace D]

/-- Radial contraction is continuous along maps from locally connected
spaces, with the factor and the source point varying jointly. -/
theorem continuous_radial {f : D → Space} (hf : Continuous f) :
    Continuous (fun p : I × D ↦ radial p.1 (f p.2)) := by
  let _ := metrizable_space
  rw [continuous_iff_continuousAt]
  rintro ⟨t, z⟩
  by_cases h : ∃ q : Label, marker q.val (f z) ≠ 0
  · obtain ⟨q, hq⟩ := h
    have hc : Continuous (fun p : I × D ↦
        spoke (marked q, p.1 * marker q.val (f p.2))) :=
      continuous_spoke.comp (continuous_const.prodMk
        (continuous_fst.mul ((continuous_marker _).comp (hf.comp continuous_snd))))
    apply hc.continuousAt.congr_of_eventuallyEq
    filter_upwards [(((continuous_marker q.val).comp (hf.comp
      (continuous_snd (X := I)))).continuousAt.eventually_ne hq)] with p hp
    exact radial_of_marker p.1 q hp
  push Not at h
  have hfix : radial t (f z) = f z := dite_eq_right (by simpa using h)
  intro U hU
  change U ∈ 𝓝 (radial t (f z)) at hU
  rw [hfix] at hU
  obtain ⟨V, hv, hc, hvu⟩ := exists_mem_nhds_isClosed_subset hU
  obtain ⟨W, hw, hconn, hwv⟩ := locallyConnectedSpace_iff_connected_subsets.mp inferInstance z _
    (hf.continuousAt.preimage_mem_nhds hv)
  rw [mem_map]
  filter_upwards [continuousAt_snd.preimage_mem_nhds hw] with p hp
  change radial p.1 (f p.2) ∈ U
  apply hvu
  have ha : Ioc (0 : I) 1 ⊆ {s | radial s (f p.2) ∈ V} := by
    intro s hs
    obtain ⟨y, hy, he⟩ := radial_mem (hconn.image f hf.continuousOn)
      (mem_image_of_mem f (mem_of_mem_nhds hw)) h (mem_image_of_mem f hp) hs.1
    change radial s (f p.2) ∈ V
    rw [← he]
    exact hwv hy
  have hr : Continuous (fun s ↦ radial s (f p.2)) := by
    unfold radial
    split
    · exact continuous_spoke.comp (continuous_const.prodMk (continuous_id.mul continuous_const))
    exact continuous_const
  have hm := closure_minimal ha (hc.preimage hr)
  rw [closure_Ioc zero_ne_one] at hm
  exact hm p.1.property

/-- A map from a locally connected space deforms to its angular projection
on the core, relative to any subset already mapped into the core. -/
theorem homotopicRel_core (f : C(D, Space)) {S : Set D} (hs : MapsTo f S (range core)) :
    f.HomotopicRel (core.comp (project.comp f)) S := by
  let g : C(D, Space) := ⟨fun x ↦ radial 0 (f x),
    (continuous_radial f.continuous).comp (continuous_const.prodMk continuous_id)⟩
  have hg : g.HomotopicRel f S := by
    refine ⟨{
      toFun := fun p ↦ radial p.1 (f p.2)
      continuous_toFun := continuous_radial f.continuous
      map_zero_left := fun _ ↦ rfl
      map_one_left := fun x ↦ radial_one (f x)
      prop' := fun t x hx ↦ ?_ }⟩
    obtain ⟨y, hy⟩ := hs hx
    change radial t (f x) = radial 0 (f x)
    rw [← hy, radial_core, radial_core]
  have hp := hg.comp_continuousMap (core.comp project)
  have he : (core.comp project).comp g = g := ContinuousMap.ext fun x ↦ radial_zero (f x)
  rw [he] at hp
  exact hg.symm.trans hp

end TopologyByExample.SpokedCircle
