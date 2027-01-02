/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Formula

/-!
# Bounded formulas used in set theory

These definitions use just the language of membership. In particular,
`isOrdinal` says that a set and all its members are transitive. Identifying
that test with ordinalhood uses Foundation.

This file was written by Gemini (Google's AI model) and adapted by Codex
(OpenAI's AI model) under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.ZFFormula

/-- `v_i ⊆ v_j`, i.e. `∀ x ∈ v_i, x ∈ v_j`. -/
def subset (i j : Nat) : ZFFormula :=
  ball i (.mem 0 (j + 1))

theorem isDelta0_subset (i j : Nat) : IsDelta0Formula (subset i j) :=
  .ball i (.mem 0 (j + 1))

/-- `v_i = ∅`, i.e. `∀ x ∈ v_i, ⊥`. -/
def isEmpty (i : Nat) : ZFFormula :=
  ball i bot

theorem isDelta0_isEmpty (i : Nat) : IsDelta0Formula (isEmpty i) :=
  .ball i .bot

/-- `v_u = {v_x, v_y}`. -/
def isUPair (x y u : Nat) : ZFFormula :=
  .and (.and (.mem x u) (.mem y u))
    (ball u ((ZFFormula.eq 0 (x + 1)).or (ZFFormula.eq 0 (y + 1))))

theorem isDelta0_isUPair (x y u : Nat) : IsDelta0Formula (isUPair x y u) :=
  .and (.and (.mem x u) (.mem y u)) (.ball u (.or (.eq 0 (x + 1)) (.eq 0 (y + 1))))

/-- `v_s = {v_x}`. -/
def isSingleton (x s : Nat) : ZFFormula :=
  isUPair x x s

theorem isDelta0_isSingleton (x s : Nat) : IsDelta0Formula (isSingleton x s) :=
  isDelta0_isUPair x x s

/-- `v_p = { {v_x}, {v_x, v_y} }`. -/
def isPair (x y p : Nat) : ZFFormula :=
  .and
    (bex p (isSingleton (x + 1) 0))
    (.and
      (bex p (isUPair (x + 1) (y + 1) 0))
      (ball p ((isSingleton (x + 1) 0).or (isUPair (x + 1) (y + 1) 0))))

theorem isDelta0_isPair (x y p : Nat) : IsDelta0Formula (isPair x y p) :=
  .and (.bex p (isDelta0_isSingleton _ _))
    (.and (.bex p (isDelta0_isUPair _ _ _))
      (.ball p (.or (isDelta0_isSingleton _ _) (isDelta0_isUPair _ _ _))))

/-- `v_y = insert v_x v_x` (ordinal successor). -/
def isSucc (x y : Nat) : ZFFormula :=
  .and (.mem x y)
    (.and (subset x y)
      (ball y ((ZFFormula.eq 0 (x + 1)).or (ZFFormula.mem 0 (x + 1)))))

theorem isDelta0_isSucc (x y : Nat) : IsDelta0Formula (isSucc x y) :=
  .and (.mem x y) (.and (isDelta0_subset x y) (.ball y (.or (.eq 0 (x + 1)) (.mem 0 (x + 1)))))

/-- Every element of `v_x` is a subset of `v_x`. -/
def isTransitive (x : Nat) : ZFFormula :=
  ball x (subset 0 (x + 1))

theorem isDelta0_isTransitive (x : Nat) : IsDelta0Formula (isTransitive x) :=
  .ball x (isDelta0_subset 0 (x + 1))

/-- A transitive set of transitive sets. -/
def isOrdinal (x : Nat) : ZFFormula :=
  .and (isTransitive x) (ball x (isTransitive 0))

theorem isDelta0_isOrdinal (x : Nat) : IsDelta0Formula (isOrdinal x) :=
  .and (isDelta0_isTransitive x) (.ball x (isDelta0_isTransitive 0))

/-- `v_f` is a function from `v_a` to `v_b`. -/
def isFunc (a b f : Nat) : ZFFormula :=
  .and
    (ball f (bex (a + 1) (bex (b + 2) (isPair 1 0 2))))
    (ball a
      (bex (b + 1)
        (.and
          (bex (f + 2) (isPair 2 1 0))
          (ball (b + 2)
            ((bex (f + 3) (isPair 3 1 0)).imp (.eq 0 1))))))

theorem isDelta0_isFunc (a b f : Nat) : IsDelta0Formula (isFunc a b f) :=
  .and
    (.ball f (.bex _ (.bex _ (isDelta0_isPair _ _ _))))
    (.ball a (.bex _ (.and (.bex _ (isDelta0_isPair _ _ _))
      (.ball _ (.imp (.bex _ (isDelta0_isPair _ _ _)) (.eq 0 1))))))

/-- `Δ₀` formula for transitive models characterizing the von Neumann ordinal `ω`.
An ordinal containing `∅`, closed under successor, with elements either `∅` or a successor. -/
def isOmega (w : Nat) : ZFFormula :=
  .and (isOrdinal w)
    (.and (bex w (isEmpty 0))
      (.and (ball w (bex (w + 1) (isSucc 1 0)))
        (ball w ((isEmpty 0).or (bex (w + 1) (isSucc 0 1))))))

theorem isDelta0_isOmega (w : Nat) : IsDelta0Formula (isOmega w) :=
  .and (isDelta0_isOrdinal w)
    (.and (.bex w (isDelta0_isEmpty 0))
      (.and (.ball w (.bex _ (isDelta0_isSucc 1 0)))
        (.ball w (.or (isDelta0_isEmpty 0) (.bex _ (isDelta0_isSucc 0 1))))))

end TopologyByExample.Forcing.ZFFormula
