/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart01
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Edge labellings of codes checked by computation

An edge labelling of the poset of a code is given by a function `lab : ℕ → ℕ → G` on pairs of
labels (`TopologyByExample.AsphericalUnion.codeLabel`). When `G` has decidable equality, the
cocycle condition on every chain `x < y < z` of three points is a finite computation,
`TopologyByExample.AsphericalUnion.cocycleCheck`, which runs over the points `z`, the points `y`
below `z` and the points `x` below `y`. Its soundness is
`TopologyByExample.AsphericalUnion.isCocycle_of_cocycleCheck`.

For speed in the kernel, labellings are read from packed tables
(`TopologyByExample.AsphericalUnion.packedLabel`): one natural number for each `x`, in which the
index of the value of the pair `(x, y)` is the field of `w` bits at position `y`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.AsphericalUnion

open FinitePoset FinitePoset.EdgePath

variable {G : Type*} [Group G]

/-- The edge labelling of a code given by a function on pairs of labels. -/
def codeLabel (c : Code) (lab : ℕ → ℕ → G) : Edge c.Space → G :=
  fun e ↦ lab e.val.1.val e.val.2.val

/-- A labelling read from packed tables: the value of `(x, y)` is the entry of `vals` whose
index is the field of `w` bits of the `x`th table at position `y`. -/
def packedLabel (vals : List G) (tabs : List ℕ) (w : ℕ) (x y : ℕ) : G :=
  vals.getD ((tabs.getD x 0 >>> (w * y)) % 2 ^ w) 1

variable [DecidableEq G]

/-- The cocycle condition of `codeLabel c lab` on every chain of three points, as a
computation. -/
def cocycleCheck (c : Code) (lab : ℕ → ℕ → G) : Bool :=
  (List.range c.n).all fun z ↦ (List.range c.n).all fun y ↦
    !bit (c.row z) y || Nat.beq y z || (List.range c.n).all fun x ↦
      !bit (c.row y) x || Nat.beq x y || decide (lab x y * lab y z = lab x z)

/-- **Soundness of the cocycle check.** -/
theorem isCocycle_of_cocycleCheck {c : Code} {lab : ℕ → ℕ → G}
    (h : cocycleCheck c lab = true) : IsCocycle (codeLabel c lab) := by
  intro a b d hab hbd
  simp only [cocycleCheck, List.all_eq_true, List.mem_range, Bool.or_eq_true, bit_eq_testBit,
    Bool.not_eq_eq_eq_not, Bool.not_true, Nat.beq_eq, decide_eq_true_eq] at h
  have hne : ∀ {x y : c.Space}, x < y → x.val ≠ y.val := fun hxy he ↦
    hxy.ne (Code.Space.ext he)
  rcases h d.val d.lt b.val b.lt with (h1 | h1) | h1
  · exact absurd hbd.le (by rw [Code.le_iff_testBit, h1]; decide)
  · exact absurd h1 (hne hbd)
  rcases h1 a.val a.lt with (h2 | h2) | h2
  · exact absurd hab.le (by rw [Code.le_iff_testBit, h2]; decide)
  · exact absurd h2 (hne hab)
  · exact h2

end TopologyByExample.AsphericalUnion
