/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialHomeomorph
public import TopologyByExample.Spaces.BlowUp.BlowCW
public import TopologyByExample.Spaces.BlowUp.BlowHom
public import TopologyByExample.Spaces.CWConnectedSumCylinder

/-!
# A marked ball as a real cell attachment

The exterior data of a blow-up ball supplies a finite labeled cell
decomposition. Choose the parametrization of the real disk so that
a specified boundary direction lands at the marked exterior vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Metric

namespace TopologyByExample.BlowUp

open CWComplexes CWConnectedSum

variable {M : Type} [TopologicalSpace M] {m : ℕ} (b : Ball M (m + 1))

/-- The complement of the open ball. -/
abbrev exterior : Set M := (inside b)ᶜ

namespace Outside

variable {b} (o : Outside b)

/-- The cell occupied by an exterior point. -/
def index (x : exterior b) : o.ι := (o.onto x.val x.property).choose

theorem index_spec (x : exterior b) : ∃ v, v ∈ ball 0 1 ∧ o.f (o.index x) v = x.val :=
  (o.onto x.val x.property).choose_spec

open Classical in
/-- The exterior characteristic maps as maps into the subspace. -/
def disk (i : o.ι) (v : Fin (o.d i) → ℝ) : exterior b :=
  if h : v ∈ closedBall 0 1 then ⟨o.f i v, o.avoid i v h⟩
  else ⟨b.map o.s.val, b.sep _ o.s.property⟩

theorem disk_val (i : o.ι) {v : Fin (o.d i) → ℝ} (hv : v ∈ closedBall 0 1) :
    (o.disk i v).val = o.f i v := by
  rw [disk, dite_eq_left hv]

/-- The finite decomposition outside the attaching ball. -/
def decomposition : Decomposition (exterior b) o.ι where
  dim := o.d
  label := o.index
  param := o.disk
  cont i := IsInducing.subtypeVal.continuousOn_iff.mpr
    ((o.cont i).congr fun _ hv ↦ o.disk_val i hv)
  inj i := by
    intro v hv w hw he
    apply o.inj i hv hw
    rw [← o.disk_val i (ball_subset_closedBall hv), ← o.disk_val i (ball_subset_closedBall hw),
      he]
  onto x := by
    obtain ⟨v, hv, he⟩ := o.index_spec x
    exact ⟨o.index x, v, hv, Subtype.ext ((o.disk_val _ (ball_subset_closedBall hv)).trans he)⟩
  interior i v hv := by
    obtain ⟨w, hw, he⟩ := o.index_spec (o.disk i v)
    exact o.same _ i w v hw hv (he.trans (o.disk_val _ (ball_subset_closedBall hv)))
  lower i v hv := by
    obtain ⟨w, hw, he⟩ := o.index_spec (o.disk i v)
    exact o.lower i _ v w hv hw ((o.disk_val _ (sphere_subset_closedBall hv)).symm.trans he.symm)

variable (p : Boundary (2 * (m + 1)))

/-- A norm-preserving real parametrization matching the exterior vertex. -/
def coordinates : (Fin (2 * (m + 1)) → ℝ) ≃ₜ E (m + 1) :=
  (RadialHomeomorph.exists_marked (realCoordinates (m + 1)).symm p o.s).choose

theorem norm_coordinates (v : Fin (2 * (m + 1)) → ℝ) : ‖o.coordinates p v‖ = ‖v‖ :=
  (RadialHomeomorph.exists_marked (realCoordinates (m + 1)).symm p o.s).choose_spec.1 v

theorem coordinates_mark : o.coordinates p p.val = o.s.val :=
  (RadialHomeomorph.exists_marked (realCoordinates (m + 1)).symm p o.s).choose_spec.2

theorem coordinates_boundary (u : Boundary (2 * (m + 1))) :
    o.coordinates p u.val ∈ sphere 0 1 := by
  rw [mem_sphere_zero_iff_norm, norm_coordinates]
  exact mem_sphere_zero_iff_norm.mp u.property

variable [T2Space M]

/-- Attach a real cell at the chosen exterior with the given marking. -/
def attach : CellAttach M (exterior b) (2 * (m + 1)) := by
  have hc : MapsTo (o.coordinates p) (closedBall 0 1) (closedBall 0 1) := by
    intro v hv
    rwa [mem_closedBall_zero_iff, norm_coordinates, ← mem_closedBall_zero_iff]
  have ho (v : Fin (2 * (m + 1)) → ℝ) : o.coordinates p v ∈ ball 0 1 ↔ v ∈ ball 0 1 := by
    rw [mem_ball_zero_iff, norm_coordinates, mem_ball_zero_iff]
  refine attachOfMap b.isOpen_image.isClosed_compl (b.map ∘ o.coordinates p)
    (b.cont.comp (o.coordinates p).continuous.continuousOn hc) ?_
    (fun v hv ↦ b.sep _ (o.coordinates_boundary p ⟨v, hv⟩))
  rw [exterior, compl_compl]
  refine ⟨fun v hv ↦ ⟨_, (ho v).mpr hv, rfl⟩,
    fun v hv w hw he ↦ (o.coordinates p).injective
      (b.inj ((ho v).mpr hv) ((ho w).mpr hw) he), ?_⟩
  rintro _ ⟨v, hv, rfl⟩
  refine ⟨(o.coordinates p).symm v, (ho _).mp ?_, ?_⟩
  · rwa [Homeomorph.apply_symm_apply]
  · rw [Function.comp_apply, Homeomorph.apply_symm_apply]

theorem attach_center : (o.attach p).center = centre b := by
  change b.map (o.coordinates p 0) = b.map 0
  rw [norm_eq_zero.mp ((o.norm_coordinates p 0).trans norm_zero)]

theorem endpoint_val (u : Boundary (2 * (m + 1))) :
    (endpoint (o.attach p) u).val = b.map (o.coordinates p u.val) := by
  change b.map (o.coordinates p ((1 : ℝ) • u.val)) = _
  rw [one_smul]

theorem endpoint_lower (u : Boundary (2 * (m + 1))) :
    o.decomposition.dim (o.decomposition.label (endpoint (o.attach p) u)) < 2 * (m + 1) := by
  obtain ⟨w, hw, he⟩ := o.index_spec (endpoint (o.attach p) u)
  exact o.low ⟨_, o.coordinates_boundary p u⟩ _ w hw ((o.endpoint_val p u).symm.trans he.symm)

theorem endpoint_vertex :
    o.decomposition.dim (o.decomposition.label (endpoint (o.attach p) p)) = 0 := by
  obtain ⟨w, hw, he⟩ := o.index_spec (endpoint (o.attach p) p)
  rw [endpoint_val, coordinates_mark] at he
  exact o.vertex _ w hw he.symm

end Outside
end TopologyByExample.BlowUp
