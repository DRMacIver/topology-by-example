/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SingularLuzin.Stages
public import TopologyByExample.Forcing.Principles.Meagre
import TopologyByExample.Forcing.CantorSpace.Category
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A Luzin family at a singular continuum

Use an iteration of Hechler forcing of length a strong limit cardinal of cofinality ω₁.
In the final model record the trees and the binary reals at each stage by two relations.
A choice of a fresh real at each stage then gives a sequence in which every nowhere dense
tree catches only a bounded set of terms. The dominating family on a cofinal set of stages
gives the small covering number.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SingularLuzin

open TransitiveModel

/-- At stage β choose a real outside the old reals and the old nowhere dense trees,
which belongs to all later levels. Every nowhere dense tree is eventually old. -/
def LevelsIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ κ ∈ V, IsCardinalIn V κ ∧ aleph1In V ∈ κ ∧
    HasInjectionIn V (powersetIn V ZFSet.omega) κ ∧
    ∃ R ∈ V, ∃ S ∈ V,
      (∀ β ∈ κ, ∃ c ∈ cantorRealsIn V, ZFSet.pair β c ∉ R ∧
        (∀ γ ∈ κ, β ∈ γ → ZFSet.pair γ c ∈ R) ∧
        ∀ T ∈ V, IsNowhereDenseTree T → ZFSet.pair β T ∈ S → ¬ InTreeBody c T) ∧
      ∀ T ∈ V, IsNowhereDenseTree T → ∃ β ∈ κ, ∀ γ ∈ κ, β ∈ γ → ZFSet.pair γ T ∈ S

/-- This condition is expressible by a single sentence. -/
theorem levels_sentence : HasSentence LevelsIn.{0} :=
  HasSentence.of_uniform (by
    unfold LevelsIn IsCardinalIn IsNowhereDenseTree InTreeBody cantorRealsIn
    uform_auto)

/-- The levels of the long iteration witness the condition. -/
theorem levels {M : CTM.{u}} {κ : ZFSet.{u}} (d : Length M.carrier κ)
    {book : ZFSet.{u}} {hb : book ∈ M.carrier} {hf : ZFSet.IsFunc κ d.frame.names book}
    {G : Set ZFSet.{u}} (hg : IsGeneric (d.frame.poset book hb hf κ (ZFSet.mem_insert _ _)) G)
    (hh : d.frame.IsHechlerBook hb hf) :
    LevelsIn (M.extend _ hg).carrier := by
  have hc := hh.ccc (ZFSet.mem_insert κ κ)
  have hw : aleph1In (M.extend _ hg).carrier ∈ κ := by
    rw [ccc_aleph1In_eq M _ hc hg]
    exact d.big aleph1In_mem_aleph2In
  obtain ⟨R, hr, hr'⟩ := d.frame.exists_level hb hf hg
    (prod_mem omega_mem (trans omega_mem (zfNat_mem_omega 2)))
  obtain ⟨S, hs, hs'⟩ := d.frame.exists_level hb hf hg rndBinSeqs_mem
  refine ⟨κ, subset_genericExtension _ hg.one_mem d.mem,
    ccc_preserves_cardinals M _ hc hg d.mem d.card, hw, d.reals hc hg,
    R, hr, S, hs, fun β hβ ↦ ?_, fun T ht hn ↦ ?_⟩
  · obtain ⟨c, hcr, ho, hl, ha⟩ := fresh d hg hh hβ
    have hcf := (mem_cantorRealsIn.mp hcr).2.1
    exact ⟨c, hcr, fun h ↦ ho ((hr' β hβ c hcf).mp h),
      fun γ hγ hβγ ↦ (hr' γ hγ c hcf).mpr (hl γ hγ hβγ),
      fun T _ hn h ↦ ha T ((hs' β hβ T hn.1).mp h) hn⟩
  obtain ⟨β, hβ, h⟩ := capture d hg hh rndBinSeqs_mem isCountableIn_rndBinSeqs ht hn.1
  exact ⟨β, hβ, fun γ hγ hβγ ↦ (hs' γ hγ T hn.1).mpr
    (level_mono d hg hβ hγ ((d.card.1.mem hγ).isTransitive _ hβγ) h)⟩

/-- The forcing hypothesis, stated with the usual covering number. -/
def Hypothesis : Prop :=
  CardinalCharacteristics.meagreCoveringNumber = Cardinal.aleph 1 ∧
    LevelsIn (Set.univ : Set ZFSet.{0})

/-- The covering number is ℵ₁ and the Cohen reals of the iteration admit the level coding. -/
def consistent : ConsistentWithZFC Hypothesis := by
  apply Classical.choice
  obtain ⟨M, -⟩ := exists_ctm_ch_constructible.{0}
  obtain ⟨κ, hk, hcard, h2, hp, -, t, ht, htf, htd, hcof, ht'⟩ :=
    exists_strong_limit M.carrier
  have d : Length M.carrier κ := ⟨hk, hcard, h2, hp⟩
  obtain ⟨book, hb, hf, hh⟩ := d.iteration
  let P := d.frame.poset book hb hf κ (ZFSet.mem_insert _ _)
  obtain ⟨G, hg, -⟩ := exists_generic M P P.one_mem_P
  have hD : ran t ⊆ κ := by
    intro θ hθ
    obtain ⟨ξ, h⟩ := mem_ran.mp hθ
    obtain ⟨_, _, _, h, hsub⟩ := ht' ξ θ h
    exact hsub h
  have hi : HasInjectionIn M.carrier (ran t) (aleph1In M.carrier) :=
    htd ▸ hasInjectionIn_ran_dom ht htf
  have hdom := dominates d hg hh (ran_mem ht) hD hi fun β hβ ↦ by
    obtain ⟨ξ, _, θ, h, hβθ⟩ := hcof β hβ
    exact ⟨θ, mem_ran.mpr ⟨ξ, h⟩, hβθ⟩
  have hcov := CTM.Witnesses.of_sentence (M := M.extend _ hg)
    exists_meagreCovering_sentence meagreCoveringEqAleph1In_univ_iff
    (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hdom)
  exact (hcov.and (CTM.Witnesses.of_sentence levels_sentence Iff.rfl (levels d hg hh))).consistent

end TopologyByExample.Forcing.SingularLuzin
