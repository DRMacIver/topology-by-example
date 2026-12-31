/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Closure
public import TopologyByExample.Forcing.NoNewReals.Projected

/-!
# Uniform extension at a coordinate with directed unions

One descending sequence meets all the dense sets in a countable model
while projecting into the specified filter. Use its projection at the next
stage for the new filter. Given any lower bound at the old stage, one may
extend it by the union of the new entries along the sequence. The hypothesis
on closure at the height of the first model suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit CaptureIteration

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {R : Requirement.{u}}
  {θ K U c T o : ZFSet.{u}} {hc : c ∈ κ}

/-- The union extends each projected entry, even when that entry is omitted. -/
private theorem UnionStage.val_le (h : UnionStage S R T hc) (ho : TopName S o)
    (hU : DirectedMeeting (full S) K U) {G} (hG : IsGeneric (before S hc) G)
    (hsub : ∀ p ∈ U, restrict p c ∈ G)
    (hv : val G (ZFSet.sUnion (entries U c)) ∈ ((csIterStageQ M S hc).eval hG).P)
    {p} (hp : p ∈ U) :
    ((csIterStageQ M S hc).eval hG).Le (val G (ZFSet.sUnion (entries U c)))
      (val G (entryAt o c (restrict p (insert c c)))) := by
  have hpr := restrict_mem_P (succ_stage hc S) (ZFSet.mem_inter.mp (hU.sub hp)).1
  have hcs : c ⊆ insert c c := fun _ ↦ ZFSet.mem_insert_of_mem _
  rcases entryAt_eq ho hc hpr with he | ⟨-, he⟩
  · refine h.mono G hG _ (val_entryAt_mem ho hc hpr hG ?_) _ hv fun t ht ↦ ?_
    · rw [restrict_restrict_of_subset hcs]
      exact hsub p hp
    · exact mem_val_sUnion.mpr ⟨_, mem_entries.mpr ⟨p, hp, (pair_mem_restrict.mp he).1⟩, ht⟩
  · rw [he, ← ho.eq c hc, ← (csIterStageQ M S hc).eval_one hG]
    exact ((csIterStageQ M S hc).eval hG).le_one _ hv

/-- A single stage admitting directed unions has the uniform filter extension
property at each model of suitable height which can read its decisions. -/
theorem UnionStage.extendsFilters (h : UnionStage S R T hc) (ho : TopName S o)
    (hKT : Model.height M.carrier K ∈ T) (he : ReadsBounds S R K) :
    ExtendsFilters S o θ K hc := by
  intro θ' N g p _ hK _ _ hcK _ hgM hg hp hpK hpc hpg hq₀
  obtain ⟨U, hU, hpU, hrest⟩ := hg.exists_directed hK hc hcK hgM hp hpK hpg (by
    obtain ⟨q, hq, hqc, hl, -⟩ := hq₀
    exact ⟨q, hq, hqc, hl⟩)
  have hcI := ZFSet.mem_insert_of_mem κ hc
  have hs := succ_stage hc S
  refine ⟨_, hU.projected_mem hK.model.elem.1 hs, hU.filt hK hs hpU,
    hU.mem_projected hpU hpc, fun q hq hqc hl _ ↦ ?_⟩
  let P := before S hc
  let Q := csIterStageQ M S hc
  let σ := ZFSet.sUnion (entries U c)
  have hσ : σ ∈ Q.B := h.union_mem hU
  have hqP : q ∈ P.P := (mem_stage hcI).mpr ⟨hq, hqc⟩
  have hd := hU.decidesBelow ho hK.model he hcK hc h.dense
  have hsub {G} (hG : IsGeneric P G) (hqG : q ∈ G) (p) (hp : p ∈ U) : restrict p c ∈ G := by
    have ht := (le_stage hcI hqc dom_restrict_subset).mpr (hl _ (hrest p hp))
    exact hG.upward hqG ht.mem_right ht
  have hv {G} (hG : IsGeneric P G) (hqG : q ∈ G) : val G σ ∈ (Q.eval hG).P :=
    h.val_mem hK.model hKT hcK hU hd hG (hsub hG hqG)
  have hf : ForcesMem P q σ Q.qP := by
    refine (forcesMem_iff_forall_generic M P hqP (trans Q.B_mem hσ) Q.Q_P_mem
      (Q.B_names _ hσ) Q.Q_P_name).mpr fun _ hG hqG ↦ ?_
    rw [← Q.eval_P hG]
    exact hv hG hqG
  obtain ⟨hr, hrr, -⟩ := csIter_succ_insert S hc hs (mem_twoStepP.mpr ⟨hqP, hσ, hf⟩)
  obtain ⟨hrP, hrd⟩ := (mem_stage hs).mp hr
  refine ⟨_, hrP, hrd, hrr, lb_projected hs fun t ht ↦ ?_⟩
  have hpr := restrict_mem_P hs (ZFSet.mem_inter.mp (hU.sub ht)).1
  refine insert_le_of_eval ho hc hpr dom_restrict_subset hqc ?_ hσ hf fun G hG hqG ↦
    h.val_le ho hU hG (hsub hG hqG) (hv hG hqG) ht
  rw [restrict_restrict_of_subset (show c ⊆ insert c c from fun _ ↦ ZFSet.mem_insert_of_mem _)]
  exact hl _ (hrest t ht)

/-- A single stationary set of heights works for all the union stages. The
other stages may use any uniform filter extension argument, for example
`TreeStage.extendsFilters`. -/
theorem ChainIter.fusion_of_unions (h : ChainIter S o) (hT : IsStationaryIn M.carrier T)
    (R : Requirement.{u}) (hs : ∀ c (hc : c ∈ κ),
      (∀ θ K, ExtendsFilters S o θ K hc) ∨ UnionStage S R T hc) :
    FusionIter S o := by
  refine ⟨h, fun l hl ↦ ?_⟩
  obtain ⟨C, hC, he⟩ := exists_decisions_code S R
  obtain ⟨θ, K, hK, hKT, hlK⟩ := exists_model_height_list hT (C :: l) (by
    simpa [hC] using hl)
  refine ⟨θ, K, hK, fun x hx ↦ hlK x (.tail _ hx), fun c hc ↦ ?_⟩
  rcases hs c hc with hf | hu
  · exact .inl (hf θ K)
  · exact .inl (hu.extendsFilters h.top hKT (he θ K hK (hlK C (.head _))))

end TopologyByExample.Forcing.NoNewReals
