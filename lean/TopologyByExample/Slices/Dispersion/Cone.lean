/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Prism
public import TopologyByExample.Theorems.UniformConeCompact
public import TopologyByExample.Theorems.UniformConeTransfers

/-!
# Cone over the two-exception cube

The height is a quotient to a closed interval. Each horizontal slice collapses
to one point under every map to a Hausdorff space, but still has the fixed-point
property. Thus every continuous self-map fixes a point in a fixed slice.
The radial contraction preserves every closed ray.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open scoped unitInterval

namespace TopologyByExample.PilotCone

open UniformCone Pilot

/-- The modified cube with exceptional points at both opposite corners. -/
abbrev Base := PilotCorner.Space .double

/-- The uniform cone on the modified cube. -/
abbrev Space := UniformCone Base

instance : T1Space Space := UniformCone.t1Space
instance : CompactSpace Space := UniformCone.compactSpace

/-- Height as a point of the unit interval. -/
def altitude (z : Space) : I := ⟨height z, by
  cases z with
  | none => exact unitInterval.zero_mem
  | some p => exact ⟨p.2.property.1.le, p.2.property.2⟩⟩

/-- Height is continuous. -/
theorem continuous_altitude : Continuous altitude := continuous_height.subtype_mk _

/-- A point is recovered by taking its height on its ray. -/
@[simp] theorem radial_altitude (p : Base × ConeHeight) :
    radial p.1 (altitude (of p)) = of p := by
  simp only [radial, altitude, height_of]
  exact dite_eq_left (show 0 < p.2.val from p.2.property.1)

/-- Each ray is a section of the height map. -/
@[simp] theorem altitude_radial (x : Base) (t : I) : altitude (radial x t) = t :=
  Subtype.ext (height_radial _ _)

/-- The height projection is a quotient map. -/
theorem quotient_altitude : IsQuotientMap altitude :=
  .of_surjective_continuous
    (fun t ↦ ⟨_, altitude_radial (PilotCorner.up .double 0) t⟩) continuous_altitude

/-- Each ray is embedded, with height as inverse. -/
theorem embedding_radial (x : Base) : IsEmbedding (radial x) := by
  refine IsEmbedding.of_comp (continuous_radial x) continuous_altitude ?_
  simpa only [show altitude ∘ radial x = id from funext (altitude_radial x)] using
    (IsEmbedding.id (X := I))

