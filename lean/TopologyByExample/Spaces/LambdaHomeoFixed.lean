/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Circle
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.StoneCechUniversal

/-!
# A fixed-point-free homeomorphism of Gillman–Jerison Λ

Translation by one extends to the Stone–Čech compactification of the line. It preserves
the natural-number remainder and acts by a half-turn on a circle factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.GillmanJerisonLambda

private theorem exists_shift : ∃ e : StoneCech ℝ ≃ₜ StoneCech ℝ,
    ∀ x : ℝ, e (stoneCechUnit x) = stoneCechUnit (x + 1) := by
  have h : Continuous (fun x : ℝ ↦ stoneCechUnit (x + 1)) :=
    continuous_stoneCechUnit.comp (continuous_id.add continuous_const)
  have hd : DenseRange (fun x : ℝ ↦ stoneCechUnit (x + 1)) :=
    denseRange_stoneCechUnit.comp
      (show Function.Surjective (fun x : ℝ ↦ x + 1) from
        fun y ↦ ⟨y - 1, sub_add_cancel _ _⟩).denseRange continuous_stoneCechUnit
  have k : Continuous (fun x : ℝ ↦ stoneCechUnit (x - 1)) :=
    continuous_stoneCechUnit.comp (continuous_id.sub continuous_const)
  have hi : stoneCechExtend k ∘ (fun x : ℝ ↦ stoneCechUnit (x + 1)) = stoneCechUnit := by
    funext x
    simp
  exact ⟨StoneCechConstruction.homeomorphOfExtension h hd (continuous_stoneCechExtend k) hi,
    stoneCechExtend_stoneCechUnit h⟩

private theorem shift_preserves_deletion (e : StoneCech ℝ ≃ₜ StoneCech ℝ)
    (he : ∀ x : ℝ, e (stoneCechUnit x) = stoneCechUnit (x + 1)) :
    e '' (closure (range lambdaNat) \ range lambdaNat) =
      closure (range lambdaNat) \ range lambdaNat := by
  let R := range (stoneCechUnit : ℝ → StoneCech ℝ)
  have hR : e '' R = R := by
    ext p
    constructor
    · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
      exact ⟨x + 1, (he x).symm⟩
    · rintro ⟨x, rfl⟩
      exact ⟨_, ⟨x - 1, rfl⟩, by rw [he, sub_add_cancel]⟩
  have hdel : closure (range lambdaNat) \ range lambdaNat = closure (range lambdaNat) \ R := by
    ext p
    constructor
    · rintro ⟨hc, hn⟩
      refine ⟨hc, ?_⟩
      rintro ⟨x, rfl⟩
      exact real_mem x ⟨hc, hn⟩
    · rintro ⟨hc, hr⟩
      exact ⟨hc, by rintro ⟨n, rfl⟩; exact hr ⟨n, rfl⟩⟩
  have hs (n : ℕ) : e (lambdaNat n) = lambdaNat (n + 1) := by
    simp [lambdaNat, he]
  have hA : range lambdaNat = insert (lambdaNat 0) (e '' range lambdaNat) := by
    ext p
    constructor
    · rintro ⟨_ | n, rfl⟩
      · exact Or.inl rfl
      · exact Or.inr ⟨_, ⟨n, rfl⟩, hs n⟩
    · rintro (rfl | ⟨_, ⟨n, rfl⟩, rfl⟩)
      · exact ⟨0, rfl⟩
      · exact ⟨n + 1, (hs n).symm⟩
  have hc := congrArg closure hA
  rw [insert_eq, closure_union, isClosed_singleton.closure_eq, ← insert_eq] at hc
  rw [hdel, image_sdiff e.injective, e.image_closure, hR]
  have hzero : lambdaNat 0 ∈ R := ⟨(↑(0 : ℕ) : ℝ), rfl⟩
  exact ((congrArg (· \ R) hc).trans (insert_sdiff_of_mem _ hzero)).symm

private theorem shift_ne (e : StoneCech ℝ ≃ₜ StoneCech ℝ)
    (he : ∀ x : ℝ, e (stoneCechUnit x) = stoneCechUnit (x + 1)) (p : StoneCech ℝ) : e p ≠ p := by
  have hc : Continuous (fun x : ℝ ↦ Circle.exp (x * Real.pi)) :=
    Circle.exp.continuous.comp (continuous_id.mul continuous_const)
  let F := stoneCechExtend hc
  have hF : Continuous F := continuous_stoneCechExtend hc
  have h : F ∘ e = fun z ↦ F z * Circle.exp Real.pi := by
    apply stoneCech_hom_ext (hF.comp e.continuous) (hF.mul continuous_const)
    funext x
    simp [F, he, add_mul]
  intro hp
  have h' : F p = F p * Circle.exp Real.pi := by
    simpa only [Function.comp_apply, hp] using congrFun h p
  exact Circle.exp_pi_ne_one (mul_left_cancel (h'.symm.trans (mul_one _).symm))

/-- Translation by one restricts to a fixed-point-free homeomorphism of Λ. -/
theorem not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty GillmanJerisonLambda := by
  obtain ⟨e, he⟩ := exists_shift
  let A := closure (range lambdaNat) \ range lambdaNat
  have hm (p : StoneCech ℝ) : p ∉ A ↔ e p ∉ A := by
    apply not_congr
    exact (e.injective.mem_set_image (s := A)).symm.trans
      (by rw [show e '' A = A from shift_preserves_deletion e he])
  intro h
  let f : GillmanJerisonLambda ≃ₜ GillmanJerisonLambda := e.subtype hm
  obtain ⟨p, hp⟩ := h.out f
  exact shift_ne e he p.val (congrArg Subtype.val hp)

end TopologyByExample.GillmanJerisonLambda
