/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EndTreeEnds
import TopologyByExample.Theorems.Consolidated.OkunevProduct
import TopologyByExample.Theorems.LiphamGeneral
import TopologyByExample.Theorems.SparseTwin044
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Trees with refined ends

For a continuous injective map `i` of a space `Y` onto a closed subset of the Cantor set we refine
the dendrite of the branches of the binary tree along the ends given by `i`. We collect the
properties of the new space and the examples.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample

namespace EndTree

/-- The dendrite of the binary tree, refined along the ends given by a map. -/
abbrev Space {Y : Type} (i : Y → Cantor) : Type := Refined (top ∘ i)

namespace Space

variable {Y : Type} [TopologicalSpace Y] {i : Y → Cantor}

/-- The space has more than one point. -/
instance : Nontrivial (Space i) :=
  ⟨Refined.mk _ (top fun _ ↦ false), Refined.mk _ (top fun _ ↦ true), fun h ↦
    Bool.false_ne_true (congrFun (isClosedEmbedding_top.injective h) 0)⟩

omit [TopologicalSpace Y] in
/-- The space has continuum many points. -/
theorem mk_eq : #(Space i) = 𝔠 := mk_refined

variable (h : IsEnds i)
include h

/-- The refinement satisfies the general assumptions. -/
theorem good : Refined.Good (top ∘ i) := EndTree.good h.continuous h.injective h.isClosed_range

/-- Continuous real functions separate the points. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace (Space i) :=
  Refined.functionallyHausdorffSpace (good h)

/-- Every continuous real function is bounded. -/
theorem pseudocompactSpace : PseudocompactSpace (Space i) := Refined.pseudocompactSpace (good h)

/-- The space is separable. -/
theorem separableSpace : TopologicalSpace.SeparableSpace (Space i) :=
  Refined.separableSpace (good h)

/-- The space is of the second category. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set (Space i)) := Refined.not_isMeagre_univ (good h)

/-- The space is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace (Space i) :=
  EndTree.pathConnectedSpace h.continuous h.injective h.isClosed_range

/-- The space is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (Space i) :=
  EndTree.locallyPathConnectedSpace h.continuous h.injective h.isClosed_range

/-- A countable set has a totally disconnected complement. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet (Space i) :=
  EndTree.hasCountableDispersionSet h.continuous h.injective h.isClosed_range

/-- The space is not semiregular if the space of ends is not compact. -/
theorem not_semiregularSpace (hY : ¬CompactSpace Y) : ¬SemiregularSpace (Space i) :=
  Refined.not_semiregularSpace (good h) hY

/-- First countability of the space of ends suffices. -/
theorem firstCountableTopology (hY : FirstCountableTopology Y) :
    FirstCountableTopology (Space i) :=
  Refined.firstCountableTopology (good h)

/-- First countability of the space of ends is necessary. -/
theorem not_firstCountableTopology (hY : ¬FirstCountableTopology Y) :
    ¬FirstCountableTopology (Space i) := fun _ ↦
  hY (Refined.isClosedEmbedding (good h)).isEmbedding.firstCountableTopology

/-- Second countability of the space of ends suffices. -/
theorem secondCountableTopology [Nonempty Y] (hY : SecondCountableTopology Y) :
    SecondCountableTopology (Space i) :=
  Refined.secondCountableTopology (good h)

/-- Second countability of the space of ends is necessary. -/
theorem not_secondCountableTopology (hY : ¬SecondCountableTopology Y) :
    ¬SecondCountableTopology (Space i) := fun _ ↦
  hY (Refined.isClosedEmbedding (good h)).isEmbedding.secondCountableTopology

/-- The Fréchet–Urysohn property passes from the space of ends. -/
theorem frechetUrysohnSpace (hY : FrechetUrysohnSpace Y) : FrechetUrysohnSpace (Space i) :=
  Refined.frechetUrysohnSpace (good h)

