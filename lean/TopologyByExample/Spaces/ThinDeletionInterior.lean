/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionComparison

/-!
# The closure of the interior

The closure of the interior of an arbitrary set is unaffected
by bounded nowhere dense deletions. The α-class and quasicontinuity
to arbitrary spaces therefore agree as well.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {κ : Cardinal.{0}}

theorem closure_interior {A : Set X} :
    closure (interior (toBase (J := ideal X κ) ⁻¹' A)) =
      toBase ⁻¹' closure (interior A) := by
  refine subset_antisymm (closure_minimal ?_ (isClosed_closure.preimage continuous_toBase)) ?_
  · intro x hx
    obtain ⟨U, hu, hx, E, he, -, hs⟩ :=
      IdealRefinement.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hx)
    exact patch hu (mem_ideal.mp he).1 (fun y hy ↦ hs (a := toBase.symm y) hy) hx
  · have ho := (isOpen_interior (s := A)).preimage (continuous_toBase (J := ideal X κ))
    have h := closure_mono (interior_maximal (preimage_mono interior_subset) ho)
    rw [codense.closure_eq ho] at h
    exact h

theorem alpha_class {A : Set X} :
    AlphaOpen (toBase (J := ideal X κ) ⁻¹' A) ↔ AlphaOpen A := by
  unfold AlphaOpen
  rw [closure_interior, codense.interior_eq isClosed_closure]
  exact ⟨fun h y hy ↦ h (a := toBase.symm y) hy, preimage_mono⟩

/-- The closure of the interior and the class of α-open sets are unchanged. -/
theorem closure_interior_alpha (A : Set X) :
    closure (interior (toBase (J := ideal X κ) ⁻¹' A)) = toBase ⁻¹' closure (interior A) ∧
      (AlphaOpen (toBase (J := ideal X κ) ⁻¹' A) ↔ AlphaOpen A) :=
  ⟨closure_interior, alpha_class⟩

/-- Around each point, every neighbourhood of its image receives
an open piece of every neighbourhood of the point. -/
def Quasicontinuous (f : X → Y) : Prop :=
  ∀ x, ∀ W ∈ 𝓝 (f x), x ∈ closure (interior (f ⁻¹' W))

theorem quasicontinuous_iff {f : X → Y} :
    Quasicontinuous (f ∘ (toBase : Space X κ ≃ X)) ↔ Quasicontinuous f := by
  constructor
  · intro h x W hw
    have h' := h (toBase.symm x) W hw
    rwa [preimage_comp, closure_interior] at h'
  intro h x W hw
  rw [preimage_comp, closure_interior]
  exact h (toBase x) W hw

end TopologyByExample.ThinDeletion
