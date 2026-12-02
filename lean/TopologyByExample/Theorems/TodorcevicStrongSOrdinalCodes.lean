/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSCoherentRestrictions
public import Mathlib.Data.Nat.Pairing

/-!
# Injective countable-level ordinal codes

Pairing a finite-to-one value with its rank inside that ordered fibre makes
it injective. Below a fixed countable ordinal the new code depends only on
the old restriction, so there are still only countably many restrictions.
This supplies the actual coding used in Todorčević's strong S-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.TodorcevicStrongS

/-- The value of a function paired with the rank in its ordered fibre. -/
def fiberRankCode {α : Type*} [LinearOrder α] (f : α → ℕ) (x : α) : ℕ :=
  Nat.pair (f x) {y | y ≤ x ∧ f y = f x}.ncard

/-- Earlier points of one fibre have smaller finite ranks. -/
theorem fiberRank_lt {α : Type*} [LinearOrder α] {f : α → ℕ} {x y : α}
    (hxy : x < y) (hval : f x = f y) (hfin : {z | z ≤ y ∧ f z = f y}.Finite) :
    {z | z ≤ x ∧ f z = f x}.ncard < {z | z ≤ y ∧ f z = f y}.ncard := by
  apply ncard_lt_ncard _ hfin
  refine (ssubset_iff_subset_ne).2 ⟨?_, ?_⟩
  · intro z hz
    exact ⟨hz.1.trans hxy.le, hz.2.trans hval⟩
  · intro he
    have hy : y ∈ {z | z ≤ x ∧ f z = f x} := he.symm ▸ (show
      y ∈ {z | z ≤ y ∧ f z = f y} from ⟨le_rfl, rfl⟩)
    exact (not_le_of_gt hxy) hy.1

/-- Finite ordered fibres make the paired rank code injective. -/
theorem fiberRankCode_injOn {α : Type*} [LinearOrder α] (f : α → ℕ) (s : Set α)
    (hfin : ∀ x ∈ s, {y | y ≤ x ∧ f y = f x}.Finite) : InjOn (fiberRankCode f) s := by
  intro x hx y hy he
  have hp := Nat.pair_eq_pair.1 he
  rcases lt_trichotomy x y with hxy | hxy | hyx
  · exact False.elim ((ne_of_lt (fiberRank_lt hxy hp.1 (hfin y hy))) hp.2)
  · exact hxy
  · exact False.elim ((ne_of_lt (fiberRank_lt hyx hp.1.symm (hfin x hx))) hp.2.symm)

/-- The code at a point depends only on values at or below that point. -/
theorem fiberRankCode_congr {α : Type*} [LinearOrder α] {f g : α → ℕ} {x : α}
    (hfg : ∀ y, y ≤ x → f y = g y) : fiberRankCode f x = fiberRankCode g x := by
  have hsets : {y | y ≤ x ∧ f y = f x} = {y | y ≤ x ∧ g y = g x} := by
    ext y
    by_cases hy : y ≤ x
    · simp only [mem_ofPred_eq, hy, true_and, hfg y hy, hfg x le_rfl]
    · simp only [mem_ofPred_eq, hy, false_and]
  unfold fiberRankCode
  rw [hsets, hfg x le_rfl]

/-- The concrete ordinal code obtained from the existing coherent sequence. -/
def ordinalCode (b x : OmegaOne) : ℕ := fiberRankCode (OmegaOne.coherentSeq b) x

/-- Each ordinal code is injective below its index. -/
theorem ordinalCode_injOn (b : OmegaOne) : InjOn (ordinalCode b) (Iio b) := by
  apply fiberRankCode_injOn
  intro x hx
  exact (OmegaOne.finite_coherentSeq_le b (OmegaOne.coherentSeq b x)).subset
    fun y hy ↦ ⟨hy.1.trans_lt hx, hy.2.le⟩

/-- The injective code restricted to an earlier countable initial segment. -/
def codeRestriction (a b : OmegaOne) : Iio a → ℕ := fun x ↦ ordinalCode b x.val

/-- The injective ordinal codes retain countably many restrictions at every level. -/
theorem countable_codeRestrictions (a : OmegaOne) :
    (range fun b : Ici a ↦ codeRestriction a b.val).Countable := by
  classical
  let extend (f : Iio a → ℕ) : OmegaOne → ℕ := fun y ↦ if h : y < a then f ⟨y, h⟩ else 0
  let transform (f : Iio a → ℕ) : Iio a → ℕ := fun x ↦ fiberRankCode (extend f) x.val
  apply ((countable_coherentRestrictions a).image transform).mono
  rintro _ ⟨b, rfl⟩
  refine ⟨coherentRestriction a b.val, mem_range_self b, ?_⟩
  funext x
  apply fiberRankCode_congr
  intro y hy
  have hya : y < a := hy.trans_lt x.property
  simp only [extend, dite_eq_left hya, coherentRestriction]

end TopologyByExample.TodorcevicStrongS
