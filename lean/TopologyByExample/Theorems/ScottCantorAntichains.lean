/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FirstCountableScottCantor
public import TopologyByExample.Theorems.CompactAntichainSize
import TopologyByExample.Theorems.ScottClosedSubspace
import TopologyByExample.Theorems.HausdorffKMenger.MinimalLift
import TopologyByExample.Spaces.CantorSetPerfect

/-!
# Cantor antichains in the closure of a compact antichain

Take a minimal compact part of the antichain mapping onto Cantor space.
Every nonempty relatively open set there has image with nonempty interior.
Its closure in the Scott space has no irreducible open subset. The binary
tree construction in this closed subspace supplies an embedded Cantor
antichain in the original open set, still below any original upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FirstCountableScott

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Passing to a dense subspace preserves irreducibility of open sets. -/
private theorem dense_trace {e : X → Y} (he : IsEmbedding e) (hd : DenseRange e)
    {U : Set Y} (ho : IsOpen U) (hir : IsIrreducible U) : IsIrreducible (e ⁻¹' U) := by
  refine ⟨hd.exists_mem_open ho hir.nonempty, ?_⟩
  intro A B hA hB
  obtain ⟨V, hv, rfl⟩ := he.isInducing.isOpen_iff.mp hA
  obtain ⟨W, hw, rfl⟩ := he.isInducing.isOpen_iff.mp hB
  rintro ⟨x, hx⟩ ⟨y, hy⟩
  exact hd.exists_mem_open (ho.inter (hv.inter hw))
    (hir.2 V W hv hw ⟨e x, hx⟩ ⟨e y, hy⟩)

/-- A minimal closed domain for a Cantor surjection has no irreducible
open set, since the image would be a singleton with nonempty interior. -/
private theorem split_lift [CompactSpace X] {p : X → ℕ → Bool} (hp : Continuous p)
    (hs : Function.Surjective p) :
    ∃ M : Set X, M.Nonempty ∧ ∀ U : Set M, IsOpen U → ¬ IsIrreducible U := by
  have : CountablePiWeight (ℕ → Bool) := CountablePiWeight.of_second
  obtain ⟨M, -, surj, -, ref⟩ := CoverGames.Hausdorff.compact_pi_lift hp hs
  obtain ⟨m, -⟩ := surj (fun _ ↦ false)
  refine ⟨M, ⟨m.val, m.property⟩, ?_⟩
  intro U ho hir
  let q (x : M) := p x.val
  obtain ⟨V, hv, ⟨a, ha⟩, hq⟩ := ref U ho hir.nonempty
  have sub : V ⊆ q '' U := by
    intro y hy
    obtain ⟨x, rfl⟩ := surj y
    exact ⟨x, hq hy, rfl⟩
  have small := (hir.image q (hp.comp continuous_subtypeVal).continuousOn).2.subsingleton
  obtain ⟨b, ⟨-, hb⟩, hne⟩ := preperfect_iff_nhds.mp hv.preperfect a ha _ univ_mem
  exact hne (small (sub hb) (sub ha))

/-- An embedding of a T₁ space has incomparable distinct values. -/
theorem antichain_of_embedding [T1Space X] {f : X → Y} (hf : IsEmbedding f) :
    IsAntichain SpecLE (range f) := by
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne h
  have hxy : y ⤳ x := hf.isInducing.specializes_iff.mp (specLE_iff_specializes.mp h)
  exact hne (congrArg f hxy.eq.symm)

variable [FirstCountableTopology X] [LocallyCompactSpace X] [ScottTopologySpace X] [DSpace X]

/-- A continuous surjection from a compact subspace onto Cantor space
produces an embedded Cantor set in its closure, inside any open set
containing that subspace. -/
theorem cantor_of_surjection [CompactSpace Y] {e : Y → X} (he : IsEmbedding e)
    {p : Y → ℕ → Bool} (hp : Continuous p) (hs : Function.Surjective p)
    {O : Set X} (ho : IsOpen O) (hO : range e ⊆ O) :
    ∃ x ∈ O, ∃ f : (ℕ → Bool) → X, IsEmbedding f ∧ (∀ a, SpecLE x (f a)) ∧
      range f ⊆ O ∩ closure (range e) := by
  obtain ⟨M, ⟨m, hm⟩, hM⟩ := split_lift hp hs
  let i : M → X := e ∘ Subtype.val
  let A := closure (range i)
  let j : M → A := fun y ↦ ⟨i y, subset_closure (mem_range_self _)⟩
  have hj : IsEmbedding j := IsEmbedding.subtypeVal.of_comp_iff.mp
    (he.comp IsEmbedding.subtypeVal)
  have hd : DenseRange j :=
    ((denseRange_inclusion_iff (subset_closure (s := range i))).mpr Subset.rfl).comp
      rangeFactorization_surjective.denseRange (continuous_inclusion subset_closure)
  have split (U : Set A) (hu : IsOpen U) : ¬ IsIrreducible U :=
    fun hir ↦ hM _ (hu.preimage hj.continuous) (dense_trace hj hd hu hir)
  have hc : IsClosed A := isClosed_closure
  have : DSpace A := ScottClosed.dSpace hc
  have : ScottTopologySpace A := ScottClosed.scottTopologySpace hc
  have : LocallyCompactSpace A := hc.locallyCompactSpace
  have hne : ((Subtype.val : A → X) ⁻¹' O).Nonempty :=
    ⟨j ⟨m, hm⟩, hO (mem_range_self m)⟩
  obtain ⟨x, hx, f, hf, hle, hsub⟩ := cantor_in_dense_opens (G := fun _ ↦ univ) split
    (fun _ ↦ isOpen_univ) (fun _ ↦ dense_univ) (ho.preimage continuous_subtypeVal) hne
  refine ⟨x.val, hx, Subtype.val ∘ f, IsEmbedding.subtypeVal.comp hf,
    fun a ↦ (hle a).map continuous_subtypeVal, ?_⟩
  rintro _ ⟨a, rfl⟩
  exact ⟨(hsub (mem_range_self a)).1, closure_mono (range_comp_subset_range _ _) (f a).property⟩

/-- Every uncountable compact antichain in an open set yields a compact
Cantor antichain inside that same open set and in the original closure.
It has a common predecessor in the open set. -/
theorem cantor_in_antichain_closure {K O : Set X} (hk : IsCompact K)
    (ha : IsAntichain SpecLE K) (hn : ¬ K.Countable) (ho : IsOpen O) (hO : K ⊆ O) :
    ∃ x ∈ O, ∃ f : (ℕ → Bool) → X, IsEmbedding f ∧ (∀ a, SpecLE x (f a)) ∧ IsCompact (range f) ∧
      IsAntichain SpecLE (range f) ∧ range f ⊆ O ∩ closure K := by
  obtain ⟨-, F, hF, p, hp, hs⟩ := (compact_antichain_dichotomy hk ha).resolve_left hn
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : CompactSpace F := isCompact_iff_compactSpace.mp hF.isCompact
  let e (x : F) : X := x.val.val
  have he : IsEmbedding e := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have sub : range e ⊆ K := range_subset_iff.mpr fun x ↦ x.val.property
  obtain ⟨x, hx, f, hf, hle, hsub⟩ := cantor_of_surjection he hp hs ho (sub.trans hO)
  exact ⟨x, hx, f, hf, hle, isCompact_range hf.continuous, antichain_of_embedding hf,
    hsub.trans (inter_subset_inter_right _ (closure_mono sub))⟩

end TopologyByExample.FirstCountableScott
