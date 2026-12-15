/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.WeightBounds

/-!
# Homogeneous Corson compacta are first countable

In the Σ-product, order points by extension on the nonzero coordinates.
Compactness gives an upper bound for every chain. At a maximal point
the projection onto its countable support has singleton fibre. Since the
projection is closed, this gives a countable neighbourhood basis there.
Homogeneity transports the basis to every point.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CorsonCharacter

open FrontierMined

variable {X : Type} [TopologicalSpace X]

private theorem maximal {Γ : Type} [CompactSpace X] [Nonempty X]
    {e : X → (Γ → ℝ)} (he : Continuous e) :
    ∃ x : X, ∀ y : X, (∀ i, e x i ≠ 0 → e y i = e x i) → e x = e y := by
  let r := fun x y : X ↦ ∀ i, e x i ≠ 0 → e y i = e x i
  have tr {x y z} (h : r x y) (k : r y z) : r x z :=
    fun i hi ↦ (k i (by rw [h i hi]; exact hi)).trans (h i hi)
  have bound (C : Set X) (hc : IsChain r C) (hn : C.Nonempty) :
      ∃ y, ∀ x ∈ C, r x y := by
    let U := fun x : C ↦ {y | r x.val y}
    have : Nonempty C := ⟨⟨hn.choose,hn.choose_spec⟩⟩
    have hcl (x) : IsClosed (U x) := by
      have h : U x = ⋂ i, ⋂ _ : e x.val i ≠ 0, {y : X | e y i = e x.val i} := by
        ext y
        simp only [U,r,mem_ofPred,mem_iInter]
      rw [h]
      exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
        isClosed_eq ((continuous_apply i).comp he) continuous_const
    have hd : Directed (· ⊇ ·) U := by
      intro x y
      by_cases hxy : x.val = y.val
      · obtain rfl := Subtype.ext hxy
        exact ⟨x,subset_rfl,subset_rfl⟩
      rcases hc x.property y.property hxy with h|h
      · exact ⟨y,fun _ hy ↦ tr h hy,subset_rfl⟩
      · exact ⟨x,subset_rfl,fun _ hx ↦ tr h hx⟩
    obtain ⟨y,hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      U hd (fun x ↦ ⟨x.val,fun _ _ ↦ rfl⟩) (fun i ↦ (hcl i).isCompact) hcl
    exact ⟨y,fun x hx ↦ mem_iInter.mp hy ⟨x,hx⟩⟩
  obtain ⟨x,hx⟩ := exists_maximal_of_nonempty_chains_bounded bound tr
  refine ⟨x,fun y hy ↦ funext fun i ↦ ?_⟩
  by_cases h : e x i = 0
  · by_cases h' : e y i = 0
    · exact h.trans h'.symm
    exact hx y hy i h'
  exact (hy i h).symm

private theorem first [CorsonCompactSpace X] [HomogeneousSpace X] :
    FirstCountableTopology X where
  nhds_generated_countable y := by
    have : Nonempty X := ⟨y⟩
    obtain ⟨hk,_,Γ,e,he,hs⟩ := CorsonCompactSpace.out (X := X)
    obtain ⟨x,hx⟩ := maximal he.continuous
    let S := {i | e x i ≠ 0}
    have : Countable S := hs x
    let f := fun z : X ↦ fun i : S ↦ e z i.val
    have hf : Continuous f := continuous_pi fun _ ↦ (continuous_apply _).comp he.continuous
    have heq : f ⁻¹' {f x} = {x} := by
      ext z
      exact ⟨fun hz ↦ he.injective (hx z (fun i hi ↦ congrFun
        (show f z = f x from hz) ⟨i,hi⟩)).symm, by rintro rfl; rfl⟩
    have hm := hf.isClosedMap.comap_nhds_eq hf (f x)
    rw [heq,nhdsSet_singleton] at hm
    have hg : (𝓝 x).IsCountablyGenerated := by rw [← hm]; infer_instance
    obtain ⟨g,hg'⟩ := HomogeneousSpace.out x y
    rw [← hg',← g.map_nhds_eq]
    infer_instance

private theorem size [CorsonCompactSpace X] [HomogeneousSpace X] : Cardinal.mk X ≤ 𝔠 := by
  obtain ⟨hk,ht,-⟩ := CorsonCompactSpace.out (X := X)
  have : FirstCountableTopology X := first
  exact CompactHausdorff.arhangelskii_firstCountable_compact_t2

/-- TBE-OP-6771. Topological groups are homogeneous. -/
public theorem op6771 : ¬Curated100Frontier6771 := by
  rintro ⟨X,t,hg,hc,hn⟩
  have : BihomogeneousSpace X := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  exact hn first

/-- TBE-OP-7580. First countability follows from a maximal support. -/
public theorem op7580 : ¬Curated100Frontier7580 := by
  rintro ⟨X,t,hc,hh,hn⟩
  exact hn first

/-- TBE-OP-7830. Combine the local bases using Arhangel'skiĭ's cardinal bound. -/
public theorem op7830 : ¬Curated100Frontier7830 := by
  rintro ⟨X,t,hc,hh,hn⟩
  have : FirstCountableTopology X := first
  exact hn (firstCountable_cardAtMostContinuum_weightAtMostContinuum size)

/-- TBE-OP-7956. The cardinality is at most the continuum. -/
public theorem op7956 : ¬Curated100Frontier7956 := by
  rintro ⟨X,t,hc,hh,hn⟩
  exact hn (size.trans (Cardinal.cantor _).le)

end TopologyByExample.OpenProblems.Solutions.CorsonCharacter
