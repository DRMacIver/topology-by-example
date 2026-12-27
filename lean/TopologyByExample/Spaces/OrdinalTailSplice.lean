/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailCeiling
public import TopologyByExample.Spaces.OrdinalTailCapture

/-!
# Combine two tests using the next available coordinate

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I D : Type} [LinearOrder I] [WellFoundedLT I]

theorem splice {M K : Set (WithTop I)} {x y : Space I}
    (h : Agree y.val x.val (ceiling M '' K)) :
    ∃ z : Space I, z ∈ box x K ∧ z ∈ box y M := by
  let w : Space I := ⟨_, ceiling_span M (x * y)⟩
  have he (t : WithTop I) :
      t ∈ (x * w).val ↔ t ∈ x.val ∆ (ceiling M ⁻¹' (x.val ∆ y.val)) := Iff.rfl
  refine ⟨x * w, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · simp only [he, mem_symmDiff, mem_preimage, h _ (mem_image_of_mem _ hi)]
    tauto
  simp only [he, mem_symmDiff, mem_preimage, ceiling_fixed _ hi]
  tauto

variable [Nonempty I]

/-- Choose at most ℵ₁ members whose union is dense in the full union. -/
theorem select_open (U : D → Set (Space I)) (ho : ∀ d, IsOpen (U d)) :
    ∃ C : Set D, #C ≤ ℵ₁ ∧ ⋃ d, U d ⊆ closure (⋃ d ∈ C, U d) := by
  let A := ⋃ d, U d
  choose f hf using fun x : A ↦ mem_iUnion.mp x.property
  choose L hc hs using fun x : A ↦ basic ((ho _).mem_nhds (hf x))
  obtain ⟨M, E, he, hl, hr⟩ := common (fun x : A ↦ x.val) L hc
  refine ⟨f '' E, mk_image_le.trans he, fun x hx ↦ mem_closure_iff.mpr fun V hv ht ↦ ?_⟩
  obtain ⟨K, hk, hv'⟩ := basic (hv.mem_nhds ht)
  have hm : ceiling M '' K ⊆ insert ⊤ M := by
    rintro _ ⟨t, _, rfl⟩
    exact (ceiling_spec M t).1.2
  obtain ⟨y, hy, ha⟩ := hr _ hm (hk.image _) ⟨x, hx⟩
  obtain ⟨z, hz, hz'⟩ := splice ha
  exact ⟨z, hv' hz, mem_biUnion (mem_image_of_mem _ hy) (hs y (Agree.mono hz' (hl _ hy)))⟩

end TopologyByExample.OrdinalTail