/-- Countable tightness passes from the space of ends. -/
theorem countablyTightSpace (hY : CountablyTightSpace Y) : CountablyTightSpace (Space i) := by
  have : CountablyTightSpace Tree := countablyTightSpace_of_firstCountableTopology
  exact Refined.countablyTightSpace (good h)

/-- The space is sequential only if the space of ends is. -/
theorem not_sequentialSpace (hY : ¬SequentialSpace Y) : ¬SequentialSpace (Space i) := by
  intro _
  refine hY ⟨fun s hs ↦ ?_⟩
  have he := Refined.isClosedEmbedding (good h)
  refine (he.isClosed_iff_image_isClosed).2 (SequentialSpace.isClosed_of_seq _ ?_)
  intro u p hu hup
  choose v hv huv using hu
  obtain ⟨y, rfl⟩ : p ∈ range (Refined.mk (top ∘ i) ∘ (top ∘ i)) :=
    he.isClosed_range.mem_of_tendsto hup (.of_forall fun n ↦ ⟨v n, huv n⟩)
  refine ⟨y, hs hv (he.isInducing.tendsto_nhds_iff.2 ?_), rfl⟩
  exact hup.congr fun n ↦ (huv n).symm

/-- The space is σ-compact if the space of ends is. -/
theorem sigmaCompactSpace (hY : SigmaCompactSpace Y) : SigmaCompactSpace (Space i) :=
  Refined.sigmaCompactSpace (good h)

/-- The space is σ-compact only if the space of ends is. -/
theorem not_sigmaCompactSpace (hY : ¬SigmaCompactSpace Y) : ¬SigmaCompactSpace (Space i) := fun _ ↦
  hY (Refined.isClosedEmbedding (good h)).sigmaCompactSpace

/-- The space is Lindelöf if the space of ends is. -/
theorem lindelofSpace (hY : LindelofSpace Y) : LindelofSpace (Space i) :=
  Refined.lindelofSpace (good h)

/-- The space is Lindelöf only if the space of ends is. -/
theorem not_lindelofSpace (hY : ¬LindelofSpace Y) : ¬LindelofSpace (Space i) := by
  intro _
  have he := Refined.isClosedEmbedding (good h)
  refine hY ⟨he.isInducing.isLindelof_iff.2 ?_⟩
  rw [image_univ]
  exact he.isClosed_range.isLindelof

/-- The space is countably metacompact if every closed set of ends is a countable intersection of
open sets. -/
theorem countablyMetacompactSpace (hY : ∀ A : Set Y, IsClosed A → IsGδ A) :
    CountablyMetacompactSpace (Space i) :=
  countablyMetacompactSpace_of_closed_gdelta fun _ hA ↦
    Refined.isGδ_of_isClosed (good h) hY hA

/-- The space is countably metacompact only if the space of ends is. -/
theorem not_countablyMetacompactSpace (hY : ¬CountablyMetacompactSpace Y) :
    ¬CountablyMetacompactSpace (Space i) := fun _ ↦
  hY (Refined.isClosedEmbedding (good h)).countablyMetacompactSpace

end Space

section Members

