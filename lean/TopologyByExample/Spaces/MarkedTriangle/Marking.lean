/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Cover

/-!
# The map forgetting the marked sheet

The restriction of the group action gives a covering map to the
original triangle quotient. In every fibre the inverse translations
of any chosen point are indexed by the 221 sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Equiv Set Topology

namespace TopologyByExample.TriangleGroups.Marked

/-- The projection forgetting the marking. -/
def forget : Space → PairedPlanes.Space :=
  Quotient.lift PairedPlanes.project fun _ _ h ↦ by
    obtain ⟨g, hg⟩ := (show ∃ g : Gamma, g • _ = _ from h)
    exact PairedPlanes.project_eq.mpr ⟨into g, hg⟩

theorem forget_project (x : PairedPlanes.Cover) :
    forget (project x) = PairedPlanes.project x := rfl

theorem forget_covering : IsCoveringMap forget := by
  have := t2
  have := PairedPlanes.t2
  have := finite.1
  apply isLocalHomeomorph_iff_isCoveringMap.mp
  have h : IsLocalHomeomorph (forget ∘ project) := PairedPlanes.covering.isLocalHomeomorph
  have hs := h.isLocalHomeomorphOn (s := univ) |>.of_comp_right
    covering.isLocalHomeomorph.isLocalHomeomorphOn
  rw [image_univ, covering.surjective.range_eq] at hs
  exact isLocalHomeomorph_iff_isLocalHomeomorphOn_univ.mpr hs

/-- Action on sheets through the first projection. -/
def mark : Letters.Gamma →* Perm Sheet := sheets.comp (fibre.left labels secondLabels)

theorem image_into (x : Letters.Gamma) : x ∈ into.range ↔ mark x 1 = 1 := by
  constructor
  · rintro ⟨g, rfl⟩
    exact (fst g).property
  · intro h
    exact ⟨⟨(⟨x.val.1, h⟩, x.val.2), x.property⟩, rfl⟩

theorem mark_transitive (s : Sheet) : ∃ g, mark g 1 = s := by
  obtain ⟨x, hx⟩ := transitive s
  obtain ⟨g, rfl⟩ := fibre.left_surj
    (f := labels) (g := secondLabels) (Letters.range_first.trans Letters.range_second.symm).le x
  exact ⟨g, hx⟩

theorem degree (x : PairedPlanes.Space) : Nonempty (↥(forget ⁻¹' {x}) ≃ Fin 221) := by
  choose r hr using mark_transitive
  obtain ⟨y, rfl⟩ := PairedPlanes.covering.surjective x
  let f (s : Sheet) : forget ⁻¹' {PairedPlanes.project y} :=
    ⟨project ((r s)⁻¹ • y), PairedPlanes.project_eq.mpr ⟨_, rfl⟩⟩
  refine ⟨(Equiv.ofBijective f ⟨?_, ?_⟩).symm⟩
  · intro s t h
    obtain ⟨g, hg⟩ := covering.apply_eq_iff_mem_orbit.mp (congrArg Subtype.val h)
    have he : into g * (r t)⁻¹ = (r s)⁻¹ :=
      IsCancelSMul.right_cancel _ _ y ((mul_smul _ _ _).trans hg)
    have h' := (image_into (into g)).mp ⟨g, rfl⟩
    rw [mul_inv_eq_iff_eq_mul.mp he, map_mul, map_inv, Perm.mul_apply] at h'
    exact (hr s).symm.trans ((mark (r s)).symm_apply_eq.mp h' |>.symm.trans (hr t))
  · rintro ⟨z, hz⟩
    obtain ⟨u, rfl⟩ := covering.surjective z
    obtain ⟨g, rfl⟩ := PairedPlanes.project_eq.mp hz
    let s := mark g⁻¹ 1
    have hm : mark (g * r s) 1 = 1 := by
      rw [map_mul, Perm.mul_apply, hr]
      simp [s]
    obtain ⟨a, ha⟩ := (image_into _).mpr hm
    refine ⟨s, Subtype.ext (covering.apply_eq_iff_mem_orbit.mpr ⟨a, ?_⟩).symm⟩
    change into a • ((r s)⁻¹ • y) = g • y
    rw [ha, ← mul_smul, mul_inv_cancel_right]

end TopologyByExample.TriangleGroups.Marked
