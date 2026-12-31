/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Action
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# Forcing modulo a group of finite flips

In the coarser order a condition can extend any translate of the given
condition. Every antichain in this order was already an antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {I A g h p q C : ZFSet.{u}} {G : Set ZFSet.{u}}

namespace Action

/-- Extension up to translating the weaker condition. -/
@[expose] def rel (P : ForcingPoset V) (I A C p q : ZFSet.{u}) : Prop :=
  ∃ g ∈ finSubsetsIn V I, g ⊆ C ∧ P.Le p (apply (apply A g) q)

theorem rel_of_le (a : Action P I A) (hle : P.Le p q) : rel P I A C p q :=
  ⟨∅, empty_mem_finSubsetsIn a.indices, ZFSet.empty_subset C, by rwa [a.id q hle.mem_right]⟩

theorem rel_trans (a : Action P I A) {r : ZFSet.{u}} (hr : r ∈ P.P)
    (hpq : rel P I A C p q) (hqr : rel P I A C q r) : rel P I A C p r := by
  obtain ⟨g, hg, hgc, hpq⟩ := hpq
  obtain ⟨h, hh, hhc, hqr⟩ := hqr
  refine ⟨_, add_fin a.indices hg hh, add_sub hgc hhc, ?_⟩
  rw [← a.mul g hg h hh _ hr]
  exact hpq.trans (a.mono g hg _ _ hqr)

/-- On the same carrier, order the orbits under the finite subsets of `C`. -/
@[expose] def preorder (a : Action P I A) (hc : C ∈ V) : ForcingPoset V where
  P := P.P
  le := ZFSet.pairSep (rel P I A C) P.P P.P
  one := P.one
  P_mem := P.P_mem
  le_mem := by
    have := P.le_mem
    have := a.table
    have := finSubsetsIn_mem a.indices
    exact pairSep_mem (by unfold rel ForcingPoset.Le; zfdef) P.P_mem P.P_mem
  one_mem := P.one_mem
  one_mem_P := P.one_mem_P
  le_subset := by
    intro z hz
    obtain ⟨p, hp, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl := fun _ hp ↦ pair_mem_pairSep.mpr ⟨hp, hp, a.rel_of_le (.refl hp)⟩
  le_trans := by
    intro p q r h h'
    obtain ⟨hp, -, h⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hr, h'⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, a.rel_trans hr h h'⟩
  le_one := fun _ hp ↦ pair_mem_pairSep.mpr ⟨hp, P.one_mem_P, a.rel_of_le (P.le_one _ hp)⟩

theorem le_iff (a : Action P I A) {hc : C ∈ V} :
    (a.preorder hc).Le p q ↔ p ∈ P.P ∧ q ∈ P.P ∧ rel P I A C p q := pair_mem_pairSep

theorem coarsen (a : Action P I A) {hc : C ∈ V} (hp : P.Le p q) :
    (a.preorder hc).Le p q :=
  a.le_iff.mpr ⟨hp.mem_left, hp.mem_right, a.rel_of_le hp⟩

theorem ccc (a : Action P I A) (hc : C ∈ V) (h : HasCCC V P) :
    HasCCC V (a.preorder hc) := by
  intro D hd hD
  refine h D hd ⟨hD.1, fun p hp q hq hn ↦ ?_⟩
  rintro ⟨r, hr, h₁, h₂⟩
  exact hD.2 p hp q hq hn ⟨r, hr, a.coarsen h₁, a.coarsen h₂⟩

end Action

end TopologyByExample.Forcing.Orbit
