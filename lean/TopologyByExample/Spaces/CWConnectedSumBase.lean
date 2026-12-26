/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# A model for connected sums using two characteristic disks

For each of two spaces presented by attaching a single top cell, put its
lower skeleton over the centre of the other cell in the product. Join the
two ends by a cylinder on the common boundary sphere. A point in the
cylinder lies at complementary radii along the same ray in the two disks.
Either coordinate projection restricts to a homeomorphism away from the
fibre over the centre of its own disk.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.CWConnectedSum

open CWComplexes

/-- The boundary of the unit disk in the maximum norm. -/
abbrev Boundary (n : ℕ) := sphere (0 : Fin n → ℝ) 1

variable {n : ℕ}

/-- The radial parameter is the norm. -/
theorem norm_radial (u : Boundary n) (t : I) :
    ‖(t : ℝ) • u.val‖ = (t : ℝ) := by
  rw [norm_smul, Real.norm_of_nonneg t.property.1, mem_sphere_zero_iff_norm.mp u.property, mul_one]

/-- Radial parametrisation of the closed disk. -/
def radial (u : Boundary n) (t : I) : closedBall (0 : Fin n → ℝ) 1 :=
  ⟨(t : ℝ) • u.val, mem_closedBall_zero_iff.mpr ((norm_radial u t).le.trans t.property.2)⟩

private theorem radial_mem (u : Boundary n) {t : I} (h : t ≠ 1) :
    (radial u t).val ∈ ball (0 : Fin n → ℝ) 1 :=
  mem_ball_zero_iff.mpr ((norm_radial u t).trans_lt
    (lt_of_le_of_ne t.property.2 (unitInterval.coe_ne_one.mpr h)))

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {A : Set X} {B : Set Y} (a : CellAttach X A n) (b : CellAttach Y B n)

/-- A ray in the characteristic disk, followed by the attaching map. -/
def ray (u : Boundary n) (t : I) : X := a.φ (radial u t)

/-- The map from the cylinder to the cell closure is continuous. -/
theorem continuous_ray : Continuous (fun z : Boundary n × I ↦ ray a z.1 z.2) :=
  a.φ.continuous.comp (((continuous_subtypeVal.comp continuous_snd).smul
    (continuous_subtypeVal.comp continuous_fst)).subtype_mk _)

/-- The marked centre is reached precisely at radius zero. -/
theorem ray_eq_center_iff (u : Boundary n) (t : I) : ray a u t = a.center ↔ t = 0 := by
  rw [ray, a.φ_eq_center_iff, ← norm_eq_zero]
  change ‖(t : ℝ) • u.val‖ = 0 ↔ _
  rw [norm_radial]
  exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩

/-- A ray meets the lower skeleton precisely at radius one. -/
theorem ray_mem_iff (u : Boundary n) (t : I) : ray a u t ∈ A ↔ t = 1 := by
  constructor
  · intro h
    by_contra ht
    let v : ball (0 : Fin n → ℝ) 1 := ⟨_, radial_mem u ht⟩
    have hn := (a.eBall v).property
    rw [a.eBall_eq] at hn
    exact hn h
  · rintro rfl
    exact a.sphere_subset _ (mem_sphere_zero_iff_norm.mpr (norm_radial u 1))

/-- Direction and radius are unique in the punctured open cell. -/
theorem ray_injective {u v : Boundary n} {s t : I}
    (h₀ : s ≠ 0) (h₁ : s ≠ 1) (h : ray a u s = ray a v t) : u = v ∧ s = t := by
  have ht : t ≠ 1 := by
    intro he
    exact h₁ ((ray_mem_iff a u s).mp (h.symm ▸ (ray_mem_iff a v t).mpr he))
  let p : ball (0 : Fin n → ℝ) 1 := ⟨_, radial_mem u h₁⟩
  let q : ball (0 : Fin n → ℝ) 1 := ⟨_, radial_mem v ht⟩
  have hpq : a.eBall p = a.eBall q := by
    apply Subtype.ext
    rw [a.eBall_eq, a.eBall_eq]
    exact h
  have hm : (s : ℝ) • u.val = (t : ℝ) • v.val :=
    congrArg Subtype.val (a.eBall.injective hpq)
  have hst : s = t := Subtype.ext
    ((norm_radial u s).symm.trans ((congrArg norm hm).trans (norm_radial v t)))
  subst t
  exact ⟨Subtype.ext (smul_right_injective _ (unitInterval.coe_ne_zero.mpr h₀) hm), rfl⟩

