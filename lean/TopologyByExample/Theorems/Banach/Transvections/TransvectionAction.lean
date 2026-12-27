/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Transvections.TransvectionTopology
public import TopologyByExample.Theorems.Banach.Universal.HeisenbergEmbedding

/-!
# Nontrivial actions of the transvection group

A nontrivial action must move a point at a generator. Each generator is
the image of the central unit of the Heisenberg group under a continuous
homomorphism. Restriction therefore yields a strong operator embedding
of the additive group of the underlying normed space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.Banach.Heisenberg

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]

/-- Conjugate the whole upper representation by a lower transformation. -/
def upperConjugate (h : Heisenberg E) : Heisenberg E →* transvectionGroup E :=
  (((MulAut.conj (lower h)).toMonoidHom).comp upper).codRestrict (transvectionGroup E)
    (fun g ↦ conjugateHull_normalized lower (transvection E) h (upper_mem g))

/-- Each conjugated upper representation is continuous. -/
theorem continuous_upperConjugate (h : Heisenberg E) : Continuous (upperConjugate h) :=
  ((continuous_const.mul (continuous_upper (E := E))).mul continuous_const).subtype_mk _

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- If the additive group of E cannot embed strongly on V, every strongly
continuous isometric linear action of the transvection group on V is trivial. -/
theorem trivial_of_no_embedding (π : StrongLinearAction (transvectionGroup E) V)
    (hn : ∀ ρ : StrongLinearAction (Multiplicative E) V,
      ¬ IsEmbedding (fun g v ↦ ρ.act g v)) :
    ∀ g v, π.act g v = v := by
  refine trivial_of_generators
    (s := range fun h : Heisenberg E ↦ lower h * transvection E * (lower h)⁻¹) π ?_
  rintro _ ⟨h, rfl⟩ v
  let ρ := π.comp (upperConjugate h) (continuous_upperConjugate h)
  change ρ.act (central 1) v = v
  by_contra hne
  apply hn (ρ.comp left continuous_left)
  exact isEmbedding_left (π := fun k w ↦ ρ.act k w) ρ.one_act ρ.mul_act
    (fun k ↦ (ρ.act k).isometry) ρ.continuous_act hne

end TopologyByExample.Banach.Heisenberg
