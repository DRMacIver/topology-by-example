/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Ordinal.FixedPoint

/-!
# Distinct uncountable labels for the vertices of a tree

At a fixed point of the ordinal omega function, the corresponding initial ordinal
has cardinality equal to its own aleph. Thus we can label finite lists of elements
of this ordinal by distinct uncountable cardinals bounded by its cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Cardinal Ordinal Order

noncomputable section

namespace TopologyByExample.Spaces.BranchCard

private def θ : Ordinal.{0} := nfp Ordinal.omega (succ (2 ^ 𝔠 : Cardinal.{0}).ord)

/-- The set of possible entries of a vertex. -/
def I : Type := θ.ToType

private theorem size : #I = aleph θ := by
  rw [I, mk_toType, ← card_omega]
  exact congrArg Ordinal.card (nfp_fp isNormal_omega _).symm

/-- The alphabet can be taken larger than the power set of the continuum. -/
theorem huge : 2 ^ 𝔠 < #I := by
  rw [size]
  exact (le_aleph_ord _).trans_lt (aleph_lt_aleph.mpr
    ((lt_succ _).trans_le (le_nfp Ordinal.omega _)))

instance : Infinite I := Cardinal.infinite_iff.mpr (size.symm ▸ aleph0_le_aleph θ)

private def code : List I ≃ I := Classical.choice (Cardinal.eq.mp (mk_list_eq_mk I))

private def index (x : List I) : Ordinal.{0} :=
  typein (α := θ.ToType) (· < ·) (code x)

/-- Give each vertex the successor aleph at its index. -/
def k (x : List I) : Cardinal.{0} := aleph (succ (index x))

theorem large (x : List I) : ℵ₀ < k x :=
  aleph0_lt_aleph.mpr (bot_le.trans_lt (lt_succ _))

theorem bound (x : List I) : k x ≤ #I := by
  rw [size]
  exact aleph_le_aleph.mpr (succ_le_of_lt (typein_lt_self (o := θ) (code x)))

theorem inj : Function.Injective k := by
  intro x y h
  exact code.injective (typein_injective (α := θ.ToType) (· < ·)
    (succ_injective (aleph.injective h)))

/-- Each label is the successor of an infinite cardinal. -/
theorem successor (x : List I) : ∃ c : Cardinal.{0}, ℵ₀ ≤ c ∧ k x = succ c := by
  refine ⟨aleph (index x), aleph0_le_aleph _, ?_⟩
  rw [k, succ_aleph, succ_eq_add_one]

end TopologyByExample.Spaces.BranchCard
