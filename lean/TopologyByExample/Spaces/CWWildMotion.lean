/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWildTwins
public import Mathlib.Analysis.InnerProductSpace.Projection.Reflection

/-!
# Moving the sphere between the ends of a prism

Join a reflection fixing the chosen vertex to the antipodal map by composing
two line reflections and a negation. Along the middle slice of the prism
the antipodal map acts without fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Metric
open scoped unitInterval

namespace TopologyByExample.Wild

local notation "S²" => EuclSphere 2
local notation "E" => EuclideanSpace ℝ (Fin 3)

private def reflectFun (v p : S²) : S² :=
  ⟨(Submodule.span ℝ ({v.val} : Set E)).reflection p.val, by
    rw [mem_sphere_zero_iff_norm, LinearIsometryEquiv.norm_map, norm_eq_of_mem_sphere p]⟩

private def reflect (v : S²) : S² ≃ₜ S² :=
  have hf : Continuous (reflectFun v) := by
    exact ((Submodule.span ℝ ({v.val} : Set E)).reflection.continuous.comp
      continuous_subtypeVal).subtype_mk (fun p ↦ (reflectFun v p).property)
  have hi : Function.LeftInverse (reflectFun v) (reflectFun v) := fun p ↦
    Subtype.ext (Submodule.reflection_reflection _ p.val)
  ⟨⟨reflectFun v, reflectFun v, hi, hi⟩, hf, hf⟩

private lemma reflected (v p : S²) :
    (reflect v p).val = (2 : ℕ) • inner ℝ v.val p.val • v.val - p.val := by
  change (Submodule.span ℝ ({v.val} : Set E)).reflection p.val = _
  rw [Submodule.reflection_singleton_apply, norm_eq_of_mem_sphere v,
    RCLike.ofReal_one, one_pow, div_one]

private lemma joint : Continuous (fun q : S² × S² ↦ reflect q.1 q.2) := by
  apply continuous_induced_rng.mpr
  change Continuous (fun q : S² × S² ↦ (reflect q.1 q.2).val)
  simp_rw [reflected]
  fun_prop

private lemma twice (v p : S²) : reflect v (reflect v p) = p :=
  (reflect v).left_inv p

private def anti : S² ≃ₜ S² :=
  let F : S² → S² := fun p ↦ ⟨-p.val, by simp⟩
  have hf : Continuous F := continuous_subtypeVal.neg.subtype_mk
    (fun p ↦ (F p).property)
  have hi : Function.LeftInverse F F := fun p ↦ Subtype.ext (neg_neg _)
  ⟨⟨F, F, hi, hi⟩, hf, hf⟩

private lemma reflect_symm (v : S²) : (reflect v).symm = reflect v := rfl

private lemma anti_symm : anti.symm = anti := rfl

private lemma apply_to (f g : I × S² → S²) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun z ↦ reflect (f z) (g z)) :=
  joint.comp (f := fun z : I × S² ↦ (f z, g z)) (hf.prodMk hg)

/-- The prism over the sphere with oscillating cylinders attached at both ends
has a fixed-point-free homeomorphism. -/
theorem paired_sphere {x : S²} : ¬HomeomorphismFixedPointProperty (Paired x) := by
  have : PathConnectedSpace S² := Sphere.pathConnectedSpace
  let f : S² → ℝ := fun y ↦ inner ℝ y.val x.val
  have cf : Continuous f := continuous_subtypeVal.inner continuous_const
  have hv : inner ℝ x.val x.val = 1 := by
    rw [real_inner_self_eq_norm_sq, norm_eq_of_mem_sphere x, one_pow]
  obtain ⟨v, h⟩ := intermediate_value_univ (anti x) x cf
    (show (0 : ℝ) ∈ Icc (f (anti x)) (f x) from by
      change inner ℝ (-x.val) x.val ≤ 0 ∧ 0 ≤ inner ℝ x.val x.val
      rw [inner_neg_left, hv]; norm_num)
  obtain ⟨p⟩ := PathConnectedSpace.joined v x
  let g : I → S² ≃ₜ S² := fun t ↦ ((reflect (p t)).trans (reflect x)).trans anti
  refine paired_motion g ?_ ?_ ?_ ?_
  · simp only [g, Homeomorph.trans_apply]
    apply Continuous.comp (f := fun z : I × S² ↦ reflect x (reflect (p z.1) z.2))
      anti.continuous
    apply apply_to (fun _ ↦ x) (fun z ↦ reflect (p z.1) z.2) continuous_const
    exact apply_to (fun z ↦ p z.1) (fun z ↦ z.2) (p.continuous.comp continuous_fst) continuous_snd
  · simp only [g, Homeomorph.symm_trans_apply, reflect_symm, anti_symm]
    apply apply_to (fun z ↦ p z.1) (fun z ↦ reflect x (anti z.2))
      (p.continuous.comp continuous_fst)
    exact apply_to (fun _ ↦ x) (fun z ↦ anti z.2) continuous_const
      (anti.continuous.comp continuous_snd)
  · simp only [g, Homeomorph.trans_apply, p.source]
    apply Subtype.ext
    change -(reflect x (reflect v x)).val = x.val
    change inner ℝ v.val x.val = 0 at h
    rw [reflected, reflected, h, zero_smul, smul_zero, zero_sub, inner_neg_right, hv]
    simp
    abel
  · intro z hz
    simp only [g, Homeomorph.trans_apply, p.target, twice] at hz
    have hneg : -z.val = z.val := congrArg Subtype.val hz
    have hz1 : inner ℝ z.val z.val = 1 := by
      rw [real_inner_self_eq_norm_sq, norm_eq_of_mem_sphere z, one_pow]
    have h0 := congrArg (fun u : E ↦ inner ℝ u z.val) hneg
    change inner ℝ (-z.val) z.val = inner ℝ z.val z.val at h0
    rw [inner_neg_left, hz1] at h0
    norm_num at h0

end TopologyByExample.Wild
