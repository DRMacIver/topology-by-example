/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpaceCover
public import TopologyByExample.Theorems.DiscreteCovers
public import Mathlib.Topology.Constructions
import Mathlib.Tactic.TypeStar

/-!
# Closed covers and topological sums of Q-spaces and Δ-spaces

Countable closed covers allow the constituent decompositions to be
enumerated in pairs. In topological sums the stages of the expansions
on the summands can be used simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Sum Topology TopologicalSpace

namespace TopologyByExample
variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- Any countable union of σ-discrete subspaces is σ-discrete. -/
theorem SigmaDiscreteSpace.of_iUnion (S : ℕ → Set X)
    (hd : ∀ i, SigmaDiscreteSpace (S i)) (he : (⋃ i, S i) = univ) :
    SigmaDiscreteSpace X := by
  choose F hf hc using fun i ↦ (hd i).out
  let G (i j : ℕ) := Subtype.val '' F i j
  refine ⟨fun n ↦ G n.unpair.1 n.unpair.2, ?_, fun _ ↦
    (hc _ _).image IsEmbedding.subtypeVal.isInducing⟩
  rw [Set.iUnion_unpair]
  simp only [G, ← image_iUnion, hf, image_univ, Subtype.range_coe, he]

/-- Any countable closed cover by σ-closed-discrete subspaces suffices. -/
theorem SigmaClosedDiscreteSpace.of_closed_iUnion (S : ℕ → Set X) (hs : ∀ i, IsClosed (S i))
    (hd : ∀ i, SigmaClosedDiscreteSpace (S i)) (he : (⋃ i, S i) = univ) :
    SigmaClosedDiscreteSpace X := by
  choose F hf hc using fun i ↦ (hd i).out
  let G (i j : ℕ) := Subtype.val '' F i j
  refine ⟨fun n ↦ G n.unpair.1 n.unpair.2, ?_, fun _ ↦
    ⟨(hs _).isClosedMap_subtypeVal _ (hc _ _).1,
      (hc _ _).2.image IsEmbedding.subtypeVal.isInducing⟩⟩
  rw [Set.iUnion_unpair]
  simp only [G, ← image_iUnion, hf, image_univ, Subtype.range_coe, he]

/-- Closed decompositions of subsets in the members of a countable closed cover
of Q-spaces give closed decompositions in the whole space. -/
theorem EverySubsetGDelta.of_closed_iUnion (S : ℕ → Set X) (hs : ∀ i, IsClosed (S i))
    (hd : ∀ i, EverySubsetGDelta (S i)) (he : (⋃ i, S i) = univ) :
    EverySubsetGDelta X := by
  intro A
  choose F hf hc using fun i ↦ (hd i).closed_cover (Subtype.val ⁻¹' Aᶜ)
  let G (i j : ℕ) := Subtype.val '' F i j
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ (G n.unpair.1 n.unpair.2)ᶜ, fun _ ↦
    ((hs _).isClosedMap_subtypeVal _ (hf _ _)).isOpen_compl, ?_⟩
  rw [← compl_iUnion, Set.iUnion_unpair]
  simp only [G, ← image_iUnion, hc, image_preimage_eq_inter_range, Subtype.range_coe,
    ← inter_iUnion, he, inter_univ, compl_compl]

/-- Arbitrary topological sums of Q-spaces are Q-spaces. -/
theorem EverySubsetGDelta.sigma (h : ∀ i, EverySubsetGDelta (Z i)) :
    EverySubsetGDelta (Sigma Z) := by
  intro A
  choose U hu he using fun i ↦ (h i (Sigma.mk i ⁻¹' A)).eq_iInter_nat
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ {z | z.snd ∈ U z.fst n},
    fun n ↦ isOpen_sigma_iff.mpr fun i ↦ hu i n, ?_⟩
  ext ⟨i, x⟩
  simpa using Set.ext_iff.mp (he i) x

/-- A binary sum is a Q-space precisely when both summands are. -/
theorem EverySubsetGDelta.sum_iff :
    EverySubsetGDelta (X ⊕ Y) ↔ EverySubsetGDelta X ∧ EverySubsetGDelta Y := by
  refine ⟨fun h ↦ ⟨h.of_injective continuous_inl inl_injective,
    h.of_injective continuous_inr inr_injective⟩, ?_⟩
  rintro ⟨h, k⟩ A
  obtain ⟨U, hu, he⟩ := (h (inl ⁻¹' A)).eq_iInter_nat
  obtain ⟨V, hv, hf⟩ := (k (inr ⁻¹' A)).eq_iInter_nat
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ {z | Sum.elim (· ∈ U n) (· ∈ V n) z},
    fun n ↦ isOpen_sum_iff.mpr ⟨hu n, hv n⟩, ?_⟩
  ext (x | y)
  · simpa using Set.ext_iff.mp he x
  simpa using Set.ext_iff.mp hf y

/-- Arbitrary topological sums of Δ-spaces are Δ-spaces. -/
theorem DeltaSetSpace.sigma (h : ∀ i, DeltaSetSpace (Z i)) :
    DeltaSetSpace (Sigma Z) := by
  intro H hm he
  choose V hv ht using fun i ↦ h i (fun n ↦ Sigma.mk i ⁻¹' H n)
    (fun _ _ hij ↦ preimage_mono (hm hij)) (by rw [← preimage_iInter, he, preimage_empty])
  refine ⟨fun n ↦ {z | z.snd ∈ V z.fst n}, fun n ↦
    ⟨isOpen_sigma_iff.mpr fun i ↦ (hv i n).1, fun z hz ↦ (hv z.fst n).2 hz⟩, ?_⟩
  refine eq_empty_iff_forall_notMem.mpr ?_
  rintro ⟨i, x⟩
  simpa using eq_empty_iff_forall_notMem.mp (ht i) x

/-- A binary sum is a Δ-space precisely when both summands are. -/
theorem DeltaSetSpace.sum_iff :
    DeltaSetSpace (X ⊕ Y) ↔ DeltaSetSpace X ∧ DeltaSetSpace Y := by
  refine ⟨fun h ↦ ⟨h.of_injective continuous_inl inl_injective,
    h.of_injective continuous_inr inr_injective⟩, ?_⟩
  rintro ⟨h, k⟩ H hm he
  obtain ⟨U, hu, ht⟩ := h (fun n ↦ inl ⁻¹' H n) (fun _ _ hij ↦ preimage_mono (hm hij))
    (by rw [← preimage_iInter, he, preimage_empty])
  obtain ⟨V, hv, hs⟩ := k (fun n ↦ inr ⁻¹' H n) (fun _ _ hij ↦ preimage_mono (hm hij))
    (by rw [← preimage_iInter, he, preimage_empty])
  refine ⟨fun n ↦ {z | Sum.elim (· ∈ U n) (· ∈ V n) z}, fun n ↦
    ⟨isOpen_sum_iff.mpr ⟨(hu n).1, (hv n).1⟩, ?_⟩, eq_empty_iff_forall_notMem.mpr ?_⟩
  · rintro (x | y) hz
    · exact (hu n).2 hz
    exact (hv n).2 hz
  rintro (x | y)
  · simpa using eq_empty_iff_forall_notMem.mp ht x
  simpa using eq_empty_iff_forall_notMem.mp hs y

end TopologyByExample
