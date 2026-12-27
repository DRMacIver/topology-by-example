/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BellamyMonotone.Squares
public import TopologyByExample.Theorems.SparseTwin017

/-!
# A continuum over the interval with saturated continuum neighborhoods

The inverse limit carries an open map onto the interval with connected, nondegenerate
fibers and a section. The nested rectangles in the bonding maps ensure that every
continuum contains the entire fiber through any of its interior points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.BellamyMonotone

open SequentialInverseLimit

/-- The inverse limit of the square maps. -/
abbrev Space := Limit (X := fun _ ↦ Square) bond

/-- The stage projection of the inverse limit. -/
abbrev coord (n : ℕ) : C(Space, Square) :=
  projection (X := fun _ ↦ Square) bond n

/-- Every stage projection is onto. -/
theorem onto_coord (n : ℕ) : Surjective (coord n) :=
  surjective_projection (X := fun _ ↦ Square) bond surjective_bond n

/-- Successive coordinates obey the bonding equation. -/
theorem bond_coord (n : ℕ) (x : Space) : bond n (coord (n + 1) x) = coord n x := x.property n

/-- The shared first coordinate. -/
def base (x : Space) : I := (coord 0 x).1

/-- The base map is continuous. -/
theorem continuous_base : Continuous base := (coord 0).continuous.fst

/-- Every coordinate has the same first component. -/
theorem coord_fst (n : ℕ) (x : Space) : (coord n x).1 = base x := by
  induction n with
  | zero => rfl
  | succ n ih => exact (congrArg Prod.fst (bond_coord n x)).trans ih

/-- The bottom edges give a common section of the base map. -/
def sectionMap (t : I) : Space := ⟨fun _ ↦ (t, 0), fun n ↦ bond_zero n t⟩

/-- The section is continuous. -/
theorem continuous_sectionMap : Continuous sectionMap :=
  (continuous_pi fun _ ↦ continuous_id.prodMk continuous_const).subtype_mk _

/-- The section is a right inverse of the base map. -/
@[simp] theorem base_sectionMap (t : I) : base (sectionMap t) = t := rfl

/-- The base map is onto. -/
theorem surjective_base : Surjective base := RightInverse.surjective base_sectionMap

/-- No fiber consists of the section point alone. -/
theorem exists_off_section (t : I) : ∃ x, base x = t ∧ x ∉ range sectionMap := by
  obtain ⟨x, hx⟩ := onto_coord 0 (t, 1)
  refine ⟨x, congrArg Prod.fst hx, ?_⟩
  rintro ⟨s, rfl⟩
  exact zero_ne_one (α := I) (congrArg Prod.snd hx)

/-- The fibers are connected as inverse limits of the vertical segments. -/
theorem connectedFibers_base : HasConnectedFibers base := by
  intro t
  let L : Set Square := {t} ×ˢ univ
  have he : base ⁻¹' {t} = {x : Space | ∀ n, coord n x ∈ L} := by
    ext x
    constructor
    · intro hx n
      exact ⟨(coord_fst n x).trans hx, mem_univ _⟩
    · intro h
      exact (h 0).1
  rw [he]
  exact isPreconnected_coordinate_conditions (X := fun _ ↦ Square) bond (fun _ ↦ L)
    (fun _ _ hp ↦ ⟨hp.1, mem_univ _⟩) (fun _ ↦ isCompact_singleton.prod isCompact_univ)
    (fun _ ↦ isPreconnected_singleton.prod isPreconnected_univ)

/-- A neighborhood contains a sheet of constant height above the same base neighborhood
at every sufficiently late stage. The height may depend on the stage. -/
theorem exists_sheets {x : Space} {S : Set Space} (hS : S ∈ 𝓝 x) :
    ∃ U ∈ 𝓝 (base x), ∃ m : ℕ, ∀ n ≥ m, ∃ z : I,
      ∀ t ∈ U, ∀ y : Space, coord n y = (t, z) → y ∈ S := by
  obtain ⟨m, V, ho, hv, hs⟩ :=
    exists_coordinate_neighborhood (X := fun _ ↦ Square) bond x hS
  let g : I → Square := fun t ↦ (t, (coord m x).2)
  have hg : Continuous g := continuous_id.prodMk continuous_const
  have hx : g (base x) ∈ V := by
    simpa only [g, ← coord_fst m x, Prod.mk.eta] using hv
  refine ⟨g ⁻¹' V, (ho.preimage hg).mem_nhds hx, m, fun n hn ↦ ?_⟩
  induction n, hn using Nat.le_induction with
  | base =>
    refine ⟨(coord m x).2, fun t ht y hy ↦ hs ?_⟩
    change coord m y ∈ V
    rw [hy]
    exact ht
  | succ n _ ih =>
    obtain ⟨z, hz⟩ := ih
    refine ⟨low z, fun t ht y hy ↦ hz t ht y ?_⟩
    rw [← bond_coord n, hy, bond_low]

/-- The base projection is open. -/
theorem isOpenMap_base : IsOpenMap base := by
  intro S ho
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨U, hu, m, hs⟩ := exists_sheets (ho.mem_nhds hx)
  obtain ⟨z, hz⟩ := hs m le_rfl
  refine mem_of_superset hu fun t ht ↦ ?_
  obtain ⟨y, hy⟩ := onto_coord m (t, z)
  exact ⟨y, hz t ht y hy, (coord_fst m y).symm.trans (congrArg Prod.fst hy)⟩

/-- A subcontinuum of the limit contains every fiber through an interior point. -/
theorem mem_of_base_eq {K : Set Space} (hc : IsCompact K) (hk : IsPreconnected K)
    {x y : Space} (hx : x ∈ interior K) (he : base y = base x) : y ∈ K := by
  by_contra hy
  obtain ⟨U, hu, i, hi⟩ := exists_sheets (mem_interior_iff_mem_nhds.mp hx)
  obtain ⟨V, hv, j, hj⟩ := exists_sheets (hc.isClosed.isOpen_compl.mem_nhds hy)
  rw [he] at hv
  obtain ⟨n, hn, hcenter, hsmall⟩ := exists_stage (inter_mem hu hv) (max i j)
  obtain ⟨u, h₁⟩ := hi n ((le_max_left ..).trans hn)
  obtain ⟨v, h₂⟩ := hj n ((le_max_right ..).trans hn)
  have hmem (z : I) (hz : bond n (center n, z) = (center n, u)) :
      (center n, z) ∈ coord (n + 1) '' K := by
    obtain ⟨w, hw⟩ := onto_coord (n + 1) (center n, z)
    exact ⟨w, h₁ _ hcenter.1 w (by rw [← bond_coord n, hw, hz]), hw⟩
  obtain ⟨p, ⟨w, hw, rfl⟩, hp, hb⟩ :=
    crosses_height (hk.image _ (coord (n + 1)).continuous.continuousOn)
      (hmem _ (bond_high n u)) (hmem _ (bond_low n _ u)) v
  exact h₂ _ (hsmall _ hp).2 w ((bond_coord n w).symm.trans hb) hw

end TopologyByExample.BellamyMonotone
