/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.ClopenNeighbourhoods
public import TopologyByExample.Theorems.SigmaDiscreteBumps
import Mathlib.Tactic.TypeStar

/-!
# Clopen separation of closed points

At a closed point of a σ-discrete pseudonormal space with a compact closed
neighbourhood a continuous bump
takes countably many values, so it can be cut at a missing level. In an
F-space the resulting compact clopen neighbourhood gives a smallest
one. These smallest neighbourhoods separate closed points simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If each closed point has a clopen basis and a least clopen neighbourhood,
the least neighbourhoods separate any closed discrete subspace. -/
theorem collectionwiseHausdorff_of_clopen_points
    (small : ∀ x : X, IsClosed ({x} : Set X) → ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ H : Set X, IsClopen H ∧ x ∈ H ∧ H ⊆ U)
    (hmin : ∀ x : X, IsClosed ({x} : Set X) →
      IsOpen (⋂ V : Set X, ⋂ (_ : IsClopen V ∧ x ∈ V), V)) :
    CollectionwiseHausdorffSpace X where
  expand D hc hd := by
    have hs (p : D) : IsClosed ({p.val} : Set X) :=
      isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr p.property) hd hc
    let W (p : D) := ⋂ V : Set X, ⋂ (_ : IsClopen V ∧ p.val ∈ V), V
    refine ⟨W, fun p ↦ hmin _ (hs p), fun p ↦ mem_iInter₂.mpr fun _ h ↦ h.2, ?_⟩
    intro p q hpq
    obtain ⟨H, hH, hp, hsub⟩ := small _ (hs p) _ (hs q).isOpen_compl
      (show p.val ≠ q.val from Subtype.val_injective.ne hpq)
    have hq : q.val ∈ Hᶜ := fun h ↦ hsub h rfl
    exact disjoint_left.mpr fun _ h h' ↦
      mem_iInter₂.mp h' Hᶜ ⟨hH.compl, hq⟩ (mem_iInter₂.mp h H ⟨hH, hp⟩)

namespace PseudonormalSpace

variable [PseudonormalSpace X]

/-- Either local compactness hypothesis supplies compact closed neighbourhoods
at closed points of a pseudonormal space. -/
theorem compact_closed_nhds_of_closedPoint
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X)
    {x : X} (hx : IsClosed ({x} : Set X)) :
    ∃ K ∈ 𝓝 x, IsCompact K ∧ IsClosed K := by
  rcases hl with h | h
  · obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x
    obtain ⟨U, V, hu, hv, hxu, hsub, hd⟩ := out (countable_singleton x) hx
      isOpen_interior.isClosed_compl
      (disjoint_compl_right.mono_left (singleton_subset_iff.mpr
        (mem_interior_iff_mem_nhds.mpr hn)))
    have hck : closure U ⊆ K := by
      apply Subset.trans _ interior_subset
      simpa only [compl_compl] using ((hd.closure_left hv).mono_right hsub).subset_compl_right
    exact ⟨closure U, mem_of_superset (hu.mem_nhds (hxu rfl)) subset_closure,
      hk.of_isClosed_subset isClosed_closure hck, isClosed_closure⟩
  obtain ⟨W, ho, hw, -, hW⟩ := CoreCompactSpace.exists_isOpen_isCompact_closure_of_closedPoint
    hx isOpen_univ (mem_univ x)
  exact ⟨closure W, mem_of_superset (ho.mem_nhds hw) subset_closure, hW, isClosed_closure⟩

variable [SigmaDiscreteSpace X]

