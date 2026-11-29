/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.MetricSpace.PiNat
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.SeqCompactProduct

/-!
# Countable powers

This file collects how the countable power `ℕ → X` of a space `X` inherits, or fails to inherit,
countability and compactness properties.

A product of nonempty spaces that is weakly locally compact has only finitely many non-compact
factors: a compact neighbourhood of a point contains a basic open set, which constrains only
finitely many coordinates, and so projects onto every other factor. In particular a countable
power `ℕ → X` is weakly locally compact if and only if `X` is compact.

A product of nonempty spaces that is σ-compact also has only finitely many non-compact factors,
by a diagonal argument: given compact sets `K₀, K₁, …` and distinct non-compact factors
`Y i₀, Y i₁, …`, the projection of `Kₙ` to `Y iₙ` is compact, so it misses some point `yₙ`, and a
point of the product with coordinate `yₙ` at `iₙ` lies in no `Kₙ`. In particular `ℕ → X` is
σ-compact if and only if `X` is compact.

The diagonal map `X → (ℕ → X)` is a closed embedding, so `ℕ → X` is first countable, second
countable, metrizable or Hausdorff if and only if `X` is; and the projection to a coordinate is a
continuous surjection when `X` is nonempty, so `ℕ → X` is separable or sequentially compact if
and only if `X` is, and `X` is Lindelöf or countably compact if `ℕ → X` is.

## Main statements

* `TopologyByExample.finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi`: if a
  product of nonempty spaces is weakly locally compact, all but finitely many of its factors are
  compact.
* `TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff`: a countable power `ℕ → X` is weakly
  locally compact if and only if `X` is compact.
* `TopologyByExample.finite_setOf_not_compactSpace_of_sigmaCompactSpace_pi`: if a product of
  nonempty spaces is σ-compact, all but finitely many of its factors are compact.
* `TopologyByExample.sigmaCompactSpace_pi_nat_iff`: a countable power `ℕ → X` is σ-compact if
  and only if `X` is compact.
* `TopologyByExample.firstCountableTopology_pi_nat_iff`,
  `TopologyByExample.secondCountableTopology_pi_nat_iff`,
  `TopologyByExample.separableSpace_pi_nat_iff`, `TopologyByExample.metrizableSpace_pi_nat_iff`,
  `TopologyByExample.t2Space_pi_nat_iff`, `TopologyByExample.seqCompactSpace_pi_nat_iff`: `ℕ → X`
  has each of these properties if and only if `X` has it.
* `TopologyByExample.lindelofSpace_of_lindelofSpace_pi_nat`,
  `TopologyByExample.countablyCompactSpace_of_countablyCompactSpace_pi_nat`: the Lindelöf property
  and countable compactness pass from `ℕ → X` down to `X`.

(The companion statement for compactness, `TopologyByExample.compactSpace_pi_nat_iff`, is in
`TopologyByExample.Theorems.Compactness`.)

## Tags

weakly locally compact, σ-compact, product, countable power, Tychonoff, diagonal argument

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-- If a product of nonempty spaces is weakly locally compact, then all but finitely many of the
factors are compact. -/
theorem finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi {ι : Type*}
    {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)] [∀ i, Nonempty (Y i)]
    [WeaklyLocallyCompactSpace (∀ i, Y i)] : {i | ¬CompactSpace (Y i)}.Finite := by
  classical
  let x : ∀ i, Y i := fun _ ↦ Classical.arbitrary _
  obtain ⟨N, hN, hNx⟩ := exists_compact_mem_nhds x
  rw [nhds_pi, Filter.mem_pi] at hNx
  obtain ⟨I, hI, t, ht, hIt⟩ := hNx
  refine hI.subset fun i hi ↦ by_contra fun hiI ↦ hi <| isCompact_univ_iff.1 ?_
  have : Function.eval i '' N = univ := eq_univ_of_forall fun y ↦
    ⟨Function.update x i y, hIt fun j hj ↦ by
      rw [Function.update_of_ne (ne_of_mem_of_not_mem hj hiI)]
      exact mem_of_mem_nhds (ht j), by simp⟩
  exact this ▸ hN.image (continuous_apply i)

variable {X : Type*} [TopologicalSpace X]

/-- A countable power `ℕ → X` is weakly locally compact if and only if `X` is compact. -/
theorem weaklyLocallyCompactSpace_pi_nat_iff :
    WeaklyLocallyCompactSpace (ℕ → X) ↔ CompactSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ inferInstance⟩
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  · by_contra h
    exact infinite_univ (finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi
      (Y := fun _ : ℕ ↦ X) |>.subset fun _ _ ↦ h)

/-- If a product of nonempty spaces is σ-compact, then all but finitely many of the factors are
compact. -/
theorem finite_setOf_not_compactSpace_of_sigmaCompactSpace_pi {ι : Type*}
    {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)] [∀ i, Nonempty (Y i)]
    [SigmaCompactSpace (∀ i, Y i)] : {i | ¬CompactSpace (Y i)}.Finite := by
  classical
  set S := {i | ¬CompactSpace (Y i)}
  by_contra hS
  let e : ℕ ↪ S := Set.Infinite.natEmbedding S hS
  let n : ι → ℕ := Function.invFun fun k ↦ (e k : ι)
  have hn (k : ℕ) : n (e k) = k :=
    Function.leftInverse_invFun (fun _ _ h ↦ e.injective (Subtype.ext h)) k
  -- The projection of a compact set to a non-compact factor is not the whole factor.
  have key (i : ι) (hi : i ∈ S) (k : ℕ) :
      ∃ y : Y i, y ∉ Function.eval i '' compactCovering (∀ i, Y i) k := by
    by_contra! h
    exact hi <| isCompact_univ_iff.1 <| (eq_univ_of_forall h) ▸
      (isCompact_compactCovering _ k).image (continuous_apply i)
  let x : ∀ i, Y i := fun i ↦
    if hi : i ∈ S then (key i hi (n i)).choose else Classical.arbitrary _
  have hx (i : ι) (hi : i ∈ S) : x i ∉ Function.eval i '' compactCovering (∀ i, Y i) (n i) := by
    simpa only [x, hi, dite_true] using (key i hi (n i)).choose_spec
  obtain ⟨k, hk⟩ := mem_iUnion.1 (iUnion_compactCovering (∀ i, Y i) ▸ mem_univ x)
  have := hx (e k) (e k).property
  rw [hn k] at this
  exact this ⟨x, hk, rfl⟩

