/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.MapSearchOrder
public import TopologyByExample.Slices.FiniteT0.Code

/-!
# Search problems for poset codes

A `MapSearch.Problem` *matches* a poset code `c` when it has as many points and its blocks of
`downs` are the down masks of `c`. The labels then identify the points of `c.Space` with the
points of the problem (`isModel_of_matches`), so the certificate theorems of
`Slices.FiniteT0.MapSearchOrder` apply to `c.Space`. This file restates them for codes, with every
hypothesis a Boolean check run by `decide +kernel`.

## Main statements

* `Code.orderFixedPointProperty_of_run`, `Code.not_orderFixedPointProperty_of_isFreeMap`.
* `Code.orderRigid_of_run`, `Code.not_orderRigid_of_isAutMap`.
* `Code.orderAutomorphismsCommute_of_run`, `Code.not_orderAutomorphismsCommute_of_isAutMap`.
* `Code.orderAutomorphismFixedPointProperty_of_run`,
  `Code.orderAutomorphismFixedPointProperty_of_run_accepted`,
  `Code.not_orderAutomorphismFixedPointProperty_of_isAutMap`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch

namespace Problem

/-- Whether the problem has the points of the code `c` and its blocks of `downs` are the down
masks of `c`. -/
def Matches (P : Problem) (c : Code) : Bool :=
  Nat.beq P.n c.rows.length && natAll (fun j ↦ Nat.beq (blk P.n P.downs j) (c.row j)) P.n

variable {P : Problem} {c : Code}

theorem n_eq_of_matches (h : P.Matches c = true) : c.n = P.n := by
  unfold Matches at h
  rw [Bool.and_eq_true, Nat.beq_eq] at h
  exact h.1.symm

/-- The labels of the points of `c`, as points of a matching problem. -/
def codeEquiv (h : P.Matches c = true) : c.Space ≃ Fin P.n :=
  c.equivFin.trans (finCongr (n_eq_of_matches h))

theorem codeEquiv_apply (h : P.Matches c = true) (a : c.Space) :
    (codeEquiv h a : ℕ) = a.val :=
  rfl

theorem isModel_of_matches (h : P.Matches c = true) : P.IsModel (codeEquiv h) := by
  intro a b
  rw [Code.le_iff_testBit, Rel, codeEquiv_apply, codeEquiv_apply]
  unfold Matches at h
  rw [Bool.and_eq_true] at h
  have hb : b.val < P.n := n_eq_of_matches (c := c) (by unfold Matches; rw [h.1, h.2]; rfl) ▸ b.lt
  rw [Nat.beq_eq.mp (natAll_sound h.2 _ hb)]

end Problem

namespace Code

open Problem

variable {c : Code} {P : Problem} (hm : P.Matches c = true)
include hm

theorem orderFixedPointProperty_of_run {tokens : List ℕ}
    (h : P.run P.incomparableState tokens = true) (hs : P.strict = false)
    (hacc : P.accepted = []) : OrderFixedPointProperty c.Space :=
  Problem.orderFixedPointProperty_of_run (isModel_of_matches hm) hs hacc h

theorem not_orderFixedPointProperty_of_isFreeMap {g : List ℕ} (hg : P.isFreeMap g = true) :
    ¬OrderFixedPointProperty c.Space :=
  Problem.not_orderFixedPointProperty_of_isFreeMap (isModel_of_matches hm) hg

theorem orderRigid_of_run {tokens : List ℕ} (h : P.run P.degreeState tokens = true)
    (hs : P.strict = true) (hid : P.acceptedIdentity = true) : OrderRigid c.Space :=
  Problem.orderRigid_of_run h (isModel_of_matches hm) hs rfl hid

theorem not_orderRigid_of_isAutMap {g : List ℕ} (hg : P.isAutMap g = true)
    (hmove : natAll (fun i ↦ Nat.beq (getL g i) i) P.n = false) : ¬OrderRigid c.Space :=
  Problem.not_orderRigid_of_isAutMap (isModel_of_matches hm) hg hmove

theorem orderAutomorphismsCommute_of_run {tokens : List ℕ}
    (h : P.run P.degreeState tokens = true) (hs : P.strict = true)
    (hcomm : P.acceptedCommute = true) : OrderAutomorphismsCommute c.Space :=
  Problem.orderAutomorphismsCommute_of_run h (isModel_of_matches hm) hs rfl hcomm

theorem not_orderAutomorphismsCommute_of_isAutMap {g k : List ℕ} (hg : P.isAutMap g = true)
    (hk : P.isAutMap k = true)
    (hnc : natAll (fun i ↦ Nat.beq (getL g (getL k i)) (getL k (getL g i))) P.n = false) :
    ¬OrderAutomorphismsCommute c.Space :=
  Problem.not_orderAutomorphismsCommute_of_isAutMap (isModel_of_matches hm) hg hk hnc

theorem orderAutomorphismFixedPointProperty_of_run {tokens : List ℕ}
    (h : P.run P.hfppState tokens = true) (hs : P.strict = true) (hacc : P.accepted = []) :
    OrderAutomorphismFixedPointProperty c.Space :=
  Problem.orderAutomorphismFixedPointProperty_of_run h (isModel_of_matches hm) hs rfl hacc

theorem orderAutomorphismFixedPointProperty_of_run_accepted {tokens : List ℕ}
    (h : P.run P.degreeState tokens = true) (hs : P.strict = true)
    (hfix : P.acceptedFixPoints = true) : OrderAutomorphismFixedPointProperty c.Space :=
  Problem.orderAutomorphismFixedPointProperty_of_run_accepted h (isModel_of_matches hm) hs rfl
    hfix

theorem not_orderAutomorphismFixedPointProperty_of_isAutMap {g : List ℕ}
    (hg : P.isAutMap g = true) (hfree : natAll (fun i ↦ !Nat.beq (getL g i) i) P.n = true) :
    ¬OrderAutomorphismFixedPointProperty c.Space :=
  Problem.not_orderAutomorphismFixedPointProperty_of_isAutMap (isModel_of_matches hm) hg hfree

end Code

end TopologyByExample.FinitePoset.MapSearch
