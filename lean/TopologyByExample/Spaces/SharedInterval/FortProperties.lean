/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedFort
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Spaces.SharedInterval.StripUnion
public import TopologyByExample.Spaces.SharedInterval.StripLimits
import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Cardinality and closed points in the Fortissimo space with a shared interval

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.SharedInterval

open Space FortissimoCardinalities

/-- The union of all intervals and the old points has size at most the continuum. -/
theorem size_univ {X : Type} (h : #X ≤ 𝔠) :
    #(Space (univ : Set X)) ≤ 𝔠 := by
  let D := (univ : Set X)
  let f : X ⊕ (Option D × unitInterval) → Space D := Sum.elim old (fun z ↦ strip z.1 z.2)
  have hs : Function.Surjective f := by
    rintro (x | ⟨i, t⟩)
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr (i, t), rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  simp only [D, mk_sum, mk_prod, lift_id, mk_option, mk_univ, mk_unitInterval]
  have hi : #X + 1 ≤ 𝔠 :=
    (add_le_add h le_rfl).trans_eq (add_one_eq aleph0_le_continuum)
  exact (add_le_add h
    ((mul_le_mul' hi le_rfl).trans_eq continuum_mul_self)).trans_eq continuum_add_self

namespace Fort

/-- There are at most continuum many points in this extension. -/
theorem size : #Fort ≤ 𝔠 :=
  size_univ (alephOne_cardinal.trans_le aleph_one_le_continuum)

/-- The original space is zero-dimensional and the interval copies form
a countable-dimensional subspace. -/
theorem countableDimensional : CountableDimensionalSpace Fort :=
  SharedInterval.countableDimensional _ PolishSpaces.zeroDimensional_countableDimensional

/-- The dense interval sum is Baire. -/
theorem baire : BaireSpace Fort := SharedInterval.baire _

/-- Irreducible closed sets have a generic point in an interval or on the original layer. -/
theorem quasiSober : QuasiSober Fort := SharedInterval.quasiSober _

/-- The original layer is Hausdorff, so compact saturated sets have compact intersections. -/
theorem coherent : CoherentSpace Fort := SharedInterval.coherent _

/-- A focal point would lie in each singleton of an original point. -/
theorem noFocal : ¬HasFocalPoint Fort := by
  rintro ⟨z, hz⟩
  let D := (univ : Set (Fortissimo AlephOne))
  have h (x : Fortissimo AlephOne) : z = old x := by
    have hc : IsClosed ({old x} : Set Fort) := by
      rw [← image_singleton]
      exact (oldEmbedding D).isClosedMap _ isClosed_singleton
    exact (hz (old x)).mem_closed hc rfl
  have : Uncountable AlephOne := alephOne_uncountable
  apply Fortissimo.not_isOpen_singleton_point (X := AlephOne)
  have hh : ({Fortissimo.point} : Set (Fortissimo AlephOne)) = Set.univ :=
    eq_univ_of_forall fun x ↦ (oldEmbedding D).injective ((h x).symm.trans (h _))
  rw [hh]
  exact isOpen_univ

end Fort

end TopologyByExample.SharedInterval