/-- Every compact closed neighbourhood of a closed point contains arbitrarily small
compact clopen neighbourhoods of that point. -/
theorem compact_clopen_nhds_of_sigmaDiscrete {x : X} (hx : IsClosed ({x} : Set X))
    {K : Set X} (hc : IsCompact K) (hk : IsClosed K) (hn : K ∈ 𝓝 x)
    {U : Set X} (ho : IsOpen U) (hu : x ∈ U) :
    ∃ H : Set X, IsCompact H ∧ IsClopen H ∧ x ∈ H ∧ H ⊆ U ∩ K := by
  obtain ⟨f, -, hsub, hone⟩ := bump_of_compact_closed_nhds_sigmaDiscrete hx hc hk hn
    (ho.inter isOpen_interior) ⟨hu, mem_interior_iff_mem_nhds.mpr hn⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have : SigmaDiscreteSpace K := SigmaDiscreteSpace.of_injective continuous_subtypeVal
    Subtype.val_injective
  have hs : StarCover.StronglyStarCompact K := StarCover.StronglyStarCompact.of_compact
  have hcount := hs.functionallyCountable_of_sigmaDiscrete (f ∘ (Subtype.val : K → X))
    (f.continuous.comp continuous_subtypeVal)
  obtain ⟨r, ⟨h0, h1⟩, hr⟩ := (hcount.dense_compl ℝ).inter_open_nonempty _
    isOpen_Ioo (nonempty_Ioo.mpr zero_lt_one)
  have hlt {y : X} (hy : r ≤ f y) : y ∈ U ∩ K := by
    have hy' := hsub (show f y ≠ 0 from (h0.trans_le hy).ne')
    exact ⟨hy'.1, interior_subset hy'.2⟩
  have he : {y | r ≤ f y} = {y | r < f y} := by
    ext y
    change r ≤ f y ↔ r < f y
    refine ⟨fun hy ↦ lt_of_le_of_ne hy fun h ↦ ?_, le_of_lt⟩
    exact hr ⟨⟨y, (hlt hy).2⟩, h.symm⟩
  have hclosed := isClosed_le (continuous_const (y := r)) f.continuous
  exact ⟨_, hc.of_isClosed_subset hclosed (fun _ hy ↦ (hlt hy).2),
    ⟨hclosed, he.symm ▸ isOpen_lt continuous_const f.continuous⟩,
    show r ≤ f x by rw [hone]; exact h1.le, fun _ hy ↦ hlt hy⟩

variable [FSpace X]

/-- Normality of the compact neighbourhood turns disjoint closures into
separation by zero sets there, without a normality assumption on the ambient space. -/
theorem isOpen_iInter_clopen_nhds {H : Set X} (hc : IsCompact H)
    (ho : IsClopen H) {x : X} (hx : x ∈ H) :
    IsOpen (⋂ V : Set X, ⋂ (_ : IsClopen V ∧ x ∈ V), V) := by
  have : SigmaDiscreteSpace H :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  have : PseudonormalSpace H := of_isClosedEmbedding ho.1.isClosedEmbedding_subtypeVal
  have : CompactSpace H := isCompact_iff_compactSpace.mp hc
  have : NormalSpace H := normal_of_compact_sigmaDiscrete
  have := FSpace.of_isClopen ho ⟨x, hx⟩
  have : ZeroSetFSpace H := normal_fSpace_zeroSetF
  exact ZeroSetFSpace.isOpen_iInter_clopen_nhds_of_subspace hc ho hx

/-- The least clopen neighbourhoods separate any two distinct closed points
and work simultaneously for every closed discrete subspace. -/
theorem collectionwiseHausdorff_of_compact_closed_nhds
    (hn : ∀ x : X, IsClosed ({x} : Set X) → ∃ K ∈ 𝓝 x, IsCompact K ∧ IsClosed K) :
    CollectionwiseHausdorffSpace X := by
  apply collectionwiseHausdorff_of_clopen_points
  · intro x hx U ho hu
    obtain ⟨K, hk, hK, hcK⟩ := hn x hx
    obtain ⟨H, -, h2, h3, h4⟩ := compact_clopen_nhds_of_sigmaDiscrete hx hK hcK hk ho hu
    exact ⟨H, h2, h3, h4.trans inter_subset_left⟩
  intro x hx
  obtain ⟨K, hk, hK, hcK⟩ := hn x hx
  obtain ⟨H, h1, h2, h3, -⟩ :=
    compact_clopen_nhds_of_sigmaDiscrete hx hK hcK hk isOpen_univ (mem_univ x)
  exact isOpen_iInter_clopen_nhds h1 h2 h3

/-- In a σ-discrete pseudonormal F-space, core compactness suffices
for collectionwise Hausdorffness. -/
theorem collectionwiseHausdorff_of_coreCompact_sigmaDiscrete [CoreCompactSpace X] :
    CollectionwiseHausdorffSpace X :=
  collectionwiseHausdorff_of_compact_closed_nhds fun _ ↦
    compact_closed_nhds_of_closedPoint (.inr inferInstance)

/-- Weak local compactness also gives a compact closed neighbourhood at
each closed point by a single pseudonormal shrinking. -/
theorem collectionwiseHausdorff_of_weaklyLocallyCompact_sigmaDiscrete
    [WeaklyLocallyCompactSpace X] : CollectionwiseHausdorffSpace X :=
  collectionwiseHausdorff_of_compact_closed_nhds fun _ ↦
    compact_closed_nhds_of_closedPoint (.inl inferInstance)

end PseudonormalSpace

end TopologyByExample
