/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Plan
public import TopologyByExample.Forcing.Orbit.Fixed
public import TopologyByExample.Forcing.OrbitTower.Transport
public import TopologyByExample.Forcing.OrbitTower.Result
import TopologyByExample.Forcing.OrbitTower.Rotation
import TopologyByExample.Forcing.OrbitTower.Schedule
import TopologyByExample.Forcing.Combinatorics.AxiomsCardinal

/-!
# Choosing the permutations and then the promises

First choose a bound for every stage label. Include the function of
these bounds in all the elementary submodels. This determines the sets
of heights, the permutations of labels and the table on conditions.
Only then do we attach actual names to the labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel Orbit

variable {M : CTM.{u}} {p : Plan M} {D : MixedTower.Code.{u}} {B : Book M}
  {R H π X z j β : ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "κ" => aleph2In M.carrier

/-- The permutations used in the table on finite support conditions. -/
abbrev perms (p : Plan M) (g β : ZFSet.{u}) :=
  labels M.carrier p.π p.e p.C p.Y β g

private theorem shifts (p : Plan M) (hc : ∀ β ∈ κ, apply p.C β ⊆ W) :
    Shifts M.carrier p.A p.C (perms p) where
  mem := p.table.mem
  sets := p.layout.sets
  sub := hc
  point _ hg _ hp := p.table.point hg hp
  support _ hg _ hp := p.table.support hg hp
  value _ hg _ hp _ h := p.table.value hg hp h
  func _ hg := p.layout.func hg
  top _ hg := p.layout.top hg
  id _ hp := p.table.id p.layout hp
  mul _ hg _ hh _ hp := p.table.mul p.layout hg hp hh
  fixed _ hg _ hp := p.table.fixed p.layout hg hp
  «prefix» := p.fixed.«prefix»

/-- The stages with tag four are all reserved for translating promises. -/
structure Setup (p : Plan M) (D : MixedTower.Code.{u}) : Prop where
  ok : D.Ok M.carrier
  full : D.Full M.carrier
  zero : ∅ ∉ D.T
  late : ∀ α ∈ κ, ∃ β ∈ D.T, α ∈ β
  stages : dom p.Y = D.T
  reserved : ∀ β ∈ κ, β ∈ D.T ↔ apply p.k β ∉ zfNat 4
  changes : Shifts M.carrier p.A p.C (perms p)
  stable : Stable M.carrier D p.A (perms p)

/-- The tree order is an input, allowing us to reserve a second tree. -/
theorem exists_setup (hg : GCHIn M.carrier) (h : OrbitTree.Start M.carrier R H π X z j) :
    ∃ (p : Plan M) (D : MixedTower.Code.{u}), p.R = R ∧ Setup p D := by
  obtain ⟨F, U, k, c, T, hl, ht, htκ, ht₀, hcof, hprev, ht'⟩ := exists_schedule hg
  obtain ⟨D, hd, ok, hf, hx⟩ :=
    MixedTower.exists_code_of_nonzero (gchIn_implies_chIn hg) ht htκ hcof hprev
  obtain ⟨v, r, hn⟩ := exists_numbers (V := M.carrier)
  obtain ⟨b, hb, hrot⟩ := hn.rotations ht
  obtain ⟨C, hc, hcf, hfix⟩ := OrbitHulls.exists_sets_for hb hl h
  have hcs (β) (hβ : β ∈ κ) : apply C β ⊆ W :=
    ((mem_powersetIn aleph1In_mem).mp (apply_mem_codomain hcf hβ)).2
  obtain ⟨Y, hy, ha, hbound, hmove⟩ := hrot _ hc fun β hβ ↦ hcs β (htκ hβ)
  obtain ⟨e, he⟩ := OrbitProduct.exists_codes M.carrier
  obtain ⟨L, hL⟩ := OrbitSelection.exists_list M.carrier
  have l : Layout M.carrier R H π X z j e C Y := ⟨h, he, hc, ha⟩
  obtain ⟨A, hA⟩ := l.table
  let p : Plan M := ⟨R, H, π, X, z, j, e, C, Y, A, F, U, k, c, L,
    hg, l, hA, hl, hfix l hbound hA, hL⟩
  have hs := shifts p hcs
  have hr : Rotates M.carrier D.T v p.C (perms p) := by
    rw [hd]
    intro β hβ g h₁ a h₂ ξ h₃ d h₄
    have hpos : β ≠ ∅ := fun h₀ ↦ ht₀ (h₀ ▸ hβ)
    have hY : β ∈ dom p.Y := hy.symm ▸ hβ
    rw [perms, labels_local hpos hY]
    exact hmove β hβ g h₁ a h₂ ξ h₃ d h₄
  rw [← hd] at hx
  obtain ⟨D', hd', ok', hf', hs'⟩ := exists_stable ok hf hx hn hs hr
  have ht'' := hd'.trans hd
  exact ⟨p, D', rfl, ok', hf', ht''.symm ▸ ht₀, ht''.symm ▸ hcof, hy.trans ht''.symm,
    ht''.symm ▸ ht', hs, hs'⟩

end TopologyByExample.Forcing.OrbitTower
