/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.GroupTheory.GroupAction.Defs

/-!
# Sphere actions with two local sections

A continuous action on a sphere gives a bundle over the sphere once the orbit map
has local sections. We use sections off opposite poles. The transition map carries
the fibre coordinates of the northern chart to those of the southern chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGBundle

open Set Metric Topology
open scoped RealInnerProductSpace

/-- The unit sphere in a real normed space. -/
abbrev S (E : Type) [NormedAddCommGroup E] := sphere (0 : E) 1

/-- A group action equipped with local lifts of the orbit map off opposite poles. -/
structure Data (G E : Type) [Group G] [TopologicalSpace G]
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] [MulAction G (S E)] where
  /-- The point whose orbit gives the base sphere. -/
  pole : S E
  /-- A section away from the antipode. -/
  north : S E → G
  /-- A section away from the chosen pole. -/
  south : S E → G
  /-- Continuity of the northern lift. -/
  continuous_north : ContinuousOn north ({-pole}ᶜ : Set (S E))
  /-- Continuity of the southern lift. -/
  continuous_south : ContinuousOn south ({pole}ᶜ : Set (S E))
  /-- The northern section lifts the identity. -/
  north_spec (x : S E) (h : x ≠ -pole) : north x • pole = x
  /-- The southern section lifts the identity. -/
  south_spec (x : S E) (h : x ≠ pole) : south x • pole = x

variable {G E : Type} [Group G] [TopologicalSpace G] [NormedAddCommGroup E]
  [InnerProductSpace ℝ E] [MulAction G (S E)]

/-- An orthonormal basis identifies the unit sphere with the standard one. -/
def sphereHomeo [FiniteDimensional ℝ E] {n : ℕ} (h : Module.finrank ℝ E = n + 1) :
    S E ≃ₜ EuclSphere n :=
  ((stdOrthonormalBasis ℝ E).reindex (finCongr h)).repr.toHomeomorph.subtype fun x ↦ by
    simp

namespace Data

variable (d : Data G E)

/-- The subgroup fixing the chosen pole. -/
abbrev H : Subgroup G := MulAction.stabilizer G d.pole

/-- The orbit projection. -/
def proj (g : G) : S E := g • d.pole

/-- The domain of the northern section. -/
abbrev U : Set (S E) := {-d.pole}ᶜ

/-- The domain of the southern section. -/
abbrev V : Set (S E) := {d.pole}ᶜ

/-- The hyperplane perpendicular to the pole. -/
abbrev Perp : Submodule ℝ E := (ℝ ∙ d.pole.val)ᗮ

/-- The equatorial sphere in the hyperplane. -/
abbrev Equator := S d.Perp

theorem pole_ne_zero : d.pole.val ≠ 0 := norm_ne_zero_iff.mp
  ((mem_sphere_zero_iff_norm.mp d.pole.property).symm ▸ one_ne_zero)

theorem perp_finrank {n : ℕ} (h : Module.finrank ℝ E = n + 1) :
    Module.finrank ℝ d.Perp = n := by
  have : Fact (Module.finrank ℝ E = n + 1) := ⟨h⟩
  exact Submodule.finrank_orthogonal_span_singleton d.pole_ne_zero

/-- Include the equator in the sphere. -/
def equator (x : d.Equator) : S E :=
  ⟨x.val.val, mem_sphere_zero_iff_norm.mpr (mem_sphere_zero_iff_norm.mp x.property)⟩

theorem continuous_equator : Continuous d.equator :=
  (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _

theorem equator_inner (x : d.Equator) : ⟪d.pole.val, (d.equator x).val⟫ = 0 :=
  Submodule.mem_orthogonal_singleton_iff_inner_right.mp x.val.property

theorem equator_ne (x : d.Equator) : d.equator x ≠ d.pole := by
  intro h
  have he := d.equator_inner x
  rw [h, inner_self_eq_zero] at he
  exact d.pole_ne_zero he

theorem equator_ne_neg (x : d.Equator) : d.equator x ≠ -d.pole := by
  intro h
  have he := d.equator_inner x
  rw [h, coe_neg_sphere, inner_neg_right, neg_eq_zero, inner_self_eq_zero] at he
  exact d.pole_ne_zero he

theorem proj_mul (g : G) (h : d.H) : d.proj (g * h.val) = d.proj g := by
  rw [proj, mul_smul, MulAction.mem_stabilizer_iff.mp h.property]
  rfl

theorem continuous_proj [ContinuousSMul G (S E)] : Continuous d.proj :=
  continuous_id.smul continuous_const

variable [IsTopologicalGroup G]

/-- The southern fibre coordinate of the northern section on the equator. -/
def transition : C(d.Equator, d.H) where
  toFun x := ⟨(d.south (d.equator x))⁻¹ * d.north (d.equator x), by
    rw [MulAction.mem_stabilizer_iff, mul_smul, d.north_spec _ (d.equator_ne_neg x),
      inv_smul_eq_iff, d.south_spec _ (d.equator_ne x)]⟩
  continuous_toFun := by
    have a := d.continuous_north.comp_continuous d.continuous_equator
      (fun x ↦ d.equator_ne_neg x)
    have b := d.continuous_south.comp_continuous d.continuous_equator
      (fun x ↦ d.equator_ne x)
    exact (b.inv.mul a).subtype_mk _

theorem transition_val (x : d.Equator) :
    (d.transition x).val = (d.south (d.equator x))⁻¹ * d.north (d.equator x) := rfl

variable [ContinuousSMul G (S E)]

/-- A local section identifies the inverse image of its domain with a product
of that domain and the stabilizer. -/
def triv (W : Set (S E)) (s : S E → G) (hc : ContinuousOn s W)
    (hs : ∀ x ∈ W, s x • d.pole = x) : (d.proj ⁻¹' W) ≃ₜ W × d.H where
  toFun g := (⟨d.proj g.val, g.property⟩, ⟨(s (d.proj g.val))⁻¹ * g.val, by
    rw [MulAction.mem_stabilizer_iff, mul_smul, inv_smul_eq_iff, hs _ g.property]
    rfl⟩)
  invFun p := ⟨s p.1.val * p.2.val, by
    rw [mem_preimage, d.proj_mul, proj, hs _ p.1.property]
    exact p.1.property⟩
  left_inv g := Subtype.ext (mul_inv_cancel_left _ _)
  right_inv p := by
    apply Prod.ext
    · exact Subtype.ext ((d.proj_mul _ p.2).trans (hs _ p.1.property))
    · apply Subtype.ext
      change (s (d.proj (s p.1.val * p.2.val)))⁻¹ * (s p.1.val * p.2.val) = p.2.val
      rw [d.proj_mul, proj, hs _ p.1.property, inv_mul_cancel_left]
  continuous_toFun := by
    have hp := d.continuous_proj.comp
      (continuous_subtypeVal (p := fun g ↦ g ∈ d.proj ⁻¹' W))
    have ha := hc.comp_continuous hp (fun g ↦ g.property)
    exact (hp.subtype_mk _).prodMk ((ha.inv.mul continuous_subtypeVal).subtype_mk _)
  continuous_invFun := by
    have ha := continuousOn_iff_continuous_domRestrict.mp hc
    exact ((ha.comp continuous_fst).mul (continuous_subtypeVal.comp continuous_snd)).subtype_mk _

end Data

end TopologyByExample.CWGBundle
