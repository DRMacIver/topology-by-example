/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# The upper set topology on the open long ray

For the upper set topology, homeomorphisms are exactly the order automorphisms.
On the open long ray these also coincide with the homeomorphisms for the usual
order topology, so the two spaces share homogeneity and the homeomorphism fixed-point
property. Only the upper set topology fails to be T₁.

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

open Topology Set SpaceProperties.OpenLongRayHomeo

/-- The open long ray with the Alexandrov topology of all upper sets. -/
abbrev OpenLongRayUpper := WithUpperSet OpenLongRay

namespace OpenLongRayUpper

/-- There are two distinct points in the open long ray with its upper set topology. -/
theorem nontrivial : Nontrivial OpenLongRayUpper := inferInstanceAs (Nontrivial OpenLongRay)

/-- The original order on the open long ray is antisymmetric. -/
theorem t0 : T0Space OpenLongRayUpper := by
  constructor
  intro a b hab
  apply WithUpperSet.ofUpperSet.injective
  apply le_antisymm
  · change a ≤ b
    exact Topology.IsUpperSet.specializes_iff_le.mp hab.symm.specializes
  · change b ≤ a
    exact Topology.IsUpperSet.specializes_iff_le.mp hab.specializes

/-- Every point above a given point specializes to it. -/
theorem not_t1 : ¬ T1Space OpenLongRayUpper := by
  intro ht
  obtain ⟨a, b, hab⟩ := exists_pair_lt OpenLongRay
  have h : WithUpperSet.toUpperSet b ⤳ WithUpperSet.toUpperSet a :=
    Topology.IsUpperSet.specializes_iff_le.mpr hab.le
  exact hab.ne (WithUpperSet.toUpperSet.injective h.eq.symm)

private def toOrderIso (h : OpenLongRayUpper ≃ₜ OpenLongRayUpper) :
    OpenLongRay ≃o OpenLongRay where
  toEquiv := (WithUpperSet.toUpperSet.trans h.toEquiv).trans WithUpperSet.ofUpperSet
  map_rel_iff' := by
    intro a b
    change h (WithUpperSet.toUpperSet a) ≤ h (WithUpperSet.toUpperSet b) ↔
      WithUpperSet.toUpperSet a ≤ WithUpperSet.toUpperSet b
    rw [← Topology.IsUpperSet.specializes_iff_le, ← Topology.IsUpperSet.specializes_iff_le]
    exact h.isInducing.specializes_iff

/-- Each homeomorphism fixes a point, since it also acts on the usual open long ray. -/
theorem hfpp : HomeomorphismFixedPointProperty OpenLongRayUpper := by
  constructor
  intro h
  obtain ⟨a, ha⟩ := hfpp_openLongRay.out (toOrderIso h).toHomeomorph
  exact ⟨WithUpperSet.toUpperSet a, ha⟩

/-- Interchanging two distinct points would reverse their order. -/
theorem not_bihomogeneous : ¬ BihomogeneousSpace OpenLongRayUpper := by
  intro hb
  apply not_bihomogeneous_openLongRay
  constructor
  intro a b
  obtain ⟨h, ha, hb⟩ := hb.out (WithUpperSet.toUpperSet a) (WithUpperSet.toUpperSet b)
  exact ⟨(toOrderIso h).toHomeomorph, ha, hb⟩

/-- The homeomorphisms moving points in the usual open long ray preserve all upper sets
under preimage, giving homogeneity for the upper set topology. -/
theorem homogeneous : HomogeneousSpace OpenLongRayUpper := by
  constructor
  intro a b
  obtain ⟨h, hab⟩ := homogeneous_openLongRay.out
    (WithUpperSet.ofUpperSet a) (WithUpperSet.ofUpperSet b)
  have hm : StrictMono h := by
    rcases h.continuous.strictMono_of_inj h.injective with hm | hr
    · exact hm
    exfalso
    obtain ⟨u, hu⟩ := OpenLongRay.bddAbove_of_countable (countable_range (h ∘ OpenLongRay.r))
    obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt (h.symm u)
    exact ((h.apply_symm_apply u) ▸ hr hn : u < h (OpenLongRay.r n)).not_ge
      (hu (mem_range_self n))
  let e : OpenLongRay ≃o OpenLongRay := ⟨h.toEquiv, hm.le_iff_le⟩
  let g := (WithUpperSet.ofUpperSetOrderIso.trans e).trans WithUpperSet.toUpperSetOrderIso
  exact ⟨⟨g.toEquiv, Topology.IsUpperSet.monotone_iff_continuous.mp g.monotone,
    Topology.IsUpperSet.monotone_iff_continuous.mp g.symm.monotone⟩, hab⟩

