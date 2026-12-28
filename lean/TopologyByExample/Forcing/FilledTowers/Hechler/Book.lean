/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Hechler.Copies
public import TopologyByExample.Forcing.FilledTowers.Hechler.Coin
public import TopologyByExample.Forcing.FilledTowers.Coding
public import TopologyByExample.Forcing.FilledTowers.Order
public import TopologyByExample.Forcing.HechlerSouslin.Book
import TopologyByExample.Forcing.FilledTowers.Good
import TopologyByExample.Forcing.FilledTowers.Formula
import TopologyByExample.Forcing.FilledTowers.FreeBook
import TopologyByExample.Forcing.IndependentSplitting.GenericBook
import TopologyByExample.Forcing.FormulaMeta.Parameters
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Combining towers, single bits and Hechler orders

At the free stages before the first uncountable ordinal the iteration chooses one of two
atoms. Thereafter all free stages are Hechler orders. The defining formula may use the
generic filter for the earlier stages, so all orders can use fixed codes for their names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel IndependentSplitting FSFrame Hechler

variable {M : CTM.{u}} {B : Book M} {D : Code.{u}} {A β : ZFSet.{u}}

/-- A mixed tower with single bits at the early free stages and Hechler forcing later. -/
structure WithHechler (D : Code.{u}) (B : Book M) (A : ZFSet.{u}) : Prop where
  ok : D.Ok M.carrier
  full : D.Full M.carrier
  list : Listing M.carrier A
  tower : IsTower D B
  coin : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T → β ∈ aleph1In M.carrier → Coin.Stage B hβ
  late : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T → β ∉ aleph1In M.carrier → Listed B A hβ

namespace WithHechler

private def Free (O A β g i j : ZFSet.{u}) :=
  (β ∈ O → Coin.Le i j) ∧ (β ∉ O → OrderAt A β g i j)

private def Rule (V : Set ZFSet.{u}) (R g O β T A c : ZFSet.{u}) :=
  (β ∈ T → OrderF V R g O (ZFSet.pair β c)) ∧
  (β ∉ T → ∀ i ∈ O, ∀ j ∈ O, ZFSet.pair i j ∈ R ↔ Free O A β g i j)

private theorem formula : ∃ φ : ZFFormula, ∀ (V : Set ZFSet.{u}) [TransitiveModel V]
    {R g O β T A c : ZFSet.{u}}, R ∈ V → g ∈ V → O ∈ V → β ∈ V → T ∈ V → A ∈ V → c ∈ V →
    (Realize V φ (stageEnv R g O (ZFSet.pair β (ZFSet.pair T (ZFSet.pair A c)))) ↔
      Rule V R g O β T A c) := by
  have hF := FormulaMeta.pureFormula_toUniform orderF_def.{u}
  have h : TreePoset.Uniform.{u} fun V _ ρ ↦ Rule V (ρ 0) (ρ 1) (ρ 2) (pairFst (ρ 3))
      (pairFst (pairSnd (ρ 3))) (pairFst (pairSnd (pairSnd (ρ 3))))
      (pairSnd (pairSnd (pairSnd (ρ 3)))) := by
    unfold Rule Free Coin.Le pairFst pairSnd
    uform_auto [hF, uniform_orderAt]
  obtain ⟨φ, hφ⟩ := h
  refine ⟨φ, fun V _ R g O β T A c hr hg ho hβ ht ha hc ↦ ?_⟩
  have h := hφ V (stageEnv R g O (ZFSet.pair β (ZFSet.pair T (ZFSet.pair A c)))) fun
    | 0 => hr
    | 1 => hg
    | 2 => ho
    | _ + 3 => pair_mem hβ (pair_mem ht (pair_mem ha hc))
  simpa only [stageEnv, envCons_zero, envCons_succ, pairFst_pair, pairSnd_pair] using h

