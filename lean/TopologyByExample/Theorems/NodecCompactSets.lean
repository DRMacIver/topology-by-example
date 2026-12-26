/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
import Mathlib.Topology.NatEmbedding
import Mathlib.Tactic.TypeStar
import TopologyByExample.Theorems.SparseTwin013

/-!
# Compact subsets of nodec spaces

In a T_D nodec space a discrete set of nonisolated points must be closed. In a
Hausdorff space this implies that each compact set has only finitely many
nonisolated points of the space. If compact sets detect closedness, the second
Cantor–Bendixson derivative is therefore empty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A space has dense isolated points if every nonempty open set contains a point
isolated in that open set. In particular, this holds for scattered spaces. -/
theorem DenseIsolatedPoints.of_scattered [ScatteredSpace X] : DenseIsolatedPoints X := by
  refine iff.mpr fun U hu hn ↦ ?_
  obtain ⟨x, hx, V, hv, hsub⟩ := ScatteredSpace.exists_isolated hn
  exact ⟨x, hx, isOpen_iff_mem_nhds.mpr (by
    rintro _ rfl
    exact mem_of_superset (inter_mem hv (hu.mem_nhds hx)) hsub)⟩

/-- A discrete set consisting of nonisolated points is nowhere dense in any T_D space. -/
theorem TDSpace.nowhereDense_of_discrete [TDSpace X] {D : Set X} (hd : IsDiscrete D)
    (hi : ∀ x ∈ D, ¬ IsOpen ({x} : Set X)) : IsNowhereDense D := by
  refine isNowhereDense_iff_forall_notMem_nhds.mpr fun x hx hn ↦ hi x hx ?_
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  have hux : x ∈ U := (show x ∈ U ∩ D from he.symm ▸ mem_singleton x).1
  have hcl : closure ({x} : Set X) ∈ 𝓝 x := by
    rw [← he]
    exact mem_of_superset (inter_mem (hu.mem_nhds hux) hn) hu.inter_closure
  obtain ⟨V, F, hv, hf, he'⟩ := TDSpace.isLocallyClosed_singleton x
  have hvx : x ∈ V := (show x ∈ V ∩ F from he' ▸ mem_singleton x).1
  have hfx : closure ({x} : Set X) ⊆ F := closure_minimal (he'.symm ▸ inter_subset_right) hf
  rw [he']
  exact isOpen_iff_mem_nhds.mpr fun y hy ↦ by
    obtain rfl : y = x := he'.ge hy
    exact inter_mem (hv.mem_nhds hvx) (mem_of_superset hcl hfx)

namespace NodecSpace

/-- The nonisolated points of a T_D nodec space have no discrete subset that is not closed. -/
theorem closed_of_discrete [TDSpace X] (h : NodecSpace X) {D : Set X} (hd : IsDiscrete D)
    (hi : ∀ x ∈ D, ¬ IsOpen ({x} : Set X)) : IsClosed D :=
  h _ (TDSpace.nowhereDense_of_discrete hd hi)

/-- Each nonisolated singleton in a T_D nodec space is closed. -/
theorem tHalf [TDSpace X] (h : NodecSpace X) : THalfSpace X := by
  intro x
  by_cases hx : IsOpen ({x} : Set X)
  · exact Or.inl hx
  exact Or.inr (h.closed_of_discrete (subsingleton_singleton.isDiscrete) (by
    rintro _ rfl
    exact hx))

private theorem finiteRank_of_closed
    (h : ∀ D : Set X, (∀ x ∈ D, ¬ IsOpen ({x} : Set X)) → IsClosed D) :
    FiniteCantorBendixsonRankSpace X := by
  refine ⟨2, eq_empty_iff_forall_notMem.mpr ?_⟩
  intro x hx
  change x ∈ cbDerivedSet (cbDerivedSet (univ : Set X)) at hx
  have hc : IsClosed (cbDerivedSet (univ : Set X) \ {x}) := by
    refine h _ fun y hy ho ↦ ?_
    obtain ⟨z, rfl, _, hn⟩ := mem_closure_iff.mp hy.1.2 _ ho (mem_singleton y)
    exact hn rfl
  exact (hc.closure_eq ▸ hx.2 : x ∈ cbDerivedSet (univ : Set X) \ {x}).2 rfl

/-- With dense isolated points the second derivative of a nodec space is empty. -/
theorem finiteRank (h : NodecSpace X) (hd : DenseIsolatedPoints X) :
    FiniteCantorBendixsonRankSpace X := by
  refine finiteRank_of_closed fun D hi ↦ h _ ?_
  exact (hd.nowhereDense_compl hd).mono fun x hx ↦ hi x hx

private theorem infinite_closed_discrete [T2Space X] (h : NodecSpace X) {A : Set X}
    (ha : A.Infinite) (hi : ∀ x ∈ A, ¬ IsOpen ({x} : Set X)) :
    ∃ D ⊆ A, D.Infinite ∧ IsClosed D ∧ IsDiscrete D := by
  have : Infinite A := ha.to_subtype
  obtain ⟨f, hf⟩ := exists_topology_isEmbedding_nat A
  let g : ℕ → X := Subtype.val ∘ f
  have hg : IsEmbedding g := IsEmbedding.subtypeVal.comp hf
  have hs : range g ⊆ A := range_subset_iff.mpr fun n ↦ (f n).property
  have hd := hg.isInducing.isDiscrete_range
  have : TDSpace X := THalfSpace.of_t1.td
  exact ⟨range g, hs, infinite_range_of_injective hg.injective,
    h.closed_of_discrete hd fun x hx ↦ hi x (hs hx), hd⟩

/-- A compact set in a Hausdorff nodec space meets the nonisolated part in a finite set. -/
theorem finite_nonisolated [T2Space X] (h : NodecSpace X) {K : Set X} (hk : IsCompact K)
    {A : Set X} (ha : A ⊆ K) (hi : ∀ x ∈ A, ¬ IsOpen ({x} : Set X)) : A.Finite := by
  by_contra hn
  obtain ⟨D, hd, hinf, hc, hdis⟩ := h.infinite_closed_discrete hn hi
  exact hinf ((hk.of_isClosed_subset hc (hd.trans ha)).finite hdis)

/-- Every compact subset of a crowded Hausdorff nodec space is finite. -/
theorem anticompact [T2Space X] (h : NodecSpace X) (hi : ¬ HasIsolatedPoint X) :
    AnticompactSpace X :=
  ⟨fun _ hk ↦ h.finite_nonisolated hk Subset.rfl fun x _ ho ↦ hi ⟨x, ho⟩⟩

/-- Hausdorff nodec spaces in which compact sets detect closedness have finite rank. -/
theorem finiteRank_of_k1 [T2Space X] [CompactlyCoherentSpace X] (h : NodecSpace X) :
    FiniteCantorBendixsonRankSpace X := by
  refine finiteRank_of_closed fun D hi ↦ (CompactlyCoherentSpace.isClosed_iff D).mpr
    fun K hk ↦ ?_
  have hf := h.finite_nonisolated hk (inter_subset_left (t := D)) fun x hx ↦ hi x hx.2
  have he : Subtype.val ⁻¹' (K ∩ D) = ((Subtype.val : K → X) ⁻¹' D) := Set.ext fun z ↦
    ⟨fun hz ↦ hz.2, fun hz ↦ ⟨z.property, hz⟩⟩
  rw [← he]
  exact hf.isClosed.preimage continuous_subtypeVal

/-- In a limit point compact Hausdorff nodec space there are only finitely many
nonisolated points. -/
theorem finiteRank_of_limitPointCompact [T2Space X] (h : NodecSpace X)
    (hl : ∀ D : Set X, D.Infinite → ∃ x, AccPt x (𝓟 D)) : FiniteCantorBendixsonRankSpace X := by
  refine finiteRank_of_closed fun D hi ↦ Set.Finite.isClosed ?_
  by_contra hn
  obtain ⟨E, _, hinf, hc, hd⟩ := h.infinite_closed_discrete hn hi
  obtain ⟨x, hx⟩ := hl E hinf
  exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hc, hd⟩ x hx

end NodecSpace

end TopologyByExample
