/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Recursion
public import TopologyByExample.Forcing.Names.Basic
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Poset.Basic

/-!
# Names for elements of the ground model

The canonical name of a set of the ground model, defined by recursion on `∈`, and the canonical name
of the generic filter.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- The step function for check names: given `r = { (y, y̌) | y ∈ x }`, return
`{ ⟨y̌, one⟩ | y ∈ x }`. -/
def checkStep (one : ZFSet.{u}) (_x r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (ran r) {one}

/-- Canonical check name `x̌` for a ground-model set `x`, using top condition `one`. -/
def check (one : ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (checkStep one) x

theorem mem_check {one x z : ZFSet.{u}} :
    z ∈ check one x ↔ ∃ y ∈ x, z = ZFSet.pair (check one y) one := by
  rw [check, wfRec_eq, checkStep, ZFSet.mem_prod]
  constructor
  · rintro ⟨a, ha, b, hb, rfl⟩
    rw [ZFSet.mem_singleton] at hb
    obtain ⟨y, hy⟩ := mem_ran.mp ha
    obtain ⟨y', hy'x, hpair⟩ := mem_wfRecGraph.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    exact ⟨y, hy'x, hb ▸ rfl⟩
  · rintro ⟨y, hyx, rfl⟩
    exact ⟨check one y, mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hyx, rfl⟩⟩,
      one, ZFSet.mem_singleton.mpr rfl, rfl⟩

theorem isName_check {P one : ZFSet.{u}} (hone : one ∈ P) (x : ZFSet.{u}) :
    IsName P (check one x) := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    rw [isName_iff]
    intro z hz
    obtain ⟨y, hyx, rfl⟩ := mem_check.mp hz
    exact ⟨check one y, one, rfl, hone, ih y hyx⟩

theorem definable3_checkStep {M : Set ZFSet.{u}} [TransitiveModel M]
    {one : ZFSet.{u}} (hone : one ∈ M) :
    Definable3 M (fun x r y => y = checkStep one x r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1 : DefinablePred M (fun ρ =>
      ∀ z ∈ ρ 2, ∃ p ∈ ρ 1, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ b ∈ v,
        p = ZFSet.pair a b ∧ z = ZFSet.pair b one) :=
    (Delta0Pred.ball hTrans 2
      (Delta0Pred.bex hTrans 2
        (Delta0Pred.bex hTrans 0
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 2
              (Delta0Pred.bex hTrans 0
                ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                  ((Delta0Pred.isPair hTrans hNe 1 0 6).spec hone)))))))).toDefinable
  have h2 : DefinablePred M (fun ρ =>
      ∀ p ∈ ρ 1, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ b ∈ v,
        p = ZFSet.pair a b → ZFSet.pair b one ∈ ρ 2) :=
    (Delta0Pred.ball hTrans 1
      (Delta0Pred.ball hTrans 0
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 2
            (Delta0Pred.ball hTrans 0
              ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                ((Delta0Pred.pair_mem hTrans hNe 1 0 8).spec hone))))))).toDefinable
  refine (h1.and h2).of_iff fun ρ _ => ?_
  unfold checkStep
  constructor
  · rintro ⟨hfwd, hbwd⟩
    ext z
    rw [ZFSet.mem_prod]
    constructor
    · intro hzy
      obtain ⟨p, hpr, _, _, a, _, _, _, b, _, hpeq, rfl⟩ := hfwd z hzy
      exact ⟨b, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, one, ZFSet.mem_singleton.mpr rfl, rfl⟩
    · rintro ⟨b, hbr, c, hc, rfl⟩
      rw [ZFSet.mem_singleton] at hc
      obtain ⟨a, ha⟩ := mem_ran.mp hbr
      exact hc ▸ hbwd (ZFSet.pair a b) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
        (ZFSet.mem_singleton.mpr rfl) {a, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
        (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
  · intro heq
    refine ⟨fun z hzy => ?_, fun p hpr _ _ a _ _ _ b _ hpeq => ?_⟩
    · rw [heq, ZFSet.mem_prod] at hzy
      obtain ⟨b, hbr, c, hc, rfl⟩ := hzy
      rw [ZFSet.mem_singleton] at hc
      obtain ⟨a, ha⟩ := mem_ran.mp hbr
      exact ⟨ZFSet.pair a b, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
        ZFSet.mem_singleton.mpr rfl, {a, b}, ZFSet.mem_pair.mpr (Or.inr rfl), b,
        ZFSet.mem_pair.mpr (Or.inr rfl), rfl, hc ▸ rfl⟩
    · rw [heq, ZFSet.mem_prod]
      exact ⟨b, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, one, ZFSet.mem_singleton.mpr rfl, rfl⟩

theorem check_mem {M : Set ZFSet.{u}} [TransitiveModel M] {one x : ZFSet.{u}}
    (hone : one ∈ M) (hx : x ∈ M) : check one x ∈ M :=
  wfRec_mem
    (fun _ _ _ hr => TransitiveModel.prod_mem (ran_mem hr) (TransitiveModel.singleton_mem hone))
    (definable3_checkStep hone) hx

theorem definable2_check {M : Set ZFSet.{u}} [TransitiveModel M] {one : ZFSet.{u}}
    (hone : one ∈ M) : Definable2 M (fun x y => y = check one x) :=
  wfRec_definable
    (fun _ _ _ hr => TransitiveModel.prod_mem (ran_mem hr) (TransitiveModel.singleton_mem hone))
    (definable3_checkStep hone)

/-- Check names of definable terms are definable terms. -/
theorem DefTerm.check {M : Set ZFSet.{u}} [TransitiveModel M] {one : ZFSet.{u}}
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hone : one ∈ M) (ht : DefTerm M t) :
    DefTerm M fun ρ ↦ Forcing.check one (t ρ) :=
  .app1 ((definable2_check hone).reindex (fun | 0 => 1 | _ => 0)) (fun _ ↦ check_mem hone) ht

macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine DefTerm.check (by assumption) ?_)

