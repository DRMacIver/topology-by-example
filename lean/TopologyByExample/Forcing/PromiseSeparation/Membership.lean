/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Twin
import TopologyByExample.Forcing.Iteration.CS.ExtendGeneric
import TopologyByExample.Forcing.ProperPreservation.Stages

/-!
# Testing membership at the coordinates of the support

A condition of a countable support iteration belongs to a generic filter if its restriction to
the successor of every coordinate of its support belongs to the filter. At successors this follows
from the two-step description, and at limits from the membership criterion for limits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PromiseSeparation

open TransitiveModel PPointLimit Unpredictable LaverHitting.Successor

variable {M : CTM.{u}} {κ b d r : ZFSet.{u}} {S : CSIterSpec M κ}
  {G : Set ZFSet.{u}} {hb : b ∈ insert κ κ}

/-- Membership up to and including one coordinate of the support. -/
theorem mem_restrict_succ (hG : IsGeneric (P S hb) G) (hr : r ∈ (P S hb).P)
    (hd : d ∈ b) (hdr : d ∈ dom r) :
    restrict r (insert d d) ∈ G ↔ restrict r d ∈ G ∧ val G (apply r d) ∈ coord G d := by
  have hdκ := csIter_subset_kappa S hb hd
  have hdi := ZFSet.mem_insert_of_mem κ hdκ
  have hs := csIter_succ_mem_insert S hdκ
  have hsb : insert d d ⊆ b := fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (fun h ↦ h ▸ hd)
    fun h ↦ (csIter_isOrdinal S hb).isTransitive _ hd h
  have hii := ZFSet.mem_insert d d
  have hn := (coord_name hb hd hr hdr hdi).2
  have hsub := mem_succ_iff hdκ (upTo_generic hs hsb hG) (res_mem hs hr)
  have hdom : d ∈ dom (restrict r (insert d d)) := by
    rw [dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨hdr, hii⟩
  rw [restrict_restrict_of_subset subset_succ, upTo_upTo subset_succ, imp_iff_right hdom,
    apply_restrict ((mem_csIterP S hb).mp hr).2.1 hdr hii,
    coord_upTo hsb hG hii] at hsub
  have hv : val (upTo S hs G) (apply r d) = val G (apply r d) := by
    rw [← val_upTo (hc := hdi) _ hn, upTo_upTo subset_succ, val_upTo _ hn]
  rw [hv] at hsub
  exact ⟨fun h ↦ let ⟨h1, h2⟩ := hsub.mp ⟨res_mem hs hr, h⟩; ⟨h1.2, h2⟩,
    fun h ↦ (hsub.mpr ⟨⟨res_mem hdi hr, h.1⟩, h.2⟩).2⟩

/-- It suffices to test membership on the support of the condition. -/
theorem mem_of_support (hG : IsGeneric (P S hb) G) (hr : r ∈ (P S hb).P)
    (h : ∀ d ∈ dom r, restrict r (insert d d) ∈ G) : r ∈ G := by
  suffices h' : ∀ c (hc : c ∈ insert κ κ), c ⊆ b → restrict r c ∈ upTo S hc G by
    have hm := h' b hb fun _ h ↦ h
    rwa [res_self hr, upTo_self hG] at hm
  refine PartitionForcing.stage_induction_of_limit ?_ ?_ S
  · intro d hd hs ih hsb
    by_cases hdr : d ∈ dom r
    · exact ⟨res_mem hs hr, h d hdr⟩
    refine (mem_succ_iff hd (upTo_generic hs hsb hG) (res_mem hs hr)).mpr ⟨?_, ?_⟩
    · rw [restrict_restrict_of_subset subset_succ, upTo_upTo subset_succ]
      exact ih (subset_succ.trans hsb)
    · rw [dom_restrict]
      exact fun h ↦ (hdr (ZFSet.mem_inter.mp h).1).elim
  · intro c hc hlim ih hcb
    refine mem_of_restrict hc hlim (upTo_generic hc hcb hG) (res_mem hc hr) fun d hd ↦ ?_
    have hdc := (csIter_isOrdinal S hc).isTransitive d hd
    have hdi := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hc hd)
    rw [restrict_restrict_of_subset hdc]
    exact ⟨mem_mono hc hdc (res_mem hdi hr), (ih d hd hdi (hdc.trans hcb)).2⟩

end TopologyByExample.Forcing.PromiseSeparation
