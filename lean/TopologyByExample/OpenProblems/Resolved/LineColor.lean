/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.LineProbe
public import TopologyByExample.OpenProblems.Resolved.MotionColor
import Mathlib.Order.Filter.Finite

/-!
# Colouring projective space

Each sufficiently late shift of a vector has last coefficient one. On such
vectors projectivization is injective. The affine pattern lemma therefore
gives simultaneous patterns on all finite sets of projective motions.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter
open TopologyByExample.OpenProblems.Resolved.ContactRigid

namespace TopologyByExample.OpenProblems.Resolved.Motion.Line

variable {K : Type} [Field K]

/-- Every finite colouring appears repeatedly on even shifts after projection. -/
@[expose] public def Patterns (c : P K → Color) : Prop :=
  ∀ (t : Finset (X K)) (f : X K → Color), ∃ᶠ n in atTop,
    ∀ x ∈ t, c (proj (x + basis K (2 * n))) = f x

private theorem shift_top {x : X K} {n : ℕ} (hn : rank x ≤ n) :
    (x + basis K n) n = 1 := by
  rw [Finsupp.add_apply, vanish hn]
  simp [basis]

public theorem patterns_exists (K : Type) [Field K] [Countable K] :
    ∃ c : P K → Color, Patterns c ∧ c (pt K) = (0, 0) := by
  classical
  obtain ⟨b, hb, -⟩ := Motion.patterns_exists K
  let D := {x : X K // ∃ n, rankP (proj x) = n + 1 ∧ x n = 1}
  let u (x : D) := proj x.val
  have hu : Function.Injective u := by
    intro x y he
    obtain ⟨n, hn, hx⟩ := x.property
    obtain ⟨m, hm, hy⟩ := y.property
    have e := hn.symm.trans ((congrArg rankP he).trans hm)
    have em := Nat.succ.inj e
    subst m
    exact Subtype.ext (same_top (hx.trans_ne one_ne_zero) (hx.trans hy.symm) he)
  let d := Function.extend u (fun x ↦ b x.val) (fun _ ↦ (0, 0))
  let c (p : P K) := if p = pt K then (0, 0) else d p
  have holds (x : X K) : ∀ᶠ n in atTop, c (proj (x + basis K (2 * n))) =
      b (x + basis K (2 * n)) := by
    filter_upwards [eventually_ge_atTop (rank x), eventually_ge_atTop (rankP (pt K))]
      with n hn hm
    have h : rank x ≤ 2 * n := by omega
    have hr := shift_rank x _ h
    have hp : proj (x + basis K (2 * n)) ≠ pt K := by
      intro he
      rw [he] at hr
      omega
    unfold c
    rw [ite_eq_right hp]
    exact hu.extend_apply (fun a ↦ b a.val) (fun _ ↦ (0, 0)) ⟨_, _, hr, shift_top h⟩
  refine ⟨c, fun t f ↦ ?_, by simp [c]⟩
  have st := (eventually_all_finset t).mpr fun x _ ↦ holds x
  exact ((hb t f).and_eventually st).mono fun n hn x hx ↦ (hn.2 x hx).trans (hn.1 x hx)

public theorem rich [Infinite K] {c : P K → Color} (hc : Patterns c) :
    Rich (group K) c univ := by
  classical
  intro t f s hs
  let T := t.image (fun g ↦ g.val)
  obtain ⟨x, hx⟩ := Motion.avoid (T ×ˢ T)
  let e (g : t) := g.val.val • x
  have he : Function.Injective e := by
    intro a b hab
    by_contra hn
    exact hx (a.val.val, b.val.val) (Finset.mem_product.mpr
      ⟨Finset.mem_image_of_mem _ a.property, Finset.mem_image_of_mem _ b.property⟩)
      (fun h ↦ hn (Subtype.ext (Subtype.ext h))) hab
  have h1 := hc (t.image fun g ↦ g.val • x) (Function.extend e (fun g ↦ f g.val)
    (fun _ ↦ (0, 0)))
  have h2 := (eventually_all_finset t).mpr fun g _ ↦ even g.val
  have h3 : ∀ᶠ n in atTop, ∀ y ∈ s, rankP y ≤ n :=
    (eventually_all_finite hs).mpr fun y _ ↦ eventually_ge_atTop _
  obtain ⟨n, hn, hm, hs', hr⟩ :=
    (h1.and_eventually (h2.and (h3.and (eventually_ge_atTop (rank x))))).exists
  have h : rank x ≤ 2 * n := by omega
  have hz : x + basis K (2 * n) ≠ 0 := by
    intro hz
    have h' := shift_top h
    rw [hz] at h'
    exact zero_ne_one h'
  refine ⟨proj (x + basis K (2 * n)), mem_univ _, ?_, fun g hg ↦ ?_⟩
  · intro hy
    have hle := hs' _ hy
    rw [shift_rank x _ h] at hle
    omega
  rw [smul_proj g hz, hm g hg, hn _ (Finset.mem_image_of_mem _ hg)]
  exact he.extend_apply _ _ ⟨g, hg⟩

public theorem faithful {c : P K → Color} (r : Rich (group K) c univ)
    (g h : group K) (eq : ∀ x : P K, g • x = h • x) : g = h := by
  classical
  by_contra ne
  obtain ⟨x, _, _, hx⟩ :=
    r {g, h} (fun a ↦ if a = h then (0, 0) else (1, 0)) ∅ finite_empty
  have e := (hx g (by simp)).symm.trans ((congrArg c (eq x)).trans (hx h (by simp)))
  simp [ne] at e

end TopologyByExample.OpenProblems.Resolved.Motion.Line
