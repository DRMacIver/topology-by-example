/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Hechler.Recover
public import TopologyByExample.Forcing.FilledTowers.Orbit.Changes
public import TopologyByExample.Forcing.FilledTowers.Orbit.Config
public import TopologyByExample.Forcing.FilledTowers.Orbit.Rows

/-!
# The four kinds of stages

Read a proposed translate of the generic filter by testing its conditions
coordinatewise. At a coding stage, the signs are evaluated on all the
translates so obtained. This gives a definition of the order before we prove
existence and uniqueness of the translates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Book Hechler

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
def Value (F H i : ZFSet.{u}) := ∃ p ∈ apply F (ZFSet.pair ∅ i), p ∈ H

namespace Config

/-- The sign read by a change. -/
def Voted (c : Config.{u}) (V : Set ZFSet.{u}) (O α G g i : ZFSet.{u}) :=
  ∃ H ∈ V, c.Read V O g α G H ∧ Value (c.proposal α) H i

/-- The two bounded relations giving the signs and initial segments. -/
def Tables (c : Config.{u}) (V : Set ZFSet.{u}) (O α G R X : ZFSet.{u}) :=
  R ⊆ ZFSet.prod c.C O ∧ X ⊆ ZFSet.prod (ZFSet.prod c.C O) ZFSet.omega ∧
    (∀ g ∈ c.C, ∀ i ∈ O, Sign R g i ↔ c.Voted V O α G g i) ∧ c.L.Gives O c.C G X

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
      Order (aleph1In M.carrier) c.C c.E R X (B.rel hβ G)

theorem Follows.always (h : Follows c B) (hβ : β ∈ aleph2In M.carrier) (ht : β ∉ c.D.T)
    (ho : β ∉ aleph1In M.carrier) (hq : ¬ c.Task β) :
    AlwaysCopy M B.mem B.func (apply B.f β) hβ :=
  fun _ hg ↦ (h.lateOrder β hβ ht ho hq).copy h.list hβ hg

end TopologyByExample.Forcing.MixedTower.Orbit
