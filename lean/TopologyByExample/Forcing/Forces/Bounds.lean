/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Entries
public import TopologyByExample.Forcing.Logic.ForcedPowerset
public import TopologyByExample.Forcing.Logic.ForcedCollection

/-!
# Bounds for admitted ground names

Ordinary and symmetric forcing use the same bounds. Thin names
are covered by a ground power set. For the Collection bound we
collect arbitrary witnesses over a set of child-condition pairs
before using the covering property of the name domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace IsNameDomain

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {H : ZFSet.{u} → Prop} (D : IsNameDomain P H)

theorem entries_cut : D.entries.Cuts := by
  intro a φ ρ
  let ν := D.nameClass.raw ρ
  have hm : ∀ i, ν i ∈ M := fun i ↦ (ρ i).property.1
  have hh : ∀ i, H (ν i) := fun i ↦ (ρ i).property.2
  let b : D.semantics.Name := ⟨sepName P H a.val φ ν,
    sepName_mem P D.definable a.property.1 φ hm, D.cut a.property.1 a.property.2 φ ν hm hh⟩
  refine ⟨b, fun p x ↦ (D.active_iff p x b).trans ?_⟩
  rw [D.active_iff, D.nameClass.force_iff, D.nameClass.raw_cons]
  constructor
  · rintro ⟨t, _, ht, hpt⟩
    obtain ⟨⟨s, hs, he, hts⟩, hf⟩ := entry_sepName.mp ht
    exact ⟨⟨s, hs, he, hpt.trans hts⟩, hf.mono hpt⟩
  rintro ⟨he, hf⟩
  exact ⟨p.val, p.property, entry_sepName.mpr ⟨he, hf⟩, .refl p.property⟩

theorem cover_members {B : ZFSet.{u}} (hb : B ∈ M) :
    ∃ b : D.semantics.Name, ∀ y : D.semantics.Name, y.val ∈ B →
      ∀ p, D.semantics.mem p y b := by
  obtain ⟨b, hm, hh, he⟩ :=
    D.cover (sep_mem_of_definable D.definable hb) fun _ h ↦ (ZFSet.mem_sep.mp h).2
  refine ⟨⟨b, hm, hh⟩, fun y hy p ↦ ?_⟩
  exact ((D.active_iff p y _).mpr ⟨_, P.one_mem_P,
    he _ (ZFSet.mem_sep.mpr ⟨hy, y.property.2⟩), P.le_one _ p.property⟩).mem

theorem entries_subsets : D.entries.BoundsSubsets := by
  intro a
  have hprod := prod_mem (dom_mem a.property.1) P.P_mem
  obtain ⟨b, hb⟩ := D.cover_members (powersetIn_mem hprod)
  refine ⟨b, fun y hy ↦ hb y ((mem_powersetIn hprod).mpr ⟨y.property.1, ?_⟩)⟩
  intro z hz
  obtain ⟨x, s, rfl, hs, _⟩ := isName_iff.mp (D.name _ y.property.1 y.property.2) z hz
  have hx := mem_dom.mpr ⟨s, hz⟩
  let u : D.semantics.Name :=
    ⟨x, trans (dom_mem y.property.1) hx, D.child y.property.1 y.property.2 hx⟩
  have hk := (D.active_iff ⟨s, hs⟩ u y).mpr ⟨s, hs, hz, .refl hs⟩
  exact ZFSet.pair_mem_prod.mpr ⟨D.child_dom (hy u hk.child), hs⟩

theorem entries_witnesses : D.entries.BoundsWitnesses := by
  intro a φ ρ
  let ν := D.nameClass.raw ρ
  have hn : ∀ i, ν i ∈ M := fun i ↦ (ρ i).property.1
  let R := fun z η ↦ H η ∧ ∃ σ ∈ dom a.val, ∃ p ∈ P.P, z = ZFSet.pair σ p ∧
    ForcesOver P H φ p (envCons σ (envCons η ν))
  have hd := D.definable
  have hf := definable3_forcesOver P hd φ hn
  have hp := P.P_mem
  have hdom := dom_mem a.property.1
  have hr : Definable2 M R := by unfold R; zfdef [hd, hf]
  obtain ⟨B, hB, hc⟩ := collect_partial hr (prod_mem hdom hp)
  obtain ⟨b, hb⟩ := D.cover_members hB
  refine ⟨b, ?_⟩
  rintro x hx p ⟨y, hy⟩
  have he := (D.nameClass.force_iff p _ _).mp hy
  rw [D.nameClass.raw_cons, D.nameClass.raw_cons] at he
  have hx' := D.child_dom hx
  obtain ⟨z, hz, hh, _, _, _, _, hpair, hz'⟩ :=
    hc _ (ZFSet.pair_mem_prod.mpr ⟨hx', p.property⟩)
      ⟨y.val, y.property.1, y.property.2, x.val, hx', p.val, p.property, rfl, he⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
  let u : D.semantics.Name := ⟨z, trans hB hz, hh⟩
  refine ⟨u, hb u hz p, (D.nameClass.force_iff p φ _).mpr ?_⟩
  rw [D.nameClass.raw_cons, D.nameClass.raw_cons]
  exact hz'

end IsNameDomain

end TopologyByExample.Forcing
