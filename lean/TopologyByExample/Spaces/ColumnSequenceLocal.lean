/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceMetric
public import TopologyByExample.Theorems.LocalProperties

/-!
# Locally metrizable column sequence spaces

The same countable expansion argument metrizes every subspace containing
only finitely many tips, including an open neighbourhood of each point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences

open Set Topology TopologicalSpace

/-- Restrict a locally finite expansion to a subspace. -/
theorem LocallyExpanded.restrict {X : Type} [TopologicalSpace X] {E : Set X}
    (h : LocallyExpanded E) (S : Set X) : LocallyExpanded (Subtype.val ⁻¹' E : Set S) := by
  obtain ⟨U, ho, hu⟩ := h
  let f (x : (Subtype.val ⁻¹' E : Set S)) : E := ⟨x.val.val, x.property⟩
  have hi : Function.Injective f := by
    intro x y he
    exact Subtype.ext (Subtype.ext (congrArg (fun p : E ↦ p.val) he))
  exact ⟨_, fun p ↦ ⟨(ho (f p)).1.preimage continuous_subtypeVal, (ho (f p)).2⟩,
    (hu.comp_injective hi).preimage_continuous continuous_subtypeVal⟩

/-- Any finite set admits a locally finite expansion. -/
theorem locallyExpanded_of_finite {X : Type} [TopologicalSpace X] {E : Set X}
    (h : E.Finite) : LocallyExpanded E := by
  have := h.to_subtype
  exact ⟨fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, mem_univ _⟩, locallyFinite_of_finite _⟩

namespace Data

open Space

variable {I : Type} {A : Data I}

/-- A subspace with finitely many tips is metrizable. -/
theorem metrizable_of_finite_tips (S : Set A.Space) (h : (S ∩ A.tips).Finite) :
    MetrizableSpace S := by
  have := A.firstCountable
  apply metrizable_of_expansion_cover (fun j ↦ (Subtype.val ⁻¹' A.piece j : Set S))
    (fun x ↦ A.mem_piece x.val)
  rintro (u | p | p)
  · apply locallyExpanded_of_finite
    exact (h.preimage Subtype.val_injective.injOn).subset fun x hx ↦ ⟨x.property, hx⟩
  · exact (locallyExpanded_of_finite (finite_singleton (base p.1 p.2 : A.Space))).restrict S
  exact (A.expanded_level p.1 p.2).restrict S

private theorem metrizable_tail (A : Data I) (i : I) : MetrizableSpace (A.tail i 0) := by
  refine metrizable_of_finite_tips _ ((finite_singleton (tip i)).subset ?_)
  rintro _ ⟨hx, j, rfl⟩
  exact congrArg tip (tip_mem_tail.mp hx)

/-- Every point has a metrizable neighbourhood. -/
theorem locallyMetrizable (A : Data I) : LocallyMetrizableSpace A.Space := by
  constructor
  intro p
  cases p with
  | base n x =>
    refine ⟨_, (A.isOpen_band isOpen_univ 0).mem_nhds (base_mem_band.mpr (mem_univ x)),
      metrizable_of_finite_tips _ (finite_empty.subset ?_)⟩
    rintro _ ⟨hx, i, rfl⟩
    exact (tip_notMem_band hx).elim
  | tip i =>
    exact ⟨_, (A.isOpen_tail i 0).mem_nhds (tip_mem_tail.mpr rfl), A.metrizable_tail i⟩
  | term i n =>
    exact ⟨_, (A.isOpen_tail i 0).mem_nhds (term_mem_tail.mpr ⟨rfl, Nat.zero_le n⟩),
      A.metrizable_tail i⟩

end Data

end TopologyByExample.ColumnSequences
