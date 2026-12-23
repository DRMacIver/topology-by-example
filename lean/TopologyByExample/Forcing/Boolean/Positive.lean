/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Internal
public import TopologyByExample.Forcing.Layer016

/-!
# Forcing with the positive part of the internal Boolean completion

The carrier, order and canonical map into the positive part are sets in the
ground model. The map is defined on preorders, without separativity or
antisymmetry assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
variable {p q s t : ZFSet.{u}}

/-- The set of internal Boolean values, in the ground model. -/
def regularCodes : ZFSet.{u} :=
  ZFSet.sep (fun s => s = P.hull s) (powersetIn M P.P)

theorem regularCodes_mem : P.regularCodes ∈ M :=
  sep_mem_of_definable (P := fun s => s = P.hull s)
    (P.delta0_eq_hull 0 0).toDefinable (powersetIn_mem P.P_mem)

theorem mem_regularCodes :
    s ∈ P.regularCodes ↔ ∃ a ∈ P.completion, P.openCode a = s := by
  rw [regularCodes, ZFSet.mem_sep, mem_powersetIn P.P_mem]
  constructor
  · rintro ⟨⟨hs, _⟩, h⟩
    exact ⟨_, P.generatedValue_mem hs, (P.openCode_generatedValue s).trans h.symm⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨⟨ha, openCode_subset _⟩, (hull_openCode _).symm⟩

/-- The nonzero internal Boolean values. -/
def positive : ZFSet.{u} :=
  ZFSet.sep (fun s => ∃ p ∈ P.P, p ∈ s) P.regularCodes

theorem positive_mem : P.positive ∈ M :=
  sep_mem_of_definable (P := fun s => ∃ p ∈ P.P, p ∈ s)
    (Delta0Pred.bex_const TransitiveModel.trans P.P_mem
      (Delta0Pred.mem TransitiveModel.nonempty 0 1)).toDefinable P.regularCodes_mem

theorem mem_positive :
    s ∈ P.positive ↔ ∃ a ∈ P.completion, a ≠ ⊥ ∧ P.openCode a = s := by
  rw [positive, ZFSet.mem_sep, mem_regularCodes]
  constructor
  · rintro ⟨⟨a, ha, rfl⟩, p, hp, hpa⟩
    exact ⟨a, ha, RO.ne_bot_iff.mpr ⟨_, (mem_openCode hp).mp hpa⟩, rfl⟩
  · rintro ⟨a, ha, hne, rfl⟩
    obtain ⟨p, hp⟩ := RO.ne_bot_iff.mp hne
    exact ⟨⟨a, ha, rfl⟩, _, (OrderDual.ofDual p).property,
      (mem_openCode (OrderDual.ofDual p).property).mpr hp⟩

theorem positive_subset (hs : s ∈ P.positive) : s ⊆ P.P := by
  obtain ⟨a, _, _, rfl⟩ := P.mem_positive.mp hs
  exact openCode_subset _

theorem positive_top : P.P ∈ P.positive :=
  P.mem_positive.mpr ⟨⊤, BooleanSubalgebra.top_mem,
    RO.ne_bot_iff.mpr ⟨P.cond _ P.one_mem_P, RO.mem_top _⟩, P.openCode_top⟩

theorem positive_rel :
    ZFSet.pair s t ∈ ZFSet.pairSep (· ⊆ ·) P.positive P.positive ↔
      s ∈ P.positive ∧ t ∈ P.positive ∧ s ⊆ t := by
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨a, ha, b, hb, he, hab⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, hab⟩
  · rintro ⟨hs, ht, h⟩
    exact ⟨s, hs, t, ht, rfl, h⟩

/-- The positive part of the Boolean completion, as a forcing poset in the same model. -/
def booleanPoset : ForcingPoset M where
  P := P.positive
  le := ZFSet.pairSep (· ⊆ ·) P.positive P.positive
  one := P.P
  P_mem := P.positive_mem
  le_mem := pairSep_mem (P := (· ⊆ ·))
    (Delta0Pred.subset TransitiveModel.trans TransitiveModel.nonempty 0 1).toDefinable
    P.positive_mem P.positive_mem
  one_mem := P.P_mem
  one_mem_P := P.positive_top
  le_subset := by
    intro _ h
    obtain ⟨a, ha, b, hb, rfl, _⟩ := ZFSet.mem_pairSep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun _ hs => P.positive_rel.mpr ⟨hs, hs, fun _ h => h⟩
  le_trans := by
    intro s t u hst htu
    obtain ⟨hs, _, h⟩ := P.positive_rel.mp hst
    obtain ⟨_, hu, h'⟩ := P.positive_rel.mp htu
    exact P.positive_rel.mpr ⟨hs, hu, fun _ hx => h' (h hx)⟩
  le_one := fun _ hs => P.positive_rel.mpr ⟨hs, P.positive_top, P.positive_subset hs⟩

