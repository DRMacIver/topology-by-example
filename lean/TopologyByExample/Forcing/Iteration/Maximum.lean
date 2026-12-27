/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
import TopologyByExample.Forcing.LaverHitting.Names
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# A name for an existential witness below a condition

This is the maximum principle in the library's first-order language, following
Vinicius de Oliveira Rodrigues, *Teoria dos Conjuntos* (26 November 2026),
[Theorem 15.10.3, p. 426](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=436).
Collection over the cone gives a set of candidate names in the ground. This lets
us use `mixName_exists` even when the witnesses range over the whole extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : CTM.{u}}

/-- A first-order property has a witness in every generic extension through `q`
if and only if one name supplies witnesses in all these extensions. -/
theorem ForcingPoset.uniform_name_iff (P : ForcingPoset M.carrier)
    {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R)
    {ν : ℕ → ZFSet.{u}} (hm : ∀ i, ν i ∈ M.carrier) (hn : ∀ i, IsName P.P (ν i))
    {q : ZFSet.{u}} (hq : q ∈ P.P) :
    (∀ G, ∀ hg : IsGeneric P G, q ∈ G →
      ∃ y ∈ (M.extend P hg).carrier, R (M.extend P hg).carrier (envCons y (val G ∘ ν))) ↔
    ∃ μ ∈ M.carrier, IsName P.P μ ∧ ∀ G, ∀ hg : IsGeneric P G, q ∈ G →
      R (M.extend P hg).carrier (envCons (val G μ) (val G ∘ ν)) := by
  refine ⟨fun h ↦ ?_, fun ⟨μ, hμ, hμn, h⟩ G hg hqg ↦
    ⟨_, ⟨μ, hμ, hμn, rfl⟩, h G hg hqg⟩⟩
  obtain ⟨φ, hφ⟩ := hR
  let Φ (p σ : ZFSet.{u}) := Forces P φ p (envCons σ ν)
  have hd : Definable2 M.carrier Φ := definable_forces_cons M P φ hm
  have key {σ G} (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) (hg : IsGeneric P G) :
      R (M.extend P hg).carrier (envCons (val G σ) (val G ∘ ν)) ↔ ∃ p ∈ G, Φ p σ := by
    have h₁ (i) : envCons σ ν i ∈ M.carrier := by cases i <;> [exact hσ; exact hm _]
    have h₂ (i) : IsName P.P (envCons σ ν i) := by cases i <;> [exact hσn; exact hn _]
    have hv : val G ∘ envCons σ ν = envCons (val G σ) (val G ∘ ν) := by
      funext i
      cases i <;> rfl
    unfold Φ
    rw [← truth_lemma hg φ h₁ h₂, ← hv]
    exact (hφ _ (M.extend P hg).model.trans _ fun i ↦ ⟨_, h₁ i, h₂ i, rfl⟩).symm
  let U := ZFSet.sep (fun p ↦ P.Le p q) P.P
  have hu : U ∈ M.carrier := sep_mem_of_definable
    (((P.delta0_le 1 0).spec (trans P.P_mem hq)).toDefinable.of_iff fun _ _ ↦ Iff.rfl) P.P_mem
  let W (p σ : ZFSet.{u}) := IsName P.P σ ∧ ∃ r ∈ P.P, P.Le r p ∧ Φ r σ
  have hw : Definable2 M.carrier W :=
    (((definable1_isName P.P_mem).reindex (fun _ ↦ 1)).and
      (DefinablePred.bex_const trans P.P_mem ((P.delta0_le 0 1).toDefinable.and
        (hd.reindex (fun | 0 => 0 | _ => 2))))).of_iff fun _ _ ↦ Iff.rfl
  have hx (p) (hp : p ∈ U) : ∃ σ ∈ M.carrier, W p σ := by
    obtain ⟨hp', hpq⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨G, hg, hpg⟩ := exists_generic M P hp'
    obtain ⟨_, ⟨σ, hσ, hσn, rfl⟩, hy⟩ := h G hg (hg.upward hpg hq hpq)
    obtain ⟨r, hr, hf⟩ := (key hσ hσn hg).mp hy
    obtain ⟨s, hs, hsp, hsr⟩ := hg.directed hpg hr
    exact ⟨σ, hσ, hσn, s, hg.subset hs, hsp, Forces.mono hf hsr⟩
  obtain ⟨B, hB, hpool⟩ := collection_of_definable hw hu hx
  have hb : ZFSet.sep (IsName P.P) B ∈ M.carrier :=
    sep_mem_of_definable (definable1_isName P.P_mem) hB
  obtain ⟨A, μ, ha, haa, hspec, hpred, hμ, hμn⟩ :=
    mixName_exists M P hq hb (fun _ ht ↦ (ZFSet.mem_sep.mp ht).2) hd fun p hp hpq ↦ by
      obtain ⟨σ, hσ, hσn, r, hr, hrp, hf⟩ := hpool p (ZFSet.mem_sep.mpr ⟨hp, hpq⟩)
      exact ⟨r, hr, hrp, σ, ZFSet.mem_sep.mpr ⟨hσ, hσn⟩, hf⟩
  refine ⟨μ, hμ, hμn, fun G hg hqg ↦ ?_⟩
  obtain ⟨a, hag, haa'⟩ := LaverHitting.generic_meets hg hqg ha haa.1 hpred
  obtain ⟨_, σ, hσ, hf, he⟩ := hspec a haa'
  have hs := trans hb hσ
  have hsn := (ZFSet.mem_sep.mp hσ).2
  rw [(truth_eq hg hμ hs hμn hsn).mpr ⟨a, hag, he⟩]
  exact (key hs hsn hg).mpr ⟨a, hag, hf⟩

end TopologyByExample.Forcing
