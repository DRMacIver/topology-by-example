/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Formats
public import TopologyByExample.Forcing.FreeHechler.Choice
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Naming the presentations

The table for the Cohen reals is the same at every stage. We include it
among the parameters describing an order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel TreePoset CaptureFormula

variable {M : CTM.{u}} {B : Book M} {α T A R : ZFSet.{u}}

/-- The index of a presentation name includes the decision table for the Cohen reals. -/
@[expose] def name (B : Book M) (T A α : ZFSet.{u}) :=
  apply A (ZFSet.pair (fsDomain M.carrier α)
    (ZFSet.pair (fsIterLe M.carrier B.f α) (ZFSet.pair T (apply B.f α))))

/-- At positive stages, the stored name gives a presentation in each extension. -/
structure Names (B : Book M) (T A : ZFSet.{u}) : Prop where
  mem : A ∈ M.carrier
  entry : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∅ ∈ α → name B T A α ∈ M.carrier ∧
    IsName (fsDomain M.carrier α) (name B T A α) ∧
    ∀ G, ∀ hg : IsGeneric (B.poset (B.index_lt hα)) G,
      Describes (M.extend _ hg).carrier T (B.gset α G) (B.rel hα G) (val G (name B T A α))

private def Good (V : Set ZFSet.{u}) [TransitiveModel V] (z x g : ZFSet.{u}) : Prop :=
  ∃ T ∈ V, ∃ f ∈ V, x = ZFSet.pair T f ∧ ∃ R ∈ V,
    (∀ p ∈ V, p ∈ R ↔ p ∈ ZFSet.prod (aleph1In V) (aleph1In V) ∧
      ∃ t ∈ apply f p, t ∈ g) ∧ Describes V T g R z

private theorem uniform_good : Uniform.{u} fun V _ ρ ↦ Good V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Good
  uform_auto [uniform_describes]

private theorem good_iff (ht : T ∈ M.carrier) (hα : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}} (hg : IsGeneric (B.poset (B.index_lt hα)) G) (z : ZFSet.{u}) :
    Good (M.extend _ hg).carrier z (ZFSet.pair T (apply B.f α))
      (genericSet (B.poset (B.index_lt hα)) G) ↔
    Describes (M.extend _ hg).carrier T (B.gset α G) (B.rel hα G) z := by
  have sub := B.subset_ext _ hg
  have hr := B.rel_mem_ext hα hg
  have hm (p) : p ∈ B.rel hα G ↔
      p ∈ ZFSet.prod (aleph1In (M.extend _ hg).carrier) (aleph1In (M.extend _ hg).carrier) ∧
      ∃ t ∈ apply (apply B.f α) p, t ∈ genericSet (B.poset (B.index_lt hα)) G := by
    rw [B.aleph1_stage _ hg, Book.rel_standard, fsEvalRel, ZFSet.mem_sep]
  constructor
  · rintro ⟨T', -, f, -, eq, R', hR, h, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
    have : R' = B.rel hα G := ZFSet.ext fun _ ↦
      ⟨fun hp ↦ (hm _).mpr ((h _ (trans hR hp)).mp hp),
       fun hp ↦ (h _ (trans hr hp)).mpr ((hm _).mp hp)⟩
    exact this ▸ he
  · exact fun h ↦ ⟨_, sub ht, _, sub (trans fsNicePreorders_mem (B.name_mem hα)),
      rfl, _, hr, fun _ _ ↦ hm _, h⟩

/-- Simultaneous choice of presentation names uses only a set of possible parameters. -/
theorem Stages.names (hs : Stages B R T) (ht : T ∈ M.carrier) : ∃ A, Names B T A := by
  have hp := (B.poset B.index_top).P_mem
  have hf := prod_mem (singleton_mem ht) fsNicePreorders_mem
  have hx := prod_mem (powersetIn_mem hp) (prod_mem (powersetIn_mem (prod_mem hp hp)) hf)
  obtain ⟨A, ha, hA⟩ := Uniform.choose_names (R := Good) uniform_good hx
  refine ⟨A, ha, fun α hα hpos ↦ ?_⟩
  let P := B.poset (B.index_lt hα)
  have hd : P.P ⊆ (B.poset B.index_top).P := fsDomain_mono (B.index_mem (B.index_lt hα))
    aleph2In_mem (B.index_subset (B.index_lt hα))
  have hl : P.le ⊆ ZFSet.prod (B.poset B.index_top).P (B.poset B.index_top).P := by
    intro z hz
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (P.le_subset hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hd hp, hd hq⟩
  have hF := apply_mem_codomain B.func hα
  obtain ⟨hm, hn, hg⟩ := hA P rfl _ (pair_mem ht (trans fsNicePreorders_mem (B.name_mem hα)))
    (ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn hp).mpr ⟨P.P_mem, hd⟩,
      ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn (prod_mem hp hp)).mpr ⟨P.le_mem, hl⟩,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hF⟩⟩⟩)
    fun G hG ↦ by
      obtain ⟨z, hz, h⟩ := hs.describes hα hpos hG
      exact ⟨z, hz, (good_iff ht hα hG _).mpr h⟩
  exact ⟨hm, hn, fun G hG ↦ (good_iff ht hα hG _).mp (hg G hG)⟩

end TopologyByExample.Forcing.FreeQSet
