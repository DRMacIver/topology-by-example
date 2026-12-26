/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Evaluation
public import TopologyByExample.Forcing.Boolean.Dense
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Elementary generics and complete embeddings

The image of a dense set is predense. A generic meets that image
inside the elementary submodel, where a preimage can also be found.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

/-- Projecting a `K`-generic filter `G` on `Q` back along a `CompleteEmbedding i : P ↪ Q`
with `P, Q, i.fn ∈ K` yields a `K`-generic filter on `P`. -/
theorem isElemGeneric_preimage {V : Set ZFSet.{u}} [TransitiveModel V]
    {P Q : ForcingPoset V} (i : CompleteEmbedding P Q) {θ K : ZFSet.{u}}
    (hK : ElemModel V θ K) (hPK : P.P ∈ K) (hPLe : P.le ∈ K) (h1PK : P.one ∈ K)
    (hQK : Q.P ∈ K) (hQLe : Q.le ∈ K) (hIF : i.fn ∈ K)
    {G : Set ZFSet.{u}} (hG : IsElemGeneric Q K G) :
    IsElemGeneric P K { p | p ∈ i.preimage G ∧ p ∈ K } := by
  have h1 : P.one ∈ i.preimage G := ⟨P.one_mem_P, i.map_one.symm ▸ hG.one_mem⟩
  refine IsElemGeneric.of_compatible hK hPK hPLe (fun _ hp ↦ ⟨hp.1.1, hp.2⟩)
    ⟨h1, h1PK⟩ ?_ ?_ ?_
  · rintro p r ⟨hp, _⟩ hrP hrK hle
    exact ⟨⟨hrP, hG.upward hp.2 (i.apply_mem_P hrP) (hK.lookup hIF hrK)
      (i.mono p hp.1 r hrP hle)⟩, hrK⟩
  · intro p r hp hr
    exact i.compat_of_apply hp.1.1 hr.1.1 (hG.compat hp.1.2 hr.1.2)
  intro D hDK hD
  let E := ZFSet.sep (fun q ↦ ∃ d ∈ D, d ∈ P.P ∧ ZFSet.pair d q ∈ i.fn) Q.P
  have hEK : E ∈ K := by unfold E; elem_sep_mem
  have he : ∀ q ∈ G, ∃ r ∈ E, Q.Compat q r := by
    intro q hq
    obtain ⟨p, hp, hr⟩ := i.reduction q (hG.subset_P hq)
    obtain ⟨d, hd, hdp⟩ := hD _ hp
    exact ⟨apply i.fn d, ZFSet.mem_sep.mpr
      ⟨i.apply_mem_P hdp.mem_left, d, hd, hdp.mem_left, i.graph_pair hdp.mem_left⟩,
      (hr _ hdp.mem_left hdp).symm⟩
  obtain ⟨q, hq, hqE⟩ := hG.meets_of_compatible hK hQK hQLe hEK he
  have hqK := hG.subset_K hq
  have hw : ∃ d ∈ K, d ∈ D ∧ d ∈ P.P ∧ ZFSet.pair d q ∈ i.fn := by
    elem_witness
    obtain ⟨-, d, hd, hdp, hdq⟩ := ZFSet.mem_sep.mp hqE
    exact ⟨d, hK.down (hK.member hDK) hd, hd, hdp, hdq⟩
  obtain ⟨d, hk, hd, hp, hf⟩ := hw
  have h : apply i.fn d = q := apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hf
  exact ⟨d, ⟨⟨hp, h.symm ▸ hq⟩, hk⟩, hd⟩

end TopologyByExample.Forcing.Elementary
