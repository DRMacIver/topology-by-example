/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Witness
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.LaverHitting.Guard

/-!
# Preserving ω-hitting families across an iteration

A proposed counterexample and a condition forcing it can be placed in a
countable elementary submodel. At the earlier stage choose one member of
the family to meet the tests of the generic submodel. The master condition
extension property keeps this set hitting in the later generic submodel,
which contains all tails of all rows of the proposed counterexample.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open TransitiveModel

variable {M : CTM.{u}} {κ α β F σ : ZFSet.{u}} {S : CSIterSpec M κ}
  {hα : α ∈ insert κ κ} {hβ : β ∈ insert κ κ}

private theorem prefix_val {P : ZFSet.{u}} {G : Set ZFSet.{u}} (hs : IsName P σ) :
    val {p | p ∈ P ∧ p ∈ G} σ = val G σ := by
  refine (val_eq_of_inter_eq ?_ hs).symm
  ext p
  exact and_comm

/-- An iteration with the master condition extension property preserves
every ω-hitting family from each proper initial segment. -/
theorem Extension.preserves (he : Extension M S hα) (hp : CSIterAllProper M S)
    (hb : β ∈ insert κ κ) (hba : β ⊆ α)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G)
    (hf : F ∈ (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier)
    (hh : OmegaHittingIn (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier F) :
    OmegaHittingIn (M.extend _ hG).carrier F := by
  let P := csIterPoset M S hb
  let Q := csIterPoset M S hα
  have hpre := csIter_generic_restrict S hb hα hba hG
  obtain ⟨σ, hs, hn, rfl⟩ := hf
  obtain ⟨a, ha, hgood⟩ := local_hitting hpre hs hn hh
  rw [prefix_val hn]
  intro D hD htests
  obtain ⟨δ, hd, hnd, rfl⟩ := hD
  by_contra hfail
  have hn' : IsName Q.P σ := name_later (S := S) (hk := hb) (hl := hα) hba hn
  obtain ⟨b, hbG, hbad⟩ := local_failure hG hs hn' hd hnd htests hfail
  obtain ⟨p, hpg, hpa, hpb⟩ := hG.directed ha.2 hbG
  have hres : P.Le (restrict p β) a := by
    have ha' := (mem_csIterP S hb).mp ha.1
    have h := csIter_le_restrict S hb hα hpa
    rwa [CSIter.restrict_self ha'.2.1 ha'.2.2.1] at h
  obtain ⟨θ, N, h⟩ := exists_parameters M P Q (csIter_mem_M S hb) (hG.subset hpg) hd
  have hP := csIter_isProper_of_shelahIH S hb (csIter_shelah_extension S hp hb)
  obtain ⟨τ, ht, hnt, q, hq, hgen, hit, hmem⟩ := h.witness hP hres.mem_left hs hn
    (fun K hK hpk ↦ hgood K hK (hK.upward hpk ha.1 hres))
  obtain ⟨r, hr, hrq, hng, hkeep⟩ := he h.mem h.regular h.large h.power h.elem
    h.fullSet h.fullOrder hb hba h.index hq.mem_left hgen ht hnt hit h.cond (hG.subset hpg) hq
  obtain ⟨K, hK, hrK⟩ := exists_generic M Q hr.mem_left
  have hqK : q ∈ K := hrq ▸ hK.upward hrK
    (csIter_le_restrict_self S hb hα hba hr.mem_left).mem_right
    (csIter_le_restrict_self S hb hα hba hr.mem_left)
  have hv := hmem _ (csIter_generic_restrict S hb hα hba hK) ⟨hq.mem_left, hqK⟩
  rw [prefix_val hnt, prefix_val hn] at hv
  obtain ⟨htests', hnone⟩ := hbad _ hK (hK.upward hrK (hG.subset hbG) (hr.trans hpb))
  exact hnone ⟨_, hv, h.meets hnd hng hkeep hK hrK htests'⟩

end TopologyByExample.Forcing.LaverHitting
