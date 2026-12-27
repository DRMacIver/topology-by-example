/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Bits
public import TopologyByExample.Forcing.RandomEscape.Projections
public import TopologyByExample.Forcing.RandomEscape.Successor
public import TopologyByExample.Forcing.RandomEscape.Order

/-!
# Requirements at intermediate stages

Only the bits whose coordinates have already appeared are required to
be zero. Earlier changes must preserve the answers of the relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

variable {M : CTM.{u}} {b : Book M}

/-- The full order, used also for comparing conditions of different stages. -/
abbrev Book.order (b : Book M) := fsIterLe M.carrier b.book (aleph2In M.carrier)

/-- The first bits through the answer have the value `o`, at stages that are already present. -/
def Marks (b : Book M) (I o : ZFSet.{u}) (d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (α m k q : ZFSet.{u}) : Prop :=
  ∀ i ∈ insert k k, d m i ∈ α → ZFSet.pair q (tag I (d m i) o) ∈ b.order

/-- No reserved stage is used at two different inputs. -/
def Separated (d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
    d m i = d n j → m = n

/-- Answers survive every change at a reserved stage of this segment. -/
def Invariant (b : Book M) (d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (α U : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, d n i ∈ α →
    ∀ c : Change M, c.toBook = b → c.atStage = d n i →
    ∀ m ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ p ∈ fsDomain M.carrier α, ∀ q, c.Links p q →
      ZFSet.pair (ZFSet.pair m k) p ∈ U → ZFSet.pair (ZFSet.pair m k) q ∈ U

end TopologyByExample.Forcing.RandomEscape
