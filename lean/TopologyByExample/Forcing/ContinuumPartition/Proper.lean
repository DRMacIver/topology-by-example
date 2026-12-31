/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Fusion
public import TopologyByExample.Forcing.Proper.CountableCover

/-!
# Properness of the pseudo-product

A condition below the pure limit changes only finitely many old coordinates.
The change was anticipated for each dense set in the elementary submodel.
The corresponding condition in the dense set is compatible with this extension
of the limit, giving properness and hence countable covering.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ b z u s r : ZFSet.{u}} {hk : κ ∈ M}

theorem exists_changes (h : (poset hk).Le z b) :
    ∃ u ∈ patches M κ, u ⊆ z ∧ dom u ⊆ dom b ∧
      ∀ i ∈ dom b, i ∉ dom u → apply z i = apply b i := by
  obtain ⟨hz, hb, hdom, -, A, hA, he⟩ := (le_poset hk).mp h
  obtain ⟨ha, -, hfin⟩ := (mem_finSubsetsIn hk).mp hA
  let u := restrict z (A ∩ dom b)
  have hu := restrict_cond hz (inter_mem ha (dom_mem (cond_mem hb)))
  have hd : dom u = dom z ∩ (A ∩ dom b) := dom_restrict
  have hf : IsFiniteIn M (dom u) := isFiniteIn_of_subset (dom_mem (cond_mem hu)) ha
    (fun _ hi ↦ (mem_inter.mp (mem_inter.mp (hd ▸ hi)).2).1) hfin
  refine ⟨u, (mem_finPartialFunsIn hk words_mem).mpr
    ⟨cond_mem hu, cond_subset hu, func hu, hf⟩, fun _ h ↦ (mem_restrict.mp h).1,
    fun _ hi ↦ (mem_inter.mp (mem_inter.mp (hd ▸ hi)).2).2, fun i hi hn ↦ he i hi fun ht ↦ ?_⟩
  exact hn (hd.symm ▸ mem_inter.mpr ⟨hdom hi, mem_inter.mpr ⟨ht, hi⟩⟩)

theorem compat_of_prediction (hz : z ∈ (poset hk).P) (hb : b ∈ (poset hk).P)
    (hu : u ∈ patches M κ) (huz : u ⊆ z)
    (he : ∀ i ∈ dom b, i ∉ dom u → apply z i = apply b i)
    (hs : s ∈ (poset hk).P) (hr : (poset hk).Le r (patch s u)) (hsub : patch r s ⊆ b) :
    (poset hk).Compat z r := by
  obtain ⟨hrP, hw, -, hle, A, ha, heq⟩ := (le_poset hk).mp hr
  have huP := patch_is_cond hk hu
  have ht := patch_cond hrP hs
  have hcase (i) (hi : i ∈ dom r) :
      (i ∈ dom (patch s u) ∧ apply z i = apply (patch s u) i) ∨ apply z i = apply r i := by
    by_cases hiu : i ∈ dom u
    · exact .inl ⟨finSeqs_subset_dom_of_subset (sub_patch s u) hiu,
        (value_eq hz huz (func huP) hiu).trans (patch_at hs huP hiu).symm⟩
    have hit : i ∈ dom (patch r s) := (dom_patch r s).symm ▸ mem_union.mpr (.inl hi)
    have hz' := (he i (finSeqs_subset_dom_of_subset hsub hit) hiu).trans
      (value_eq hb hsub (func ht) hit)
    by_cases his : i ∈ dom s
    · exact .inl ⟨(dom_patch s u).symm ▸ mem_union.mpr (.inl his),
        hz'.trans ((patch_at hrP hs his).trans (patch_off hs huP his hiu).symm)⟩
    exact .inr (hz'.trans (patch_off hrP hs hi his))
  have hp := patch_cond hz hrP
  refine ⟨patch z r, hp, patch_le hz hrP ?_ ha ?_, le_of_pure hp hrP (sub_patch z r)⟩
  · intro i _ hi
    rcases hcase i hi with ⟨hiw, h⟩ | h
    · rw [h]
      exact hle i hiw
    exact h.subset
  intro i _ hi hn
  rcases hcase i hi with ⟨hiw, h⟩ | h
  · exact (heq i hiw hn).trans h.symm
  exact h.symm

/-- The pseudo-product of any set of Cohen orders is proper. -/
theorem proper (hk : κ ∈ M) : IsProperIn M (poset hk) := by
  intro θ hθ hreg hlarge _ N hN hP hL p hp hn
  have h : Model M θ N := ⟨hθ, hreg, hlarge, hN⟩
  obtain ⟨b, hb, hpb, hbn, hwork⟩ := exists_fusion h hP hL hp hn
  refine ⟨b, hb, le_of_pure hb hp hpb, hb, fun D hd _ hD z hz ↦ ?_⟩
  obtain ⟨u, hu, huz, hub, he⟩ := exists_changes hz
  have hun := patch_supported_elem hk h hn hu fun _ hi ↦ hbn (hub hi)
  obtain ⟨s, hs, r, hr, hrn, hle, hsub⟩ := hwork u hun D hd hu hD
  exact ⟨r, mem_inter.mpr ⟨hr, hrn⟩, compat_of_prediction hz.mem_left hb hu huz he hs hle hsub⟩

end TopologyByExample.Forcing.CohenPseudoProduct
