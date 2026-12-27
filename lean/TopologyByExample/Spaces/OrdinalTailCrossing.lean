/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailCurves
public import TopologyByExample.Spaces.OrdinalTailExtensions

/-!
# The double-order obstruction to normality

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

namespace Double

variable {I : Type} [LinearOrder I] {p : I} (e : Iio p ≃o Ici p)

theorem trace_approaches (h : ¬Short I) (b : Bool) :
    last I ∈ closure (incl I '' trace e b) := by
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨K, hk, hs⟩ := basic (hu.mem_nhds hx)
  obtain ⟨a, ha⟩ := above_countable h ((hk.image (paired e)).preimage WithTop.coe_injective)
  let x : Space I := ⟨mask e b (tail a), mask_mem e b a⟩
  have ht : x ∈ trace e b := (trace_mem e).mpr ⟨a, rfl⟩
  refine ⟨incl I x, hs ?_, mem_image_of_mem _ ht⟩
  intro i hi
  change i ∈ mask e b (tail a) ↔ i ∈ ({⊤} : Set (WithTop I))
  rw [← mask_last e b, mask, mask, mem_inter_iff, mem_inter_iff, mem_preimage, mem_preimage]
  have he : paired e i ∈ tail a ↔ paired e i ∈ ({⊤} : Set (WithTop I)) := by
    have hm := mem_image_of_mem (paired e) hi
    cases h' : paired e i with
    | top => exact iff_of_true (top_mem_tail _) rfl
    | coe j =>
      rw [h'] at hm
      exact iff_of_false (fun hz ↦ (ha j hm).not_ge (mem_tail.mp hz)) WithTop.coe_ne_top
  rw [he]

omit e in
theorem not_normal [WellFoundedLT I] [Nonempty I] (h : Double I) (hl : Long I) :
    ¬NormalSpace (Space I) := by
  obtain ⟨p, ⟨e⟩⟩ := h
  intro hn
  obtain ⟨f, hf, hg, _⟩ := exists_continuous_zero_one_of_isClosed (closed_trace e false)
    (closed_trace e true) (disjoint_trace e)
  obtain ⟨g, hc, he⟩ := extend_functions (Or.inr hl) _ f.continuous
  have constant (b : Bool) (r : ℝ) (hr : ∀ x ∈ trace e b, f x = r) : g (last I) = r := by
    have hh : incl I '' trace e b ⊆ g ⁻¹' {r} := by
      rintro _ ⟨x, hx, rfl⟩
      exact (he x).trans (hr x hx)
    exact closure_minimal hh (isClosed_singleton.preimage hc) (trace_approaches e hl.not_short b)
  exact zero_ne_one ((constant _ _ hf).symm.trans (constant _ _ hg))

end Double

end TopologyByExample.OrdinalTail
