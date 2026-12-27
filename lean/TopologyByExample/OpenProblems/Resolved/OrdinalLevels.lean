/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.OrdinalLadders
public import TopologyByExample.Spaces.OmegaOne

/-!
# Colouring ladder intervals

Each interval between successive ladder entries gets a natural number.
Arbitrarily far along the ladder there are intervals of arbitrarily high
colour. At a point of uncountable cofinality below the top of the ladder,
the interval index is constant on some left neighbourhood. In fact only
countably many ladder entries can lie below this point.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.OrdinalTests

/-- Colour the countable ordinals with every colour occurring cofinally often. -/
public theorem shades : ∃ c : OmegaOne → ℕ, ∀ k : OmegaOne, ∀ n : ℕ,
    ∃ i : OmegaOne, k < i ∧ c (Order.succ i) = n := by
  classical
  have h : #(OmegaOne × ℕ) ≤ #OmegaOne := by
    rw [mk_prod, mk_nat, lift_id, lift_id]
    have hu := (aleph0_lt_mk_iff.mpr (inferInstance : Uncountable OmegaOne)).le
    exact (mul_le_mul_right hu _).trans (mul_eq_self hu).le
  obtain ⟨e⟩ := (le_def _ _).mp h
  have hi : Function.Injective (Order.succ : OmegaOne → OmegaOne) := Order.succ_strictMono.injective
  refine ⟨fun i ↦ (Function.invFun e (Function.invFun Order.succ i)).2, fun k n ↦ ?_⟩
  have h' : ∃ j, k < e (j, n) := by
    by_contra! hn
    have hc : (Set.univ : Set OmegaOne).Countable :=
      ((OmegaOne.countable_Iic k).preimage
        (show Function.Injective (fun j ↦ e (j, n)) from fun _ _ h ↦
          congrArg Prod.fst (e.injective h))).mono fun j _ ↦ hn j
    exact not_countable_univ hc
  obtain ⟨j, hj⟩ := h'
  refine ⟨e (j, n), hj, ?_⟩
  dsimp only
  rw [Function.leftInverse_invFun hi, Function.leftInverse_invFun e.injective]

namespace System

variable {K : Type} [LinearOrder K] (L : System K OmegaOne)

/-- Countable sets below an active point are strictly bounded below it. -/
public theorem bound {d : K} (hd : d ∈ L.active) (C : Set K)
    (hc : C.Countable) (hs : C ⊆ Iio d) : ∃ b < d, ∀ x ∈ C, x < b := by
  have : Countable C := hc.to_subtype
  choose j hj using fun x : C ↦ L.cofinal d hd x.val (hs x.property)
  obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable (countable_range j)
  exact ⟨L.step d i, L.below d hd i, fun x hx ↦
    (hj ⟨x, hx⟩).trans_le ((L.mono d hd).monotone (hi (mem_range_self _)))⟩

/-- Index of the first ladder step at or above x. -/
public noncomputable def index (d x : K) : OmegaOne := sInf {i | x ≤ L.step d i}

theorem index_le {x d : K} {i : OmegaOne} (hi : x ≤ L.step d i) :
    L.index d x ≤ i :=
  csInf_le (OrderBot.bddBelow _) hi

theorem le_step {x d : K} (hd : d ∈ L.active) (hx : x < d) :
    x ≤ L.step d (L.index d x) := by
  obtain ⟨i, hi⟩ := L.cofinal d hd x hx
  exact csInf_mem (s := {i | x ≤ L.step d i}) ⟨i, hi.le⟩

/-- A left interval on which the step index does not change. -/
public theorem constant {d y : K} (hd : d ∈ L.active) (hy : y ∈ L.active)
    (h : y < d) : ∃ a < y, ∀ x ∈ Ioc a y, L.index d x = L.index d y := by
  let C := L.step d '' Iio (L.index d y)
  have hc : C.Countable := (OmegaOne.countable_Iio _).image _
  have hs : C ⊆ Iio y := by
    rintro _ ⟨i, hi, rfl⟩
    exact lt_of_not_ge fun h' ↦ (not_lt_of_ge (L.index_le h')) hi
  obtain ⟨a, ha, hb⟩ := L.bound hy C hc hs
  refine ⟨a, ha, fun x hx ↦ le_antisymm (L.index_le (hx.2.trans (L.le_step hd h))) ?_⟩
  by_contra! h'
  exact ((hb _ ⟨_, h', rfl⟩).trans hx.1).not_ge (L.le_step hd (hx.2.trans_lt h))

/-- A ladder interval of high colour meets the given unbounded set. -/
public theorem locate (c : OmegaOne → ℕ) (hc : ∀ k : OmegaOne, ∀ n : ℕ,
    ∃ i : OmegaOne, k < i ∧ c (Order.succ i) = n) (A : Set K) (ha : ∀ a : K, ∃ b ∈ A, a < b) :
    ∃ d ∈ L.active, ∀ a < d, ∀ n : ℕ,
      ∃ x ∈ A, x ∈ Ioo a d ∧ n ≤ c (L.index d x) := by
  obtain ⟨d, hd, hg⟩ := L.guess A ha
  refine ⟨d, hd, fun a had n ↦ ?_⟩
  obtain ⟨k, hk⟩ := L.cofinal d hd a had
  obtain ⟨i, hi, he⟩ := hc k n
  obtain ⟨x, hx, hl, hu⟩ := hg i _ (Order.lt_succ i)
  have hxd : x < d := hu.trans_lt (L.below d hd _)
  refine ⟨x, hx, ⟨(hk.trans (L.mono d hd hi)).trans hl, hxd⟩, ?_⟩
  have hj : L.index d x = Order.succ i := by
    refine le_antisymm (L.index_le hu) ?_
    exact Order.succ_le_iff.mpr ((L.mono d hd).lt_iff_lt.mp (hl.trans_le (L.le_step hd hxd)))
  rw [hj, he]

end System

end TopologyByExample.OpenProblems.Resolved.OrdinalTests