theorem boolean_le : P.booleanPoset.Le s t ↔
    s ∈ P.positive ∧ t ∈ P.positive ∧ s ⊆ t := P.positive_rel

/-- Image of a condition under the canonical map. -/
def basicOpen (p : ZFSet.{u}) := P.hull {p}

variable {P}

theorem basicOpen_eq (hp : p ∈ P.P) :
    P.basicOpen p = P.openCode (RO.principal (P.cond p hp)) := by
  rw [basicOpen, ← openCode_generatedValue, generatedValue_singleton hp]

theorem basicOpen_mem (hp : p ∈ P.P) : P.basicOpen p ∈ P.positive :=
  P.mem_positive.mpr ⟨_, principal_mem_completion hp, RO.principal_ne_bot _,
    (basicOpen_eq hp).symm⟩

theorem mem_basicOpen (hp : p ∈ P.P) : p ∈ P.basicOpen p := by
  rw [basicOpen_eq hp, mem_openCode hp]
  exact RO.mem_principal _

theorem basicOpen_le_iff (hp : p ∈ P.P) (hs : s ∈ P.positive) :
    P.booleanPoset.Le (P.basicOpen p) s ↔ p ∈ s := by
  obtain ⟨a, _, _, rfl⟩ := P.mem_positive.mp hs
  rw [P.boolean_le, and_iff_right (basicOpen_mem hp), and_iff_right hs, basicOpen_eq hp,
    openCode_subset_iff, RO.principal_le_iff, mem_openCode hp]

theorem basicOpen_mono (h : P.Le p q) :
    P.booleanPoset.Le (P.basicOpen p) (P.basicOpen q) := by
  rw [basicOpen_le_iff h.mem_left (basicOpen_mem h.mem_right), basicOpen_eq h.mem_right]
  exact openCode_down ((basicOpen_eq h.mem_right) ▸ mem_basicOpen h.mem_right) h

theorem basicOpen_dense (hs : s ∈ P.positive) :
    ∃ p ∈ P.P, P.booleanPoset.Le (P.basicOpen p) s := by
  obtain ⟨p, hp, hps⟩ := (ZFSet.mem_sep.mp hs).2
  exact ⟨p, hp, (basicOpen_le_iff hp hs).mpr hps⟩

theorem basicOpen_one (P : ForcingPoset M) : P.basicOpen P.one = P.P := by
  rw [basicOpen_eq P.one_mem_P, ← P.openCode_top]
  exact congrArg P.openCode (top_unique (RO.le_iff.mpr fun p _ =>
    RO.mem_of_le (show p ≤ P.cond _ P.one_mem_P from P.le_one _ (OrderDual.ofDual p).property)
      (RO.mem_principal _)))

theorem basicOpen_compat (hp : p ∈ P.P) (hq : q ∈ P.P)
    (h : P.booleanPoset.Compat (P.basicOpen p) (P.basicOpen q)) : P.Compat p q := by
  obtain ⟨s, hs, hsp, hsq⟩ := h
  obtain ⟨r, hr, hrs⟩ := basicOpen_dense hs
  have hrp := (P.boolean_le.mp (hrs.trans hsp)).2.2
  have hrq := (P.boolean_le.mp (hrs.trans hsq)).2.2
  rw [basicOpen_eq hr, basicOpen_eq hp, openCode_subset_iff] at hrp
  rw [basicOpen_eq hr, basicOpen_eq hq, openCode_subset_iff] at hrq
  obtain ⟨t, ht, ht'⟩ := RO.inf_principal_ne_bot.mp
    (fun he => RO.principal_ne_bot _ (bot_unique ((le_inf hrp hrq).trans he.le)))
  exact ⟨_, (OrderDual.ofDual t).property, ht, ht'⟩

end ForcingPoset

end TopologyByExample.Forcing
