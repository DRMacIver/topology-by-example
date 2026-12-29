/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Stages
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.HereditaryRows.FreeCopy
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.SouslinFree.Model

/-!
# Free sets at a single stage of a mixed iteration

Require an order for the common thin relation even if this relation is empty.
This lets the same preservation argument apply to every designated stage. The rule
does not prescribe anything about the remaining stages of the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeTower

open TransitiveModel FreePoset TreePoset IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {A : ZFSet.{u}}

/-- An order adding a free set for a common thin relation. -/
def Treats (V : Set ZFSet.{u}) [TransitiveModel V] (R G α A : ZFSet.{u}) : Prop :=
  ∃ U ∈ V, Thin V U ∧ FreeBook.Covers V (apply A α) G U ∧
    ∃ e ∈ V, IsCopy (freeParts V U) (promises V U) R (aleph1In V) e

/-- Uniform stage properties of an evaluated relation, the filter, the
stage ordinal and a ground parameter. -/
abbrev Property := ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
  ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop

private theorem formula {P : Property.{u}} (hu : Uniform fun V _ ρ ↦
    P V (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :
    ∃ Φ, PureFormula.{u} Φ ∧ ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (R G α A : ZFSet.{u}),
      R ∈ V → G ∈ V → α ∈ V → A ∈ V →
      (Φ V (stageEnv R G (aleph1In V) (ZFSet.pair α A)) ↔ P V R G α A) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ∃ α ∈ V, ∃ A ∈ V, ρ 3 = ZFSet.pair α A ∧ P V (ρ 0) (ρ 1) α A := by
    uform_auto [hu]
  obtain ⟨φ, hφ⟩ := h
  refine ⟨fun V ρ ↦ Realize V φ ρ, ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩, ?_⟩
  intro V _ R G α A hr hg ha hm
  have hρ : ∀ i, stageEnv R G (aleph1In V) (ZFSet.pair α A) i ∈ V
    | 0 => hr
    | 1 => hg
    | 2 => aleph1In_mem
    | _ + 3 => pair_mem ha hm
  refine (hφ V _ hρ).trans ⟨?_, fun h ↦ ⟨α, ha, A, hm, rfl, h⟩⟩
  rintro ⟨α', -, A', -, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
    (show ZFSet.pair α A = ZFSet.pair α' A' from he)
  exact h

/-- The output name has the required property in every extension of the prefix. -/
def filterRule (P : Property.{u}) (A : ZFSet.{u}) : Book.Rule M := fun B _ F α hα ↦
  ∀ G, ∀ hg : IsGeneric (B.poset (B.index_lt hα)) G, P (M.extend _ hg).carrier
    (B.listed (B.index_lt hα) F G) (genericSet (B.poset (B.index_lt hα)) G) α A

/-- A uniform requirement with witnesses in all prefix extensions can be followed. -/
theorem followable_filter {P : Property.{u}} (ha : A ∈ M.carrier)
    (hu : Uniform fun V _ ρ ↦ P V (ρ 0) (ρ 1) (ρ 2) (ρ 3))
    (hex : ∀ (B : Book M) α (hα : α ∈ aleph2In M.carrier) G
      (hg : IsGeneric (B.poset (B.index_lt hα)) G),
      ∃ R ∈ (M.extend _ hg).carrier,
        R ⊆ ZFSet.prod (aleph1In (M.extend _ hg).carrier) (aleph1In (M.extend _ hg).carrier) ∧
        P (M.extend _ hg).carrier R (genericSet (B.poset (B.index_lt hα)) G) α A) :
    (filterRule (M := M) P A).Followable := by
  obtain ⟨Φ, hΦ, hs⟩ := formula hu
  have h' : (Book.FilterRule (M := M) Φ A).Followable := by
    refine Book.followable_filter hΦ ha fun B α hα G hg ↦ ?_
    have he := B.subset_ext _ hg
    obtain ⟨R, hr, hR, hr'⟩ := hex B α hα G hg
    rw [← B.aleph1_stage (B.index_lt hα) hg]
    exact ⟨R, hr, hR, (hs _ _ _ _ _ hr (genericSet_mem_genericExtension _ hg.toIsFilter)
      (he (trans aleph2In_mem hα)) (he ha)).mpr hr'⟩
  refine h'.congr fun B _ _ F hF α hα ↦ forall₂_congr fun G hg ↦ ?_
  have he := B.subset_ext _ hg
  rw [← B.aleph1_stage (B.index_lt hα) hg]
  exact hs _ _ _ _ _ (B.listed_mem (B.index_lt hα) hF hg)
    (genericSet_mem_genericExtension _ hg.toIsFilter) (he (trans aleph2In_mem hα)) (he ha)

/-- One rule that a finite support iteration can follow on any set of stages. -/
def rule (A : ZFSet.{u}) : Book.Rule M := filterRule (fun V _ ↦ Treats V) A

theorem followable (hc : CHIn M.carrier) (ha : A ∈ M.carrier) (h : FreeBook.Available M A) :
    (rule (M := M) A).Followable := by
  refine followable_filter (P := fun V _ ↦ Treats V) ha ?_ fun B α hα G hg ↦ ?_
  · unfold Treats promises
    uform_auto [uniform_thin, FreeBook.uniform_covers, uniform_isCopy, term_free, term_bounded]
  obtain ⟨U, hu, hU⟩ := h B α hα G hg
  obtain ⟨R, hr, hR, hc'⟩ := hu.exists_isCopy (B.chIn_stage hc hα hg)
  exact ⟨R, hr, hR, U, hu.mem, hu, hU, hc'⟩

/-- The order chosen at the stage is admissible. -/
theorem good {α F : ZFSet.{u}} {hα : α ∈ aleph2In M.carrier}
    (h : rule A B F (apply B.f α) α hα) : B.Good α := by
  refine (B.good_iff hα).mpr fun G hg ↦ ?_
  obtain ⟨U, -, hu, -, e, he, hc⟩ := h G hg
  have hs : B.rel hα G ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) :=
    B.rel_subset hα G
  rw [← B.aleph1_stage (B.index_lt hα) hg] at hs ⊢
  refine ⟨fun _ ↦ hc.refl, fun _ ↦ hc.le_zero, fun _ _ _ hab hbc ↦ ?_,
    fun _ ht ↦ hc.countable_antichain hu he ht⟩
  obtain ⟨ha, hb⟩ := ZFSet.pair_mem_prod.mp (hs hab)
  exact hc.trans ha hb (ZFSet.pair_mem_prod.mp (hs hbc)).2 hab hbc

end TopologyByExample.Forcing.FreeTower
