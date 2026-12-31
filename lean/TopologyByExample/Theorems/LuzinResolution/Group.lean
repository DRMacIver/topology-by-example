/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Model
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Tactic.Ring

/-!
# The homeomorphism group of a resolved prism

Horizontal slides give an uncountable family of homeomorphisms,
a noncommuting pair and an element of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Model

variable {E : Set ℝ} {Y : Type*} [TopologicalSpace Y] (A : Model E Y)

include A

/-- The orbit of the centre projects onto an interval. -/
theorem uncountable_motion : ¬CountableHomeomorphismGroup Y := by
  intro h
  have := h.out
  obtain ⟨p, hp, hv⟩ := A.top 0 (by simp)
  let F (g : Y ≃ₜ Y) := 2 * t (A.map (g p))
  obtain ⟨r, hr, hr'⟩ := ((countable_range F).dense_compl ℝ).exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show (0 : ℝ) < 1 from zero_lt_one))
  have hr'' : |r| ≤ 1 := by rw [abs_of_pos hr'.1]; exact hr'.2.le
  apply hr
  refine ⟨A.act hr'', ?_⟩
  unfold F
  rw [A.position hr'' p hv, hp]
  simp [shift]
  ring

/-- Opposite choices of the displacement do not commute. -/
theorem not_abelian : ¬AbelianHomeomorphismGroup Y := by
  intro h
  have hp : |(1 : ℝ)| ≤ 1 := by simp
  have hm : |(-1 : ℝ)| ≤ 1 := by simp
  obtain ⟨p, ht, hv⟩ := A.top 0 (by simp)
  have he := congrArg (fun g : Y ≃ₜ Y ↦ t (A.map (g p))) (h.out (A.act hp) (A.act hm))
  change t (A.map (A.act hm (A.act hp p))) = t (A.map (A.act hp (A.act hm p))) at he
  rw [A.position hm _ ((A.height hp p).trans hv), A.position hp p hv,
    A.position hp _ ((A.height hm p).trans hv), A.position hm p hv, ht] at he
  norm_num [shift] at he

/-- A positive slide moves the centre strictly rightwards at every step. -/
theorem not_torsion : ¬TorsionHomeomorphismGroup Y := by
  intro h
  have hr : |(1 : ℝ)| ≤ 1 := by simp
  obtain ⟨q, ht, hv'⟩ := A.top 0 (by simp)
  let f := A.act hr
  let p (n : ℕ) := (f : Y → Y)^[n] q
  have hv (n : ℕ) : v (A.map (p n)) = 1 := by
    induction n with
    | zero => exact hv'
    | succ n ih =>
      rw [show p (n + 1) = f (p n) from iterate_succ_apply' _ _ _]
      exact (A.height hr _).trans ih
  have hs (k) : t (A.map (p (k + 1))) = shift (1 / 2) (t (A.map (p k))) := by
    rw [show p (k + 1) = f (p k) from iterate_succ_apply' _ _ _]
    exact A.position hr _ (hv k)
  have hm : StrictMono (fun n ↦ t (A.map (p n))) := by
    apply strictMono_nat_of_lt_succ
    intro n
    induction n with
    | zero =>
      rw [hs 0, show t (A.map (p 0)) = 0 from ht]
      norm_num [shift]
    | succ n ih =>
      exact (hs n).trans_lt (((strict_shift (b := 1 / 2) (by norm_num)) ih).trans_eq
        (hs (n + 1)).symm)
  obtain ⟨n, hn, he⟩ := h.out f
  exact (hm hn).ne (congrArg (t ∘ A.map) (congrFun he q).symm)

/-- The homeomorphism group is uncountable, nonabelian and has an
element of infinite order. -/
theorem large_group : ¬CountableHomeomorphismGroup Y ∧
    ¬AbelianHomeomorphismGroup Y ∧ ¬TorsionHomeomorphismGroup Y :=
  ⟨A.uncountable_motion, A.not_abelian, A.not_torsion⟩

end Model

end TopologyByExample.LuzinResolution