/-- A space with a closed subset that is not compact is not compact. -/
theorem not_compactSpace_sum {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    (hY : ¬CompactSpace Y) : ¬CompactSpace (Y ⊕ Z) := fun _ ↦
  hY (IsClosedEmbedding.inl (X := Y) (Y := Z)).compactSpace

/-- The space of isolated natural numbers and one more isolated point. -/
theorem isolated_not_compactSpace : ¬CompactSpace (Pt ⊥) :=
  Pt.not_compactSpace (A := ∅) mem_bot (by rw [compl_empty]; exact infinite_univ)

/-- With the empty filter the space is second countable. -/
theorem isolated_secondCountableTopology : SecondCountableTopology (Pt ⊥) :=
  Pt.secondCountableTopology

/-- The space of a free ultrafilter is not compact. -/
theorem hyperfilter_not_compactSpace : ¬CompactSpace (Pt (hyperfilter ℕ : Filter ℕ)) := by
  have h1 : {n : ℕ | Even n}.Infinite := infinite_of_injective_forall_mem
    (f := fun n : ℕ ↦ 2 * n) (fun a b h ↦ by simpa using h) fun n ↦ even_two_mul n
  have h2 : {n : ℕ | Even n}ᶜ.Infinite := infinite_of_injective_forall_mem
    (f := fun n : ℕ ↦ 2 * n + 1) (fun a b h ↦ by simpa using h) fun n ↦
      Nat.not_even_iff_odd.2 (odd_two_mul_add_one n)
  rcases (hyperfilter ℕ).mem_or_compl_mem {n : ℕ | Even n} with h | h
  · exact Pt.not_compactSpace h h2
  · exact Pt.not_compactSpace h (by rwa [compl_compl])

/-- The space of a countable fan is not compact. -/
theorem fan_not_compactSpace : ¬CompactSpace (Pt fan) := by
  refine Pt.not_compactSpace (A := {k | ∀ n, k ≠ Nat.pair n 0}) ?_ ?_
  · refine mem_iSup.2 fun n ↦ mem_map.2 ?_
    filter_upwards [eventually_gt_atTop 0] with k hk l h
    exact hk.ne' (Nat.pair_eq_pair.1 h).2
  · refine (infinite_range_of_injective (f := fun n ↦ Nat.pair n 0) fun a b h ↦
      (Nat.pair_eq_pair.1 h).1).mono ?_
    rintro _ ⟨n, rfl⟩ h
    exact h n rfl

/-- The space of columns is not compact. -/
theorem columns_not_compactSpace : ¬CompactSpace Columns := by
  intro _
  have h1 := isEnds_columns.continuous.isClosedEmbedding isEnds_columns.injective
  exact Columns.not_secondCountableTopology h1.isEmbedding.secondCountableTopology

/-- The Cantor set with a closed discrete dense subset is not compact. -/
theorem dotted_not_compactSpace : ¬CompactSpace Dotted := fun _ ↦
  Dotted.not_countablyMetacompactSpace inferInstance

/-- The sum of a countable dense set and its complement is not compact. -/
theorem split_not_compactSpace : ¬CompactSpace Split := fun _ ↦
  Split.not_sigmaCompactSpace inferInstance

/-- An uncountable discrete space is not Lindelöf. -/
theorem discrete_not_lindelofSpace : ¬LindelofSpace Discrete := fun _ ↦
  not_countable (α := Discrete) countable_of_Lindelof_of_discrete

/-- An uncountable discrete space is not compact. -/
theorem discrete_not_compactSpace : ¬CompactSpace Discrete := fun _ ↦
  discrete_not_lindelofSpace inferInstance

/-- An uncountable discrete space is not second countable. -/
theorem discrete_not_secondCountableTopology : ¬SecondCountableTopology Discrete := fun _ ↦
  discrete_not_lindelofSpace inferInstance

/-- Topological sums of two Lindelöf spaces are Lindelöf. -/
theorem lindelofSpace_sum {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [LindelofSpace Y] [LindelofSpace Z] : LindelofSpace (Y ⊕ Z) := by
  refine ⟨?_⟩
  rw [← range_inl_union_range_inr]
  exact (isLindelof_range continuous_inl).union (isLindelof_range continuous_inr)

/-- All closed sets of a discrete space are countable intersections of open sets. -/
theorem discrete_isGδ (A : Set Discrete) (_ : IsClosed A) : IsGδ A := (isOpen_discrete A).isGδ

/-- The point of a free ultrafilter is in the closure of a countable set only. -/
theorem hyperfilter_countablyTightSpace :
    CountablyTightSpace (Pt (hyperfilter ℕ : Filter ℕ)) :=
  OpenProblems.Solutions.OkunevProduct.countablyTightSpace_of_countable

/-- Countable spaces are σ-compact. -/
theorem pt_sigmaCompactSpace {F : Filter ℕ} : SigmaCompactSpace (Pt F) := by
  refine isSigmaCompact_univ_iff.1 ?_
  rw [← iUnion_of_singleton]
  exact isSigmaCompact_iUnion_of_isCompact _ fun _ ↦ isCompact_singleton

/-- The sum of the space of columns and the Cantor set with a closed discrete dense subset is
Lindelöf. -/
theorem columns_dotted_lindelofSpace : LindelofSpace (Columns ⊕ Dotted) := lindelofSpace_sum

/-- This sum is first countable. -/
theorem columns_dotted_firstCountableTopology : FirstCountableTopology (Columns ⊕ Dotted) :=
  inferInstance

/-- This sum is not second countable. -/
theorem columns_dotted_not_secondCountableTopology :
    ¬SecondCountableTopology (Columns ⊕ Dotted) := fun _ ↦
  Columns.not_secondCountableTopology
    (IsClosedEmbedding.inl (X := Columns) (Y := Dotted)).isEmbedding.secondCountableTopology

/-- This sum is not countably metacompact. -/
theorem columns_dotted_not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace (Columns ⊕ Dotted) := fun _ ↦
  Dotted.not_countablyMetacompactSpace
    (IsClosedEmbedding.inr (X := Columns) (Y := Dotted)).countablyMetacompactSpace

/-- The sum of a countable fan and the split Cantor set is Fréchet–Urysohn. -/
theorem fan_split_frechetUrysohnSpace : FrechetUrysohnSpace (Pt fan ⊕ Split) := by
  have := Pt.frechetUrysohnSpace
  refine ⟨fun A x hx ↦ ?_⟩
  rcases x with y | z
  · have h1 : y ∈ closure (Sum.inl ⁻¹' A : Set (Pt fan)) := by
      rw [← isOpenMap_inl.preimage_closure_eq_closure_preimage continuous_inl]
      exact hx
    obtain ⟨u, hu, huy⟩ := mem_closure_iff_seq_limit.1 h1
    exact ⟨_, hu, (continuous_inl.tendsto y).comp huy⟩
  · have h1 : z ∈ closure (Sum.inr ⁻¹' A : Set Split) := by
      rw [← isOpenMap_inr.preimage_closure_eq_closure_preimage continuous_inr]
      exact hx
    obtain ⟨u, hu, huz⟩ := mem_closure_iff_seq_limit.1 h1
    exact ⟨_, hu, (continuous_inr.tendsto z).comp huz⟩

/-- This sum is not first countable. -/
theorem fan_split_not_firstCountableTopology :
    ¬FirstCountableTopology (Pt fan ⊕ Split) := fun _ ↦
  Pt.not_firstCountableTopology not_isCountablyGenerated_fan
    (IsClosedEmbedding.inl (X := Pt fan) (Y := Split)).isEmbedding.firstCountableTopology

/-- This sum is Lindelöf. -/
theorem fan_split_lindelofSpace : LindelofSpace (Pt fan ⊕ Split) := lindelofSpace_sum

/-- This sum is not σ-compact. -/
theorem fan_split_not_sigmaCompactSpace : ¬SigmaCompactSpace (Pt fan ⊕ Split) := fun _ ↦
  Split.not_sigmaCompactSpace (IsClosedEmbedding.inr (X := Pt fan) (Y := Split)).sigmaCompactSpace

/-- All closed sets of this sum are countable intersections of open sets. -/
theorem fan_split_isGδ (A : Set (Pt fan ⊕ Split)) (hA : IsClosed A) : IsGδ A :=
  isGδ_sum (fun A _ ↦ Pt.isGδ fan_le_cofinite A) (fun _ ↦ Split.isGδ) hA

end Members

end EndTree

end TopologyByExample
