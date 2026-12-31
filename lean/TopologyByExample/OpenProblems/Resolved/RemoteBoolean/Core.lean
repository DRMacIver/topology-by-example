/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Theorems.DomainTheoryCore
public import Mathlib.Topology.Sequences

/-!
# Compact sets and the sequential coreflection

In a countable Hausdorff space all compact subspaces are first
countable. They remain compact in the sequential coreflection, and
any countable family of them capturing all convergent sequences
determines that coreflection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.RemoteBoolean

open TopologicalSpace


open QagtPartQ3

variable {X : Type} [TopologicalSpace X] [Countable X] [T2Space X]

private theorem first {C : Set X} (hc : IsCompact C) : FirstCountableTopology C := by
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have : SecondCountableTopology C :=
    secondCountableTopology_of_countable_of_locallyCompact_of_t2
  infer_instance

theorem sequential_of_komega (hk : IsKOmegaSpace X) : SequentialSpace X := by
  obtain ⟨C,hc,_,hclosed⟩ := hk
  refine ⟨fun A hA ↦ hclosed A fun n ↦ ?_⟩
  have := first (hc n)
  exact (hA.preimage continuous_subtypeVal.seqContinuous).isClosed

theorem convergent_of_infinite {A C : Set X} (ha : A.Infinite) (hc : IsCompact C)
    (hs : A ⊆ C) : ∃ s : ℕ → X, ∃ x, Injective s ∧ (∀ n, s n ∈ A) ∧ Tendsto s atTop (𝓝 x) := by
  have := first hc
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  let e := ha.natEmbedding _
  let u : ℕ → C := fun n ↦ ⟨e n,hs (e n).property⟩
  obtain ⟨x,φ,hφ,ht⟩ := CompactSpace.tendsto_subseq u
  exact ⟨fun n ↦ e (φ n),x,Subtype.val_injective.comp (e.injective.comp hφ.injective),
    fun _ ↦ (e _).property,tendsto_subtype_rng.mp ht⟩

private theorem core_cont {C : Set X} (hc : IsCompact C) :
    Continuous[inferInstance,seqCoreflectionTop X] (Subtype.val : C → X) := by
  have := first hc
  refine continuous_generateFrom_iff.mpr fun U hu ↦ isClosed_compl_iff.mp
    (IsSeqClosed.isClosed ?_)
  intro s x hs ht
  exact hu (fun n ↦ s n) x hs (tendsto_subtype_rng.mp ht)

private theorem transfer {P Y : Type} [TopologicalSpace P] [TopologicalSpace Y] {A B : Set Y}
    {f : P → Y} (hf : Continuous f) (hi : ∀ x, f x ∈ A)
    (hc : IsClosed ((Subtype.val : A → Y) ⁻¹' B)) : IsClosed (f ⁻¹' B) :=
  hc.preimage (hf.subtype_mk hi)

theorem komega_core (C : ℕ → Set X) (hc : ∀ n, IsCompact (C n))
    (hu : ⋃ n, C n = univ)
    (hs : ∀ s : ℕ → X, ∀ x, Tendsto s atTop (𝓝 x) → ∃ n, ∀ k, s k ∈ C n) :
    @IsKOmegaSpace X (seqCoreflectionTop X) := by
  refine ⟨C,fun n ↦ ?_,hu,fun A hm ↦ ?_⟩
  · have : CompactSpace (C n) := isCompact_iff_compactSpace.mp (hc n)
    simpa only [Subtype.range_val] using
      @isCompact_range (C n) X _ (seqCoreflectionTop X) _ _ (core_cont (hc n))
  refine (@isOpen_compl_iff X A (seqCoreflectionTop X)).mp (isOpen_generateFrom_of_mem ?_)
  intro s x hmem ht
  obtain ⟨n,hn⟩ := hs s x ht
  have hpre : IsClosed ((Subtype.val : C n → X) ⁻¹' A) :=
    @transfer (C n) X _ (seqCoreflectionTop X) (C n) A Subtype.val (core_cont (hc n))
      (fun y ↦ y.property) (hm n)
  let p : C n := ⟨x,(hc n).isClosed.mem_of_tendsto ht (.of_forall hn)⟩
  have hu' : Tendsto (fun k ↦ (⟨s k,hn k⟩ : C n)) atTop (𝓝 p) := tendsto_subtype_rng.mpr ht
  exact not_not.mpr (hpre.mem_of_tendsto hu' (.of_forall fun k ↦ not_not.mp (hmem k)))

end TopologyByExample.OpenProblems.Resolved.RemoteBoolean
