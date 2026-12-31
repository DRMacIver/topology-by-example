/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Trace
public import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.Definability.Choice

/-!
# Countability in corresponding extensions

A bounded formula relating the elements of a set to distinct
natural numbers expresses the existence of a partial enumeration.
A countable member of the submodel has such a relation in the
submodel. The correspondence takes it to one for the corresponding
member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single.Bridge

open TransitiveModel TreePoset PPointLimit NoNewReals
open PartitionTight hiding reals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
variable {C θ K x x' : ZFSet.{u}} (B : Bridge P C θ K G H)

include B

/-- The bounded formula may use the empty set as its only parameter. -/
theorem bounded {s t : List ZFSet.{u}} {R : (ℕ → ZFSet.{u}) → Prop} (hR : BDef {∅} R)
    (hl : List.Forall₂ (Link P K G H) s t) : R (envOfList s) ↔ R (envOfList t) := by
  obtain ⟨R', ν, hd, hν, he⟩ := hR
  let f (n : ℕ) := if n % 2 = 0 then n / 2 else s.length
  have hh (l : List ZFSet.{u}) (h : s.length = l.length) :
      envOfList l ∘ f = interleave (envOfList l) ν := by
    funext n
    have h0 := ZFSet.mem_singleton.mp (hν (n / 2))
    by_cases hn : n % 2 = 0
    · simp [f, interleave, hn]
    · simp [f, interleave, hn, h, envOfList, List.getD, h0]
  rw [he, he, ← hh s rfl, ← hh t hl.length_eq]
  exact B.transfer (hd.reindex f) hl

private def Lists (x g w : ZFSet.{u}) : Prop :=
  (∀ y ∈ x, ∃ n ∈ w, ZFSet.pair y n ∈ g) ∧
    ∀ y ∈ x, ∀ z ∈ x, ∀ n ∈ w, ZFSet.pair y n ∈ g → ZFSet.pair z n ∈ g → y = z

theorem countable (hx : Link P K G H x x') (hc : IsCountableIn (M.extend P B.source).carrier x) :
    IsCountableIn (M.extend P B.target).carrier x' := by
  have hxK := B.mem_left hx
  have hω := B.left.omega_mem hxK
  have hn : ∃ y, y ∈ genericSubmodel P K G := ⟨x, hxK⟩
  obtain ⟨j, hj, hjf, hji⟩ := hc
  obtain ⟨g, hg, h⟩ := exists_mem_model B.left (B.left.prod_mem hxK hω)
    (R := fun g ↦ Lists x g ZFSet.omega) (by unfold Lists; bdef hn) hj hjf.1
    ⟨fun y hy ↦ by
      obtain ⟨n, h, -⟩ := hjf.2 y hy
      exact ⟨n, (ZFSet.pair_mem_prod.mp (hjf.1 h)).2, h⟩, hji⟩
  obtain ⟨g', hg'⟩ := B.image hg
  have hd : BDef ({∅} : ZFSet.{u}) (fun ρ ↦ Lists (ρ 0) (ρ 1) (ρ 2)) := by
    have hn : ∃ y, y ∈ ({∅} : ZFSet.{u}) := ⟨∅, ZFSet.mem_singleton.mpr rfl⟩
    unfold Lists
    bdef hn
  obtain ⟨ht, hu⟩ : Lists x' g' ZFSet.omega :=
    (B.bounded hd (.cons hx (.cons hg' (.cons B.omega .nil)))).mp h
  have hxV := B.right.trans (B.mem_right hx)
  have hgV := B.right.trans (B.mem_right hg')
  obtain ⟨f, hf, hff, hs⟩ := exists_selector_of_definable hxV omega_mem
    (P := fun y n ↦ ZFSet.pair y n ∈ g') (by zfdef) ht
  refine ⟨f, hf, hff, fun y hy z hz n hn hym hzm ↦ hu y hy z hz n hn ?_ ?_⟩
  · rw [← apply_eq_of_mem (isFunction_of_isFunc hff) hym]
    exact hs y hy
  · rw [← apply_eq_of_mem (isFunction_of_isFunc hff) hzm]
    exact hs z hz

end TopologyByExample.Forcing.PointProduct.Single.Bridge
