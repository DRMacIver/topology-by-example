/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteInseparable
public import TopologyByExample.Spaces.WideDiscretePadding
public import TopologyByExample.Theorems.TinyBundle049
public import TopologyByExample.Theorems.TinyBundle045
public import TopologyByExample.Theorems.ClosedRefinements

/-!
# Two obstructions in uncountable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal

/-- The index of the first uncountable power. -/
abbrev First := (Ordinal.omega 1 : Ordinal.{0}).ToType

theorem mk_first : #First = ℵ₁ := by
  rw [First, mk_toType, Ordinal.card_omega]

instance : Uncountable First :=
  aleph0_lt_mk_iff.mp (aleph0_lt_aleph_one.trans_le mk_first.ge)

variable {I X : Type} [Uncountable I] [TopologicalSpace X]

theorem carries : #First ≤ #I :=
  mk_first.le.trans (aleph_one_le_iff.mpr aleph0_lt_mk)

/-- The matrix test transfers to all uncountable powers as soon as
the factor has a closed infinite discrete subspace. -/
theorem not_pseudonormal_of_closed {f : ℕ → X} (hf : IsClosedEmbedding f) :
    ¬PseudonormalSpace (I → X) := by
  have he : #(First × First) ≤ #I := by
    rw [mk_prod, lift_id, mul_eq_self (aleph0_le_mk _)]
    exact carries
  obtain ⟨e⟩ := he
  obtain ⟨g, hg⟩ := pad e
  have hp : IsClosedEmbedding (fun v : I → ℕ ↦ fun i ↦ f (v i)) :=
    IsClosedEmbedding.piMap fun _ ↦ hf
  have : SeparableSpace (First → ℕ) := separable (mk_first.le.trans aleph_one_le_continuum)
  intro h
  exact Markers.not_pseudonormal (PseudonormalSpace.of_isClosedEmbedding (hp.comp hg))

theorem not_countablyMetacompact_of_closed {f : ℕ → X} (hf : IsClosedEmbedding f) :
    ¬CountablyMetacompactSpace (I → X) := by
  obtain ⟨e⟩ := carries (I := I)
  intro h
  exact NaturalsPowerMetacompact.not_countablyMetacompactSpace_of_embedding e
    (IsClosedEmbedding.piMap fun _ : I ↦ hf).countablyMetacompactSpace

variable [T1Space X] [SecondCountableTopology X]

theorem factor (h : ¬CompactSpace X) : ∃ f : ℕ → X, IsClosedEmbedding f :=
  exists_isClosedEmbedding_nat_of_not_countablyCompact fun _ ↦ h LindelofSpace.compactSpace

theorem not_pseudonormal (h : ¬CompactSpace X) : ¬PseudonormalSpace (I → X) := by
  obtain ⟨f, hf⟩ := factor h
  exact not_pseudonormal_of_closed hf

theorem not_countablyMetacompact (h : ¬CompactSpace X) :
    ¬CountablyMetacompactSpace (I → X) := by
  obtain ⟨f, hf⟩ := factor h
  exact not_countablyMetacompact_of_closed hf

end TopologyByExample.WideDiscrete
