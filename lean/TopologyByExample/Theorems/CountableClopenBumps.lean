/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.DiscreteQuotients
public import TopologyByExample.Theorems.CollectionwisePairs
public import TopologyByExample.Theorems.FunctionallyCountablePSpace
public import TopologyByExample.Theorems.ClopenClosedPoints
import all TopologyByExample.Theorems.ClosedPointBumps
import Mathlib.Tactic.TypeStar

/-!
# Locally constant maps from clopen neighbourhoods at closed points

In a pseudonormal space where closed points have clopen neighbourhood bases,
any countably infinite closed discrete subspace is a retract. If every locally
constant map to the naturals has finite image, the space is therefore limit
point compact and collectionwise Hausdorff. Both countability of the clopen
algebra and pseudocompactness suffice for this finite image condition.

In σ-discrete pseudonormal spaces, either core compactness or weak local
compactness gives the requisite clopen neighbourhoods by cutting a continuous
bump at an omitted value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Membership in a locally finite family of clopens is locally constant. -/
theorem locallyConstant_of_locallyFinite_clopens {ι : Type*} {V : ι → Set X}
    (hl : LocallyFinite V) (hc : ∀ i, IsClopen (V i)) :
    IsLocallyConstant (fun y ↦ {i | y ∈ V i}) := by
  refine (IsLocallyConstant.iff_eventually_eq _).mpr fun y ↦ ?_
  have h : (⋂ i ∈ {j | y ∈ V j}, V i) ∈ 𝓝 y :=
    (biInter_mem (hl.point_finite y)).mpr fun i hi ↦ (hc i).isOpen.mem_nhds hi
  filter_upwards [h, hl.iInter_compl_mem_nhds (fun i ↦ (hc i).isClosed) y] with z hz hz'
  exact Subset.antisymm (fun i hi ↦ by_contra fun hn ↦ mem_iInter₂.mp hz' i hn hi)
    fun i hi ↦ mem_iInter₂.mp hz i hi

namespace PseudonormalSpace

variable [PseudonormalSpace X]

/-- If the terms of a closed discrete sequence have clopen neighbourhood bases,
its enumeration has a locally constant left inverse. -/
theorem exists_locallyConstant_leftInverse {x : ℕ → X} (hi : Injective x)
    (hc : ∀ s ⊆ range x, IsClosed s)
    (hb : ∀ n, ∀ U : Set X, IsOpen U → x n ∈ U →
      ∃ V : Set X, IsClopen V ∧ x n ∈ V ∧ V ⊆ U) :
    ∃ f : X → ℕ, IsLocallyConstant f ∧ LeftInverse f x := by
  obtain ⟨U, ho, hx, hl⟩ := expand hi hc
  let D (n : ℕ) := range x \ {x n}
  choose V hv hy hs using fun n ↦ hb n _ ((ho n).sdiff (hc (D n) sdiff_subset))
    ⟨hx n, fun h ↦ h.2 rfl⟩
  let label (y : X) := {n | y ∈ V n}
  have hlabel : IsLocallyConstant label :=
    locallyConstant_of_locallyFinite_clopens (hl.subset fun n ↦ (hs n).trans sdiff_subset) hv
  have he (n : ℕ) : label (x n) = {n} := by
    refine Subset.antisymm (fun i h ↦ ?_) (singleton_subset_iff.mpr (hy n))
    exact hi (show x n = x i from by_contra fun hne ↦
      (hs i h).2 ⟨mem_range_self n, hne⟩).symm
  let e (n : ℕ) := ({n} : Set ℕ)
  refine ⟨invFun e ∘ label, hlabel.comp _, fun n ↦ ?_⟩
  rw [comp_apply, he]
  exact leftInverse_invFun (show Injective e from singleton_injective) n

/-- A clopen basis just at closed points is enough for this test of limit point
compactness. No separation axiom on points is assumed. -/
theorem limitPointCompact_of_clopen_basis
    (hb : ∀ y : X, IsClosed ({y} : Set X) → ∀ U : Set X, IsOpen U → y ∈ U →
      ∃ V : Set X, IsClopen V ∧ y ∈ V ∧ V ⊆ U)
    (hf : ∀ f : X → ℕ, IsLocallyConstant f → (range f).Finite) :
    ∀ s : Set X, s.Infinite → ∃ y, AccPt y (𝓟 s) := by
  intro s hs
  by_contra hn
  let e := hs.natEmbedding s
  let x := Subtype.val ∘ e
  have hi : Injective x := Subtype.val_injective.comp e.injective
  have hc (t : Set X) (ht : t ⊆ range x) : IsClosed t := by
    have hts : t ⊆ s := ht.trans (range_subset_iff.mpr fun n ↦ (e n).property)
    exact isClosed_iff_accPt.mpr fun y hy ↦ (hn ⟨y, hy.mono (principal_mono.mpr hts)⟩).elim
  obtain ⟨f, hl, he⟩ := exists_locallyConstant_leftInverse hi hc fun n ↦
    hb _ (hc _ (singleton_subset_iff.mpr (mem_range_self n)))
  exact infinite_univ (α := ℕ) (he.surjective.range_eq ▸ hf f hl)

variable [SigmaDiscreteSpace X]

/-- Compact closed neighbourhoods at closed points give clopen bases there
in a σ-discrete pseudonormal space. -/
theorem limitPointCompact_of_sigmaDiscrete_finite_range
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X)
    (hf : ∀ f : X → ℕ, IsLocallyConstant f → (range f).Finite) :
    ∀ s : Set X, s.Infinite → ∃ y, AccPt y (𝓟 s) := by
  refine limitPointCompact_of_clopen_basis ?_ hf
  intro x hx U ho hu
  obtain ⟨K, hn, hc, hk⟩ := compact_closed_nhds_of_closedPoint hl hx
  obtain ⟨H, -, hh, ha, hs⟩ := compact_clopen_nhds_of_sigmaDiscrete hx hc hk hn ho hu
  exact ⟨H, hh, ha, hs.trans inter_subset_left⟩

/-- The finite image condition follows from either smallness assumption. -/
theorem limitPointCompact_of_sigmaDiscrete_clopens_or_pseudocompact
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X)
    (h : CountablyManyClopenSets X ∨ PseudocompactSpace X) :
    ∀ s : Set X, s.Infinite → ∃ y, AccPt y (𝓟 s) := by
  refine limitPointCompact_of_sigmaDiscrete_finite_range hl fun _ hf ↦ ?_
  rcases h with h | h
  · exact CountablyManyClopenSets.finite_range hf
  exact PseudocompactSpace.finite_range hf

/-- In particular closed discrete sets have pairwise disjoint open expansions. -/
theorem collectionwiseHausdorff_of_sigmaDiscrete_clopens_or_pseudocompact
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X)
    (h : CountablyManyClopenSets X ∨ PseudocompactSpace X) :
    CollectionwiseHausdorffSpace X :=
  CollectionwiseHausdorffSpace.of_pseudonormal fun s hs ↦
    limitPointCompact_of_sigmaDiscrete_clopens_or_pseudocompact hl h s
      (fun he ↦ hs he.countable)

end PseudonormalSpace

end TopologyByExample
