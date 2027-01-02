/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlmostDisjointMotion.CommutingShifts
public import TopologyByExample.Spaces.AlmostDisjointMotion.Topology
import Mathlib.Tactic

/-!
# Infinite products of commuting involutions

Every set of stages gives an infinite product of the commuting involutions of these stages. The
products are homeomorphisms, and different sets give different products.

The construction of transpositions adapts the corresponding argument in `MotionFrame`,
written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver. Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.AlmostDisjointMotion

noncomputable section

namespace Many

open Schedules Reserve

variable {G X : Type} [Group G] [MulAction G X] {Φ : Relative G X}
  {P : Plan Φ} {s : ℕ → G} (hs : Shifts P s)
include hs

open Classical in
/-- The product of the involutions with indices in `B` below a bound. -/
def prod (s : ℕ → G) (B : Set ℕ) : ℕ → G
  | 0 => 1
  | j + 1 => if j ∈ B then prod s B j * s j else prod s B j

theorem prod_lev (B : Set ℕ) (n : ℕ) : prod s B n ∈ Φ.lev (P.L n) := by
  induction n with
  | zero => exact one_mem _
  | succ n ih =>
    have h := Φ.mono (P.strict (Nat.lt_succ_self n)).le ih
    rw [prod]
    split
    · exact mul_mem h (hs.lev _)
    · exact h

theorem prod_involution (B : Set ℕ) (n : ℕ) : prod s B n * prod s B n = 1 := by
  induction n with
  | zero => simp [prod]
  | succ n ih =>
    rw [prod]
    split
    · rw [← mul_assoc, mul_assoc _ (s n), (hs.comm n _ (prod_lev hs B n)).eq,
        ← mul_assoc, ih, one_mul, hs.sq]
    · exact ih

omit hs in
theorem prod_act (s : ℕ → G) (B : Set ℕ) {x : X} {N : ℕ} (hx : ∀ j ≥ N, s j • x = x) :
    ∀ᶠ m in atTop, prod s B m • x = prod s B N • x := by
  filter_upwards [eventually_ge_atTop N] with m hm
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    rw [prod]
    split
    · rwa [mul_smul, hx m hm]
    · exact ih

theorem quiet_small {𝒟 : Set (Set X)} {C : Set X} (hd : ∀ D ∈ 𝒟, Quiet s D)
    (hc : Small 𝒟 C) : Quiet s C := by
  obtain ⟨F, W, hF, hW, h1, rfl⟩ := hc
  filter_upwards [hF.eventually_all.2 fun x _ ↦ hs.points x,
    hW.eventually_all.2 fun D hD ↦ hd D (h1 hD)] with j hj hj'
  rintro x (hx | ⟨D, hD, hx⟩)
  · exact hj _ hx
  · exact hj' _ hD _ hx

theorem uncountable [t : TopologicalSpace X] {𝒟 : Set (Set X)} {E : Set X}
    (hn : ∀ n, s n ≠ 1) (H : Protected Φ 𝒟 E) (he : Reserved P E)
    (hd : ∀ D ∈ 𝒟, Quiet s D) {F : Filter X} (ht : t = motionTopology 𝒟 E F)
    (hi : Invariant Φ F) :
    ¬CountableHomeomorphismGroup X := by
  classical
  have point (B : Set ℕ) (x : X) : ∃ y, ∀ᶠ m in atTop, prod s B m • x = y := by
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hs.points x)
    exact ⟨_, prod_act s B hN⟩
  choose f hf using point
  have value (B : Set ℕ) {x : X} {N : ℕ} (hx : ∀ j ≥ N, s j • x = x) :
      f B x = prod s B N • x := by
    obtain ⟨m, hm, hm'⟩ := ((hf B x).and (prod_act s B hx)).exists
    exact hm.symm.trans hm'
  have hinv (B : Set ℕ) : Involutive (f B) := by
    intro x
    obtain ⟨m, hm, hm'⟩ := ((hf B x).and (hf B (f B x))).exists
    rw [← hm', ← hm, ← mul_smul, prod_involution hs, one_smul]
  have hcont (B : Set ℕ) : Continuous (f B) := by
    refine continuous_def.2 fun U hU ↦ isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
    obtain ⟨C, A, hC, hA, hnot, hsub⟩ :=
      cover ht hU.isClosed_compl (x := f B x) (notMem_compl_iff.2 hx)
    obtain ⟨N, hN⟩ := eventually_atTop.1 (quiet_small hs hd hC)
    have agree (y : X) (hy : y ∈ C ∪ A) : f B y = prod s B N • y := by
      refine value B fun j hj ↦ ?_
      rcases hy with hy | hy
      · exact hN j hj _ hy
      · exact quiet_reserve hs he y (hA.1 hy) j
    have hclosed : IsClosed (f B '' (C ∪ A)) := by
      rw [image_congr agree]
      exact closed_moved H ht hi _ hC hA
    refine ⟨_, ?_, hclosed.isOpen_compl, ?_⟩
    · exact fun y hy ↦ notMem_compl_iff.1 fun h ↦ hy ⟨f B y, hsub h, hinv B y⟩
    · rintro ⟨y, hy, rfl⟩
      exact hnot (by rwa [hinv B y])
  let w (B : Set ℕ) : X ≃ₜ X :=
    ⟨⟨f B, f B, hinv B, hinv B⟩, hcont B, hcont B⟩
  have inj : Injective w := by
    intro B C heq
    have eq (n : ℕ) : prod s B n = prod s C n := by
      obtain ⟨x, hx, hfree⟩ := P.rich n ⊥ bot_le bot_le
      have h1 : f B x = f C x := congrArg (fun a : X ≃ₜ X ↦ a x) heq
      rw [value B (marker hs n hx), value C (marker hs n hx)] at h1
      have h2 := (hfree _ (mul_mem (inv_mem (prod_lev hs B n)) (prod_lev hs C n))).1
      exact (inv_mul_eq_one.mp (Subgroup.mem_bot.1
        (h2 (by rw [mul_smul, ← h1, inv_smul_smul]))))
    ext n
    have he := eq (n + 1)
    by_cases hb : n ∈ B <;> by_cases hc : n ∈ C
    · exact iff_of_true hb hc
    · simp only [prod, ite_eq_left hb, ite_eq_right hc, eq n, mul_eq_left] at he
      exact absurd he (hn n)
    · simp only [prod, ite_eq_right hb, ite_eq_left hc, eq n, eq_comm (a := prod s C n),
        mul_eq_left] at he
      exact absurd he (hn n)
    · exact iff_of_false hb hc
  intro h
  have := h.out
  have hle : Cardinal.mk (Set ℕ) ≤ Cardinal.aleph0 := by
    have := inj.countable
    exact Cardinal.mk_le_aleph0
  rw [Cardinal.mk_set_nat] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

end Many

end

end TopologyByExample.AlmostDisjointMotion
