/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Weak
public import TopologyByExample.Theorems.FiniteRows.Compact
public import TopologyByExample.Spaces.CrossSymmetric

/-!
# Symmetrization for arbitrary rows

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open Develop

namespace Rows

variable {X I : Type*} [TopologicalSpace X] {p : X → I}

/-- Restricting the set of labels to the occupied ones does not
affect the row criterion. -/
theorem occupied (h : Rows p) : Rows (rangeFactorization p) := by
  intro U
  rw [h U, ← finite_image_iff (Subtype.val_injective (p := (· ∈ range p))).injOn, image_image]
  rfl

/-- The row topology is obtained by replacing the points of a
cofinite space by discrete fibres. -/
theorem resolution [TopologicalSpace I] [HasCofiniteTopology I]
    (h : Rows p) (hp : Surjective p) : Fibres p where
  onto := hp
  test := by
    intro U
    constructor
    · intro ho
      refine ⟨fun i ↦ ho.preimage continuous_subtypeVal, fun x hx ↦ ?_⟩
      refine (HasCofiniteTopology.out _).mpr fun _ ↦ ((h _).mp ho ⟨x, hx⟩).subset ?_
      intro i hi
      exact by_contra fun he ↦ hi (.inr he)
    rintro ⟨-, hu⟩
    refine (h _).mpr ?_
    rintro ⟨x, hx⟩
    have hf := (HasCofiniteTopology.out _).mp (hu x hx) ⟨_, .inl rfl⟩
    refine (hf.insert (p x)).subset fun i hi ↦ or_iff_not_imp_left.mpr fun hn hm ↦ ?_
    exact hm.elim hn (fun hh ↦ hh hi)

/-- Discrete sets have symmetric singleton balls. -/
theorem discrete_symm (Y : Type*) [TopologicalSpace Y] [DiscreteTopology Y] :
    Symmetrizable Y := by
  refine ⟨fun _ y ↦ {y}, fun _ _ ↦ rfl, fun _ _ _ h ↦ Eq.symm h, fun _ ↦ antitone_const,
    fun _ _ h ↦ Eq.symm (h 0), fun U ↦ ?_⟩
  exact iff_of_true (isOpen_discrete _) fun _ hx ↦ ⟨0, singleton_subset_iff.mpr hx⟩

/-- Every topology of finite row complements admits a symmetric
distance testing openness, with no cardinal restrictions. -/
theorem symmetrizable (h : Rows p) : Symmetrizable X := by
  let : TopologicalSpace (range p) := .cofinite
  have : HasCofiniteTopology (range p) := ⟨fun _ ↦ Iff.rfl⟩
  have : Symmetrizable (range p) := HasCofiniteTopology.symmetrizable
  have : ∀ i, Symmetrizable (rangeFactorization p ⁻¹' {i}) := by
    intro i
    have := isDiscrete_iff_discreteTopology.mp
      (h.occupied.discrete_on ((finite_singleton i).subset (image_preimage_subset _ _)))
    exact discrete_symm _
  exact (h.occupied.resolution rangeFactorization_surjective).symmetrizable

/-- The same construction gives a countable weak base. -/
theorem weakly_first_countable (h : Rows p) : RadialMore.Weak X := by
  have := h.symmetrizable
  exact RadialMore.weak_symm

end Rows

end TopologyByExample.FiniteRows