/-- A countable power `ℕ → X` is σ-compact if and only if `X` is compact. -/
theorem sigmaCompactSpace_pi_nat_iff : SigmaCompactSpace (ℕ → X) ↔ CompactSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ inferInstance⟩
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  · by_contra h
    exact infinite_univ (finite_setOf_not_compactSpace_of_sigmaCompactSpace_pi
      (Y := fun _ : ℕ ↦ X) |>.subset fun _ _ ↦ h)

/-- The diagonal map of `X` into its countable power, sending a point to the constant sequence, is
an embedding. -/
theorem isEmbedding_const_pi_nat : IsEmbedding (fun x : X ↦ fun _ : ℕ ↦ x) :=
  have hc : Continuous (fun x : X ↦ fun _ : ℕ ↦ x) := continuous_pi fun _ ↦ continuous_id
  ⟨.of_comp hc (continuous_apply 0) IsInducing.id, fun _ _ h ↦ congrFun h 0⟩

/-- A countable power `ℕ → X` is first countable if and only if `X` is. -/
theorem firstCountableTopology_pi_nat_iff :
    FirstCountableTopology (ℕ → X) ↔ FirstCountableTopology X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.firstCountableTopology, fun _ ↦ inferInstance⟩

/-- A countable power `ℕ → X` is second countable if and only if `X` is. -/
theorem secondCountableTopology_pi_nat_iff :
    SecondCountableTopology (ℕ → X) ↔ SecondCountableTopology X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.isInducing.secondCountableTopology, fun _ ↦ inferInstance⟩

/-- A countable product of metrizable spaces is metrizable. -/
instance metrizableSpace_pi_countable {ι : Type*} [Countable ι] {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, MetrizableSpace (Y i)] : MetrizableSpace (∀ i, Y i) :=
  let := Encodable.ofCountable ι
  let := fun i ↦ metrizableSpaceMetric (Y i)
  let := PiCountable.metricSpace (F := Y)
  inferInstance

/-- A countable power `ℕ → X` is metrizable if and only if `X` is. -/
theorem metrizableSpace_pi_nat_iff : MetrizableSpace (ℕ → X) ↔ MetrizableSpace X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.metrizableSpace, fun _ ↦ inferInstance⟩

/-- A countable power `ℕ → X` is Hausdorff if and only if `X` is. -/
theorem t2Space_pi_nat_iff : T2Space (ℕ → X) ↔ T2Space X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.t2Space, fun _ ↦ inferInstance⟩

/-- A countable power `ℕ → X` is separable if and only if `X` is. -/
theorem separableSpace_pi_nat_iff : SeparableSpace (ℕ → X) ↔ SeparableSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ inferInstance⟩
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  · exact DenseRange.separableSpace (f := Function.eval 0)
      (Function.Surjective.denseRange fun x : X ↦ ⟨fun _ ↦ x, rfl⟩) (continuous_apply 0)

/-- A countable power `ℕ → X` is sequentially compact if and only if `X` is. -/
theorem seqCompactSpace_pi_nat_iff : SeqCompactSpace (ℕ → X) ↔ SeqCompactSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ inferInstance⟩
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨fun _ _ ↦ isEmptyElim (‹ℕ → X› 0)⟩
  · rw [← isSeqCompact_univ_iff]
    have : Function.eval 0 '' (univ : Set (ℕ → X)) = univ :=
      image_univ_of_surjective fun x ↦ ⟨fun _ ↦ x, rfl⟩
    exact this ▸ (isSeqCompact_univ_iff.2 ‹_›).image (continuous_apply 0).seqContinuous

/-- If a countable power `ℕ → X` is Lindelöf, then so is `X`. -/
theorem lindelofSpace_of_lindelofSpace_pi_nat [LindelofSpace (ℕ → X)] : LindelofSpace X := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨isLindelof_univ_iff.2 inferInstance |>.of_isClosed_subset isClosed_univ subset_rfl⟩
  · rw [← isLindelof_univ_iff]
    have : Function.eval 0 '' (univ : Set (ℕ → X)) = univ :=
      image_univ_of_surjective fun x ↦ ⟨fun _ ↦ x, rfl⟩
    exact this ▸ (isLindelof_univ_iff.2 ‹_›).image (continuous_apply 0)

/-- If a countable power `ℕ → X` is countably compact, then so is `X`. -/
theorem countablyCompactSpace_of_countablyCompactSpace_pi_nat [CountablyCompactSpace (ℕ → X)] :
    CountablyCompactSpace X := by
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  · rw [← isCountablyCompact_univ_iff]
    have : Function.eval 0 '' (univ : Set (ℕ → X)) = univ :=
      image_univ_of_surjective fun x ↦ ⟨fun _ ↦ x, rfl⟩
    exact this ▸ (isCountablyCompact_univ_iff.2 ‹_›).image (continuous_apply 0)

end TopologyByExample
