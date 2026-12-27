/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinActionEvaluation
public import Mathlib.Topology.Algebra.ContinuousMonoidHom
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Compact-open groups of products with constant cross maps

The coordinate equivalence and its inverse are continuous. Transport the topological group
structure from the product of the factor groups.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinAction

attribute [local instance] compactOpenHomeoTopology

theorem topological_group {Y : Type} [TopologicalSpace Y] (hy : CompactOpenHomeoGroup Y) :
    IsTopologicalGroup (Y ≃ₜ Y) where
  continuous_mul := Continuous.comp hy.continuous_comp continuous_swap
  continuous_inv := hy.continuous_symm

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)]
  [∀ i, Nonempty (X i)] [∀ i, T2Space (X i)]

/-- The compact-open homeomorphism group of the product is the product of the
compact-open homeomorphism groups when evaluation is jointly continuous on each factor. -/
noncomputable def Cross.iso (hc : Cross X) (hj : ∀ i, Joint (X i)) :
    (∀ i, X i ≃ₜ X i) ≃ₜ* ((∀ i, X i) ≃ₜ (∀ i, X i)) where
  toMulEquiv := hc.assemble
  continuous_toFun := continuous_assembly hj
  continuous_invFun := hc.continuous_factor

theorem Cross.iso_apply (hc : Cross X) (hj : ∀ i, Joint (X i))
    (f : ∀ i, X i ≃ₜ X i) (x : ∀ i, X i) (i : I) :
    hc.iso hj f x i = f i (x i) := rfl

theorem Cross.topological_group (hc : Cross X) (hj : ∀ i, Joint (X i))
    (hg : ∀ i, CompactOpenHomeoGroup (X i)) :
    IsTopologicalGroup ((∀ i, X i) ≃ₜ (∀ i, X i)) := by
  have : ∀ i, IsTopologicalGroup (X i ≃ₜ X i) :=
    fun i ↦ BernsteinAction.topological_group (hg i)
  let e := (hc.iso hj).symm
  exact e.toHomeomorph.isEmbedding.isInducing.isTopologicalGroup e

theorem Cross.compact_open (hc : Cross X) (hj : ∀ i, Joint (X i))
    (hg : ∀ i, CompactOpenHomeoGroup (X i)) : CompactOpenHomeoGroup (∀ i, X i) := by
  have := hc.topological_group hj hg
  constructor
  · exact continuous_snd.mul continuous_fst
  · exact continuous_inv

end TopologyByExample.BernsteinAction
