/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Hechler.Book
public import TopologyByExample.Forcing.FilledTowers.Orbit.Layout
public import TopologyByExample.Forcing.FilledTowers.Orbit.Codes
import TopologyByExample.Forcing.Model.Elements

/-!
# Ground parameters for the iteration with changes of blocks

The predecessor of each late successor carries a task. Tag one requests
Hechler forcing. At other tags, the switch permits three schedules.
Switch zero codes a zeroth row, switch one codes at tag zero and specialises
at larger tags, and switch two specialises at every task. The tests for
matching generic filters use the whole schedule and the two tables of
codes as parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open FSFrame Hechler

/-- Ground data for choosing the iterands. -/
structure Config where
  /-- The tower forcing. -/
  D : MixedTower.Code.{u}
  /-- The early bits and their use in the real codes. -/
  L : Layout.{u}
  /-- The listing of Hechler conditions. -/
  A : ZFSet.{u}
  /-- The group of changes of blocks. -/
  C : ZFSet.{u}
  /-- The enumeration of the pairs of finite sets. -/
  E : ZFSet.{u}
  /-- The list of names to code. -/
  raw : ZFSet.{u}
  /-- The list of stage types. -/
  tag : ZFSet.{u}
  /-- The domain of the full iteration. -/
  P : ZFSet.{u}
  /-- A nonempty value enables specialisation of translated forests. -/
  switch : ZFSet.{u}

namespace Config

/-- The name presented for coding at a successor. -/
def proposal (c : Config.{u}) (α : ZFSet.{u}) := apply c.raw (ZFSet.sUnion α)

/-- At a late free stage the tag one requests Hechler forcing. Every other
value requests an order built from the scheduled name. -/
def Task (c : Config.{u}) (α : ZFSet.{u}) := apply c.tag (ZFSet.sUnion α) ≠ insert ∅ ∅

/-- Choose the specialisation order at nonzero tags for switch one
and at all tags for larger switches. -/
def Special (c : Config.{u}) (α : ZFSet.{u}) :=
  c.switch ≠ ∅ ∧ (apply c.tag (ZFSet.sUnion α) ≠ ∅ ∨ c.switch ≠ insert ∅ ∅)

/-- Whether a stage codes a subset or specialises a forest. -/
def Coding (c : Config.{u}) (O α : ZFSet.{u}) := α ∉ c.D.T ∧ α ∉ O ∧ c.Task α

/-- Requirements on the ground data, independent of the choice of tasks. -/
structure Valid (c : Config.{u}) (M : CTM.{u}) : Prop where
  ok : c.D.Ok M.carrier
  full : c.D.Full M.carrier
  list : Listing M.carrier c.A
  inside : c.L.Inside M.carrier
  layout : c.L.Valid (aleph1In M.carrier)
  free : ∀ i ∈ ZFSet.prod (aleph1In M.carrier) ZFSet.omega, apply c.L.stage i ∉ c.D.T
  group : c.C ∈ M.carrier
  bound : HasInjectionIn M.carrier c.C (aleph1In M.carrier)
  codes : c.E ∈ M.carrier
  table : Table (aleph1In M.carrier) c.C c.E
  names : c.raw ∈ M.carrier
  tags : c.tag ∈ M.carrier
  enabled : c.switch ∈ M.carrier
  domain : c.P = fsDomain M.carrier (aleph2In M.carrier)

/-- Each nice name is presented cofinally often at every tag. -/
def Lists (c : Config.{u}) (M : CTM.{u}) : Prop :=
  ∀ F ∈ fsNicePreorders M.carrier, ∀ t ∈ ZFSet.omega, ∀ α ∈ aleph2In M.carrier,
    ∃ β ∈ aleph2In M.carrier, α ∈ β ∧ β ∉ c.D.T ∧ β ∉ aleph1In M.carrier ∧
      c.proposal β = F ∧ apply c.tag (ZFSet.sUnion β) = t

/-- A single parameter encoding the data. -/
def pack (c : Config.{u}) : ZFSet.{u} :=
  ZFSet.pair
    (ZFSet.pair (ZFSet.pair (ZFSet.pair c.D.S c.D.E) (ZFSet.pair c.D.X c.D.T))
      (ZFSet.pair (ZFSet.pair c.A c.C) (ZFSet.pair c.E (ZFSet.pair c.P c.switch))))
    (ZFSet.pair (ZFSet.pair (ZFSet.pair c.L.stage c.L.tag) (ZFSet.pair c.L.pack c.L.place))
      (ZFSet.pair c.L.number (ZFSet.pair c.raw c.tag)))

/-- Recover the parameters from a code. -/
def unpack (r : ZFSet.{u}) : Config.{u} :=
  let d := pairFst (pairFst r)
  let e := pairSnd (pairFst r)
  let l := pairFst (pairSnd r)
  let t := pairSnd (pairSnd r)
  { D := ⟨⟨pairFst (pairFst d), pairSnd (pairFst d), pairFst (pairSnd d)⟩, pairSnd (pairSnd d)⟩
    L := ⟨pairFst (pairFst l), pairSnd (pairFst l), pairFst (pairSnd l), pairSnd (pairSnd l),
      pairFst t⟩
    A := pairFst (pairFst e)
    C := pairSnd (pairFst e)
    E := pairFst (pairSnd e)
    raw := pairFst (pairSnd t)
    tag := pairSnd (pairSnd t)
    P := pairFst (pairSnd (pairSnd e))
    switch := pairSnd (pairSnd (pairSnd e)) }

theorem unpack_pack (c : Config.{u}) : unpack c.pack = c := by
  simp only [pack, unpack, pairFst_pair, pairSnd_pair]

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {α p : ZFSet.{u}}

theorem Valid.pack_mem (h : c.Valid M) : c.pack ∈ M.carrier := by
  have hp : c.P ∈ M.carrier := h.domain.symm ▸ fsDomain_mem aleph2In_mem
  exact pair_mem (pair_mem
    (pair_mem (pair_mem h.ok.S_mem h.ok.E_mem) (pair_mem h.ok.X_mem h.ok.T_mem))
    (pair_mem (pair_mem h.list.mem h.group) (pair_mem h.codes (pair_mem hp h.enabled))))
    (pair_mem (pair_mem (pair_mem h.inside.stage h.inside.tag)
      (pair_mem h.inside.pack h.inside.place)) (pair_mem h.inside.number
        (pair_mem h.names h.tags)))

theorem Valid.domain_iff (h : c.Valid M) (hi : B.Index α) :
    p ∈ fsDomain M.carrier α ↔ p ∈ c.P ∧ dom p ⊆ α := by
  rw [h.domain]
  exact mem_fsDomain_iff_dom_subset (B.index_mem hi) aleph2In_mem (B.index_subset hi)

end Config

end TopologyByExample.Forcing.MixedTower.Orbit
