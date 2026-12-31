/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Hechler.Recover
public import TopologyByExample.Forcing.FilledTowers.Orbit.Changes
public import TopologyByExample.Forcing.FilledTowers.Orbit.Config
public import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Formula
public import TopologyByExample.Forcing.FilledTowers.Orbit.Rows
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# The five kinds of stages

Read a proposed translate of the generic filter by testing its conditions
coordinatewise. Evaluate the scheduled relation on all the translates so
obtained. Specialisation uses the whole table and the `Q`-set stages use
its zeroth rows. Both orders are defined before we prove existence and
uniqueness of the translates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Book Hechler FSFrame

/-- The coordinate filter at `β` contains `i`. -/
def Seen (G β i : ZFSet.{u}) := ∃ p ∈ G, ZFSet.pair β i ∈ p

namespace Config

/-- The internal test for matching codes. -/
def Test (c : Config.{u}) (V : Set ZFSet.{u}) (O g β G H i j : ZFSet.{u}) :=
  (c.Coding O β → Match O c.C c.E g i j) ∧
    (¬ c.Coding O β → WithHechler.Test V c.D.S c.D.E c.D.T c.A O
      (changes O c.L.stage g) β G H i j)

/-- A code in the second coordinate filter is paired with some code in the first. -/
def Image (c : Config.{u}) (V : Set ZFSet.{u}) (O g β G H j : ZFSet.{u}) :=
  ∃ i ∈ O, Seen G β i ∧ c.Test V O g β G H i j

/-- The second filter is recovered pointwise and paired codes agree. -/
def Read (c : Config.{u}) (V : Set ZFSet.{u}) (O g α G H : ZFSet.{u}) :=
  H ⊆ c.P ∧
  (∀ p ∈ c.P, p ∈ H ↔ dom p ⊆ α ∧ ∀ β j, ZFSet.pair β j ∈ p → c.Image V O g β G H j) ∧
  ∀ β ∈ α, ∀ i ∈ O, ∀ j ∈ O, c.Test V O g β G H i j → (Seen G β i ↔ Seen H β j)

end Config

/-- A filter meets the name at the indicated index. -/
def Value (F H i : ZFSet.{u}) := ∃ p ∈ apply F i, p ∈ H

/-- The zeroth row of each relation, used at the `Q`-set stages. -/
def zeroth (O C R : ZFSet.{u}) :=
  ZFSet.sep (fun z ↦ ZFSet.pair (pairFst z) (ZFSet.pair ∅ (pairSnd z)) ∈ R) (ZFSet.prod C O)

theorem zeroth_mem {V : Set ZFSet.{u}} [TransitiveModel V] {O C R : ZFSet.{u}}
    (ho : O ∈ V) (hc : C ∈ V) (hr : R ∈ V) : zeroth O C R ∈ V :=
  sep_mem_of_definable (by unfold pairFst pairSnd; zfdef) (prod_mem hc ho)

theorem sign_zeroth {O C R g i : ZFSet.{u}} (hg : g ∈ C) (hi : i ∈ O) :
    Sign (zeroth O C R) g i ↔ ZFSet.pair g (ZFSet.pair ∅ i) ∈ R := by
  simp only [Sign, zeroth, ZFSet.mem_sep, ZFSet.pair_mem_prod, hg, hi, pairFst_pair,
    pairSnd_pair, true_and]

namespace Config

/-- The sign read by a change. -/
def Voted (c : Config.{u}) (V : Set ZFSet.{u}) (O α G g i : ZFSet.{u}) :=
  ∃ H ∈ V, c.Read V O g α G H ∧ Value (c.proposal α) H i

/-- The two bounded relations giving the signs and initial segments. -/
def Tables (c : Config.{u}) (V : Set ZFSet.{u}) (O α G R X : ZFSet.{u}) :=
  R ⊆ ZFSet.prod c.C (ZFSet.prod O O) ∧ X ⊆ ZFSet.prod (ZFSet.prod c.C O) ZFSet.omega ∧
    (∀ g ∈ c.C, ∀ z ∈ ZFSet.prod O O, ZFSet.pair g z ∈ R ↔ c.Voted V O α G g z) ∧
    c.L.Gives O c.C G X

/-- Comparison at a stage that reads a scheduled name. -/
def Compare (c : Config.{u}) (V : Set ZFSet.{u}) (O β R X i j : ZFSet.{u}) :=
  (c.Special β → Forest.Step V O c.C c.L.stage c.E R i j) ∧
  (¬ c.Special β → Le O c.C (zeroth O c.C R) X
    (pos c.E i) (neg c.E i) (pos c.E j) (neg c.E j))

/-- The order is the one selected for this task. -/
def Uses (c : Config.{u}) (V : Set ZFSet.{u}) (O β R X W : ZFSet.{u}) :=
  ∀ i ∈ O, ∀ j ∈ O, ZFSet.pair i j ∈ W ↔ c.Compare V O β R X i j

variable {c : Config.{u}} {V : Set ZFSet.{u}} {O β R X W : ZFSet.{u}}

theorem Uses.special (h : c.Uses V O β R X W) (hs : c.Special β) :
    Forest.Order V O c.C c.L.stage c.E R W := by
  intro i hi j hj
  simpa only [Compare, hs, true_implies, not_true_eq_false, false_implies, and_true,
    Forest.Step] using h i hi j hj

theorem Uses.separate (h : c.Uses V O β R X W) (hs : ¬ c.Special β) :
    Order O c.C c.E (zeroth O c.C R) X W := by
  intro i hi j hj
  simpa only [Compare, hs, false_implies, not_false_eq_true, true_implies, true_and] using
    h i hi j hj

end Config

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {β : ZFSet.{u}}

/-- The iteration follows the prescribed ground schedule. -/
structure Follows (c : Config.{u}) (B : Book M) : Prop extends c.Valid M where
  tower : IsTower c.D B
  coin : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ c.D.T → β ∈ aleph1In M.carrier → Coin.Stage B hβ
  lateOrder : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ c.D.T → β ∉ aleph1In M.carrier →
    ¬ c.Task β → Listed B c.A hβ
  coding : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, c.Coding (aleph1In M.carrier) β →
    ∀ G, IsGeneric (B.poset (B.index_lt hβ)) G → ∃ R ∈ B.ext β G, ∃ X ∈ B.ext β G,
      c.Tables (B.ext β G) (aleph1In M.carrier) β (B.gset β G) R X ∧
      c.Uses (B.ext β G) (aleph1In M.carrier) β R X (B.rel hβ G)

theorem Follows.always (h : Follows c B) (hβ : β ∈ aleph2In M.carrier) (ht : β ∉ c.D.T)
    (ho : β ∉ aleph1In M.carrier) (hq : ¬ c.Task β) :
    AlwaysCopy M B.mem B.func (apply B.f β) hβ :=
  fun _ hg ↦ (h.lateOrder β hβ ht ho hq).copy h.list hβ hg

end TopologyByExample.Forcing.MixedTower.Orbit
