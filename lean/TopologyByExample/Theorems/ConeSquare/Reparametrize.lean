/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.ConeMap
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
import all TopologyByExample.Theorems.HomeomorphismGroupExamples
import Mathlib.Tactic.TypeStar

/-!
# Homeomorphisms acting along the rays of a cone

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare.ConeMap

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X]
  [CompactSpace K] [T2Space X] {v : X} (c : ConeMap K v)

include c in
/-- A reparametrisation of all rays by the same pointed homeomorphism. -/
theorem reparametrize (a : I ≃ₜ I) (h : a 0 = 0) :
    ∃ e : X ≃ₜ X, ∀ t k, e (c.point (t, k)) = c.point (a t, k) := by
  have make (b : I ≃ₜ I) (hb : b 0 = 0) : ∃ f : X → X, Continuous f ∧
      ∀ z, f (c.point z) = c.point (b z.1, z.2) := by
    refine descend c.continuous c.onto
      (c.continuous.comp ((b.continuous.comp continuous_fst).prodMk continuous_snd)) ?_
    intro z w he
    rcases (c.eq_iff _ _).mp he with rfl | ⟨hz, hw⟩
    · rfl
    exact (c.eq_iff (b z.1, z.2) (b w.1, w.2)).mpr
      (.inr ⟨(congrArg b hz).trans hb, (congrArg b hw).trans hb⟩)
  obtain ⟨f, hf, he⟩ := make a h
  obtain ⟨g, hg, hk⟩ := make a.symm (a.symm_apply_eq.mpr h.symm)
  refine ⟨⟨⟨f, g, ?_, ?_⟩, hf, hg⟩, fun t k => he (t, k)⟩
  · intro x
    obtain ⟨z, rfl⟩ := c.onto x
    simp only [he, hk, Homeomorph.symm_apply_apply]
  · intro x
    obtain ⟨z, rfl⟩ := c.onto x
    simp only [he, hk, Homeomorph.apply_symm_apply]

include c in
/-- One automorphism of infinite order fixes the base and the apex pointwise. -/
theorem radial_motion :
    ∃ e : X ≃ₜ X, e v = v ∧ (∀ k, e (c.point (1, k)) = c.point (1, k)) ∧
      ∀ n : ℕ, 0 < n → (e : X → X)^[n] ≠ id := by
  let a := HomeoGroups.unitIntervalPow 2 (by norm_num)
  have sq (t : I) : (a t).val = t.val ^ 2 := by
    change t.val ^ (2 : ℝ) = _
    norm_cast
  have h0 : a 0 = 0 := Subtype.ext (by norm_num [sq])
  have h1 : a 1 = 1 := Subtype.ext (by norm_num [sq])
  obtain ⟨e, he⟩ := c.reparametrize a h0
  obtain ⟨k⟩ := c.nonempty
  have hv : c.point (0, k) = v := (c.apex _).mpr rfl
  refine ⟨e, ?_, fun b => by rw [he, h1], ?_⟩
  · rw [← hv, he, h0]
  let m : I := ⟨1 / 2, by norm_num, by norm_num⟩
  have small (n : ℕ) : ∃ t : I, t.val ≤ 1 / 4 ∧
      e^[n+1] (c.point (m, k)) = c.point (t, k) := by
    induction n with
    | zero => exact ⟨a m, by norm_num [sq, m], he _ _⟩
    | succ n ih =>
      obtain ⟨t, ht, ht'⟩ := ih
      refine ⟨a t, ?_, ?_⟩
      · rw [sq, pow_two]
        exact (mul_le_of_le_one_right t.property.1 t.property.2).trans ht
      rw [iterate_succ_apply', ht', he]
  intro n hn hit
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  obtain ⟨t, ht, ht'⟩ := small j
  rw [hit] at ht'
  have hm : m = t := congrArg Prod.fst (c.unique (m, k) (t, k) ht' (by
    intro hh
    have := congrArg Subtype.val hh
    norm_num [m] at this))
  rw [← hm] at ht
  norm_num [m] at ht

end TopologyByExample.ConeSquare.ConeMap
