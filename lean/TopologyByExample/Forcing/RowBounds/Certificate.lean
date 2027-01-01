/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Bounds
public import TopologyByExample.Forcing.RowBounds.Ground
public import TopologyByExample.Forcing.RowBounds.BridgeSentences
public import TopologyByExample.Forcing.RowBounds.BridgeUniverse
public import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Consistency of the list bounds

Over CH the forcing preserves the list coverage and keeps the
continuum at most the size of the index set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

/-- A model of the list bounds with continuum at most ℵ₂. -/
theorem model : ∃ K : CTM.{u}, PrincipleIn K.carrier ∧
    HasInjectionIn K.carrier (powersetIn K.carrier ZFSet.omega) (aleph2In K.carrier) := by
  obtain ⟨N, hch⟩ := exists_ctm_ch_constructible.{u}
  obtain ⟨b, hb, hb', e, he, he', hex⟩ := exists_lists N hch
  let S : System N.carrier := ⟨e, he⟩
  obtain ⟨G, hG, -⟩ := exists_generic N S.poset S.poset.one_mem_P
  let K := N.extend S.poset hG
  have sub : N.carrier ⊆ K.carrier := subset_genericExtension S.poset hG.one_mem
  have hk := aleph2In_mem (M := N.carrier)
  obtain ⟨g, hg, hg'⟩ := S.bounds N hex hb' hG
  refine ⟨K, ?_, continuum_le_aleph2_of_ccc hch S.ccc S.size hG⟩
  change PrincipleIn (N.extend S.poset hG).carrier
  unfold PrincipleIn
  rw [ccc_aleph2In_eq N S.poset S.ccc hG]
  refine ⟨b, ?_, fun n hn m hm h ↦ ((hb' n hn).symm.trans h).trans (hb' m hm),
    e, ?_, he', covers_extension N S.poset S.ccc hG hex.covers, g, hg, hg'⟩
  · obtain ⟨h, h'⟩ := (mem_funsIn omega_mem hk).mp hb
    exact (mem_funsIn omega_mem (sub hk)).mpr ⟨sub h, h'⟩
  · obtain ⟨h, h'⟩ := (mem_funsIn (prod_mem hk omega_mem) hk).mp he
    exact (mem_funsIn (prod_mem (sub hk) omega_mem) (sub hk)).mpr ⟨sub h, h'⟩

open CTM.Witnesses

/-- Joint relative consistency in the countable transitive model framework. -/
theorem consistent : Nonempty (ConsistentWithZFC Hypothesis) := by
  obtain ⟨K, hp, hc⟩ := model.{0}
  have h₁ : K.Witnesses Principle := of_sentence PrincipleIn.hasSentence PrincipleIn.univ_iff hp
  have h₂ := of_sentence (M := K) continuum_le_hasSentence continuum_le_univ_iff hc
  exact (h₁.and h₂).consistent

assert_standard_axioms consistent

end TopologyByExample.Forcing.RowBounds

end
