/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Motions of the Klein bottle

A vertical shift combined with a horizontal shear whose displacement changes
sign after one period commutes with every deck transformation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Real

namespace TopologyByExample.CWKleinBottle

private def motion (t a b : ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  (p.1 + a * cos ((p.2 - t) * π / 2), p.2 + b)

private lemma equivariant (t a b : ℝ) (g : Deck) (p : ℝ × ℝ) :
    motion t a b (g • p) = g • motion t a b p := by
  have h : (-1 : ℝ) ^ g.y = (σ g.y : ℝ) := by
    simp [σ, neg_one_zpow_eq_ite, Int.even_iff, apply_ite Int.cast]
  simp only [motion, action]
  rw [show (2 * (g.y : ℝ) + p.2 - t) * π / 2 =
    (p.2 - t) * π / 2 + g.y * π by ring, cos_add_int_mul_pi, h]
  ext <;> ring

private def descend (t a b : ℝ) : CWKleinBottle → CWKleinBottle :=
  Quotient.lift (q ∘ motion t a b) (by
    intro x y h
    obtain ⟨g,hg⟩ := cover.apply_eq_iff_mem_orbit.mp (show q x = q y from Quotient.sound h)
    change g • y = x at hg
    rw [← hg, Function.comp_apply, equivariant]
    exact cover.map_smul _)

private lemma descend_q (t a b : ℝ) (p : ℝ × ℝ) :
    descend t a b (q p) = q (motion t a b p) := rfl

private lemma continuous_descend (t a b : ℝ) : Continuous (descend t a b) := by
  apply cover.toIsQuotientMap.continuous_iff.mpr
  change Continuous (q ∘ motion t a b)
  exact q_cont.comp (by unfold motion; fun_prop)

private def move (t a b : ℝ) : CWKleinBottle ≃ₜ CWKleinBottle where
  toFun := descend t a b
  invFun := descend (t + b) (-a) (-b)
  continuous_toFun := continuous_descend _ _ _
  continuous_invFun := continuous_descend _ _ _
  left_inv z := by
    obtain ⟨p,rfl⟩ := cover.surjective z
    rw [descend_q, descend_q]
    apply congrArg q
    ext <;> simp [motion]
  right_inv z := by
    obtain ⟨p,rfl⟩ := cover.surjective z
    rw [descend_q, descend_q]
    apply congrArg q
    ext <;> simp [motion]
    ring_nf

theorem homogeneous : HomogeneousSpace CWKleinBottle := by
  constructor
  intro x y
  obtain ⟨p,rfl⟩ := cover.surjective x
  obtain ⟨r,rfl⟩ := cover.surjective y
  refine ⟨move p.2 (r.1 - p.1) (r.2 - p.2), ?_⟩
  change q (motion p.2 (r.1 - p.1) (r.2 - p.2) p) = q r
  simp [motion]

private theorem move_one (z : CWKleinBottle) : move 0 0 1 z ≠ z := by
  intro hz
  obtain ⟨p,rfl⟩ := cover.surjective z
  change q (motion 0 0 1 p) = q p at hz
  obtain ⟨g,hg⟩ := cover.apply_eq_iff_mem_orbit.mp hz
  have hy : 2 * (g.y : ℝ) = 1 := by
    have hh := congrArg Prod.snd hg
    simp only [action, motion] at hh
    linarith
  norm_cast at hy
  omega

theorem not_hfpp : ¬HomeomorphismFixedPointProperty CWKleinBottle := by
  intro h
  obtain ⟨z,hz⟩ := h.out (move 0 0 1)
  exact move_one z hz

open Topology
open scoped unitInterval

/-- Vertical translation deforms the identity to a fixed-point-free homeomorphism. -/
theorem vertical_motion :
    ∃ g : I → CWKleinBottle ≃ₜ CWKleinBottle, Continuous (fun z : I × CWKleinBottle ↦ g z.1 z.2) ∧
      Continuous (fun z : I × CWKleinBottle ↦ (g z.1).symm z.2) ∧
      (∀ p, g 0 p = p) ∧ ∀ p, g 1 p ≠ p := by
  have hq : IsQuotientMap (Prod.map (id : I → I) q) :=
    (IsOpenQuotientMap.id.prodMap cover.isOpenQuotientMap).isQuotientMap
  refine ⟨fun t ↦ move 0 0 t, hq.continuous_iff.mpr ?_, hq.continuous_iff.mpr ?_, ?_, move_one⟩
  · change Continuous (q ∘ fun z : I × ℝ × ℝ ↦ motion 0 0 z.1 z.2)
    exact q_cont.comp (by unfold motion; fun_prop)
  · change Continuous (q ∘ fun z : I × ℝ × ℝ ↦ motion (0 + z.1) (-0) (-z.1.val) z.2)
    exact q_cont.comp (by unfold motion; fun_prop)
  · intro z
    obtain ⟨p, rfl⟩ := cover.surjective z
    change q (motion 0 0 0 p) = q p
    simp [motion]

end TopologyByExample.CWKleinBottle
