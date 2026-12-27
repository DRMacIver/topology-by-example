/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KnasterDowkerBouquet
public import TopologyByExample.Theorems.LocalCoverObstructions
import Mathlib.Tactic.TypeStar

/-!
# Local covering obstructions at the apex of the Knaster–Kuratowski bouquet

A common inner point close to the apex marks a closed transversal
of the open petals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.KnasterDowkerBouquet

variable {D : Type*} [TopologicalSpace D]

private theorem near_apex {r : ℝ} (hr : 0 < r) : ∃ z : KInner, dist z.val kApex < r := by
  let U := Metric.ball kApex r \ {kBase}
  have ho : IsOpen U := Metric.isOpen_ball.sdiff isClosed_singleton
  have ha : kApex ∈ U := ⟨Metric.mem_ball_self hr, Ne.symm kBase_ne_kApex⟩
  by_contra! hn
  have hs : U ⊆ {kApex} := by
    intro x hx
    by_contra he
    exact (hn ⟨x, he, hx.2⟩).not_gt hx.1
  have : PreconnectedSpace K := KnasterKuratowskiFan.preconnectedSpace
  have hc : IsClopen U := ⟨((finite_singleton _).subset hs).isClosed, ho⟩
  have hb : kBase ∈ U := (hc.eq_univ ⟨_, ha⟩).symm ▸ mem_univ _
  exact hb.2 rfl

/-- A single common mark in each open petal gives a closed subset. -/
theorem closed_level (w : KInner) :
    IsClosed (range (fun d : D ↦ petal d w)) := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff.mpr ⟨fun _ ↦ ⟨_, dist_kApex_pos w, ?_⟩,
    fun d _ ↦ ⟨univ, isOpen_univ, trivial, _, dist_kBase_pos w, ?_, ?_⟩, fun d ↦ ?_⟩
  · rintro d z hz ⟨a, he⟩
    exact hz.ne (congrArg (fun t : KInner ↦ dist t.val kApex) (petal.inj he).2.symm)
  · rintro x _ ⟨a, he⟩
    cases he
  · rintro d _ z hz ⟨a, he⟩
    exact hz.ne (congrArg (fun t : KInner ↦ dist t.val kBase) (petal.inj he).2.symm)
  rw [preimage_compl, isOpen_compl_iff]
  apply ((finite_singleton w).subset ?_).isClosed
  rintro z ⟨a, he⟩
  exact (petal.inj he).2.symm

/-- An uncountable index space prevents Lindelöf or ccc neighbourhoods at the apex. -/
theorem local_obstructions [Uncountable D] :
    ¬ LocallyLindelofSpace (KnasterDowkerBouquet D) ∧
    ¬ LocallyCCCSpace (KnasterDowkerBouquet D) := by
  apply not_local_of_closed_transversals apex (fun d ↦ range (petal d))
    (fun d ↦ (isOpenEmbedding_petal d).isOpen_range)
  · rintro a b _ ⟨z, rfl⟩ ⟨w, he⟩
    exact (petal.inj he).1.symm
  intro U ho hp
  obtain ⟨r, hr, h⟩ := (isOpen_iff.mp ho).1 hp
  obtain ⟨w, hw⟩ := near_apex hr
  exact ⟨_, closed_level w, fun d ↦ ⟨h d w hw, mem_range_self w⟩⟩

end TopologyByExample.KnasterDowkerBouquet
