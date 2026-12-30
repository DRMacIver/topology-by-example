/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedCorson
public import TopologyByExample.Theorems.Independence.TaggedCardinals
public import TopologyByExample.Theorems.Independence.TaggedInversion

/-!
# Cardinals and symmetries of the punctured tagged Corson space

Its extent is the first uncountable cardinal. The space itself has
the size of the continuum and its homeomorphism group has cardinality
two to the power of the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

namespace TaggedCorson

private theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
  rw [mk_toType, Ordinal.card_omega]

private theorem mk_tags : #(OmegaOne × ℕ) = ℵ₁ := by
  rw [mk_prod, lift_id, lift_id, mk_nat, mk_mul_aleph0_eq, mk_omegaOne]

variable (h : ¬ SetTheory.MartinsAxiomKappa (aleph 1))

theorem contains_cantor : ContainsCantorSet (Space h) := Punctured.contains_cantor (valid h)

theorem cardinality : #(Space h) = 𝔠 := by
  refine le_antisymm ((Punctured.size_bound (tagged h)).trans ?_)
    (le_of_not_gt (contains_cantor h).not_small)
  rw [mk_tags]
  exact (power_le_power_right aleph_one_le_continuum).trans_eq continuum_power_aleph0

theorem extent :
    IsGreatest {κ | ∃ D : Set (Space h), IsClosed D ∧ IsDiscrete D ∧ #D = κ} ℵ₁ := by
  rw [← mk_tags]
  exact Punctured.extent (tagged h)

theorem homeomorphisms : #(Space h ≃ₜ Space h) = 2 ^ ℵ₁ := by
  rw [← mk_omegaOne]
  exact Punctured.homeomorphisms (valid h)

/-- Simultaneous sharp cardinalities of the space, closed discrete
subsets and homeomorphism group. -/
theorem sizes :
    #(Space h) = 𝔠 ∧
    IsGreatest {κ | ∃ D : Set (Space h), IsClosed D ∧ IsDiscrete D ∧ #D = κ} ℵ₁ ∧
    #(Space h ≃ₜ Space h) = 2 ^ ℵ₁ :=
  ⟨cardinality h, extent h, homeomorphisms h⟩

theorem cardinality_aleph_one (hc : continuum.{0} = ℵ₁) : #(Space h) = ℵ₁ :=
  (cardinality h).trans hc

theorem not_cardinality_aleph_one (hc : continuum.{0} ≠ ℵ₁) : #(Space h) ≠ ℵ₁ :=
  fun he ↦ hc ((cardinality h).symm.trans he)

theorem discrete_continuum (hc : continuum.{0} = ℵ₁) :
    ∃ D : Set (Space h), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  obtain ⟨D, hd, hi, he⟩ := (extent h).1
  exact ⟨D, hd, hi, hc.le.trans he.ge⟩

theorem not_discrete_continuum (hc : continuum.{0} ≠ ℵ₁) :
    ¬ ∃ D : Set (Space h), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rintro ⟨D, hd, hi, he⟩
  exact hc (le_antisymm (he.trans ((extent h).2 ⟨D, hd, hi, rfl⟩)) aleph_one_le_continuum)

theorem not_countableHomeomorphisms : ¬ CountableHomeomorphismGroup (Space h) := by
  intro hc
  have hm := mk_le_aleph0_iff.mpr hc.out
  rw [homeomorphisms h] at hm
  exact not_le_of_gt (Cardinal.cantor ℵ₁) (hm.trans aleph0_lt_aleph_one.le)

theorem not_torsion : ¬ TorsionHomeomorphismGroup (Space h) :=
  Punctured.not_torsion

theorem not_homeomorphismFixedPoint : ¬ HomeomorphismFixedPointProperty (Space h) :=
  Punctured.not_homeomorphismFixedPoint

theorem not_compactOpen : ¬ CompactOpenHomeoGroup (Space h) :=
  Punctured.not_compactOpenHomeoGroup (valid h) ⊥

end TaggedCorson

end TopologyByExample.Independence
