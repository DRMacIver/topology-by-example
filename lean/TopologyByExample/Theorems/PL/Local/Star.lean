/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.DirectionOrder
public import TopologyByExample.Theorems.PL.Local.Radial
import Mathlib.Tactic.TypeStar

/-!
# Radial coordinates in the star of a vertex

For a vertex of the realization of a finite poset, one minus its weight is a local
radius. Erase the vertex and normalize the remaining weights to recover the direction
in the realization of the strict lower and upper intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set Filter Topology unitInterval
open McCord.Realization

namespace VertexStar

variable {P : Type*} [PartialOrder P] [Fintype P] (p : P)

/-- Radius in the star of a vertex. The open star is the strict unit sublevel. -/
def radius (x : McCord.Realization P) : ℝ := 1 - x.weight p

theorem continuous_radius : Continuous (radius p) :=
  continuous_const.sub (continuous_weight p)

@[simp]
theorem radius_vertex : radius p (vertex p) = 0 := by
  classical
  simp [radius]

/-- Regard all the weights as a direction of mass one in the ambient poset. -/
def full (x : McCord.Realization P) : Directions (univ : Set P) :=
  ⟨x.weight, ⟨x.weight_nonneg, fun _ _ ↦ x.weight_comparable⟩, fun _ _ ↦ mem_univ _⟩

private theorem erase_mass (x : McCord.Realization P) :
    ((full x).erase p).mass = radius p x :=
  eq_sub_of_add_eq (((full x).erase_mass p).trans x.sum_weight)

theorem radius_pos {x : McCord.Realization P} (hx : x ≠ vertex p) : 0 < radius p x := by
  classical
  rw [← erase_mass]
  refine lt_of_le_of_ne (Directions.mass_nonneg _) fun h ↦ hx ?_
  have he := Directions.mass_eq_zero.mp h.symm
  apply Subtype.ext
  funext i
  change x.weight i = (vertex p).weight i
  by_cases hi : i = p
  · subst i
    have hz := (erase_mass p x).symm.trans h.symm
    simpa using (sub_eq_zero.mp hz).symm
  rw [vertex_weight, ite_eq_right hi]
  change (full x).wt i = _
  rw [← Directions.erase_wt _ hi, he, Directions.zero_wt]

/-- The part of the star where the direction is defined. -/
abbrev Domain := Puncture (vertex p) {x | radius p x < 1}

theorem over (z : Domain p) :
    ((full z.val).erase p).Over (Iio p ∪ Ioi p) := by
  intro i hi
  have hne : i ≠ p := (((full z.val).erase p).mem hi).2
  rw [Directions.erase_wt _ hne] at hi
  have hp : 0 < z.val.weight p := by
    have hz : 1 - z.val.weight p < 1 := z.property.1
    simpa using sub_lt_comm.mp hz
  rcases z.val.weight_comparable hi hp with h | h
  · exact Or.inl (lt_of_le_of_ne h hne)
  · exact Or.inr (lt_of_le_of_ne h hne.symm)

/-- The weights remaining after erasing the distinguished coordinate. -/
def tail (z : Domain p) : Directions (Iio p ∪ Ioi p) :=
  ((full z.val).erase p).recast (over p z)

private theorem tail_mass (z : Domain p) : (tail p z).mass = radius p z.val :=
  erase_mass p _

private theorem tail_wt (z : Domain p) {i : P} (hi : i ≠ p) :
    (tail p z).wt i = z.val.weight i :=
  (full z.val).erase_wt hi

theorem tail_pos (z : Domain p) : 0 < (tail p z).mass :=
  (tail_mass p z).symm ▸ radius_pos p z.property.2

/-- Normalize the weights away from the distinguished vertex. -/
def direction : C(Domain p, Directions.level (Iio p ∪ Ioi p)) where
  toFun z := (tail p z).project (tail_pos p z)
  continuous_toFun := by
    apply Directions.continuous_project
    apply Directions.continuous_recast
    apply (Directions.continuous_erase p).comp
    apply Directions.continuous_of_wt
    intro i
    exact (continuous_weight i).comp continuous_subtypeVal

theorem direction_wt (z : Domain p) {i : P} (hi : i ≠ p) :
    (direction p z).val.wt i = (radius p z.val)⁻¹ * z.val.weight i := by
  change ((tail p z).project (tail_pos p z)).val.wt i = _
  rw [Directions.project_wt, tail_mass, tail_wt p z hi]

theorem exists_ray (t : I) (b : Directions.level (Iio p ∪ Ioi p)) :
    ∃ y : McCord.Realization P, y.weight p = 1 - t.val ∧
      ∀ i, i ≠ p → y.weight i = t.val * b.val.wt i := by
  let z := b.val.scale t.val t.property.1
  have ho : z.Over (univ \ {p}) := by
    intro i hi
    refine ⟨mem_univ _, ?_⟩
    rcases z.mem hi with hi | hi
    · exact ne_of_lt hi
    · exact ne_of_gt hi
  have hc : ∀ ⦃i⦄, 0 < (z.recast ho).wt i → p ≤ i ∨ i ≤ p := by
    intro i hi
    rcases z.mem hi with h | h
    · exact Or.inr (le_of_lt h)
    · exact Or.inl (le_of_lt h)
  obtain ⟨y, hy, he⟩ := Directions.exists_adjoin (mem_univ p) (z.recast ho) hc
    (sub_nonneg.mpr t.property.2)
  have hm : y.mass = 1 := by
    rw [← y.erase_mass p, hy, he, Directions.recast_mass]
    change (b.val.scale _ _).mass + _ = _
    rw [Directions.mass_scale, Directions.level_mass, mul_one, add_sub_cancel]
  refine ⟨⟨y.wt, y.nonneg, hm, fun _ _ hi hj ↦ y.chain.comparable hi hj⟩, hy, fun i hi ↦ ?_⟩
  change y.wt i = _
  rw [← y.erase_wt hi, he]
  rfl

