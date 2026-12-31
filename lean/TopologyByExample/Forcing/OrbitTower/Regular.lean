/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTower.Preparation
public import TopologyByExample.Forcing.Orbit.Regular
public import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.Good
import TopologyByExample.Forcing.FilledTowers.Schedule

/-!
# The mixed iteration with free sets

Use the ordinary product orders at every stage left free by the
permutation tower. At tower stages the changes of branch commute with
the order by translation of promises.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel Orbit

variable {M : CTM.{u}} {p : Plan M} {D : MixedTower.Code.{u}} {B : Book M}
  {α : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "κ" => aleph2In M.carrier

namespace Setup

variable (s : Setup p D)
include s

theorem ordinary (hα : α ∈ κ) (hk : α = ∅ ∨ apply p.k α ∈ zfNat 4) : α ∉ D.T := by
  rcases hk with rfl | h
  · exact s.zero
  exact fun ht ↦ (s.reserved _ hα).mp ht h

theorem tower (ht : MixedTower.IsTower D B) (hα : α ∈ κ) (hd : α ∈ D.T) :
    B.Good α ∧ (Action (B.poset (B.index_lt hα)) W p.A →
      Equivariant B p.π p.e p.C p.Y p.A hα) :=
  ⟨MixedTower.good s.ok ht hd, s.stable.equivariant s.changes s.ok ht hα hd⟩

theorem exists_regular : ∃ B : Book M, MixedTower.IsTower D B ∧ p.Regular B := by
  obtain ⟨L, hL, h⟩ := p.followable_rule
  obtain ⟨B, ht, hb⟩ := MixedTower.exists_default_book s.ok hL
  refine ⟨B, ht, p.regular_of B ?_ ?_ ?_⟩
  · intro α hα hk
    rw [s.stages]
    exact s.ordinary hα hk
  · intro α hα hk
    exact h B _ α hα (hb α hα (s.ordinary hα hk)).choose_spec.2
  exact fun _ hα _ hk ↦ s.tower ht hα ((s.reserved _ hα).mpr hk)

theorem nontrivial (ht : MixedTower.IsTower D B) (hG : IsGeneric (B.poset B.index_top) G) :
    NontrivialAutomorphismIn (M.extend _ hG).carrier :=
  MixedTower.nontrivialAutomorphismIn_of_cofinal hG s.late s.ok s.full ht

end Setup

end TopologyByExample.Forcing.OrbitTower
