/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Oca
import TopologyByExample.Axioms.PFAConsequences
import TopologyByExample.Theorems.SparseTwin003

/-!
# Countable closures in hereditarily normal spaces under PFA

Under PFA a separable countably compact completely normal Hausdorff space has no
uncountable free sequence, so is compact and countably tight. The same argument
applies to each countable closure in the nonseparable case. Arbitrary products
are therefore ω-bounded, hence countably compact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompletelyNormalSpace X]
    [CountablyCompactSpace X]

/-- Under PFA, separable countably compact completely normal Hausdorff spaces are compact
and countably tight. -/
theorem compact_tight_of_pfa_separable_t5 [SeparableSpace X] (hp : SetTheory.PFA) :
    CompactSpace X ∧ CountablyTightSpace X :=
  compact_tight_of_pfa_no_free hp (no_freeSeq_of_oca (SetTheory.oca_of_pfa hp))

/-- Under PFA the closure of a countable set in a countably compact completely normal
Hausdorff space is compact of countable tightness. -/
theorem closure_compact_tight_of_pfa_t5 (hp : SetTheory.PFA) {s : Set X} (hs : s.Countable) :
    IsCompact (closure s) ∧ CountablyTightSpace (closure s) := by
  have : SeparableSpace (closure s) := by
    let D := ((↑) : closure s → X) ⁻¹' s
    refine ⟨D, hs.preimage Subtype.val_injective, fun y ↦ ?_⟩
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    have he : Subtype.val '' D = s := by
      rw [image_preimage_eq_iff, Subtype.range_val]
      exact subset_closure
    rw [he]
    exact y.property
  have : CountablyCompactSpace (closure s) :=
    isCountablyCompact_iff_countablyCompactSpace.mp isClosed_closure.isCountablyCompact
  have : CompletelyNormalSpace (closure s) :=
    IsInducing.subtypeVal.completelyNormalSpace
  rw [isCompact_iff_compactSpace]
  exact compact_tight_of_pfa_separable_t5 hp

/-- Under PFA every product of countably compact completely normal Hausdorff spaces is
ω-bounded. -/
theorem omegaBounded_pi_of_pfa_t5 (hp : SetTheory.PFA) {ι : Type*} {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, CountablyCompactSpace (Y i)]
    [∀ i, CompletelyNormalSpace (Y i)] [∀ i, T2Space (Y i)] :
    ∀ s : Set (∀ i, Y i), s.Countable → IsCompact (closure s) :=
  omegaBounded_pi fun _ _ hs ↦ (closure_compact_tight_of_pfa_t5 hp hs).1

/-- Nyikos–Soukup–Veličković, Corollary 0.3. Under PFA products of countably compact
completely normal Hausdorff spaces are countably compact. -/
theorem countablyCompact_pi_of_pfa_t5 (hp : SetTheory.PFA) {ι : Type*} {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, CountablyCompactSpace (Y i)]
    [∀ i, CompletelyNormalSpace (Y i)] [∀ i, T2Space (Y i)] :
    CountablyCompactSpace (∀ i, Y i) :=
  countablyCompactSpace_of_omegaBounded (omegaBounded_pi_of_pfa_t5 hp)

end TopologyByExample.CompactHausdorff