/-- Canonical name `Ġ = { ⟨p̌, p⟩ | p ∈ P }` for the generic filter `G`. -/
def gDot (P one : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun p : P => ZFSet.pair (check one p.val) p.val)

theorem mem_gDot {P one z : ZFSet.{u}} :
    z ∈ gDot P one ↔ ∃ p ∈ P, z = ZFSet.pair (check one p) p := by
  unfold gDot
  rw [ZFSet.mem_range]
  exact ⟨fun ⟨⟨p, hp⟩, h⟩ => ⟨p, hp, h.symm⟩, fun ⟨p, hp, h⟩ => ⟨⟨p, hp⟩, h.symm⟩⟩

theorem isName_gDot {P one : ZFSet.{u}} (hone : one ∈ P) : IsName P (gDot P one) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨p, hpP, rfl⟩ := mem_gDot.mp hz
  exact ⟨check one p, p, rfl, hpP, isName_check hone p⟩

theorem gDot_mem {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M) :
    gDot poset.P poset.one ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hDef : Definable2 M (fun p z => z = ZFSet.pair (check poset.one p) p) := by
    have h1 : DefinablePred M (fun ρ =>
        ∃ c ∈ M, c = check poset.one (ρ 0) ∧ ρ 1 = ZFSet.pair c (ρ 0)) :=
      DefinablePred.ex
        (((definable2_check poset.one_mem).reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
          (Delta0Pred.isPair hTrans hNe 0 1 2).toDefinable)
    refine h1.of_iff fun ρ hρ => ?_
    constructor
    · rintro ⟨c, _, rfl, hz⟩
      exact hz
    · intro hz
      exact ⟨check poset.one (ρ 0), check_mem poset.one_mem (hρ 0), rfl, hz⟩
  have hfun : ∀ p ∈ poset.P, ∃! z, z ∈ M ∧ z = ZFSet.pair (check poset.one p) p := by
    intro p hp
    have hpM := hTrans poset.P_mem hp
    exact ⟨ZFSet.pair (check poset.one p) p,
      ⟨TransitiveModel.pair_mem (check_mem poset.one_mem hpM) hpM, rfl⟩,
      fun z ⟨_, hz⟩ => hz⟩
  obtain ⟨b, hbM, hb⟩ := TransitiveModel.replacement_of_definable hDef poset.P_mem hfun
  have heq : gDot poset.P poset.one = b := by
    ext z
    rw [mem_gDot, hb]
    constructor
    · rintro ⟨p, hpP, rfl⟩
      have hpM := hTrans poset.P_mem hpP
      exact ⟨TransitiveModel.pair_mem (check_mem poset.one_mem hpM) hpM, p, hpP, rfl⟩
    · rintro ⟨_, p, hpP, rfl⟩
      exact ⟨p, hpP, rfl⟩
  exact heq ▸ hbM

theorem mem_dom_check_iff {one A π : ZFSet.{u}} :
    π ∈ dom (check one A) ↔ ∃ a ∈ A, π = check one a := by
  rw [mem_dom]
  constructor
  · rintro ⟨p, hp⟩
    obtain ⟨a, ha, hEq⟩ := mem_check.mp hp
    exact ⟨a, ha, (ZFSet.pair_inj.mp hEq).1⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨one, mem_check.mpr ⟨a, ha, rfl⟩⟩

end TopologyByExample.Forcing
