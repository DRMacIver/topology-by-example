/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GenericLSpace.Iterate
public import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Keeping a small nonmeagre set by countable traces

A finite support iteration of orders with countable traces preserves catching a family of
subsets of a countable set, provided the family belongs to the initial model. We apply this
to the family of cones. It has an internal subfamily sufficient for the argument, since each
cone contains a basic cone determined by a finite sequence.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- To keep catching cones it suffices to keep catching the cones in the smaller model. -/
theorem Catches.cones_of_keep {K N : Set ZFSet.{u}} [TransitiveModel K] {r W : ZFSet.{u}}
    (h : Catches W r cones K) (keep : ∀ E ∈ K, (∀ e ∈ E, e ⊆ rndBinSeqs) →
      Catches W r E K → Catches W r E N) : Catches W r cones N := by
  have hB := rndBinSeqs_mem (M := K)
  let E := ZFSet.sep (fun e ↦ ∃ s ∈ rndBinSeqs, ∀ t ∈ rndBinSeqs, s ⊆ t → t ∈ e)
    (powersetIn K rndBinSeqs)
  have hE : E ∈ K := sep_mem_of_definable (by zfdef) (powersetIn_mem hB)
  have hEc : E ⊆ cones := fun _ he ↦ ZFSet.mem_sep.mpr
    ⟨ZFSet.mem_powerset.mpr ((mem_powersetIn hB).mp (ZFSet.mem_sep.mp he).1).2,
      (ZFSet.mem_sep.mp he).2⟩
  have h' : Catches W r E K := by
    intro Y hY hYW hu
    obtain ⟨e, he, hc⟩ := h Y hY hYW hu
    obtain ⟨s, hs, hse⟩ := (ZFSet.mem_sep.mp he).2
    have hsK := trans hB hs
    have hC : ZFSet.sep (s ⊆ ·) rndBinSeqs ∈ K := sep_mem_of_definable (by zfdef) hB
    refine ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hB).mpr ⟨hC, ZFSet.sep_subset⟩, s, hs,
      fun t ht hst ↦ ZFSet.mem_sep.mpr ⟨ht, hst⟩⟩, fun t ht ↦ ?_⟩
    exact hc t ((ZFSet.mem_sep.mp ht).elim (hse t))
  intro Y hY hYW hu
  obtain ⟨e, he, hc⟩ := keep E hE (fun _ h ↦ subset_of_mem_cones (hEc h)) h' Y hY hYW hu
  exact ⟨e, hEc he, hc⟩

namespace Book

variable {M : CTM.{u}} {B : Book M}

/-- Catching in the model at a stage is kept in the final model. -/
theorem catches_top {G : Set ZFSet.{u}} {I : ZFSet.{u}}
    (hB : B.Traced I) (hG : IsGeneric (B.poset B.index_top) G)
    (hI : I ∈ M.carrier) (hIc : IsCountableIn M.carrier I) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M.carrier) (hK : IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ))
    {r E : ZFSet.{u}} (hE : ∀ e ∈ E, e ⊆ I) (hr : r ∈ (M.extend _ hK).carrier)
    (hEm : E ∈ (M.extend _ hK).carrier)
    (hs : Spined (M.extend _ hK).carrier (aleph1In M.carrier) I r E)
    (h : Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier) :
    Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier :=
  catches_extend_traced hI hIc hB hE (B.index_lt hγ) hK hr hEm hs h _
    (isOrdinal_aleph2In.isTransitive _ hγ) B.index_top G hG rfl

/-- If all stages of a finite support iteration over a model of the continuum hypothesis have
countable traces, clustered colourings or settle all relations on `questions`, then
`𝔟 = 𝔰 = ℵ₁` in the final model and there is no uncountable `Q`-set. -/
theorem small_of_traced {G : Set ZFSet.{u}}
    (hCH : CHIn M.carrier) (hB : B.Traced questions) (hG : IsGeneric (B.poset B.index_top) G) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
        ¬ ExistsQSetIn (M.extend _ hG).carrier :=
  B.small_of_catches hCH hG fun _ hγ hK _ hr _ hEm hE hs h ↦
    catches_top hB hG questions_mem isCountableIn_questions hγ hK hE hr hEm hs h

/-- A finite support iteration of orders with countable traces over a model of `CH` has
`non(ℳ) = ℵ₁`. -/
theorem meagreUniformity_of_traces (hCH : CHIn M.carrier)
    (ht : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β →
      ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K →
        CountableTraces (aleph1In M.carrier) (B.rel hβ K))
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
  have h0 : ∅ ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  have hi := B.index_lt h0
  have h0s := isOrdinal_aleph2In.isTransitive _ h0
  have hK := res_generic B.index_top hi h0s hG
  refine meagreUniformityEqAleph1In_of_catches (B.chIn_stage hCH h0 hK)
    (extend_mono B.index_top hi h0s hG hK)
    ((B.aleph1_stage B.index_top hG).trans (B.aleph1_stage _ hK).symm)
    fun r hr h ↦ h.cones_of_keep fun E hE hEI hc ↦ ?_
  rw [B.aleph1_stage] at hc ⊢
  refine catches_extend_of_succ rndBinSeqs_mem isCountableIn_rndBinSeqs hEI hi hK hr
    (fun β hβ hg H hH hJ hle h ↦ .inl ?_) hc _ h0s B.index_top G hG rfl
  exact catches_succ_keeps hβ hg hH hJ (hle hr) (hle hE)
    (keepsCatching_of_traces rndBinSeqs_mem isCountableIn_rndBinSeqs hβ hg hJ
      (ht β hβ hg _ hJ) (hle hr) hEI h)

end Book

end TopologyByExample.Forcing
