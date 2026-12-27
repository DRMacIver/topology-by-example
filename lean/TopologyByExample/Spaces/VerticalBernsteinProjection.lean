/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinOffDense
public import TopologyByExample.Spaces.BernsteinGroupSigma
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# Projection of vertical sections

Each product patch meets every fibre over its projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein

variable {X : Set V} {S : Set ℂ}

/-- Projection onto the specified base. -/
def project (x : sectionSet X S) : S := ⟨x.val.1, x.property.2⟩

/-- Insert a point of one fibre in the section. -/
def into (z : S) (v : fibre X z.val) : sectionSet X S :=
  ⟨(z.val, v.val), v.property, z.property⟩

theorem continuous_project : Continuous (project (X := X) (S := S)) :=
  continuous_subtypeVal.fst.subtype_mk _

theorem continuous_into (z : S) : Continuous (into (X := X) z) :=
  (continuous_const.prodMk continuous_subtypeVal).subtype_mk _

@[simp]
theorem project_into (z : S) (v : fibre X z.val) : project (into z v) = z := rfl

theorem onto_project (h : Bernstein X) : Surjective (project (X := X) (S := S)) := by
  intro z
  obtain ⟨v, hv⟩ := (fibre_dense h z.val).nonempty
  exact ⟨into z ⟨v, hv⟩, rfl⟩

theorem in_fibre (x : sectionSet X S) {z : S} (he : project x = z) :
    ∃ v : fibre X z.val, into z v = x := by
  subst z
  exact ⟨⟨x.val.2, x.property.1⟩, rfl⟩

theorem open_project (h : Bernstein X) : IsOpenMap (project (X := X) (S := S)) := by
  intro U hu
  obtain ⟨O, ho, rfl⟩ := isOpen_induced_iff.mp hu
  have e : project '' (Subtype.val ⁻¹' O : Set (sectionSet X S)) =
      Subtype.val ⁻¹' (Prod.fst '' O) := by
    ext z
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.val, hx, rfl⟩
    · intro hz
      obtain ⟨v, hv, he⟩ := fibre_meets h ho hz
      exact ⟨into z ⟨v, hv⟩, he, rfl⟩
  rw [e]
  exact (isOpenMap_fst O ho).preimage continuous_subtypeVal

theorem tail_rank : 1 < Module.rank ℝ Tail := by
  change 1 < Module.rank ℝ (ℂ × ℂ)
  rw [rank_prod', Complex.rank_real_complex]
  exact Cardinal.one_lt_two.trans_le le_self_add

theorem fibre_sigma (h : Bernstein X) (z : ℂ) : RadialMore.SigmaConnected (fibre X z) :=
  BernsteinGroup.sigma (fibre_bernstein h z) tail_rank

end TopologyByExample.VerticalBernstein