theorem exists_book (M : CTM.{u}) (ok : D.Ok M.carrier) (full : D.Full M.carrier)
    (ha : Listing M.carrier A) : ∃ B : Book M, WithHechler D B A := by
  obtain ⟨c, hc, h⟩ := exists_order_property ok
  obtain ⟨φ, hφ⟩ := formula.{u}
  have spec (B : Book M) (β) (hβ : β ∈ aleph2In M.carrier) (G)
      (hg : IsGeneric (B.poset (B.index_lt hβ)) G) (R) (hr : R ∈ (M.extend _ hg).carrier) :=
    have hm : M.carrier ⊆ (M.extend _ hg).carrier := Book.subset_ext _ hg
    hφ _ hr (show B.gset β G ∈ (M.extend _ hg).carrier from Book.gset_mem_ext _ hg)
      (hm aleph1In_mem) (hm (trans aleph2In_mem hβ)) (hm ok.T_mem) (hm ha.mem) (hm hc)
  obtain ⟨B, hb⟩ := exists_generic_book M (Φ := fun V ρ ↦ Realize V φ ρ)
    ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩ (pair_mem ok.T_mem (pair_mem ha.mem hc))
    fun B β hβ G hg ↦ by
      by_cases ht : β ∈ D.T
      · obtain ⟨R, hr, hs, he⟩ := (h B β hβ G hg).2
        exact ⟨R, hr, hs, (spec B β hβ G hg R hr).mpr ⟨fun _ ↦ he, fun hn ↦ (hn ht).elim⟩⟩
      have hm : M.carrier ⊆ (M.extend _ hg).carrier := Book.subset_ext _ hg
      have ho := hm (aleph1In_mem (M := M.carrier))
      have hA := hm ha.mem
      have hβ' := hm (trans aleph2In_mem hβ)
      have hG : B.gset β G ∈ (M.extend _ hg).carrier := Book.gset_mem_ext _ hg
      have hd : Definable2 (M.extend _ hg).carrier
          (Free (aleph1In M.carrier) A β (B.gset β G)) := by
        unfold Definable2 Free Coin.Le
        zfparams [ho, hA, hβ', hG] using [uniform_orderAt]
      have hr := pairSep_mem hd ho ho
      refine ⟨_, hr, ?_, (spec B β hβ G hg _ hr).mpr ⟨fun he ↦ (ht he).elim, fun _ i hi j hj ↦
        pair_mem_pairSep.trans (and_iff_right hi |>.trans (and_iff_right hj))⟩⟩
      intro x hx
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  have hr (β) (hβ : β ∈ aleph2In M.carrier) (G) (hg : IsGeneric (B.poset (B.index_lt hβ)) G) :=
    (spec B β hβ G hg _ (Book.rel_mem_ext hβ hg)).mp (hb β hβ G hg)
  refine ⟨B, ok, full, ha, fun β ht hβ G hg ↦
    ((h B β hβ G hg).1 _).mp ((hr β hβ G hg).1 ht),
    fun β hβ ht ho G hg i hi j hj ↦ ?_, fun β hβ ht ho G hg i hi j hj ↦ ?_⟩
  · simpa only [Free, ho, not_true_eq_false, false_implies, true_implies, and_true] using
      (hr β hβ G hg).2 ht i hi j hj
  simpa only [Free, ho, not_false_eq_true, false_implies, true_implies, true_and] using
    (hr β hβ G hg).2 ht i hi j hj

variable (h : WithHechler D B A)
include h

theorem always {hβ : β ∈ aleph2In M.carrier} (ht : β ∉ D.T) (ho : β ∉ aleph1In M.carrier) :
    AlwaysCopy M B.mem B.func (apply B.f β) hβ :=
  fun _ hg ↦ (h.late β hβ ht ho).copy h.list hβ hg

theorem good (hβ : β ∈ aleph2In M.carrier) : B.Good β := by
  by_cases ht : β ∈ D.T
  · exact MixedTower.good h.ok h.tower ht
  by_cases ho : β ∈ aleph1In M.carrier
  · exact (h.coin β hβ ht ho).good
  exact (AlwaysCopy.stageGood M B.mem B.func
    (Book.name_mem hβ) (h.always (hβ := hβ) ht ho)).choose

end WithHechler
end TopologyByExample.Forcing.MixedTower
