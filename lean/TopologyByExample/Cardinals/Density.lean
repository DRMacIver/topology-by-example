/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Spaces.SorgenfreyLine

/-!
# Density and local π-bases

Local π-bases at the points of a dense set give a π-base. Together with the
reverse inequalities this computes π-weight from density and π-character.

The Sorgenfrey line illustrates the difference between π-weight and network
weight. It is hereditarily separable but each network has at least as many
members as the line has points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

/-- Local π-bases at points of a dense set give a π-base of the same infinite bound. -/
theorem piWeight_le_of_density_piCharacter {X : Type u} [TopologicalSpace X]
    {κ : Cardinal.{u}} (hd : density X ≤ κ) (hp : piCharacter X ≤ κ) : piWeight X ≤ κ := by
  have hκ := (aleph0_le_density X).trans hd
  obtain ⟨D, hD, hcard⟩ := (density_le_iff hκ).mp hd
  choose B hB hBcard using (piCharacter_le_iff hκ).mp hp
  rw [piWeight_le_iff hκ]
  refine ⟨⋃ x : D, B x, ⟨?_, ?_⟩, ?_⟩
  · intro b hb
    obtain ⟨x, hx⟩ := mem_iUnion.mp hb
    exact (hB x).1 b hx
  · intro U hU hne
    obtain ⟨x, hxU, hxD⟩ := hD.inter_open_nonempty U hU hne
    obtain ⟨b, hb, hsub⟩ := (hB x).2 U hU hxU
    exact ⟨b, mem_iUnion.mpr ⟨⟨x, hxD⟩, hb⟩, hsub⟩
  · calc
      #(⋃ x : D, B x) ≤ #D * ⨆ x : D, #(B x) := mk_iUnion_le _
      _ ≤ κ * κ := mul_le_mul' hcard (ciSup_le' fun x ↦ hBcard x)
      _ = κ := Cardinal.mul_eq_self hκ

/-- π-weight is the maximum of density and π-character. -/
theorem piWeight_eq_max_density_piCharacter (X : Type u) [TopologicalSpace X] :
    piWeight X = max (density X) (piCharacter X) :=
  le_antisymm (piWeight_le_of_density_piCharacter (le_max_left _ _) (le_max_right _ _))
    (max_le (density_le_piWeight X) (piCharacter_le_piWeight X))

/-- Density and character together bound π-weight. -/
theorem piWeight_le_max_density_character (X : Type u) [TopologicalSpace X] :
    piWeight X ≤ max (density X) (character X) :=
  (piWeight_eq_max_density_piCharacter X).trans_le
    (max_le_max le_rfl (piCharacter_le_character X))

/-- If every principal upper set of a partial order is open, each point
requires a distinct network member for that set. -/
theorem card_le_networkWeight_of_isOpen_Ici {X : Type u} [TopologicalSpace X] [PartialOrder X]
    (ho : ∀ x : X, IsOpen (Ici x)) : card X ≤ networkWeight X := by
  refine max_le (aleph0_le_networkWeight X) ?_
  obtain ⟨N, hN, hcard⟩ := exists_network_mk_le_networkWeight X
  choose f hf hx hsub using fun x : X ↦ hN x (Ici x) (ho x) self_mem_Ici
  have hinj : Function.Injective f := by
    intro x y hxy
    exact le_antisymm (hsub x (hxy.symm ▸ hx y)) (hsub y (hxy ▸ hx x))
  exact (mk_le_of_injective (hinj.codRestrict hf)).trans hcard

/-! ## The Sorgenfrey line -/

open scoped SorgenfreyLine

/-- The initial points of the open upper rays require distinct network members. -/
theorem sorgenfrey_card_le_networkWeight : card ℝₗ ≤ networkWeight ℝₗ :=
  card_le_networkWeight_of_isOpen_Ici SorgenfreyLine.isOpen_Ici

/-- The network weight of the Sorgenfrey line is the continuum. -/
theorem sorgenfrey_networkWeight : networkWeight ℝₗ = 𝔠 := by
  rw [le_antisymm (networkWeight_le_card ℝₗ) sorgenfrey_card_le_networkWeight]
  change max ℵ₀ (#ℝ) = 𝔠
  rw [Cardinal.mk_real, max_eq_right Cardinal.aleph0_lt_continuum.le]

/-- Every subspace of the Sorgenfrey line is separable. Choose a point in
each nonempty trace of a rational interval, and add the greatest element of
each rational initial cut that has one. -/
theorem sorgenfrey_hereditarilySeparableSpace : HereditarilySeparableSpace ℝₗ := by
  refine ⟨fun Y ↦ ?_⟩
  let A (p : ℚ × ℚ) := {x : Y | (p.1 : ℝₗ) < x.val ∧ x.val < (p.2 : ℝₗ)}
  let I := {p : ℚ × ℚ // (A p).Nonempty}
  choose f hf using fun i : I ↦ i.property
  let C (q : ℚ) := {x : Y | x.val < (q : ℝₗ)}
  let E (q : ℚ) := {x : Y | IsGreatest (C q) x}
  have hE (q : ℚ) : (E q).Countable := by
    apply Set.Subsingleton.countable
    intro x hx y hy
    exact IsGreatest.unique hx hy
  refine ⟨⟨range f ∪ ⋃ q, E q, (countable_range f).union (countable_iUnion hE),
    dense_iff_inter_open.2 ?_⟩⟩
  intro U hU ⟨x, hx⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨y, hxy, hsub⟩ := SorgenfreyLine.isOpen_iff.mp hV x.val hx
  obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hxy
  by_cases h : ∃ z : Y, x.val < z.val ∧ z.val < (q : ℝₗ)
  · obtain ⟨z, hxz, hzq⟩ := h
    obtain ⟨p, hxp, hpz⟩ := exists_rat_btwn hxz
    let i : I := ⟨(p, q), z, hpz, hzq⟩
    exact ⟨f i, hsub ⟨(hxp.trans (hf i).1).le, (hf i).2.trans hqy⟩,
      Or.inl (mem_range_self i)⟩
  · refine ⟨x, hx, Or.inr (mem_iUnion.2 ⟨q, hxq, ?_⟩)⟩
    intro z hz
    exact le_of_not_gt fun hxz ↦ h ⟨z, hxz, hz⟩

/-- The hereditary density of the Sorgenfrey line is countable. -/
theorem sorgenfrey_hereditaryDensity : hereditaryDensity ℝₗ = ℵ₀ :=
  hereditaryDensity_countable_iff.mpr sorgenfrey_hereditarilySeparableSpace

end TopologyByExample.Cardinals
