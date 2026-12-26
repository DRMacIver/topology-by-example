/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiHClosedProducts
public import TopologyByExample.Theorems.WeaklyLindelof
import Mathlib.Tactic.TypeStar

/-!
# The almost and weak Lindelöf properties

A countable union of closures is contained in the closure of the union.
The closed tubes obtained from a quasi-H-closed factor also yield a mixed
product theorem for the weak Lindelöf property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Almost Lindelöf spaces are weakly Lindelöf. -/
theorem AlmostLindelofSpace.weaklyLindelof (h : AlmostLindelofSpace X) :
    WeaklyLindelofSpace X := by
  constructor
  intro 𝒰 ho hc
  obtain ⟨s, hs, hsc, hcov⟩ := h 𝒰 ho hc
  refine ⟨s, hs, hsc, fun x ↦ ?_⟩
  obtain ⟨U, hU, hx⟩ := hcov x
  exact closure_mono (subset_sUnion_of_mem hU) hx

/-- A quasi-H-closed factor preserves weak Lindelöfness. -/
theorem WeaklyLindelofSpace.prod_quasiHClosed [WeaklyLindelofSpace X] (hY : QuasiHClosedSpace Y) :
    WeaklyLindelofSpace (X × Y) := by
  constructor
  intro 𝒰 ho hc
  choose W hw hx t ht hf hcov using hY.tube 𝒰 ho hc
  obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim W hw (fun x ↦ ⟨x, hx x⟩)
  refine ⟨⋃ x ∈ s, t x, iUnion₂_subset fun x _ ↦ ht x,
    hs.biUnion (fun x _ ↦ (hf x).countable), fun z ↦ ?_⟩
  have hm : z ∈ closure ((⋃ x ∈ s, W x) ×ˢ (univ : Set Y)) := by
    rw [closure_prod_eq, closure_univ]
    exact ⟨hd z.1, mem_univ _⟩
  refine closure_minimal ?_ isClosed_closure hm
  intro p hp
  obtain ⟨x, hxs, hpx⟩ := mem_iUnion₂.mp hp.1
  obtain ⟨U, hU, hpU⟩ := hcov x p (subset_closure hpx)
  exact closure_mono (subset_sUnion_of_mem (mem_iUnion₂.mpr ⟨x, hxs, hU⟩)) hpU

end TopologyByExample
