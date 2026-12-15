/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularPredicate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Bounding possible labels by the chain condition

Choose one condition per label inside the model by minimizing an ordinal
index in a fixed enumeration. If compatible conditions always have the
same label, this defines an injection onto an antichain. The argument
abstracts the selection step of the cardinal preservation proof.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Uniformize a definable relation on two sets in the model by choosing
the first witness for each argument in an ordinal enumeration. -/
theorem select_rel {X Y : ZFSet.{u}} (hx : X ∈ M) (hy : Y ∈ M)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 M R)
    (hex : ∀ x ∈ X, ∃ y ∈ Y, R x y) :
    ∃ g ∈ M, ZFSet.IsFunc X Y g ∧ ∀ x y, ZFSet.pair x y ∈ g → R x y := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  obtain ⟨γ, hγ, ho, e, he, hf, hs⟩ := TransitiveModel.choice hy
  let first (x y : ZFSet.{u}) := R x y ∧ ∃ i ∈ γ, ZFSet.pair i y ∈ e ∧
    ∀ j ∈ i, ∀ z ∈ Y, ZFSet.pair j z ∈ e → ¬ R x z
  have hd : Definable2 M first :=
    (hr.and (DefinablePred.bex_const ht hγ
      ((Delta0Pred.pair_mem_const ht hn he 0 2).toDefinable.and
        (DefinablePred.ball ht 0 (DefinablePred.ball_const ht hy
          ((Delta0Pred.pair_mem_const ht hn he 1 0).toDefinable.imp
            (hr.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not)))))).of_iff fun _ _ ↦ by
      simp only [first, Function.comp_apply, envCons_zero, envCons_succ]
  let g := ZFSet.sep (fun t ↦ ∃ x ∈ X, ∃ y ∈ Y, t = ZFSet.pair x y ∧ first x y)
    (ZFSet.prod X Y)
  have hg : g ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const ht hx (DefinablePred.bex_const ht hy
      ((Delta0Pred.isPair ht hn 1 0 2).toDefinable.and
        (hd.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ ↦ by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hx hy)
  have hm {x y} (h : ZFSet.pair x y ∈ g) : first x y := by
    obtain ⟨_, _, _, _, _, heq, hf'⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact hf'
  refine ⟨g, hg, ⟨ZFSet.sep_subset, fun x hX ↦ ?_⟩, fun _ _ h ↦ (hm h).1⟩
  let D : Set ZFSet.{u} := {i | i ∈ γ ∧ ∃ y ∈ Y, ZFSet.pair i y ∈ e ∧ R x y}
  have hdne : D.Nonempty := by
    obtain ⟨y, hY, hR⟩ := hex x hX
    obtain ⟨i, hi, hey⟩ := hs y hY
    exact ⟨i, hi, y, hY, hey, hR⟩
  let wf := InvImage.wf ZFSet.rank (wellFounded_lt (α := Ordinal.{u}))
  let i := WellFounded.min wf D hdne
  have hi : i ∈ D := WellFounded.min_mem wf D hdne
  obtain ⟨y, hY, hey, hR⟩ := hi.2
  have hmin : ∀ j ∈ i, ∀ z ∈ Y, ZFSet.pair j z ∈ e → ¬ R x z :=
    fun j hj z hz hez hrz ↦ WellFounded.not_lt_min wf D
      (show j ∈ D from ⟨ho.isTransitive _ hi.1 hj, z, hz, hez, hrz⟩) (ZFSet.rank_lt_of_mem hj)
  refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hX, hY⟩, x, hX, y, hY,
    rfl, hR, i, hi.1, hey, hmin⟩, fun z hz ↦ ?_⟩
  obtain ⟨hrz, j, hj, hez, hmin'⟩ := hm hz
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hj) (ho.mem hi.1) with hlt | h | hgt
  · exact (hmin j hlt z (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hz)).2 hez hrz).elim
  · rw [h] at hez
    exact (isFunction_of_isFunc hf).2 i z y hez hey
  · exact (hmin' i hgt y hY hey hR).elim

/-- Labels determined by compatible conditions inject into the first
uncountable ordinal when the forcing satisfies the ℵ₂ chain condition. -/
theorem bound_by_cc (poset : ForcingPoset M) (cc : HasAleph2CC M poset)
    {X : ZFSet.{u}} (hx : X ∈ M) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable2 M R) (hex : ∀ x ∈ X, ∃ p ∈ poset.P, R x p)
    (uniq : ∀ x ∈ X, ∀ y ∈ X, ∀ p ∈ poset.P, ∀ q ∈ poset.P,
      R x p → R y q → poset.Compat p q → x = y) :
    HasInjectionIn M X (aleph1In M) := by
  obtain ⟨g, hg, hf, hs⟩ := select_rel hx poset.P_mem hr hex
  have fn := isFunction_of_isFunc hf
  have hcomp {x y p q} (h : ZFSet.pair x p ∈ g) (h' : ZFSet.pair y q ∈ g) :
      poset.Compat p q → x = y := by
    obtain ⟨hx, hp⟩ := ZFSet.pair_mem_prod.mp (hf.1 h)
    obtain ⟨hy, hq⟩ := ZFSet.pair_mem_prod.mp (hf.1 h')
    exact uniq x hx y hy p hp q hq (hs _ _ h) (hs _ _ h')
  have hi : IsInjection X (ran g) g := by
    refine ⟨?_, fun x _ y _ p _ h h' ↦ hcomp h h' ?_⟩
    · rw [← dom_eq_of_isFunc hf]
      exact fn.isFunc_dom_ran
    · have hp := (ZFSet.pair_mem_prod.mp (hf.1 h)).2
      exact ⟨p, hp, poset.le_refl _ hp, poset.le_refl _ hp⟩
  have ha : poset.IsAntichain (ran g) := by
    constructor
    · intro p hp
      obtain ⟨x, h⟩ := mem_ran.mp hp
      exact (ZFSet.pair_mem_prod.mp (hf.1 h)).2
    intro p hp q hq hne hc
    obtain ⟨x, h⟩ := mem_ran.mp hp
    obtain ⟨y, h'⟩ := mem_ran.mp hq
    rw [← hcomp h h' hc] at h'
    exact hne (fn.2 x p q h h')
  exact hasInjectionIn_trans hx (ran_mem hg) aleph1In_mem ⟨g, hg, hi⟩
    (cc (ran g) (ran_mem hg) ha)

assert_standard_axioms bound_by_cc

end TopologyByExample.Forcing.Singular
