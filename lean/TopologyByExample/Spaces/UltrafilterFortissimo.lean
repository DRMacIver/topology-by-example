/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedUltrafilter
public import TopologyByExample.Theorems.Subspaces.Selection
public import TopologyByExample.Theorems.FortissimoLookups

/-!
# A hyperconnected Fortissimo extension and finite-memory strategies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterFortissimo

noncomputable section

open CoverGames UltrafilterClosedExtension

/-- Adjoin a countably infinite open ultrafilter part to a Fortissimo space. -/
abbrev Space (A : Type) := UltrafilterClosedExtension (Fortissimo A) (hyperfilter ℕ)

variable {A : Type}

theorem t1 : T1Space (Space A) :=
  t1Space hyperfilter_le_cofinite

theorem hyperconnected : PreirreducibleSpace (Space A) :=
  preirreducibleSpace

theorem dispersion : HasCountableDispersionSet (Space A) :=
  countable_dispersion

theorem biconnected : BiconnectedSpace (Space A) :=
  biconnectedSpace hyperfilter_le_cofinite

theorem no_dispersion_point : ¬HasDispersionPoint (Space A) :=
  not_hasDispersionPoint hyperfilter_le_cofinite

theorem finite_compacta : AnticompactSpace (Space A) :=
  anticompact

theorem winning : Wins .point .one .history (Space A) := by
  apply strategic Fortissimo.point
  intro u hu hx
  have h := (Fortissimo.isOpen_iff.mp hu hx).image Fortissimo.some
  rw [← preimage_compl, Fortissimo.image_some_preimage_some (not_not.mpr hx)] at h
  exact h

/-- On finite and compact targets, the previous and current covers do not suffice. -/
theorem obstruction [Uncountable A] {k : Kind} (hk : k ≠ .point) :
    ¬ Wins k .fin .two (Space A) :=
  fun h ↦ Fortissimo.not_twoMarkov_targets hk (h.of_closedEmbedding isClosedEmbedding_inl)

theorem no_two_compact [Uncountable A] : ¬ Wins .compact .fin .two (Space A) :=
  obstruction (by intro h; cases h)

theorem no_two_finite [Uncountable A] : ¬ Wins .omega .fin .two (Space A) :=
  obstruction (by intro h; cases h)

theorem no_markov [Uncountable A] : ¬ Wins .compact .fin .current (Space A) :=
  fun h ↦ no_two_compact h.two

open Cardinal in
theorem cardinality : Cardinal.mk (Space ℝ) = Cardinal.continuum := by
  let e : Space ℝ ≃ Fortissimo ℝ ⊕ ℕ :=
    { toFun := fun x ↦ match x with
        | inl r => Sum.inl r
        | inr n => Sum.inr n
      invFun := Sum.elim inl inr
      left_inv := by rintro (r | n) <;> rfl
      right_inv := by rintro (r | n) <;> rfl }
  rw [mk_congr e, mk_sum, lift_uzero, lift_uzero, mk_nat]
  change #(Option ℝ) + ℵ₀ = 𝔠
  rw [mk_option, add_one_eq (aleph0_le_mk ℝ), mk_real,
    add_eq_left aleph0_le_continuum aleph0_le_continuum]

end

end TopologyByExample.UltrafilterFortissimo
