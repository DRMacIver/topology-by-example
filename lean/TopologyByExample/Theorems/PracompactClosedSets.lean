/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.ClosedRetracts
import Mathlib.Tactic.TypeStar

/-!
# Countable pracompactness with closed countable sets

A sequence without repetitions in the dense set would be impossible,
since its range stays closed after removing any single point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countably pracompact space in which countable sets are closed is finite. -/
theorem CountablyPracompactSpace.finite [CountableSetsClosed X]
    (h : CountablyPracompactSpace X) : Finite X := by
  obtain ⟨D, hd, hc⟩ := h
  have hfin : D.Finite := by
    by_contra hi
    let e : ℕ ↪ D := (show D.Infinite from hi).natEmbedding _
    let u := Subtype.val ∘ e
    have hu : Function.Injective u := Subtype.val_injective.comp e.injective
    obtain ⟨x, hx⟩ := hc u (fun n ↦ (e n).property)
    have he := CountableSetsClosed.out (range u \ {x}) ((countable_range u).mono sdiff_subset)
    have hn : (range u \ {x})ᶜ ∈ 𝓝 x := he.isOpen_compl.mem_nhds (by simp)
    have hf : ∃ᶠ n in atTop, u n = x := (mapClusterPt_iff_frequently.mp hx _ hn).mono
      fun n h ↦ by_contra fun hne ↦ h ⟨mem_range_self n, hne⟩
    obtain ⟨m, hm⟩ := hf.exists
    obtain ⟨n, hn, hmn⟩ := (hf.and_eventually (eventually_gt_atTop m)).exists
    exact hmn.ne (hu (hm.trans hn.symm))
  have he := hd.closure_eq
  rw [(CountableSetsClosed.out D hfin.countable).closure_eq] at he
  exact finite_univ_iff.mp (he ▸ hfin)

end TopologyByExample
