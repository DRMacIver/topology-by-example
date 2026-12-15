/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidCompactCombAttachment

/-!
# Rigid continuum cube

The rigid dendrite attachment along a countable dense sequence in the product of the continuum
cube $I^I$ with the unit interval $I$. It is a compact, Hausdorff, rigid, non-metrizable
(in fact non-sequentially-compact) space.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Spaces.RigidContinuumCube

/-- An infinite separable $T_1$ space has an injective dense sequence. -/
private theorem dense_injection (X : Type*) [TopologicalSpace X] [SeparableSpace X]
    [T1Space X] [Infinite X] : ∃ d : ℕ → X, Injective d ∧ Dense (range d) := by
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense X
  have : Countable S := hSc.to_subtype
  have : Infinite S := hSd.infinite.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ S) := nonempty_equiv_of_countable
  exact ⟨Subtype.val ∘ e, Subtype.val_injective.comp e.injective,
    by simpa [range_comp, e.surjective.range_eq] using hSd⟩

private theorem continuumCubeProd_infinite : Infinite (ContinuumCube × unitInterval) :=
  have : Infinite unitInterval := Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)
  Infinite.of_injective (fun t : unitInterval ↦ (fun _ ↦ (0 : unitInterval), t))
    (fun _ _ h ↦ congrArg Prod.snd h)

private theorem exists_continuumCubeProdDenseSeq :
    ∃ d : ℕ → ContinuumCube × unitInterval, Injective d ∧ Dense (range d) := by
  have : SeparableSpace ContinuumCube := ContinuumCube.separableSpace
  have : Infinite (ContinuumCube × unitInterval) := continuumCubeProd_infinite
  exact dense_injection (ContinuumCube × unitInterval)

/-- A chosen injective dense sequence in `ContinuumCube × unitInterval`. -/
noncomputable def continuumCubeProdDenseSeq : ℕ → ContinuumCube × unitInterval :=
  exists_continuumCubeProdDenseSeq.choose

private theorem continuumCubeProdDenseSeq_injective : Injective continuumCubeProdDenseSeq :=
  exists_continuumCubeProdDenseSeq.choose_spec.1

private theorem continuumCubeProdDenseSeq_dense : Dense (range continuumCubeProdDenseSeq) :=
  exists_continuumCubeProdDenseSeq.choose_spec.2

/-- A compact, Hausdorff, rigid, non-metrizable space obtained by rigid dendrite attachment to
`ContinuumCube × unitInterval`. -/
abbrev Space : Type := RigidAttachment (ContinuumCube × unitInterval) continuumCubeProdDenseSeq

/-- `Space` is nonempty. -/
instance nonempty : Nonempty Space :=
  ⟨RigidAttachment.baseIncl (fun _ ↦ 0, 0)⟩

/-- `Space` is nontrivial. -/
instance nontrivial : Nontrivial Space :=
  ⟨⟨RigidAttachment.baseIncl (fun _ ↦ 0, 0), RigidAttachment.baseIncl (fun _ ↦ 0, 1), fun h ↦
    zero_ne_one (congrArg (fun x ↦ (RigidAttachment.baseRetract x).2) h)⟩⟩

/-- `Space` is compact. -/
theorem compactSpace : CompactSpace Space :=
  RigidAttachment.compactSpace

/-- `Space` is Hausdorff. -/
theorem t2Space : T2Space Space :=
  RigidAttachment.t2Space

/-- `Space` is rigid. -/
theorem rigidSpace : RigidSpace Space := by
  have : InjectivelyPathConnectedSpace ContinuumCube := ContinuumCube.injectivelyPathConnectedSpace
  have : ConnectedSpace ContinuumCube := inferInstance
  have : Nontrivial ContinuumCube :=
    ⟨⟨fun _ ↦ 0, fun _ ↦ 1, fun h ↦ zero_ne_one (congrFun h 0)⟩⟩
  exact RigidAttachment.rigidSpace RigidCompactCombAttachment.preconnected_punctured_product
    continuumCubeProdDenseSeq_injective continuumCubeProdDenseSeq_dense

/-- `Space` is not sequentially compact, since it retracts continuously onto the continuum cube. -/
theorem not_seqCompactSpace : ¬SeqCompactSpace Space := by
  intro h
  let r : Space → ContinuumCube :=
    Prod.fst ∘ RigidAttachment.baseRetract (d := continuumCubeProdDenseSeq)
  have hr : Continuous r := continuous_fst.comp RigidAttachment.baseRetract.continuous
  have hsurj : Surjective r := fun x ↦ ⟨RigidAttachment.baseIncl (x, 0), rfl⟩
  have hseq : IsSeqCompact (univ : Set ContinuumCube) := by
    rw [← hsurj.range_eq, ← image_univ]
    exact h.isSeqCompact_univ.image hr.seqContinuous
  exact ContinuumCube.not_seqCompactSpace ⟨hseq⟩

end TopologyByExample.Spaces.RigidContinuumCube
