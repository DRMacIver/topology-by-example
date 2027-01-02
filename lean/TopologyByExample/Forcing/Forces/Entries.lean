/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Interpretation
public import TopologyByExample.Forcing.Logic.ForcedUnions

/-!
# Active entries of the ground names

The portable generators of a name are its immediate subnames
with a label compatible with the condition in the required
direction. All information about pairs and labels is confined to
this comparison.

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

/-- Immediate subnames with their labels, restricted to the admitted domain. -/
abbrev entries : D.semantics.Presentation :=
  NameModel.fromGraph D.hereditary D.nameClass.inhabited

theorem active_iff (p : P.order.Condition) (x a : D.semantics.Name) :
    D.entries.active p x a ↔
      ∃ s ∈ P.P, ZFSet.pair x.val s ∈ a.val ∧ P.Le p.val s :=
  ⟨fun ⟨s, h, hs⟩ ↦ ⟨s.val, s.property, h, hs⟩,
    fun ⟨s, hs, h, he⟩ ↦ ⟨⟨s, hs⟩, h, he⟩⟩

theorem child_dom {x a : D.semantics.Name} (h : D.entries.Child x a) :
    x.val ∈ dom a.val := by
  obtain ⟨p, hp⟩ := h
  obtain ⟨s, _, hs, _⟩ := (D.active_iff p x a).mp hp
  exact mem_dom.mpr ⟨s, hs⟩

theorem entries_wf : WellFounded D.entries.Child :=
  WellFounded.intro fun x =>
    NameModel.acc_fromGraph D.hereditary D.nameClass.inhabited x (P.accessible x.val)

theorem forces_extensionality (p : P.order.Condition) :
    D.semantics.Forces p zfcExtensionality :=
  NameGraph.Hereditary.extensionality D.hereditary D.nameClass.inhabited p

theorem entries_pair : D.entries.Pairs := by
  intro a b
  let c : D.semantics.Name :=
    ⟨upairName P.one a.val b.val, upair_mem (pair_mem a.property.1 P.one_mem)
      (pair_mem b.property.1 P.one_mem), D.pair a.property.1 a.property.2
        b.property.1 b.property.2⟩
  refine ⟨c, fun p x ↦ (D.active_iff p x c).trans ?_⟩
  constructor
  · rintro ⟨s, _, he, _⟩
    rcases ZFSet.mem_pair.mp he with h | h
    · exact .inl (Subtype.ext (ZFSet.pair_inj.mp h).1)
    exact .inr (Subtype.ext (ZFSet.pair_inj.mp h).1)
  rintro (rfl | rfl)
  · exact ⟨_, P.one_mem_P, ZFSet.mem_pair.mpr (.inl rfl), P.le_one _ p.property⟩
  exact ⟨_, P.one_mem_P, ZFSet.mem_pair.mpr (.inr rfl), P.le_one _ p.property⟩

theorem entries_union : D.entries.Unions := by
  intro a
  let b : D.semantics.Name :=
    ⟨unionName P a.val, unionName_mem P a.property.1, D.union a.property.1 a.property.2⟩
  refine ⟨b, fun p x ↦ (D.active_iff p x b).trans ?_⟩
  constructor
  · rintro ⟨t, _, ht, hpt⟩
    obtain ⟨y, s, r, hy, hx, hs, hr⟩ := entry_unionName.mp ht
    have he := mem_dom.mpr ⟨s, hy⟩
    let z : D.semantics.Name :=
      ⟨y, trans (dom_mem a.property.1) he, D.child a.property.1 a.property.2 he⟩
    exact ⟨z, (D.active_iff _ _ _).mpr ⟨_, hs.mem_right, hy, hpt.trans hs⟩,
      (D.active_iff _ _ _).mpr ⟨_, hr.mem_right, hx, hpt.trans hr⟩⟩
  rintro ⟨y, hy, hx⟩
  obtain ⟨s, _, he, hs⟩ := (D.active_iff _ _ _).mp hy
  obtain ⟨r, _, hf, hr⟩ := (D.active_iff _ _ _).mp hx
  exact ⟨p.val, p.property, entry_unionName.mpr ⟨y.val, s, r, he, hf, hs, hr⟩, .refl p.property⟩

end IsNameDomain

end TopologyByExample.Forcing