/-- Every open set in the compact-open topology on `Homeo(OpenLongRayUpper)` is pointwise
upward-closed, so inversion cannot be continuous at the identity. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup OpenLongRayUpper := by
  intro hC
  obtain ⟨a, b, hab⟩ := exists_pair_lt OpenLongRay
  obtain ⟨h₀, hh₀⟩ := homogeneous_openLongRay.out a b
  have hm : StrictMono h₀ := by
    rcases h₀.continuous.strictMono_of_inj h₀.injective with hm | hr
    · exact hm
    exfalso
    obtain ⟨u, hu⟩ := OpenLongRay.bddAbove_of_countable (countable_range (h₀ ∘ OpenLongRay.r))
    obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt (h₀.symm u)
    exact ((h₀.apply_symm_apply u) ▸ hr hn : u < h₀ (OpenLongRay.r n)).not_ge
      (hu (mem_range_self n))
  let e₀ : OpenLongRay ≃o OpenLongRay := ⟨h₀.toEquiv, hm.le_iff_le⟩
  let gFun : OpenLongRay → OpenLongRay := fun x ↦ max x (e₀ x)
  let gInv : OpenLongRay → OpenLongRay := fun y ↦ min y (e₀.symm y)
  have hgLeft : Function.LeftInverse gInv gFun := by
    intro x
    dsimp only [gFun, gInv]
    rcases le_total x (e₀ x) with h | h
    · rw [max_eq_right h, e₀.symm_apply_apply, min_eq_right h]
    · rw [max_eq_left h]
      have h' : x ≤ e₀.symm x := by simpa using e₀.symm.monotone h
      rw [min_eq_left h']
  have hgRight : Function.RightInverse gInv gFun := by
    intro y
    dsimp only [gFun, gInv]
    rcases le_total y (e₀.symm y) with h | h
    · rw [min_eq_left h]
      have h' : e₀ y ≤ y := by simpa using e₀.monotone h
      rw [max_eq_left h']
    · rw [min_eq_right h, e₀.apply_symm_apply, max_eq_right h]
  have hgMono : Monotone gFun := monotone_id.sup e₀.monotone
  have hgInvMono : Monotone gInv := monotone_id.inf e₀.symm.monotone
  let gOrd : OpenLongRay ≃o OpenLongRay :=
    { toFun := gFun, invFun := gInv, left_inv := hgLeft, right_inv := hgRight,
      map_rel_iff' := by
        intro x y
        exact ⟨fun h ↦ by simpa [hgLeft x, hgLeft y] using hgInvMono h, fun h ↦ hgMono h⟩ }
  let gU : OpenLongRayUpper ≃ₜ OpenLongRayUpper :=
    let iso := (WithUpperSet.ofUpperSetOrderIso.trans gOrd).trans WithUpperSet.toUpperSetOrderIso
    ⟨iso.toEquiv, Topology.IsUpperSet.monotone_iff_continuous.mp iso.monotone,
      Topology.IsUpperSet.monotone_iff_continuous.mp iso.symm.monotone⟩
  have hg_ge : ∀ z : OpenLongRayUpper, z ≤ gU z := fun z ↦
    le_max_left (WithUpperSet.ofUpperSet z) (e₀ (WithUpperSet.ofUpperSet z))
  have hg_gt : a < gOrd a := lt_of_lt_of_le (hh₀ ▸ hab : a < e₀ a) (le_max_right _ _)
  let aU : OpenLongRayUpper := WithUpperSet.toUpperSet a
  let Ua : Set OpenLongRayUpper := Ici aU
  have hUa_open : IsOpen Ua := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici aU)
  let V : Set C(OpenLongRayUpper, OpenLongRayUpper) := {f | MapsTo f {aU} Ua}
  have hV_open : IsOpen V := ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hUa_open
  let : TopologicalSpace (OpenLongRayUpper ≃ₜ OpenLongRayUpper) :=
    compactOpenHomeoTopology OpenLongRayUpper
  have hW_open : IsOpen
      ((fun f : OpenLongRayUpper ≃ₜ OpenLongRayUpper ↦ f.symm.toContinuousMap) ⁻¹' V) :=
    hV_open.preimage (continuous_induced_dom.comp hC.continuous_symm)
  have hrefl : Homeomorph.refl OpenLongRayUpper ∈
      (fun f : OpenLongRayUpper ≃ₜ OpenLongRayUpper ↦ f.symm.toContinuousMap) ⁻¹' V := by
    intro z hz
    simp only [mem_singleton_iff] at hz
    subst hz
    exact (le_rfl : aU ≤ aU)
  obtain ⟨W₀, hW₀_open, hW₀_eq⟩ := isOpen_induced_iff.mp hW_open
  have hW₀_mem : (Homeomorph.refl OpenLongRayUpper).toContinuousMap ∈ W₀ := by
    rwa [← Set.mem_preimage, hW₀_eq]
  -- Every open set in `compactOpenHomeoTopology OpenLongRayUpper` is pointwise upward-closed.
  have hgen_mem : gU.toContinuousMap ∈ W₀ := by
    rw [ContinuousMap.compactOpen_eq] at hW₀_open
    have hbasis := TopologicalSpace.isTopologicalBasis_of_subbasis (s := Set.image2
      (fun (K : Set OpenLongRayUpper) (U : Set OpenLongRayUpper) ↦
        {f : C(OpenLongRayUpper, OpenLongRayUpper) | MapsTo f K U})
      {K | IsCompact K} {U | IsOpen U}) rfl
    obtain ⟨_, ⟨S, ⟨-, hSsub⟩, rfl⟩, hreflS, hSV⟩ := hbasis.isOpen_iff.1 hW₀_open _ hW₀_mem
    apply hSV
    intro s hsS
    have hs := hreflS s hsS
    obtain ⟨K, -, U, hUo, rfl⟩ := hSsub hsS
    intro z hz
    exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hUo) (hg_ge z) (hs hz)
  have hgU_in : gU ∈
      (fun f : OpenLongRayUpper ≃ₜ OpenLongRayUpper ↦ f.symm.toContinuousMap) ⁻¹' V := by
    rwa [← hW₀_eq]
  have hle : aU ≤ gU.symm aU := hgU_in (Set.mem_singleton aU)
  have hle' : gOrd a ≤ a := by
    have : a ≤ gOrd.symm a := hle
    simpa using gOrd.monotone this
  exact hg_gt.not_ge hle'

end OpenLongRayUpper

end TopologyByExample