/-- Every point of the punctured open cell lies on a ray. -/
theorem exists_ray {x : X} (hx : x ∉ A) (hne : x ≠ a.center) :
    ∃ u t, ray a u t = x := by
  let v := a.eBall.symm ⟨x, hx⟩
  let w : closedBall (0 : Fin n → ℝ) 1 := ⟨v.val, ball_subset_closedBall v.property⟩
  have hw : a.φ w = x := (a.eBall_eq v).symm.trans
    (congrArg Subtype.val (a.eBall.apply_symm_apply ⟨x, hx⟩))
  have hv : v.val ≠ 0 := fun h ↦ hne (hw.symm.trans ((a.φ_eq_center_iff w).mpr h))
  let t : I := ⟨‖v.val‖, norm_nonneg _, (mem_ball_zero_iff.mp v.property).le⟩
  have he : ‖‖v.val‖⁻¹ • v.val‖ = 1 := by
    rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hv)]
  refine ⟨⟨_, mem_sphere_zero_iff_norm.mpr he⟩, t, (congrArg a.φ ?_).trans hw⟩
  exact Subtype.ext (smul_inv_smul₀ (norm_ne_zero_iff.mpr hv) v.val)

/-- Pair two points on the same ray at complementary radii. -/
def bridge (z : Boundary n × I) : X × Y := (ray a z.1 z.2, ray b z.1 (unitInterval.symm z.2))

/-- The cylinder parametrisation is continuous. -/
theorem continuous_bridge : Continuous (bridge a b) :=
  (continuous_ray a).prodMk ((continuous_ray b).comp
    (continuous_fst.prodMk (unitInterval.continuous_symm.comp continuous_snd)))

/-- The two lower skeleta and the cylinder joining them. -/
def carrier : Set (X × Y) :=
  (A ×ˢ {b.center}) ∪ ({a.center} ×ˢ B) ∪ range (bridge a b)

/-- The connected sum, with its topology as a subspace of the product. -/
abbrev Space := ↥(carrier a b)

/-- The two projections and the parameter interval can be reversed together. -/
theorem swap_mem {z : X × Y} (hz : z ∈ carrier a b) : z.swap ∈ carrier b a := by
  rcases hz with (h | h) | ⟨⟨u, t⟩, rfl⟩
  · exact Or.inl (Or.inr ⟨h.2, h.1⟩)
  · exact Or.inl (Or.inl ⟨h.2, h.1⟩)
  · exact Or.inr ⟨(u, unitInterval.symm t), Prod.ext rfl
      (congrArg (ray a u) (unitInterval.symm_symm t))⟩

/-- Swapping the summands. -/
def swap : Space a b ≃ₜ Space b a :=
  (Homeomorph.prodComm X Y).subtype fun _ ↦
    ⟨swap_mem a b, fun h ↦ swap_mem b a h⟩

/-- A point lies on the first lower skeleton exactly when its second coordinate
is the second centre. -/
theorem fst_mem_iff (z : Space a b) : z.val.1 ∈ A ↔ z.val.2 = b.center := by
  rcases z with ⟨p, (h | h) | ⟨⟨u, t⟩, rfl⟩⟩
  · exact iff_of_true h.1 h.2
  · exact iff_of_false (fun he ↦ a.center_mem_compl (h.1 ▸ he))
      (fun he ↦ b.center_mem_compl (he ▸ h.2))
  · change ray a u t ∈ A ↔ ray b u (unitInterval.symm t) = b.center
    rw [ray_mem_iff, ray_eq_center_iff, ← unitInterval.symm_one, unitInterval.symm_inj]

/-- Either projection is one-to-one off the fibre over the centre. -/
theorem fst_injective_off_center {z w : Space a b} (hz : z.val.1 ≠ a.center)
    (he : z.val.1 = w.val.1) : z = w := by
  by_cases hm : z.val.1 ∈ A
  · exact Subtype.ext (Prod.ext he (((fst_mem_iff a b z).mp hm).trans
      ((fst_mem_iff a b w).mp (he ▸ hm)).symm))
  have hp (p : Space a b) (h : z.val.1 = p.val.1) : p.val ∈ range (bridge a b) :=
    p.property.resolve_left fun hc ↦ hc.elim (fun r ↦ hm (h.symm ▸ r.1)) (fun r ↦ hz (h.trans r.1))
  obtain ⟨⟨u, s⟩, hu⟩ := hp z rfl
  obtain ⟨⟨v, t⟩, hv⟩ := hp w he
  have hs : ray a u s = z.val.1 := congrArg Prod.fst hu
  have ht : ray a v t = w.val.1 := congrArg Prod.fst hv
  have hs₀ := (ray_eq_center_iff a u s).not.mp (fun h ↦ hz (hs.symm.trans h))
  have hs₁ := (ray_mem_iff a u s).not.mp (fun h ↦ hm (hs ▸ h))
  obtain ⟨rfl, rfl⟩ := ray_injective a hs₀ hs₁ (hs.trans (he.trans ht.symm))
  exact Subtype.ext (hu.symm.trans hv)

/-- The union of the two compact ends and the image of the compact cylinder is compact. -/
theorem compact [CompactSpace X] [CompactSpace Y] : CompactSpace (Space a b) :=
  isCompact_iff_compactSpace.mp (((a.isClosed_A.isCompact.prod isCompact_singleton).union
    (isCompact_singleton.prod b.isClosed_A.isCompact)).union
      (isCompact_range (continuous_bridge a b)))

end TopologyByExample.CWConnectedSum
