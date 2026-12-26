/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenPairs.Meeting
import TopologyByExample.Forcing.Layer025

/-!
# An array of ω₁ Cohen reals meeting dense relations on pairs

The finite strings form a countable set. For any name for a dense relation
on pairs of them, a nice representation has countable support. Its support
is the exceptional set for that relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CohenPairs

open TransitiveModel CohenSymmetry

/-- The first ω₁ coordinates in a Cohen extension witness the array hypothesis. -/
theorem cohenPoset_hypothesisIn (N : CTM.{u}) {κ : ZFSet.{u}} (hk : κ ∈ N.carrier)
    (hs : aleph1In N.carrier ⊆ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset N.carrier κ hk) G) :
    HypothesisIn (N.extend (cohenPoset N.carrier κ hk) hG).carrier := by
  let P := cohenPoset N.carrier κ hk
  have h1 := ccc_aleph1In_eq N P (cohenPoset_hasCCC hk) hG
  unfold HypothesisIn
  rw [h1]
  refine ⟨_, sUnion_mem (genericSet_mem_genericExtension P hG.toIsFilter), ?_, ?_⟩
  · intro i _ n _ b _ c _ hb hc
    obtain ⟨p, hp, hpb⟩ := ZFSet.mem_sUnion.mp hb
    obtain ⟨q, hq, hqc⟩ := ZFSet.mem_sUnion.mp hc
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed ((mem_genericSet hG.subset).mp hp)
      ((mem_genericSet hG.subset).mp hq)
    exact bit_unique hk (hG.subset hr) (((cohenPoset_le_iff hk).mp hrp).2.2 hpb)
      (((cohenPoset_le_iff hk).mp hrq).2.2 hqc)
  intro R hr hd
  obtain ⟨τ, ht, hn, rfl⟩ := hr
  have hb : rndBinSeqs ∈ N.carrier := rndBinSeqs_mem
  have hc : IsCountableIn N.carrier (ZFSet.prod rndBinSeqs rndBinSeqs) :=
    hasInjectionIn_prod_of_bounds omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      hb hb isCountableIn_rndBinSeqs isCountableIn_rndBinSeqs
  obtain ⟨F, hf, hsup, he⟩ := countable_nice_name N hk (prod_mem hb hb) hc ht hn
  obtain ⟨hm, -, g, hg, hi⟩ := (mem_cntSubsetsIn hk).mp hsup
  refine ⟨_, subset_genericExtension P hG.one_mem hm,
    ⟨g, subset_genericExtension P hG.one_mem hg, hi⟩, ?_⟩
  exact fun i h j h' hi' hj' hij ↦ hit_of_fresh N hk hG (hs h) (hs h') hij hf
    (fun d h ↦ he d h G hG) hi' hj' hd

/-- Adding ω₂ Cohen reals gives the array hypothesis together with the failure of CH. -/
theorem exists_model :
    ∃ N : CTM.{u}, HypothesisIn N.carrier ∧ ¬CHIn N.carrier := by
  obtain ⟨N⟩ := exists_ctm.{u}
  let P := cohenPoset N.carrier (aleph2In N.carrier) aleph2In_mem
  obtain ⟨G, hG, -⟩ := exists_generic N P P.one_mem_P
  exact ⟨N.extend P hG, cohenPoset_hypothesisIn N aleph2In_mem
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hG, cohenPoset_not_CH N hG⟩

end TopologyByExample.Forcing.CohenPairs
