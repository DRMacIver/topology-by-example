/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartLoops.Bridges
public import TopologyByExample.Theorems.ChartLoops.Comparison

/-!
# Free fundamental groups from a well-ordered cover

The generator for a new chart is computed by the discrepancy at the
right-hand anchor. Comparison of transports shows these generators
have no additional relations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

namespace Cover

variable {X ι : Type} [TopologicalSpace X] [LinearOrder ι] [WellFoundedLT ι]
    (C : Cover X ι)

/-- Actual transport of the bridge gives a left inverse to word reading. -/
theorem injective {v : Transport X (FreeGroup ι)}
    (h : C.Expresses (C.labels letters) v) {r : X} (hr : r ∈ C.U ⊥) :
    Injective (v.loops r) := by
  obtain ⟨w, g, hw, hl, h₀, ha⟩ := C.actual r
  let f (i : ι) := g i (C.anchor i true) * (g ⊥ (C.anchor i true))⁻¹
  let φ := FreeGroup.lift f
  have left (u : FundamentalGroup X r) : φ (v.loops r u) = u := by
    obtain ⟨a⟩ := u
    refine Quotient.inductionOn a fun p ↦ ?_
    change φ (v.run p) = FundamentalGroup.fromPath (.mk p)
    rw [← hl]
    refine C.compare h hw φ ?_ hr ?_ p
    · intro i b
      cases b
      · simp [C.labels_root, C.labels_anchor, letters, ha]
      simp [C.labels_root, C.labels_anchor, letters, φ, f]
    rw [C.labels_root, map_one, h₀]
  exact LeftInverse.injective left

/-- At a basepoint of the initial chart the fundamental group is free
on all subsequent charts. -/
theorem root_free {r : X} (hr : r ∈ C.U ⊥) :
    Nonempty (FundamentalGroup X r ≃* FreeGroup ι) := by
  obtain ⟨v, h⟩ := C.transport (C.coherent_labels letters)
  exact ⟨MulEquiv.ofBijective (v.loops r) ⟨C.injective h hr, C.surjective h hr⟩⟩

include C in
/-- The same free group is obtained at every basepoint. -/
theorem free (x : X) : Nonempty (FundamentalGroup X x ≃* FreeGroup ι) := by
  have := C.path_connected
  have := C.contractible ⊥
  obtain ⟨r, hr⟩ := (inferInstance : Nonempty (C.U ⊥)).some
  obtain ⟨e⟩ := C.root_free hr
  exact ⟨(FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x r).trans e⟩

end Cover

end TopologyByExample.ChartLoops
