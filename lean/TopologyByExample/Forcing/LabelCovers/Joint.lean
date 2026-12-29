/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Extend

/-!
# A finite cover with a common extension

Replace the finite cover from the preparation by representatives at lower indices. They cover
the target because it is subordinate to its distinguished set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R B H J f p : ZFSet.{u}}

/-- The finite free set poset meets the joint criterion for finite covers. -/
theorem Good.joint (h : Good V B H) (hR : R ∈ V) (ht : Blocks V R)
    (hJ : J ∈ V) (hs : J ⊆ aleph1In V) (hu : IsCofinalAleph1In V J)
    (hf : f ∈ V) (hff : ZFSet.IsFunc J B f) (hh : ∀ i ∈ J, apply f i ⊆ apply H i)
    (hp : p ∈ V) (hpf : ZFSet.IsFunc J (poset hR).P p) : Joint (poset hR) J f p := by
  obtain ⟨I, hIJ, r, k, he⟩ := exists_petals hJ hs hu hp hpf (R := R)
    fun _ hi ↦ apply_mem_codomain hpf hi
  obtain ⟨δ, hδ, h0, i, hi, hδi, hhi, F, hF, hc, hm⟩ :=
    he.prepare hR ht h hJ hIJ hf hff hh
  obtain ⟨q, hq, hqi, -, E, hE, hes, heq, hr⟩ :=
    he.replace hR hi hδ hδi hhi (finite_of_mem_finSubsetsIn aleph1In_mem hF) hm h0
  refine ⟨i, hIJ hi, E, hE, fun l hl ↦ ?_, fun x hx ↦ ?_, q, hq, hqi, heq⟩
  · obtain ⟨hl, hlδ⟩ := ZFSet.mem_inter.mp (hes hl)
    exact ZFSet.mem_inter.mpr ⟨hIJ hl, mem_aleph1In_trans (he.sub hi) hlδ hδi⟩
  · obtain ⟨j, hj, hxj⟩ := hc x hx
    exact hr j hj x (ZFSet.mem_inter.mpr ⟨hxj, hh i (hIJ hi) hx⟩)

end TopologyByExample.Forcing.LabelCovers
