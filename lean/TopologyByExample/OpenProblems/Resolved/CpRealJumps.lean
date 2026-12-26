/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Theorems.CpOmegaOnePlusOne.SigmaMetacompact
import TopologyByExample.Theorems.DeLaVega.Traces
import Mathlib.Tactic.Linarith

/-!
# Coding real functions on initial segments of the closed ordinal c⁺

Only countably many jumps of a continuous function are nonzero, since
only finitely many can exceed any given positive size. The initial value
and the signed jumps determine the function, even at limit points.
Consequently its restriction up to any ordinal below the top, together
with its value at the top, can be encoded in continuum many ways.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.CpReal

open ClosedOrdinalCPlus

private noncomputable def jump (f : CpSpace Space) (x : CPlus) :=
  f.val (Order.succ (x : Space)) - f.val x

private theorem countable_jumps (f : CpSpace Space) : {x | jump f x ≠ 0}.Countable := by
  let J (n : ℕ) := {i : Space | 1 / (n + 1 : ℝ) < |f.val (Order.succ i) - f.val i|}
  have hJ (n : ℕ) : (J n).Countable :=
    (CpOrdinal.finite_jumps f.val f.property _ (Nat.one_div_pos_of_nat)).countable
  refine ((countable_iUnion hJ).preimage (f := WithTop.some) WithTop.coe_injective).mono ?_
  intro x hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.mpr (show jump f x ≠ 0 from hx))
  exact mem_iUnion.mpr ⟨n, hn⟩

private theorem between (f : CpSpace Space) {s t : CPlus} (hst : s < t)
    (hne : f.val s ≠ f.val t) : ∃ j, s ≤ j ∧ j < t ∧ jump f j ≠ 0 := by
  obtain ⟨i, hs, ht, hj⟩ := CpOrdinal.exists_jump_between f.val f.property
    (WithTop.coe_lt_coe.mpr hst) hne
  obtain ⟨j, rfl⟩ := WithTop.ne_top_iff_exists.mp (ht.trans (WithTop.coe_lt_top _)).ne
  exact ⟨j, WithTop.coe_le_coe.mp hs, WithTop.coe_lt_coe.mp ht, sub_ne_zero.mpr hj⟩

/-- At a cut of uncountable cofinality, a function is constant on a final
interval ending at the cut. -/
public theorem constant_interval (a : CPlus)
    (ha : ∀ S : Set CPlus, S.Countable → S ⊆ Iio a → ∃ b < a, ∀ x ∈ S, x < b)
    (f : CpSpace Space) : ∃ b < a, ∀ x : CPlus, b ≤ x → x ≤ a → f.val x = f.val a := by
  obtain ⟨b, hb, h⟩ := ha _ ((countable_jumps f).mono (inter_subset_left (t := Iio a)))
    inter_subset_right
  refine ⟨b, hb, fun x hx hy ↦ ?_⟩
  by_contra hn
  obtain ⟨j, hj, hj', hjf⟩ := between f (hy.lt_of_ne (fun he ↦ hn (by rw [he]))) hn
  exact (h j ⟨hjf, hj'⟩).not_ge (hx.trans hj)

/-- The function on an initial interval, together with the terminal value,
has at most continuum many possible codes. -/
public theorem prefixes (b : CPlus) : ∃ I : Type, #I ≤ 𝔠 ∧
    ∃ c : CpSpace Space → I, ∀ f g, c f = c g →
      f.val ⊤ = g.val ⊤ ∧ ∀ x : CPlus, x ≤ b → f.val x = g.val x := by
  let R := Iic b × ℝ
  let P := {s : Set R // s ⊆ univ ∧ s.Countable}
  let G (f : CpSpace Space) : Set R := {p | jump f p.1.val ≠ 0 ∧ p.2 = jump f p.1.val}
  have hG (f : CpSpace Space) : (G f).Countable := by
    have h := (countable_jumps f).preimage (f := (Subtype.val : Iic b → CPlus))
      Subtype.val_injective
    refine (h.image fun x ↦ (x, jump f x.val)).mono ?_
    exact fun p hp ↦ ⟨p.1, hp.1, Prod.ext rfl hp.2.symm⟩
  let c (f : CpSpace Space) : ℝ × ℝ × P :=
    (f.val ⊤, f.val ((⊥ : CPlus) : Space), ⟨G f, subset_univ _, hG f⟩)
  have hR : #R ≤ 𝔠 := by
    simp only [R, mk_prod, lift_id, mk_real]
    exact (mul_le_mul' (CPlus.card_Iic_le_continuum b) le_rfl).trans_eq continuum_mul_self
  have hP : #P ≤ 𝔠 :=
    Solutions.TbeOp0080.mk_countable_subsets_le (by rwa [mk_univ])
  refine ⟨ℝ × ℝ × P, ?_, c, fun f g hfg ↦ ⟨congrArg Prod.fst hfg, fun x hx ↦ ?_⟩⟩
  · simp only [mk_prod, lift_id, mk_real]
    exact (mul_le_mul' le_rfl ((mul_le_mul' le_rfl hP).trans_eq continuum_mul_self)).trans_eq
      continuum_mul_self
  have hb : f.val ((⊥ : CPlus) : Space) = g.val ((⊥ : CPlus) : Space) :=
    congrArg (fun p ↦ p.2.1) hfg
  have he : G f = G g := congrArg (fun p ↦ p.2.2.val) hfg
  by_cases hbot : x = ⊥
  · rw [hbot]; exact hb
  by_contra hn
  let d : CpSpace Space := ⟨_, f.property.sub g.property⟩
  have hd : d.val ((⊥ : CPlus) : Space) ≠ d.val x := by
    change f.val _ - g.val _ ≠ f.val x - g.val x
    rw [hb, sub_self]
    exact (sub_ne_zero.mpr hn).symm
  obtain ⟨j, _, hj, hj'⟩ := between d (bot_lt_iff_ne_bot.mpr hbot) hd
  let i : Iic b := ⟨j, hj.le.trans hx⟩
  have hsame : jump f j = jump g j := by
    by_cases h : jump f j = 0
    · by_cases h' : jump g j = 0
      · exact h.trans h'.symm
      have hm : (i, jump g j) ∈ G f := he.symm ▸ (show (i, jump g j) ∈ G g from ⟨h', rfl⟩)
      exact hm.2.symm
    have hm : (i, jump f j) ∈ G g := he ▸ (show (i, jump f j) ∈ G f from ⟨h, rfl⟩)
    exact hm.2
  apply hj'
  change (f.val (Order.succ (j : Space)) - g.val (Order.succ (j : Space))) -
    (f.val j - g.val j) = 0
  unfold jump at hsame
  linarith

end TopologyByExample.OpenProblems.Resolved.CpReal
