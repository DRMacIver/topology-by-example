/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPLeaves
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Countable coordinate patterns prevent weak Lindelöfness

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable (A : Type) [Nonempty A] (q : Mode)

theorem not_weak : ¬WeaklyLindelofSpace (Space A q) := by
  intro h
  obtain ⟨K, hk, he⟩ := independent A
  obtain ⟨C, hc, hd⟩ := WeaklyLindelofSpace.elim (fun x : Space A q ↦ box x K)
    (fun x ↦ (box_clopen x hk.1).isOpen) (fun x ↦ ⟨x, mem_box⟩)
  have hs : 𝒫 K ⊆ (fun x : Space A q ↦ x.val ∩ K) '' C := by
    intro S hm
    let y := includeSet A q ⟨S, hk.1.mono hm, hm.trans hk.2⟩
    obtain ⟨x, hx, hu⟩ := mem_closure_iff.mp (hd y) _ (box_clopen _ hk.1).isOpen mem_box
    obtain ⟨z, hz, he⟩ := mem_iUnion₂.mp hu
    have hzy : Agree z.val S K := (Agree.symm he).trans hx
    refine ⟨z, hz, Set.ext ?_⟩
    intro i
    exact ⟨fun h ↦ (hzy i h.2).mp h.1, fun h ↦ ⟨(hzy i (hm h)).mpr h, hm h⟩⟩
  have hle := le_aleph0_iff_set_countable.mpr ((hc.image _).mono hs)
  rw [mk_powerset, he, two_power_aleph0] at hle
  exact aleph0_lt_continuum.not_ge hle

end TopologyByExample.RankedP
