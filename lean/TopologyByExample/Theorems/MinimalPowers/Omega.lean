/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Kernel
public import TopologyByExample.Theorems.BardylaOsipov.Basic

/-!
# Compact closures of countable sets in the counterexample

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {I : Type} (u : Ultrafilter I)

/-- The ultrafilter kernel is even ω-bounded. -/
theorem omega_bounded (hu : CountableInterFilter (u : Filter I)) :
    BardylaOsipov.OmegaBounded (kernel u) := by
  intro s hs
  have : Countable s := hs
  have hh : ∀ᶠ i in (u : Filter I), ∀ y : s, atRat 1 (y.val.val i) = 1 :=
    eventually_countable_forall.mpr fun y ↦ y.val.property
  let v : kernel u → I → solenoid := Subtype.val
  have hm : closure (v '' s) ⊆ (kernel u : Set (I → solenoid)) := by
    intro x hx
    apply (in_kernel _).mpr
    filter_upwards [hh] with i hi
    let t := {z : I → solenoid | atRat 1 (z i) = 1}
    have hc : IsClosed t :=
      isClosed_eq ((atRat 1).continuous.comp (continuous_apply i)) continuous_const
    refine closure_minimal ?_ hc hx
    rintro _ ⟨z, hz, rfl⟩
    exact hi ⟨z, hz⟩
  have he : v '' closure s = closure (v '' s) := by
    refine Subset.antisymm (image_closure_subset_closure_image continuous_subtypeVal) ?_
    intro x hx
    exact ⟨⟨x, hm hx⟩, closure_subtype.mpr hx, rfl⟩
  rw [Subtype.isCompact_iff]
  exact he.symm ▸ isClosed_closure.isCompact

end TopologyByExample.MinimalPowers
