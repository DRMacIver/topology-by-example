/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.cov_bounds_continuum: bounds on the covering number of the meagre sets

The item bounds the covering number `cov(M)` of the meagre sets of the Baire space between `ω₁` and
the continuum `𝔠`. It has two claims, stated here as two theorems about the glossary's `covMeagre`
(Chapter 14's definition, used by Chapter 22 as `cov(M)`, with the bridge `covMeagre_eq_meagreSets`).
The lower bound rests on the fact that a countable union of meagre sets is meagre, which the book
treats as evident; the upper bound rests on covering the Baire space by the singletons, one for each
point. Both claims are in the book's form, and no hypothesis is added: the covering family of
singletons is nonempty, so the infimum defining `cov(M)` is not a junk value.

Claims listed as deferred: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 22.S.cov_bounds_continuum. The covering number of the meagre sets is at least `ω₁`. -/
theorem aleph_one_le_covMeagre : Cardinal.aleph 1 ≤ covMeagre := by
  obtain ⟨C₀, hC₀, hU₀⟩ := covMeagre_exists_witness
  unfold covMeagre
  refine le_csInf ⟨_, C₀, hC₀, hU₀, rfl⟩ ?_
  rintro κ ⟨C, hC, hU, rfl⟩
  by_contra h
  rw [not_le, Cardinal.lt_aleph_one_iff] at h
  have hcount : C.Countable := Cardinal.mk_le_aleph0_iff.1 h
  have hmeagre : IsMeagre (⋃₀ C) := by
    rw [Set.sUnion_eq_biUnion]
    exact isMeagre_biUnion hcount fun c hc => hC c hc
  rw [hU] at hmeagre
  exact not_isMeagre_of_isOpen isOpen_univ Set.univ_nonempty hmeagre

/-- Halbeisen 22.S.cov_bounds_continuum. The covering number of the meagre sets is at most the
continuum. -/
theorem covMeagre_le_continuum : covMeagre ≤ Cardinal.continuum := by
  have hcard : Cardinal.mk (ℕ → ℕ) = Cardinal.continuum := by
    have hpow : Cardinal.mk (ℕ → ℕ) = Cardinal.mk ℕ ^ Cardinal.mk ℕ := (Cardinal.power_def ℕ ℕ).symm
    rw [hpow, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0]
  refine (covMeagre_le_of_witness (C := Set.range fun f : ℕ → ℕ => ({f} : Set (ℕ → ℕ)))
    ?_ ?_).trans ?_
  · rintro _ ⟨f, rfl⟩
    exact isMeagre_singleton_baire f
  · exact Set.eq_univ_of_forall fun f => ⟨{f}, ⟨f, rfl⟩, rfl⟩
  · exact Cardinal.mk_range_le.trans hcard.le

end Halbeisen
