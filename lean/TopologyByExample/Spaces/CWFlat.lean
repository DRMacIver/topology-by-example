/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFlatCells
public import TopologyByExample.Spaces.CWFlatMV
public import TopologyByExample.Theorems.CWTorus
public import TopologyByExample.Theorems.CWHopf
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.LeafBundle017
import TopologyByExample.Theorems.PiCharts

/-!
# A homogeneous aspherical complex with cyclic monodromy

The mapping torus is covered by a product of the real line and three circles.
This gives four-dimensional charts and vanishing higher homotopy groups.
A deck transformation cycles the three factors, so it cannot be homotopic
to the identity. This rules out an H-space multiplication, and hence rules
out abelian fundamental group. Translating the line by one half induces
a fixed-point-free homeomorphism.

The descent of translations adapts CWKlein, and the passage from charts
to homogeneity follows CWDihedral.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFlat

open Topology CWComplexes CWManifolds
open scoped HSpaces

attribute [local instance] compact pathConnected t2 cw circle_cwComplexSpace

local instance : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected

/-- The covering product is aspherical. -/
theorem asph : AsphericalSpace Space := by
  have : AsphericalSpace T := prod_aspherical_iff.mpr
    ⟨circle_aspherical, prod_aspherical_iff.mpr ⟨circle_aspherical, circle_aspherical⟩⟩
  have : AsphericalSpace E := prod_aspherical_iff.mpr ⟨contractible_aspherical, this⟩
  exact isCoveringMap_aspherical_of_aspherical cover.isCoveringMap cover.surjective

/-- Product charts upstairs give four real coordinates downstairs. -/
theorem chart (x : Space) : LocalModels.At x (Fin 4 → ℝ) := by
  obtain ⟨u, rfl⟩ := cover.surjective x
  obtain ⟨f, hf, hp⟩ := cover.isCoveringMap.isLocalHomeomorph u
  have h := ((LocalModels.line.out u.1).prod (LocalModels.circle.out u.2.1)).change
    Homeomorph.finTwoArrow.symm
  have k := ((LocalModels.circle.out u.2.2.1).prod (LocalModels.circle.out u.2.2.2)).change
    Homeomorph.finTwoArrow.symm
  have co := (h.prod k).change (Fin.appendHomeomorph 2 2)
  have ho := (Homeomorph.prodAssoc ℝ Circle (Circle × Circle)).symm.isOpenEmbedding
  obtain ⟨e, he⟩ := (show LocalModels.At u (Fin 4 → ℝ) from co.pull ho)
  refine ⟨f.symm.trans e, ?_⟩
  rw [hp, OpenPartialHomeomorph.trans_source]
  exact ⟨f.map_source hf, by simpa [f.left_inv hf] using he⟩

/-- Homeomorphisms supported in charts act transitively by connectedness. -/
theorem homogeneous : HomogeneousSpace Space := by
  have hc : LocalModels.Fixed false Space := ⟨4, chart⟩
  have := LocalModels.slh hc.variable
  have : OpenOrbitsSpace Space := HomeoGroups.slh_openOrbits
  exact HomeoGroups.openOrbits_connected_homogeneous

/-- Translation in the time direction commutes with the deck action. -/
def translate (a : ℝ) : Space → Space :=
  Quotient.lift (fun p : E ↦ q (p.1 + a, p.2)) (by
    intro x y h
    obtain ⟨g, hg⟩ := cover.apply_eq_iff_mem_orbit.mp (show q x = q y from Quotient.sound h)
    change g • y = x at hg
    rw [← hg]
    change q ((g.toAdd : ℝ) + y.1 + a, (cycle ^ g.toAdd) y.2) = q (y.1 + a, y.2)
    rw [add_assoc]
    exact cover.map_smul g (e := (y.1 + a, y.2)))

theorem continuous_translate (a : ℝ) : Continuous (translate a) := by
  apply cover.toIsQuotientMap.continuous_iff.mpr
  exact continuous_q.comp ((continuous_fst.add continuous_const).prodMk continuous_snd)

/-- A time shift with inverse the opposite time shift. -/
def shift (a : ℝ) : Space ≃ₜ Space where
  toFun := translate a
  invFun := translate (-a)
  continuous_toFun := continuous_translate _
  continuous_invFun := continuous_translate _
  left_inv z := by
    obtain ⟨p, rfl⟩ := cover.surjective z
    change q (p.1 + a + -a, p.2) = q p
    rw [add_assoc, add_neg_cancel, add_zero]
  right_inv z := by
    obtain ⟨p, rfl⟩ := cover.surjective z
    change q (p.1 + -a + a, p.2) = q p
    rw [add_assoc, neg_add_cancel, add_zero]

/-- The first coordinates of two lifts of the same point differ by an integer. -/
theorem shift_ne (z : Space) : shift (1/2) z ≠ z := by
  obtain ⟨p, rfl⟩ := cover.surjective z
  intro h
  change q (p.1 + 1/2, p.2) = q p at h
  obtain ⟨g, hg⟩ := cover.apply_eq_iff_mem_orbit.mp h
  have ht : (g.toAdd : ℝ) + p.1 = p.1 + 1/2 := congrArg Prod.fst hg
  have e : 2 * (g.toAdd : ℝ) = 1 := by linarith
  norm_cast at e
  omega

/-- Half-unit translation is fixed-point-free. -/
theorem noHfpp : ¬HomeomorphismFixedPointProperty Space := by
  intro h
  obtain ⟨z, hz⟩ := h.out (shift (1/2))
  exact shift_ne z hz

/-- Every point is moved by the half-unit translation. -/
theorem nontrivial : Nontrivial Space :=
  let z := Classical.arbitrary Space
  ⟨shift (1/2) z, z, shift_ne z⟩

/-- A generator of the deck group sends the first coordinate circle to a
different one. Its projection back onto the first is constant. -/
theorem notHSpace : ¬AdmitsHSpaceStructure Space := by
  intro h
  obtain ⟨m⟩ := h.out
  obtain ⟨p, hp⟩ := cover.surjective HSpace.e
  let d : C(E, E) := ⟨fun v ↦ (1 + v.1, cycle v.2), by fun_prop⟩
  have hh := hSpace_deck_homotopic cover.isCoveringMap p hp d (fun x ↦ turn x.1 x.2)
  let i : C(Circle, E) := ⟨fun z ↦ (0, z, 1, 1), by fun_prop⟩
  let r : C(E, Circle) := ⟨fun v ↦ v.2.1, by fun_prop⟩
  apply circle_not_contractible
  apply (contractible_iff_id_nullhomotopic Circle).mpr
  exact ⟨1, (ContinuousMap.Homotopic.refl r).comp
    (hh.symm.comp (ContinuousMap.Homotopic.refl i))⟩

attribute [local instance] nontrivial asph

/-- A compact aspherical CW-complex with abelian fundamental group and at least
two points would admit an H-space multiplication. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Space :=
  fun _ ↦ notHSpace (cw_abelian_aspherical_hSpace (not_subsingleton Space))

/-- Compact asphericity excludes elements of finite order other than the identity. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Space :=
  cw_compact_connected_aspherical_torsionFree

/-- A finite torsion-free group would be trivial and hence abelian. -/
theorem infinite : ¬FiniteFundamentalGroupSpace Space := by
  intro h
  have := torsionFree
  have : SimplyConnectedSpace Space := pathConnected_finite_torsionFree_simplyConnected
  exact nonabelian simplyConnected_abelianFundamentalGroup

end TopologyByExample.CWFlat