/-- Every ray is a closed copy of the interval, suitable for gluing. -/
theorem closedEmbedding_radial (x : Base) : IsClosedEmbedding (radial x) := by
  refine ⟨embedding_radial x, ?_⟩
  have he : (range (radial x))ᶜ =
      of '' ((Prod.fst : Base × ConeHeight → Base) ⁻¹' {x}ᶜ) := by
    apply Subset.antisymm
    · rintro (_ | p) h
      · exact (h ⟨0, radial_zero _⟩).elim
      exact ⟨p, fun (hx : p.1 = x) ↦ h ⟨altitude (of p), hx ▸ radial_altitude p⟩, rfl⟩
    · rintro _ ⟨p, hp, rfl⟩ ⟨t, ht⟩
      unfold radial at ht
      split at ht
      · exact hp (congrArg Prod.fst (of_injective ht.symm))
      exact of_ne_apex p ht.symm
  rw [← isOpen_compl_iff, he]
  exact isOpen_image_of (isOpen_compl_singleton.preimage continuous_fst)

/-- One horizontal level, including the degenerate level at zero. -/
def level (t : I) (x : Base) := radial x t

/-- Horizontal levels are parametrized continuously. -/
theorem continuous_level (t : I) : Continuous (level t) :=
  continuous_collapse.comp (continuous_id.prodMk continuous_const)

/-- Away from zero the horizontal level is an embedded copy of the base. -/
theorem embedding_level {t : I} (ht : t ≠ 0) : IsEmbedding (level t) := by
  have hp : 0 < t.val := lt_of_le_of_ne t.property.1 (fun h ↦ ht (Subtype.ext h.symm))
  let u : ConeHeight := ⟨t.val, hp, t.property.2⟩
  have he : level t = of ∘ (fun x : Base ↦ (x, u)) :=
    funext fun _ ↦ dite_eq_left hp
  rw [he]
  exact isOpenEmbedding_of.isEmbedding.comp
    (IsEmbedding.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsEmbedding.id)

/-- The range of a level is the corresponding fibre. -/
theorem range_level (t : I) : range (level t) = {z | altitude z = t} := by
  refine (range_subset_iff.mpr fun x ↦ altitude_radial x t).antisymm ?_
  rintro z (rfl : altitude z = t)
  cases z with
  | none => exact ⟨PilotCorner.up .double 0, radial_zero _⟩
  | some p => exact ⟨p.1, radial_altitude p⟩

/-- Every horizontal level has the fixed-point property. -/
theorem fixed_fibre (t : I) : FixedPointProperty {z // altitude z = t} := by
  change FixedPointProperty ↥{z | altitude z = t}
  rw [← range_level]
  by_cases ht : t = 0
  · subst t
    have he : range (level 0) = {apex} := by
      ext z
      simp [level, eq_comm]
    rw [he]
    exact ⟨fun _ _ ↦ ⟨⟨apex, rfl⟩, Subsingleton.elim _ _⟩⟩
  exact (Homeomorph.fixedPointProperty_iff (embedding_level ht).toHomeomorph).mp
    (PilotCorner.fixedPointProperty .double)

/-- Hausdorff-valued maps depend only on height. -/
theorem constant_on_levels {Y : Type*} [TopologicalSpace Y] [T2Space Y] {f : Space → Y}
    (hf : Continuous f) {x y : Space} (he : altitude x = altitude y) : f x = f y := by
  obtain ⟨a, ha⟩ := (range_level (altitude y)).symm.subset (show x ∈ _ from he)
  obtain ⟨b, hb⟩ := (range_level (altitude y)).symm.subset (show y ∈ _ from rfl)
  exact (congrArg f ha.symm).trans ((PilotCorner.constant_of_t2
    (hf.comp (continuous_level (altitude y))) a b).trans (congrArg f hb))

/-- The height map has all the data required for lifting fixed points. -/
theorem fixedProjection : FixedProjection altitude :=
  ⟨quotient_altitude, fun _ hf _ _ he ↦ constant_on_levels hf he, fixed_fibre⟩

/-- The two-exception cone has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty Space :=
  fixedProjection.fixed PolishSpaces.unitInterval_fixedPointProperty

/-- Lower every point radially, preserving the apex. -/
def lower (p : I × Space) : Space :=
  match p.2 with
  | none => apex
  | some q => radial q.1 (unitInterval.symm p.1 * altitude p.2)

/-- The radial contraction scales heights linearly. -/
theorem altitude_lower (t : I) (z : Space) :
    altitude (lower (t, z)) = unitInterval.symm t * altitude z := by
  cases z with
  | none => exact (mul_zero _).symm
  | some q => exact altitude_radial _ _

/-- The contraction on any particular closed ray. -/
theorem lower_radial (x : Base) (t u : I) :
    lower (t, radial x u) = radial x (unitInterval.symm t * u) := by
  by_cases hu : 0 < u.val
  · have he : radial x u = of (x, ⟨u.val, hu, u.property.2⟩) := dite_eq_left hu
    have ha := altitude_radial x u
    rw [he] at ha ⊢
    exact congrArg (fun v ↦ radial x (unitInterval.symm t * v)) ha
  · have he : u = 0 := Subtype.ext (le_antisymm (not_lt.mp hu) u.property.1)
    simp only [he, radial_zero, mul_zero]
    rfl

/-- Continuity along the apex follows from the uniform strip basis. -/
theorem continuous_lower : Continuous lower := by
  rw [continuous_iff_continuousAt]
  rintro ⟨t, z⟩
  cases z with
  | none =>
    rw [ContinuousAt, tendsto_nhds]
    intro V hv hx
    obtain ⟨ε, hε, hsub⟩ := exists_strip_subset (hv.mem_nhds (show apex ∈ V from hx))
    have hc : Continuous (fun p : I × Space ↦ (unitInterval.symm p.1 * altitude p.2 : I).val) :=
      continuous_subtypeVal.comp ((unitInterval.continuous_symm.comp continuous_fst).mul
        (continuous_altitude.comp continuous_snd))
    apply mem_of_superset ((isOpen_lt hc continuous_const).mem_nhds ?_)
    · intro p hp
      apply hsub
      change (altitude (lower (p.1, p.2))).val < ε
      rw [altitude_lower]
      exact hp
    · change (unitInterval.symm t * (0 : I)).val < ε
      rwa [mul_zero]
  | some p =>
    have he := (IsOpenEmbedding.id (X := I)).prodMap (isOpenEmbedding_of (X := Base))
    refine (he.continuousAt_iff (x := (t, p)) (g := lower)).mp ?_
    have hc : Continuous (fun q : I × (Base × ConeHeight) ↦
        unitInterval.symm q.1 * altitude (of q.2)) :=
      (unitInterval.continuous_symm.comp continuous_fst).mul
        (continuous_altitude.comp (continuous_of.comp continuous_snd))
    exact (continuous_collapse.comp
      ((continuous_fst.comp continuous_snd).prodMk hc)).continuousAt

/-- The apex stays fixed throughout the contraction. -/
@[simp] theorem lower_apex (t : I) : lower (t, apex) = apex := rfl

/-- The initial time gives the identity. -/
@[simp] theorem lower_zero (z : Space) : lower (0, z) = z := by
  obtain ⟨⟨x, u⟩, rfl⟩ := surjective_collapse z
  simp [collapse, lower_radial]

/-- At the final time all points reach the apex. -/
@[simp] theorem lower_one (z : Space) : lower (1, z) = apex := by
  obtain ⟨⟨x, u⟩, rfl⟩ := surjective_collapse z
  simp [collapse, lower_radial]

/-- The explicit radial homotopy contracts the identity to the apex. -/
theorem contractibleSpace : ContractibleSpace Space := by
  rw [contractible_iff_id_nullhomotopic]
  exact ⟨apex, ⟨⟨⟨lower, continuous_lower⟩, lower_zero, lower_one⟩⟩⟩

end TopologyByExample.PilotCone
