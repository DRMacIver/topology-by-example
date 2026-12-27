/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Functions
public import TopologyByExample.Forcing.Poset.Basic

/-!
# Restricting forcing below a condition

Take the same conditions and order on the cone below a fixed ground
condition. That condition becomes the weakest one. Compatibility in
the cone is compatibility in the original poset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
  {p q r : ZFSet.{u}} {G H : Set ZFSet.{u}}

/-- The ground set of strengthenings of a condition. -/
def coneSet (P : ForcingPoset M) (p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q => P.Le q p) P.P

theorem mem_coneSet : q ∈ P.coneSet p ↔ P.Le q p :=
  mem_sep.trans ⟨And.right, fun he => ⟨he.mem_left, he⟩⟩

theorem coneSet_mem (hp : p ∈ P.P) : P.coneSet p ∈ M :=
  sep_mem_of_definable (P := fun q => P.Le q p)
    ((P.delta0_le 1 0).spec (trans P.P_mem hp)).toDefinable P.P_mem

theorem cone_rel :
    pair q r ∈ pairSep P.Le (P.coneSet p) (P.coneSet p) ↔ P.Le q r ∧ P.Le r p := by
  rw [mem_pairSep]
  constructor
  · rintro ⟨a, _, b, hb, he, hab⟩
    obtain ⟨rfl, rfl⟩ := pair_inj.mp he
    exact ⟨hab, mem_coneSet.mp hb⟩
  · rintro ⟨h, he⟩
    exact ⟨q, mem_coneSet.mpr (h.trans he), r, mem_coneSet.mpr he, rfl, h⟩

/-- The forcing restricted below an actual condition of the given poset. -/
def below (P : ForcingPoset M) {p : ZFSet.{u}} (hp : p ∈ P.P) : ForcingPoset M where
  P := P.coneSet p
  le := pairSep P.Le (P.coneSet p) (P.coneSet p)
  one := p
  P_mem := coneSet_mem hp
  le_mem := pairSep_mem (P.delta0_le 0 1).toDefinable (coneSet_mem hp) (coneSet_mem hp)
  one_mem := trans P.P_mem hp
  one_mem_P := mem_coneSet.mpr (.refl hp)
  le_subset := by
    intro z hz
    obtain ⟨a, ha, b, hb, rfl, _⟩ := mem_pairSep.mp hz
    exact pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl _ hq := cone_rel.mpr ⟨.refl (mem_coneSet.mp hq).mem_left, mem_coneSet.mp hq⟩
  le_trans := by
    intro a b c hab hbc
    obtain ⟨he, hk⟩ := cone_rel.mp hbc
    exact cone_rel.mpr ⟨(cone_rel.mp hab).1.trans he, hk⟩
  le_one _ hq := cone_rel.mpr ⟨mem_coneSet.mp hq, .refl hp⟩

variable (hp : p ∈ P.P)

theorem mem_below : q ∈ (P.below hp).P ↔ P.Le q p := mem_coneSet

theorem below_le : (P.below hp).Le q r ↔ P.Le q r ∧ P.Le r p := cone_rel

theorem below_compat (hq : P.Le q p) (hr : P.Le r p) :
    (P.below hp).Compat q r ↔ P.Compat q r := by
  constructor
  · rintro ⟨t, _, htq, htr⟩
    have ht := ((below_le hp).mp htq).1
    exact ⟨t, ht.mem_left, ht, ((below_le hp).mp htr).1⟩
  · rintro ⟨t, _, htq, htr⟩
    exact ⟨t, (mem_below hp).mpr (htq.trans hq), (below_le hp).mpr ⟨htq, hq⟩,
      (below_le hp).mpr ⟨htr, hr⟩⟩

end TopologyByExample.Forcing.ForcingPoset
