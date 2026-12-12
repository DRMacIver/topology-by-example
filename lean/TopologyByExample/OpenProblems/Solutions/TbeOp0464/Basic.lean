/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import Mathlib.Topology.ContinuousMap.Algebra
public import Mathlib.Analysis.Normed.Module.Normalize

/-!
# The discrete group of null-homotopic maps of the quaternionic sphere

We use this group to study the compact-open topology in Poguntke's density question
(*Open Problems in Topology II*, Chapter 42, Question 3). The domain of every representation
has the discrete topology, while the sphere itself retains its ordinary metric topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0464

open Opit2Ch38To55
open scoped unitInterval

/-- Pointwise multiplication and inversion preserve homotopies to the unit map. -/
def nullGroup : Subgroup C(ThreeSphere, ThreeSphere) where
  carrier := {f | f.Homotopic 1}
  one_mem' := ContinuousMap.Homotopic.refl _
  mul_mem' := by
    rintro f g ⟨H⟩ ⟨K⟩
    exact ⟨{
      toFun := fun z ↦ H z * K z
      continuous_toFun := H.continuous.mul K.continuous
      map_zero_left := by simp
      map_one_left := by simp
    }⟩
  inv_mem' := by
    rintro f ⟨H⟩
    exact ⟨{
      toFun := fun z ↦ (H z)⁻¹
      continuous_toFun := H.continuous.inv
      map_zero_left := by simp
      map_one_left := by simp
    }⟩

/-- The null-homotopic maps, with a separate type to install the discrete topology. -/
def G : Type := ↥nullGroup

instance : Group G := inferInstanceAs (Group ↥nullGroup)

instance : TopologicalSpace G := ⊥

instance : DiscreteTopology G := ⟨rfl⟩

/-- The underlying continuous map. -/
def G.toMap (g : G) : C(ThreeSphere, ThreeSphere) := (show ↥nullGroup from g).val

/-- Regard a null-homotopic map as an element of the discrete group. -/
def G.mk (f : C(ThreeSphere, ThreeSphere)) (h : f.Homotopic 1) : G :=
  (⟨f, h⟩ : ↥nullGroup)

/-- The defining homotopy condition on group elements. -/
theorem G.null (g : G) : g.toMap.Homotopic 1 := (show ↥nullGroup from g).property

/-- Extensionality for the discrete mapping group. -/
theorem G.ext (g h : G) (he : ∀ x, g.toMap x = h.toMap x) : g = h :=
  Subtype.ext (ContinuousMap.ext he : g.toMap = h.toMap)

@[simp] theorem G.toMap_mk (f : C(ThreeSphere, ThreeSphere)) (h : f.Homotopic 1) :
    (G.mk f h).toMap = f := rfl

@[simp] theorem G.toMap_mul (g h : G) : (g * h).toMap = g.toMap * h.toMap := rfl

@[simp] theorem G.toMap_one : (1 : G).toMap = 1 := rfl

@[simp] theorem G.toMap_inv (g : G) : (g⁻¹).toMap = g.toMap⁻¹ := rfl

/-- A map is supported in a set when it is trivial outside that set. -/
def Supported (g : G) (U : Set ThreeSphere) : Prop := ∀ x ∉ U, g.toMap x = 1

/-- A set is good for a representation when supported elements have commuting images. -/
def Good {n : ℕ} (π : FinUnitaryRep G n) (U : Set ThreeSphere) : Prop :=
  ∀ a b : G, Supported a U → Supported b U → π.val (a * b) = π.val (b * a)

private theorem interpolate_ne_zero (a b : ThreeSphere) (hab : a ≠ -b) (t : I) :
    (1 - (t : ℝ)) • a.val + (t : ℝ) • b.val ≠ 0 := by
  intro h
  have he := eq_neg_of_add_eq_zero_left h
  have ht := congrArg norm he
  rw [norm_neg, norm_smul, norm_smul, norm_eq_of_mem_sphere, norm_eq_of_mem_sphere,
    Real.norm_of_nonneg (sub_nonneg.mpr t.property.2), Real.norm_of_nonneg t.property.1,
    mul_one, mul_one] at ht
  rw [ht, ← smul_neg] at he
  exact hab (Subtype.ext (smul_right_injective _ (by linarith : (t : ℝ) ≠ 0) he))

/-- Straight-line interpolation, followed by normalization, gives a homotopy whenever
corresponding points on the unit sphere are never antipodal. -/
theorem homotopic_of_ne_neg (f g : C(ThreeSphere, ThreeSphere)) (hne : ∀ x, f x ≠ -(g x)) :
    f.Homotopic g := by
  let v : I × ThreeSphere → Quaternion ℝ :=
    fun z ↦ (1 - (z.1 : ℝ)) • (f z.2).val + (z.1 : ℝ) • (g z.2).val
  have hv : Continuous v := by unfold v; fun_prop
  have hv₀ : ∀ z, v z ≠ 0 := fun z ↦ interpolate_ne_zero _ _ (hne z.2) _
  refine ⟨{
    toFun := fun z ↦ ⟨NormedSpace.normalize (v z),
      mem_sphere_zero_iff_norm.mpr (NormedSpace.norm_normalize (hv₀ z))⟩
    continuous_toFun := ((hv.norm.inv₀ fun z ↦ norm_ne_zero_iff.mpr (hv₀ z)).smul hv).subtype_mk _
    map_zero_left := ?_
    map_one_left := ?_
  }⟩
  · intro x
    apply Subtype.ext
    simpa [v] using NormedSpace.normalize_eq_self_of_norm_eq_one (norm_eq_of_mem_sphere (f x))
  · intro x
    apply Subtype.ext
    simpa [v] using NormedSpace.normalize_eq_self_of_norm_eq_one (norm_eq_of_mem_sphere (g x))

end TopologyByExample.OpenProblems.Solutions.TbeOp0464
