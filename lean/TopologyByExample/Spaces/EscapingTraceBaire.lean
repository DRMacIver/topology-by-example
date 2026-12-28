/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceComplete
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Separation.Regular

/-!
# The Baire property of spaces with a complete development

Follow the dense open sets and the developing covers together by
successively smaller closed neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Topology

variable {X : Type} [TopologicalSpace X] [RegularSpace X] {G : ℕ → Set (Set X)}

theorem IsCompleteDevelopment.baire (h : IsCompleteDevelopment G) : BaireSpace X := by
  refine ⟨fun D ho hd ↦ dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
  have aux (n : ℕ) (A : {A : Set X // IsOpen A ∧ A.Nonempty}) :
      ∃ B : {B : Set X // IsOpen B ∧ B.Nonempty}, closure B.val ⊆ A.val ∩ D n ∧
        ∃ V ∈ G n, closure B.val ⊆ V := by
    obtain ⟨x, hx⟩ := (hd n).inter_open_nonempty _ A.property.1 A.property.2
    obtain ⟨V, hv, hp⟩ := mem_sUnion.mp
      (show x ∈ ⋃₀ G n by rw [(h.covers n).2]; exact mem_univ _)
    have hO := (A.property.1.inter (ho n)).inter ((h.covers n).1 V hv)
    obtain ⟨C, hc, hcl, hs⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds ⟨hx, hp⟩)
    have ht := (closure_minimal interior_subset hcl).trans hs
    exact ⟨⟨interior C, isOpen_interior, x, mem_interior_iff_mem_nhds.mpr hc⟩,
      ht.trans inter_subset_left, V, hv, ht.trans inter_subset_right⟩
  choose g hg hr using aux
  let V : ℕ → {A : Set X // IsOpen A ∧ A.Nonempty} := Nat.rec ⟨U, hu, hn⟩ g
  let F (n : ℕ) := closure (V (n + 1)).val
  have hm : Antitone F := antitone_nat_of_succ_le fun n ↦
    ((hg (n + 1) (V (n + 1))).trans inter_subset_left).trans subset_closure
  obtain ⟨x, hx⟩ := h.complete F hm (fun n ↦
    ⟨isClosed_closure, (V (n + 1)).property.2.mono subset_closure⟩) (fun n ↦ hr n (V n))
  have he (n) : x ∈ (V n).val ∩ D n := hg n (V n) (mem_iInter.mp hx n)
  exact ⟨x, (he 0).1, mem_iInter.mpr fun n ↦ (he n).2⟩

end TopologyByExample.EscapingTraces
