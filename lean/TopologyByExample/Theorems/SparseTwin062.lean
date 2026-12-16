/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Homeomorph.Lemmas
public import TopologyByExample.Theorems.SparseTwin002

/-!
# `TopologyByExample.Theorems.SparseTwin062`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.DiscreteOpenPartition
section _Consolidated_001

/-!
# Topological sums from open partitions

The disjoint union of an open partition is homeomorphic to the original space.
A discrete family of clopen sets can be completed by its open complement to
obtain such a partition. This separates the pieces in the Nyikos extension step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- An open partition identifies a space with the topological sum of its pieces. -/
def homeomorphOfOpenPartition (P : ι → Set X) (ho : ∀ i, IsOpen (P i))
    (hd : Pairwise (fun i j ↦ Disjoint (P i) (P j))) (hc : ⋃ i, P i = univ) :
    (Σ i, P i) ≃ₜ X := by
  classical
  let f : (Σ i, P i) → X := fun x ↦ x.2.val
  have hf : Function.Bijective f := by
    constructor
    · rintro ⟨i, x⟩ ⟨j, y⟩ he
      change x.val = y.val at he
      have hij : i = j := by
        by_contra hij
        exact disjoint_left.1 (hd hij) x.property (he ▸ y.property)
      subst j
      congr 1
      exact Subtype.ext he
    · intro x
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hc.symm ▸ mem_univ x)
      exact ⟨⟨i, x, hi⟩, rfl⟩
  exact (Equiv.ofBijective f hf).toHomeomorphOfContinuousOpen
    (continuous_sigma fun _ ↦ continuous_subtypeVal)
    (isOpenMap_sigma.2 fun i ↦ (ho i).isOpenMap_subtypeVal)

/-- The complement of a discrete union of clopen sets is open. -/
theorem IsDiscreteFamily.isOpen_compl_iUnion {P : ι → Set X}
    (hd : IsDiscreteFamily P) (hcl : ∀ i, IsClopen (P i)) :
    IsOpen (⋃ i, P i)ᶜ :=
  (hd.locallyFinite.isClosed_iUnion (fun i ↦ (hcl i).isClosed)).isOpen_compl

/-- Shrinking the members of a discrete family preserves discreteness. -/
theorem IsDiscreteFamily.mono {F G : ι → Set X} (hF : IsDiscreteFamily F)
    (hGF : ∀ i, G i ⊆ F i) : IsDiscreteFamily G := by
  intro x
  obtain ⟨U, hUo, hxU, hU⟩ := hF x
  exact ⟨U, hUo, hxU, fun i j hi hj ↦ hU i j
    (hi.mono (inter_subset_inter_right U (hGF i)))
    (hj.mono (inter_subset_inter_right U (hGF j)))⟩

/-- An arbitrary topological sum of weakly locally compact spaces is weakly locally compact. -/
theorem weaklyLocallyCompactSpace_sigma (Y : ι → Type*) [∀ i, TopologicalSpace (Y i)]
    [∀ i, WeaklyLocallyCompactSpace (Y i)] : WeaklyLocallyCompactSpace (Σ i, Y i) := by
  constructor
  rintro ⟨i, y⟩
  obtain ⟨K, hKc, hKy⟩ := exists_compact_mem_nhds y
  exact ⟨Sigma.mk i '' K, hKc.image continuous_sigmaMk,
    IsOpenEmbedding.sigmaMk.image_mem_nhds.2 hKy⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.GeneralTopologyDefinitions
section _Consolidated_002

/-!
# Covering, normality and homogeneity predicates

This file collects several standard predicates of general topology:

* `TopologyByExample.VanDouwenDSpace`: van Douwen's D-spaces (not to be confused with the
  domain-theoretic `TopologyByExample.DSpace`);
* `TopologyByExample.SigmaDiscreteClosedRefinable`: every open cover has a `σ`-discrete closed
  refinement (the classical definition of subparacompactness; its equivalence with Burke's
  characterisation `TopologyByExample.SubparacompactSpace` is not proved here);
