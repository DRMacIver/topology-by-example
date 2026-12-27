/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Regular

/-!
# Hausdorff quotients by closed relations

This proof was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. It was moved to the main library by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample

/-- The quotient of a compact Hausdorff space by a closed equivalence relation is Hausdorff. -/
public theorem t2Space_of_closed_relation {C : Type*} [TopologicalSpace C] [CompactSpace C]
    [T2Space C] (s : Setoid C) (hs : IsClosed {p : C × C | s p.1 p.2}) : T2Space (Quotient s) := by
  have hcl : IsClosedMap (Quotient.mk s) := fun F hF ↦ by
    rw [← isQuotientMap_quotient_mk'.isClosed_preimage]
    have : Quotient.mk s ⁻¹' (Quotient.mk s '' F) =
        Prod.snd '' ({p : C × C | s p.1 p.2} ∩ Prod.fst ⁻¹' F) := by
      ext y
      constructor
      · rintro ⟨x, hx, h⟩; exact ⟨(x, y), ⟨Quotient.exact h, hx⟩, rfl⟩
      · rintro ⟨⟨x, y⟩, ⟨h, hx⟩, rfl⟩; exact ⟨x, hx, Quotient.sound h⟩
    change IsClosed (Quotient.mk s ⁻¹' (Quotient.mk s '' F))
    rw [this]
    exact ((hs.inter (hF.preimage continuous_fst)).isCompact.image continuous_snd).isClosed
  have hc : Continuous (Quotient.mk s) := continuous_quotient_mk'
  have hfib (q : Quotient s) : IsClosed (Quotient.mk s ⁻¹' {q}) := by
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    have := hcl {x} isClosed_singleton
    rw [image_singleton] at this
    exact this.preimage hc
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := normal_separation (hfib x) (hfib y)
    ((disjoint_singleton.2 hxy).preimage _)
  refine ⟨(Quotient.mk s '' Uᶜ)ᶜ, (Quotient.mk s '' Vᶜ)ᶜ, (hcl _ hU.isClosed_compl).isOpen_compl,
    (hcl _ hV.isClosed_compl).isOpen_compl, ?_, ?_, disjoint_left.2 fun z hz hz' ↦ ?_⟩
  · rintro ⟨w, hw, rfl⟩; exact hw (hxU rfl)
  · rintro ⟨w, hw, rfl⟩; exact hw (hyV rfl)
  · obtain ⟨w, rfl⟩ := Quotient.exists_rep z
    exact hUV.notMem_of_mem_left (by_contra fun h ↦ hz ⟨w, h, rfl⟩ : w ∈ U)
      (by_contra fun h ↦ hz' ⟨w, h, rfl⟩ : w ∈ V)

end TopologyByExample
