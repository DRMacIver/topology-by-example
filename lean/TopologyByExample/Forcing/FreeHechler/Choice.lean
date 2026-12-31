/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Definable
import TopologyByExample.Forcing.Iteration.Iterand.Names
import TopologyByExample.Forcing.Boolean.Language
import TopologyByExample.Forcing.Definability.Choice

/-!
# Choosing witnesses for many orders at once

The maximum principle supplies a name for a witness over one order. When the order and
a parameter vary over a set, their names can be collected in a single function of
the ground model. In particular, elementary submodels containing this function have
a witness name at each stage they see.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TreePoset.Uniform

open TransitiveModel

variable {M : CTM.{u}} {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
  ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Choose names simultaneously for all orders with largest condition `∅` and parameters
indexed by triples in `X`. In each generic extension the three arguments are the witness,
the fixed parameter and the generic filter. -/
theorem choose_names (hr : Uniform fun V _ ρ ↦ R V (ρ 0) (ρ 1) (ρ 2)) {X : ZFSet.{u}}
    (hx : X ∈ M.carrier) :
    ∃ A ∈ M.carrier, ∀ (P : ForcingPoset M.carrier), P.one = ∅ → ∀ f ∈ M.carrier,
      ZFSet.pair P.P (ZFSet.pair P.le f) ∈ X →
      (∀ G, ∀ hg : IsGeneric P G, ∃ z ∈ (M.extend P hg).carrier,
        R (M.extend P hg).carrier z f (genericSet P G)) →
      let n := apply A (ZFSet.pair P.P (ZFSet.pair P.le f))
      n ∈ M.carrier ∧ IsName P.P n ∧ ∀ G, ∀ hg : IsGeneric P G,
        R (M.extend P hg).carrier (val G n) f (genericSet P G) := by
  let V := M.carrier
  let names (p f n : ZFSet.{u}) := envCons n (envCons (check ∅ f) fun _ ↦ gDot p ∅)
  let Good (x n : ZFSet.{u}) := ∃ p ∈ V, ∃ l ∈ V, ∃ f ∈ V,
    x = ZFSet.pair p (ZFSet.pair l f) ∧ IsName p n ∧ hr.Forced V p l ∅ (names p f n)
  have hd : Definable2 V Good := by
    have hg : DefTerm V fun ρ ↦ gDot (ρ 2) ∅ :=
      .app1 Iterand.definable_gDot (fun _ ↦ Iterand.gDot_mem_of_mem) (.var 2)
    have h : DefinablePred V fun ρ ↦ ρ 3 = ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0)) ∧
        IsName (ρ 2) (ρ 4) ∧ hr.Forced V (ρ 2) (ρ 1) ∅ (names (ρ 2) (ρ 0) (ρ 4)) :=
      .and (by zfdef) (.and (.isName 2 4)
        (hr.forced_def (.var 2) (.var 1) (.const (empty_mem V))
          (.cons (.var 4) (.cons (.check (empty_mem V) (.var 0)) (.last hg)))))
    exact h.ex.ex.ex
  let Y := ZFSet.sep (fun x ↦ ∃ n ∈ V, Good x n) X
  have hy : Y ∈ V := sep_mem_of_definable (by zfdef [hd]) hx
  obtain ⟨Z, hz, h⟩ := collection_of_definable hd hy fun _ h ↦ (ZFSet.mem_sep.mp h).2
  obtain ⟨A, ha, haf, hh⟩ := exists_selector_of_definable hy hz hd h
  refine ⟨A, ha, fun P hp f hf hi he ↦ ?_⟩
  let x := ZFSet.pair P.P (ZFSet.pair P.le f)
  let a : ℕ → P.Name := fun | 0 => P.checkName hf | _ + 1 => P.genericName
  have iff (n) (hn : n ∈ V) (hn' : IsName P.P n) :
      hr.Forced V P.P P.le ∅ (names P.P f n) ↔ ∀ G, ∀ hg : IsGeneric P G,
        R (M.extend P hg).carrier (val G n) f (genericSet P G) := by
    let τ : ℕ → P.Name := fun | 0 => ⟨n, hn, hn'⟩ | i + 1 => a i
    have eq : names P.P f n = fun i ↦ (τ i).code := by
      funext i
      match i with
      | 0 => rfl
      | 1 => exact congrArg (fun o ↦ check o f) hp.symm
      | _ + 2 => exact congrArg (gDot P.P) hp.symm
    rw [eq, ← hp, hr.forced_top_iff (P := P) (fun i ↦ (τ i).mem) (fun i ↦ (τ i).isName)]
    refine forall₂_congr fun G hg ↦ ?_
    change R _ (val G n) ((P.checkName hf).eval hg) (P.genericName.eval hg) ↔ _
    rw [ForcingPoset.Name.eval_checkName, ForcingPoset.Name.eval_genericName]
  obtain ⟨τ, hτ⟩ := P.witness a (fun V _ z e ↦ R V z (e 0) (e 1)) hr fun G hg ↦ by
    change ∃ z ∈ _, R _ z ((P.checkName hf).eval hg) (P.genericName.eval hg)
    rw [ForcingPoset.Name.eval_checkName, ForcingPoset.Name.eval_genericName]
    exact he G hg
  have hx' : x ∈ Y := by
    refine ZFSet.mem_sep.mpr ⟨hi, _, τ.mem, _, P.P_mem, _, P.le_mem, f, hf, rfl, τ.isName,
      (iff _ τ.mem τ.isName).mpr fun G hg ↦ ?_⟩
    have h := hτ G hg
    change R _ _ ((P.checkName hf).eval hg) (P.genericName.eval hg) at h
    rwa [ForcingPoset.Name.eval_checkName, ForcingPoset.Name.eval_genericName] at h
  have hn := trans hz (apply_mem_codomain haf hx')
  obtain ⟨p, -, l, -, f', -, eq, hn', h⟩ := hh _ hx'
  obtain ⟨rfl, rfl, rfl⟩ := (show P.P = p ∧ P.le = l ∧ f = f' from
    ⟨(ZFSet.pair_inj.mp eq).1, ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq).2⟩)
  exact ⟨hn, hn', (iff _ hn hn').mp h⟩

end TopologyByExample.Forcing.TreePoset.Uniform
