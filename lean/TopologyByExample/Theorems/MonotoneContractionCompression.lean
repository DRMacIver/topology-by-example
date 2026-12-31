/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionRelative
public import TopologyByExample.Theorems.MonotoneContractionSeparating
public import TopologyByExample.Theorems.SeparableCompressionMaps
import Mathlib.Topology.Separation.PerfectlyNormal
import Mathlib.Topology.TietzeExtension

/-!
# A separable metrizable compression

Extend countably many separating functions from a closed neighbourhood
and adjoin a continuous function whose zero set is that neighbourhood.
A countable subcover of the interiors suffices for the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem extend_functions [PerfectlyNormalSpace Y] {K : Set Y} (hk : IsClosed K)
    {F : Set C(K, ℝ)} (hc : F.Countable) (hf : ∀ x y : K, (∀ f ∈ F, f x = f y) → x = y) :
    ∃ G : Set C(Y, ℝ), G.Countable ∧ ∀ x ∈ K, ∀ y, (∀ g ∈ G, g x = g y) → x = y := by
  obtain ⟨u, hu, -⟩ := perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mp
    inferInstance K hk
  choose e he using fun f : F ↦ f.val.exists_extension' hk.isClosedEmbedding_subtypeVal
  have := hc.to_subtype
  refine ⟨insert u (range e), (countable_range _).insert _, ?_⟩
  intro x hx y hxy
  have hy : y ∈ K := by
    rw [hu] at hx ⊢
    change u y = 0
    exact (hxy _ (mem_insert _ _)).symm.trans hx
  refine congrArg Subtype.val (hf ⟨x, hx⟩ ⟨y, hy⟩ fun f h ↦ ?_)
  have he' (z : K) : e ⟨f, h⟩ z = f z := congrFun (he ⟨f, h⟩) z
  rw [← he', ← he']
  exact hxy _ (mem_insert_of_mem _ (mem_range_self _))

private theorem compression [LindelofSpace Y] (hl : ∀ x : Y, ∃ K ∈ 𝓝 x,
    ∃ G : Set C(Y, ℝ), G.Countable ∧ ∀ z ∈ K, ∀ y, (∀ g ∈ G, g z = g y) → z = y) :
    SeparableCompression Y := by
  choose K hn G hc hg using hl
  obtain ⟨S, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover
    (fun x ↦ interior (K x)) (fun _ ↦ isOpen_interior)
    (fun y _ ↦ mem_iUnion.mpr ⟨y, mem_interior_iff_mem_nhds.mpr (hn y)⟩)
  let F := ⋃ x ∈ S, G x
  have : Countable F := (hs.biUnion fun x _ ↦ hc x).to_subtype
  let e (x : Y) (f : F) := f.val x
  refine SeparableCompression.of_injection (f := e)
    (continuous_pi fun f ↦ f.val.continuous) ?_
  intro x y h
  obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
  exact hg z x (interior_subset hx) y fun g hgz ↦
    congrFun h ⟨g, mem_iUnion₂.mpr ⟨z, hz, hgz⟩⟩

variable [MonotonicallyNormalSpace X]

/-- Any ccc subspace has a coarser separable metrizable topology. -/
theorem compression_of_embedding (hs : LocalHomotopy.SemiContractible X)
    {e : Y → X} (he : IsEmbedding e) (hy : HasCountableChainCondition Y) :
    SeparableCompression Y := by
  have := monotoneNormal_of_embedding he
  have := hereditarilyLindelof hy
  have := perfectlyNormal_of_ccc hy
  have := LocallyCCCSpace.of_global hy
  have := t4 Y
  refine compression fun x ↦ ?_
  obtain ⟨K, hn, hk, -, hc, hh⟩ := closed_chart hs he.continuous
    (univ_mem : (univ : Set Y) ∈ 𝓝 x)
  obtain ⟨F, hF, hsep⟩ := separating_of_nullhomotopic
    (he.injective.comp Subtype.val_injective) hh hc
  exact ⟨K, hn, extend_functions hk hF hsep⟩

/-- A continuous injection from a ccc space into a semilocally contractible
monotonically normal space induces a separable metrizable compression. -/
theorem compression_of_injection (hs : LocalHomotopy.SemiContractible X)
    {e : Y → X} (he : Continuous e) (hi : Function.Injective e)
    (hy : HasCountableChainCondition Y) : SeparableCompression Y := by
  have hc := ccc_of_continuous_surjective he.rangeFactorization rangeFactorization_surjective hy
  exact (compression_of_embedding hs IsEmbedding.subtypeVal hc).comap
    he.rangeFactorization (rangeFactorization_injective.mpr hi)

/-- The ambient version. -/
theorem separableCompression (hs : LocalHomotopy.SemiContractible X)
    (hc : HasCountableChainCondition X) : SeparableCompression X :=
  compression_of_embedding hs IsEmbedding.id hc

end TopologyByExample.MonotoneContraction