* `TopologyByExample.SigmaMetacompact`: every open cover has a `σ`-point-finite open refinement;
* `TopologyByExample.KZeroSpace`: van Douwen's `K₀`-spaces;
* `TopologyByExample.AcyclicallyMonotonicallyNormal`: Roscoe's acyclic monotone normality;
* `TopologyByExample.TwoHomogeneous`: ordered pairs of distinct points are carried onto each
  other by autohomeomorphisms.

These definitions were written by Antigravity (Google's AI model) and factored out by
Claude (Anthropic's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

universe u

/-- A topological space `X` is a *D-space* (van Douwen) if for every neighbourhood assignment
`N : X → Set X` (with `x ∈ N x` and `IsOpen (N x)`), there exists a closed discrete subset
`D : Set X` such that `⋃ d ∈ D, N d = univ`. -/
def VanDouwenDSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ N : X → Set X, (∀ x, x ∈ N x ∧ IsOpen (N x)) →
    ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ⋃ d ∈ D, N d = univ

/-- Every open cover of `X` has a `σ`-discrete closed refinement: this is the classical
definition of a *subparacompact* space. -/
def SigmaDiscreteClosedRefinable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ (ι : ℕ → Type u) (F : ∀ n, ι n → Set X),
      (∀ n, IsDiscreteFamily (F n) ∧ ∀ i, IsClosed (F n i) ∧ ∃ U ∈ 𝒰, F n i ⊆ U) ∧
      ⋃ n, ⋃ i, F n i = univ

/-- A space `X` is *`σ`-metacompact* if every open cover has a `σ`-point-finite open
refinement. -/
def SigmaMetacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ∀ x : X, {V ∈ 𝒱 n | x ∈ V}.Finite) ∧
      ⋃ n, ⋃₀ 𝒱 n = univ

/-- A space `X` is a *`K₀`-space* (van Douwen) if for every closed subspace `F ⊆ X` there is a
function `κ` mapping open subsets of `F` to open subsets of `X` with `κ(∅) = ∅`, `κ(U) ∩ F = U`,
and `κ(U ∩ V) = κ(U) ∩ κ(V)` for open `U, V`. -/
def KZeroSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F →
    ∃ κ : Set ↥F → Set X,
      (∀ U : Set ↥F, IsOpen U → IsOpen (κ U) ∧ (Subtype.val : ↥F → X) ⁻¹' (κ U) = U) ∧
      κ ∅ = ∅ ∧
      ∀ U V : Set ↥F, IsOpen U → IsOpen V → κ (U ∩ V) = κ U ∩ κ V

/-- A space `X` is *acyclically monotonically normal* (Roscoe) if it is `T₁` and admits a
monotone normality operator forbidding cycles of distinct points. -/
def AcyclicallyMonotonicallyNormal (X : Type u) [TopologicalSpace X] : Prop :=
  T1Space X ∧ ∃ H : X → Set X → Set X,
    (∀ x U, IsOpen U → x ∈ U → IsOpen (H x U) ∧ x ∈ H x U ∧ H x U ⊆ U) ∧
    (∀ x U V, IsOpen U → IsOpen V → x ∈ U → U ⊆ V → H x U ⊆ H x V) ∧
    (∀ x y, x ≠ y → Disjoint (H x ({y}ᶜ)) (H y ({x}ᶜ))) ∧
    ∀ (n : ℕ) (x : Fin (n + 2) → X), Injective x →
      (⋂ i : Fin (n + 2),
        H (x i) ({x ⟨(i.val + 1) % (n + 2), Nat.mod_lt _ (Nat.succ_pos _)⟩}ᶜ)) = ∅

/-- A topological space `X` is *2-homogeneous* if every ordered pair of distinct points can be
mapped to any other ordered pair of distinct points by an autohomeomorphism. -/
def TwoHomogeneous (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x₁ x₂ y₁ y₂ : X, x₁ ≠ x₂ → y₁ ≠ y₂ → ∃ h : X ≃ₜ X, h x₁ = y₁ ∧ h x₂ = y₂

end TopologyByExample

end
end _Consolidated_002
