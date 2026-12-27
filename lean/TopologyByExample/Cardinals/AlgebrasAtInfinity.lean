/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.RegularOpenMaps
public import TopologyByExample.Cardinals.CompactAtInfinity
public import TopologyByExample.Cardinals.CompactCofinality
import Mathlib.Tactic.TypeStar

/-!
# Families of open sets after adjoining a point

A subset of the extension is specified by its trace and one bit.
For the regular open algebra the trace map is available because
the original subspace is open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Cardinals

universe u

variable (X : Type u) [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem trace_bound (P : Set X → Prop) (Q : Set (OnePoint X) → Prop)
    (h : ∀ U, Q U → P (OnePoint.some ⁻¹' U)) :
    max ℵ₀ #{U | Q U} ≤ max ℵ₀ #{V | P V} := by
  classical
  let f : {U | Q U} → {V | P V} × ULift.{u} Bool :=
    fun U ↦ (⟨_, h U.val U.property⟩, ⟨decide (OnePoint.infty ∈ U.val)⟩)
  have hf : Function.Injective f := by
    intro U V he
    have hx : OnePoint.some ⁻¹' U.val = OnePoint.some ⁻¹' V.val :=
      congrArg (fun t ↦ t.1.val) he
    have hi : decide (OnePoint.infty ∈ U.val) = decide (OnePoint.infty ∈ V.val) :=
      congrArg (fun t ↦ t.2.down) he
    apply Subtype.ext
    ext x
    cases x with
    | infty => simpa using hi
    | coe x => exact Set.ext_iff.mp hx x
  have hk : ℵ₀ ≤ max ℵ₀ #{V | P V} := le_max_left _ _
  refine max_le hk ((mk_le_of_injective hf).trans ?_)
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' (le_max_right _ _) ((lt_aleph0_of_finite _).le.trans hk)).trans_eq
    (mul_eq_self hk)

/-- The number of opens with the infinite floor stays the same. -/
theorem openSetCount_onePoint :
    openSetCount (OnePoint X) = openSetCount X := by
  refine le_antisymm ?_ (openSetCount_le_of_inducing OnePoint.isOpenEmbedding_coe.isInducing)
  rw [openSetCount, openSetCount, mk_opens, mk_opens]
  exact trace_bound X IsOpen IsOpen fun _ h ↦ h.preimage OnePoint.continuous_coe

/-- A clopen of the extension restricts to a clopen of the original space. -/
theorem clopenCount_onePoint_le :
    clopenCount (OnePoint X) ≤ clopenCount X :=
  trace_bound X IsClopen IsClopen fun _ h ↦ h.preimage OnePoint.continuous_coe

/-- The regular open count is unchanged, even when infinity is isolated. -/
theorem regularOpenCount_onePoint :
    regularOpenCount (OnePoint X) = regularOpenCount X :=
  le_antisymm (trace_bound X IsRegularOpen IsRegularOpen fun _ h ↦
    IsRegularOpen.preimage OnePoint.continuous_coe OnePoint.isOpenEmbedding_coe.isOpenMap h)
    (regularOpenCount_le_of_openEmbedding OnePoint.isOpenEmbedding_coe)

variable {X}

/-- Adjoining infinity preserves and reflects countability of the topology. -/
theorem onePoint_countablyManyOpenSets :
    CountablyManyOpenSets (OnePoint X) ↔ CountablyManyOpenSets X := by
  rw [← openSetCount_eq_aleph0_iff, ← openSetCount_eq_aleph0_iff, openSetCount_onePoint]

/-- Adjoining infinity preserves and reflects finiteness of cellular families. -/
theorem onePoint_countablyManyRegularOpenSets :
    CountablyManyRegularOpenSets (OnePoint X) ↔ CountablyManyRegularOpenSets X := by
  rw [← regularOpenCount_eq_aleph0_iff, ← regularOpenCount_eq_aleph0_iff,
    regularOpenCount_onePoint]

/-- Countability of the clopen algebra passes to the extension. -/
theorem onePoint_countablyManyClopenSets (h : CountablyManyClopenSets X) :
    CountablyManyClopenSets (OnePoint X) :=
  clopenCount_eq_aleph0_iff.mp (le_antisymm ((clopenCount_onePoint_le X).trans_eq
    (clopenCount_eq_aleph0_iff.mpr h)) (aleph0_le_clopenCount _))

/-- Adjoining infinity preserves and reflects countable networks. -/
theorem onePoint_countableNetwork :
    CountableNetwork (OnePoint X) ↔ CountableNetwork X := by
  rw [← networkWeight_eq_aleph0_iff, ← networkWeight_eq_aleph0_iff, networkWeight_onePoint]

private theorem max_eq_minimum {a b : Cardinal.{u}} (ha : ℵ₀ ≤ a) (hb : ℵ₀ ≤ b) :
    max a b = ℵ₀ ↔ a = ℵ₀ ∧ b = ℵ₀ := by
  simp only [le_antisymm_iff, max_le_iff, and_iff_left ha, and_iff_left hb,
    and_iff_left (ha.trans (le_max_left a b))]

variable [KCSpace X]

/-- Second countability tests the topology on X and compact cofinality. -/
theorem onePoint_secondCountable :
    SecondCountableTopology (OnePoint X) ↔
      SecondCountableTopology X ∧ CompactTests.Hemicompact X := by
  rw [← weight_eq_aleph0_iff, ← weight_eq_aleph0_iff, weight_onePoint_eq,
    max_eq_minimum (aleph0_le_weight _) (aleph0_le_compactCofinality _),
    compactCofinality_eq_aleph0_iff]

/-- The new point has countable pseudocharacter exactly when X is σ-compact. -/
theorem onePoint_gdeltaPoints :
    (∀ x : OnePoint X, IsGδ ({x} : Set (OnePoint X))) ↔
      (∀ x : X, IsGδ ({x} : Set X)) ∧ SigmaCompactSpace X := by
  let : T1Space X := ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  rw [← pseudocharacter_eq_aleph0_iff, ← pseudocharacter_eq_aleph0_iff,
    pseudocharacter_onePoint_eq, max_eq_minimum (aleph0_le_pseudocharacter _)
      (aleph0_le_compactCoveringNumber _), compactCoveringNumber_eq_aleph0_iff]

end TopologyByExample.Cardinals
