/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.StageReflect

/-!
# Traces of families of subsets of a countable set

Consider a countable support iteration of proper posets of length `ω₂` with the `ℵ₂`-chain
condition and CH at all proper initial stages. Let `T` be a set in the last model. For a
countable set `Z` of the ground model, the subsets of `Z` which are read by a code with support
in the stage `β`, and which are put into `T` by a condition with support in `β`, form a subset of
`T` in the model of the stage `β`. Every subset of `Z` in `T` occurs at some stage.

The arguments are those for sets of natural numbers in the Laver iteration written by Codex
(OpenAI's AI model) under the direction of David R. MacIver, stated for all countable sets.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflect

open TransitiveModel MillerReflect ProperIteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hG : IsGeneric (full S) G)

/-- **Traces.** For each set `T` of the last model there is an increasing definable relation which
says that a subset of the countable set `Z` is put into `T` by the stage `β`. -/
theorem exists_trace_of_chStages (hAll : CHStages S) {Z T : ZFSet.{u}}
    (hz : Z ∈ M.carrier) (hzc : IsCountableIn M.carrier Z) (hT : T ∈ (finalModel hG).carrier) :
    ∃ W : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 (finalModel hG).carrier W ∧
      (∀ a β γ, β ⊆ γ → W a β → W a γ) ∧
      (∀ a ∈ T, a ⊆ Z → ∃ β ∈ aleph2In M.carrier, W a β) ∧
      ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, Definable1 (stage hG hβ).carrier (W · β) ∧
        ∀ a, a ⊆ Z → W a β → a ∈ T ∧ a ∈ (stage hG hβ).carrier := by
  obtain ⟨σ, hs, hn, rfl⟩ := hT
  let w := ZFSet.pairSep (fun p τ ↦ ForcesMem (full S) p τ σ) (full S).P (codes (full S) Z)
  have hw : w ∈ M.carrier := by
    have hd : Definable2 M.carrier (fun p τ ↦ ForcesMem (full S) p τ σ) :=
      ((definable3_forcesMem (full S)).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hs
    exact pairSep_mem hd (full S).P_mem (codes_mem _ hz)
  let W (a β : ZFSet.{u}) : Prop := ∃ τ ∈ codes (full S) Z, val G τ = a ∧ Early S Z τ β ∧
    ∃ p ∈ G, dom p ⊆ β ∧ ZFSet.pair p τ ∈ w
  refine ⟨W, ?_, ?_, fun a ha haZ ↦ ?_, fun β hβ ↦ ⟨?_, ?_⟩⟩
  · have he := code_eval_def (full S) hG (N := (finalModel hG).carrier) (fun _ h ↦ h) hz
    have hK : genericSet (full S) G ∈ (finalModel hG).carrier :=
      genericSet_mem_genericExtension _ hG.toIsFilter
    refine (DefinablePred.bex_const trans (ground_subset hG (codes_mem (full S) hz))
      (he.and (((early_def hG hz).reindex (fun | 0 => 0 | _ => 2)).and
        (DefinablePred.bex_const trans hK
          ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 4)).toDefinablePred.and
            (Delta0Pred.pair_mem_const trans nonempty
              (ground_subset hG hw) 0 1).toDefinable))))).of_iff fun _ _ ↦ ?_
    exact ⟨fun ⟨τ, hτ, ⟨_, he⟩, hn, p, hp, hd, hw⟩ ↦
      ⟨τ, hτ, he, hn, p, (mem_genericSet hG.subset).mp hp, fun _ h ↦ hd _ h, hw⟩,
      fun ⟨τ, hτ, he, hn, p, hp, hd, hw⟩ ↦
        ⟨τ, hτ, ⟨hτ, he⟩, hn, p, (mem_genericSet hG.subset).mpr hp, fun _ h ↦ hd h, hw⟩⟩
  · rintro a β γ hsub ⟨τ, hτ, he, hn, p, hp, hd, h⟩
    exact ⟨τ, hτ, he, Early.mono hn hsub, p, hp, fun _ h ↦ hsub (hd h), h⟩
  · have ham := trans (M := (finalModel hG).carrier)
      (⟨σ, hs, hn, rfl⟩ : val G σ ∈ (finalModel hG).carrier) ha
    obtain ⟨β, hb, τ, ht, he, hearly⟩ := appears_of_chStages hG hAll hz hzc ham haZ
    rw [← he] at ha
    obtain ⟨p, hp, hf⟩ := (truth_mem hG (trans (codes_mem _ hz) ht) hs (code_name _ hz ht) hn).mp ha
    have hc := countablyBounded_of_regular (ground_subset hG aleph2In_mem)
      (regular_of_chStages hG hAll)
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In)
    obtain ⟨γ, hg, hd⟩ := bounded_support hG hc (hG.subset hp)
      ((mem_csIterP S (ZFSet.mem_insert _ _)).mp (hG.subset hp)).2.2.1
    have hh : ZFSet.pair p τ ∈ w := ZFSet.mem_pairSep.mpr ⟨p, hG.subset hp, τ, ht, rfl, hf⟩
    have hbo := isOrdinal_aleph2In.mem hb
    have hgo := isOrdinal_aleph2In.mem hg
    rcases hbo.mem_trichotomous hgo with hl | rfl | hl
    · exact ⟨γ, hg, τ, ht, he, Early.mono hearly (hgo.isTransitive _ hl), p, hp, hd, hh⟩
    · exact ⟨β, hb, τ, ht, he, hearly, p, hp, hd, hh⟩
    · exact ⟨β, hb, τ, ht, he, hearly, p, hp, fun _ h ↦ hbo.isTransitive _ hl (hd h), hh⟩
  · have hk := stageGeneric hG hβ
    have hK : genericSet (poset (S := S) hβ) {p | p ∈ (poset (S := S) hβ).P ∧ p ∈ G} ∈
        (stage hG hβ).carrier := genericSet_mem_genericExtension _ hk.toIsFilter
    have he := code_eval_def (poset (S := S) hβ) hk (N := (stage hG hβ).carrier) (fun _ h ↦ h) hz
    refine (DefinablePred.bex_const trans (ground_stage hG hβ (codes_mem (poset (S := S) hβ) hz))
      (he.and (DefinablePred.bex_const trans hK
        (Delta0Pred.pair_mem_const trans nonempty
          (ground_stage hG hβ hw) 0 1).toDefinable))).of_iff fun ρ _ ↦ ?_
    constructor
    · rintro ⟨τ, ht, ⟨_, he⟩, p, hp, hw⟩
      obtain ⟨ht', hearly⟩ := (code_iff (S := S) hβ hz).mp ht
      obtain ⟨hp', hpG⟩ := (mem_genericSet hk.subset).mp hp
      exact ⟨τ, ht', (early_val hG hβ hz ht).symm.trans he, hearly, p, hpG,
        ((poset_iff (S := S) hβ).mp hp').2, hw⟩
    · rintro ⟨τ, ht, he, hearly, p, hp, hd, hw⟩
      have ht' := (code_iff (S := S) hβ hz).mpr ⟨ht, hearly⟩
      exact ⟨τ, ht', ⟨ht', (early_val hG hβ hz ht').trans he⟩, p, (mem_genericSet hk.subset).mpr
        ⟨(poset_iff (S := S) hβ).mpr ⟨hG.subset hp, hd⟩, hp⟩, hw⟩
  · rintro a haZ ⟨τ, hτ, rfl, he, p, hp, _, hw⟩
    obtain ⟨q, -, ρ, -, heq, hf⟩ := ZFSet.mem_pairSep.mp hw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨(truth_mem hG (trans (codes_mem _ hz) hτ) hs (code_name _ hz hτ) hn).mpr
      ⟨_, hp, hf⟩, (appears_iff hG hβ hz haZ).mp ⟨_, hτ, rfl, he⟩⟩

@[inherit_doc exists_trace_of_chStages]
theorem exists_trace (hAll : AllPic S) (hCH : CHIn M.carrier) {Z T : ZFSet.{u}}
    (hz : Z ∈ M.carrier) (hzc : IsCountableIn M.carrier Z) (hT : T ∈ (finalModel hG).carrier) :
    ∃ W : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 (finalModel hG).carrier W ∧
      (∀ a β γ, β ⊆ γ → W a β → W a γ) ∧
      (∀ a ∈ T, a ⊆ Z → ∃ β ∈ aleph2In M.carrier, W a β) ∧
      ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, Definable1 (stage hG hβ).carrier (W · β) ∧
        ∀ a, a ⊆ Z → W a β → a ∈ T ∧ a ∈ (stage hG hβ).carrier :=
  exists_trace_of_chStages hG (hAll.chStages hCH) hz hzc hT

end TopologyByExample.Forcing.StageReflect
