/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# TBE-OP-5734: the rigid nowhere locally compact Polish space is weakly infinite-dimensional

The space `TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space` is a subspace of the
product `(ℕ → ℕ) × RigidDendrite`. Since `RigidDendrite` is Polish and has covering dimension at
most `1`, it is countable-dimensional, so it is a countable union of zero-dimensional subspaces
`Z n`. The product of Baire space `ℕ → ℕ` with each `Z n` is zero-dimensional, and hence each
preimage `{x : Space | x.val.2 ∈ Z n}` is zero-dimensional. Thus `Space` is countable-dimensional;
being Polish (hence second-countable and completely normal), it is weakly infinite-dimensional.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working under the
direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5734

open TopologyByExample TopologyByExample.OpenProblems
  TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish Set Topology TopologicalSpace

private theorem zeroDimensionalSpace_of_isEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [ZeroDimensionalSpace Y] {f : X → Y} (hf : Topology.IsEmbedding f) :
    ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := Y)).1 inferInstance
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun x U hxU hU ↦ ?_
  obtain ⟨V, hV, rfl⟩ := hf.isInducing.isOpen_iff.1 hU
  obtain ⟨W, hWcl, hfxW, hWV⟩ := hbas.exists_subset_of_mem_open hxU hV
  exact ⟨f ⁻¹' W, hWcl.preimage hf.continuous, hfxW, preimage_mono hWV⟩

private theorem zeroDimensionalSpace_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] : ZeroDimensionalSpace (X × Y) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hX := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).1 inferInstance
  have hY := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := Y)).1 inferInstance
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun p U hpU hU ↦ ?_
  obtain ⟨V, W, hV, hW, hpV, hpW, hVW⟩ := isOpen_prod_iff.1 hU p.1 p.2 hpU
  obtain ⟨V', hV'cl, hpV', hV'V⟩ := hX.exists_subset_of_mem_open hpV hV
  obtain ⟨W', hW'cl, hpW', hW'W⟩ := hY.exists_subset_of_mem_open hpW hW
  exact ⟨V' ×ˢ W', hV'cl.prod hW'cl, ⟨hpV', hpW'⟩, (prod_mono hV'V hW'W).trans hVW⟩

/-- TBE-OP-5734: the rigid nowhere locally compact Polish space is weakly infinite-dimensional. -/
theorem proved :
  FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasWeaklyInfiniteDimensional := by
  have _ : PolishSpace RigidDendrite := RigidDendrite.polishSpace
  have _ : DimAtMostOneSpace RigidDendrite := RigidDendrite.dimAtMostOneSpace
  have hCD : CountableDimensionalSpace RigidDendrite :=
    PolishSpaces.dimAtMostOne_secondCountable_regular_countableDimensional
  obtain ⟨Z, hZcov, hZzd⟩ := hCD.out
  let S : ℕ → Set Space := fun n ↦ {x : Space | x.val.2 ∈ Z n}
  have hScov : (⋃ n, S n) = univ := by
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    have hx : x.val.2 ∈ ⋃ n, Z n := hZcov ▸ trivial
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    exact ⟨n, hn⟩
  have hSzd : ∀ n, ZeroDimensionalSpace (S n) := fun n ↦ by
    have _ : ZeroDimensionalSpace (Z n) := hZzd n
    have _ : ZeroDimensionalSpace (B × Z n) := zeroDimensionalSpace_prod
    let f : S n → B × Z n := fun x ↦ (x.val.val.1, ⟨x.val.val.2, x.property⟩)
    let g : B × Z n → B × RigidDendrite := fun p ↦ (p.1, p.2.val)
    have hg : Topology.IsEmbedding g :=
      Topology.IsEmbedding.id.prodMap Topology.IsEmbedding.subtypeVal
    have hcomp : Topology.IsEmbedding (g ∘ f) :=
      Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal
    have hf : Topology.IsEmbedding f := by
      refine ⟨⟨?_⟩, fun x y hxy ↦ hcomp.injective (congrArg g hxy)⟩
      rw [hcomp.isInducing.eq_induced, hg.isInducing.eq_induced, induced_compose]
    exact zeroDimensionalSpace_of_isEmbedding hf
  have _ : CountableDimensionalSpace Space := ⟨S, hScov, hSzd⟩
  have _ : PolishSpace Space := polishSpace
  have _ : CompletelyNormalSpace Space := by
    let _ := TopologicalSpace.upgradeIsCompletelyMetrizable Space
    infer_instance
  exact PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

end TopologyByExample.OpenProblems.Solutions.TbeOp5734