/-- The point at a given parameter on a ray from the vertex toward the link. -/
def ray : C(I × Directions.level (Iio p ∪ Ioi p), McCord.Realization P) where
  toFun z := (exists_ray p z.1 z.2).choose
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro i
    by_cases hi : i = p
    · subst i
      exact (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).congr
        fun z ↦ (exists_ray p z.1 z.2).choose_spec.1.symm
    · exact ((continuous_subtypeVal.comp continuous_fst).mul
        ((Directions.continuous_wt i).comp (continuous_subtypeVal.comp continuous_snd))).congr
        fun z ↦ ((exists_ray p z.1 z.2).choose_spec.2 i hi).symm

theorem ray_weight (t : I) (b : Directions.level (Iio p ∪ Ioi p)) {i : P} (hi : i ≠ p) :
    (ray p (t, b)).weight i = t.val * b.val.wt i :=
  (exists_ray p t b).choose_spec.2 i hi

theorem ray_weight_self (t : I) (b : Directions.level (Iio p ∪ Ioi p)) :
    (ray p (t, b)).weight p = 1 - t.val :=
  (exists_ray p t b).choose_spec.1

theorem radius_ray (t : I) (b : Directions.level (Iio p ∪ Ioi p)) :
    radius p (ray p (t, b)) = t.val := by
  rw [radius, ray_weight_self, sub_sub_cancel]

theorem direction_ray (z : Domain p) (t : I) (b : Directions.level (Iio p ∪ Ioi p))
    (hz : z.val = ray p (t, b)) : direction p z = b := by
  have ht : 0 < t.val := by rw [← radius_ray p t b, ← hz]; exact radius_pos p z.property.2
  apply Subtype.ext
  refine Directions.ext fun i ↦ ?_
  by_cases hi : i = p
  · subst i
    rw [Directions.off _ (by simp), Directions.off b.val (by simp)]
  rw [direction_wt _ _ hi, hz, radius_ray, ray_weight _ _ _ hi, inv_mul_cancel_left₀ ht.ne']

theorem ray_direction (z : Domain p) :
    ray p (⟨radius p z.val, (radius_pos p z.property.2).le, le_of_lt z.property.1⟩,
      direction p z) = z.val := by
  let t : I := ⟨radius p z.val, (radius_pos p z.property.2).le, le_of_lt z.property.1⟩
  apply Subtype.ext
  funext i
  change (ray p (t, direction p z)).weight i = z.val.weight i
  by_cases hi : i = p
  · subst i
    rw [ray_weight_self]
    exact sub_sub_cancel _ _
  rw [ray_weight p _ _ hi, direction_wt p _ hi]
  exact mul_inv_cancel_left₀ (radius_pos p z.property.2).ne' _

/-- The radial sublevels form a neighborhood basis at the vertex. -/
theorem radius_basis (O : Set (McCord.Realization P)) (hO : O ∈ 𝓝 (vertex p)) :
    ∃ ε > (0 : ℝ), {y | radius p y < ε} ⊆ O := by
  have : CompactSpace (McCord.Realization P) := McCord.compactSpace_realization
  obtain ⟨V, hVO, hV, hp⟩ := mem_nhds_iff.mp hO
  have hcl : IsClosed (radius p '' Vᶜ) :=
    (hV.isClosed_compl.isCompact.image (continuous_radius p)).isClosed
  have hn : 0 ∈ (radius p '' Vᶜ)ᶜ := by
    rintro ⟨y, hy, he⟩
    exact (radius_pos p (show y ≠ vertex p from fun h ↦ hy (h.symm ▸ hp))).ne' he
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp (hcl.isOpen_compl.mem_nhds hn)
  refine ⟨ε, hε, fun y hy ↦ hVO ?_⟩
  by_contra hn
  have hr := radius_pos p (show y ≠ vertex p from fun h ↦ hn (h.symm ▸ hp))
  have hm : radius p y ∈ Metric.ball 0 ε := by
    rw [mem_ball_zero_iff, Real.norm_of_nonneg hr.le]
    exact hy
  exact hsub hm ⟨y, hn, rfl⟩

/-- The order complex on the strict lower and upper intervals is a local link. -/
theorem isLocalLink [Fintype ↥(Iio p ∪ Ioi p)] :
    IsLocalLink (vertex p) (McCord.Realization ↥(Iio p ∪ Ioi p)) := by
  have h := IsLocalLink.of_radial (radius p) (continuous_radius p) (radius_vertex p)
    (fun _ ↦ radius_pos p) (radius_basis p) (direction p) (ray p) (radius_ray p)
    (direction_ray p) (ray_direction p)
  exact h.congr (Directions.levelEquiv (Equiv.refl ↥(Iio p ∪ Ioi p))
    (fun _ _ ↦ Iff.rfl)).toHomotopyEquiv

end VertexStar

end TopologyByExample.PL
