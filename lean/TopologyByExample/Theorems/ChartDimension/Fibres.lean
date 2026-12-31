/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoveringDimCountableSum
import all TopologyByExample.Theorems.PolishSpacesCore
public import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Zero-dimensional subspaces on countably many fibres

A continuous map with countable range gives a countable closed
cover by fibres. If a real-valued coordinate embeds each fibre and
its image misses a dense set, the closed sum theorem applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

open PolishSpaces TopologicalSpace

variable {X J : Type*} [TopologicalSpace X] [TopologicalSpace J]

/-- A subspace of the line missing a dense subset has covering
dimension at most zero. -/
theorem zero_of_dense_compl {f : X → ℝ} (hf : IsEmbedding f) (hd : Dense (range f)ᶜ) :
    CoveringDimLe X 0 := by
  have := hf.secondCountableTopology
  have := zeroDimensional_of_embedding_real_dense_compl hf hd
  exact zeroDimensional_lindelof_coveringDimLe_zero

/-- A real-valued function on a space is a coordinate on each fibre.
Continuity is only required there. -/
def Coordinate (p : X → J) (q : X → ℝ) : Prop :=
  ∀ j, IsEmbedding (q ∘ (Subtype.val : (p ⁻¹' {j}) → X))

omit [TopologicalSpace J] in
/-- Restricting the space keeps the fibre coordinates. -/
theorem Coordinate.restrict {p : X → J} {q : X → ℝ} (hq : Coordinate p q) (S : Set X) :
    Coordinate (p ∘ (Subtype.val : S → X)) (q ∘ Subtype.val) := by
  intro j
  let F := (p ∘ (Subtype.val : S → X)) ⁻¹' {j}
  let g : F → p ⁻¹' {j} := fun z ↦ ⟨z.val.val, z.property⟩
  have he : IsEmbedding ((Subtype.val : p ⁻¹' {j} → X) ∘ g) := by
    change IsEmbedding ((Subtype.val : S → X) ∘ (Subtype.val : F → S))
    exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  exact (hq j).comp (IsEmbedding.subtypeVal.of_comp_iff.mp he)

/-- A normal space on countably many closed fibres has covering
dimension at most zero if the range of the vertical coordinate
has dense complement. -/
theorem zero_of_countable_range [NormalSpace X] [T1Space J] {p : X → J}
    (hp : Continuous p) (hc : (range p).Countable) {q : X → ℝ} (hq : Coordinate p q)
    (hd : Dense (range q)ᶜ) : CoveringDimLe X 0 := by
  cases isEmpty_or_nonempty J with
  | inl he =>
    have : IsEmpty X := Function.isEmpty p
    intro m U ho hu
    exact ⟨U, ho, fun _ ↦ subset_rfl, hu, fun x ↦ isEmptyElim x⟩
  | inr he =>
    obtain ⟨a, ha⟩ := countable_iff_exists_subset_range.mp hc
    refine coveringDimLe_of_iUnion_isClosed (fun n ↦ p ⁻¹' {a n})
      (fun _ ↦ isClosed_singleton.preimage hp) (eq_univ_of_forall fun x ↦ ?_) fun n ↦ ?_
    · obtain ⟨n, hn⟩ := ha (mem_range_self x)
      exact mem_iUnion.mpr ⟨n, hn.symm⟩
    exact zero_of_dense_compl (hq (a n))
      (hd.mono (compl_subset_compl.mpr (range_comp_subset_range _ _)))

end TopologyByExample.ChartDimension
