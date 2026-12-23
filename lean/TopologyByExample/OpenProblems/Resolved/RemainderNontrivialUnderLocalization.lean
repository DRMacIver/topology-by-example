/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Axioms.Independence.BoundedLocalization
public import TopologyByExample.Theorems.BoundedLocalization.RemainderSlaloms
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.OpenProblems.Resolved.RemainderNontrivialUnderCH

/-!
# A nontrivial autohomeomorphism of `ℕ*` from slaloms

If `ℵ₁` slaloms of some fixed width localise all functions below any given bound, then some
autohomeomorphism of `βℕ \ ℕ` is not induced by a bijection between cofinite sets. The argument is
that of S. Shelah and J. Steprāns, *Non-trivial automorphisms of `𝒫(ℕ)/[ℕ]^{<ℵ₀}` from variants of
small dominating number* (2015).

The hypothesis holds in the Sacks, Laver, Miller and Mathias models, where the continuum
hypothesis fails.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RemainderSlaloms

/-- Bounded localisation by `ℵ₁` slaloms gives a nontrivial autohomeomorphism of `ℕ*`. -/
theorem exists_not_isTrivial_of_boundedLocalization (hL : SetTheory.BoundedLocalization) :
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬IsTrivialBetaNatAutohomeo h := by
  obtain ⟨h, hh⟩ := StoneCechRemainder.exists_homeomorph_not_map_of_boundedLocalization hL
  let r := TbeOp2653.remainderHomeomorph
  refine ⟨(r.trans h).trans r.symm, fun ht ↦ ?_⟩
  obtain ⟨g, hg⟩ := RemainderCH.exists_map_of_isTrivial ht
  obtain ⟨u, hu⟩ := hh g
  refine hu ?_
  have := hg (r.symm u)
  simp only [Homeomorph.trans_apply, r.apply_symm_apply] at this
  exact this

/-- Bounded localisation together with the failure of the continuum hypothesis is certified
consistent with ZFC, and it gives a nontrivial autohomeomorphism of `ℕ*`. -/
theorem not_ch_consistent_and_exists_not_isTrivial :
    Nonempty (Forcing.ConsistentWithZFC
      (SetTheory.BoundedLocalization ∧ ¬Cardinal.continuum.{0} = Cardinal.aleph 1)) ∧
    (SetTheory.BoundedLocalization ∧ ¬Cardinal.continuum.{0} = Cardinal.aleph 1 →
      ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬IsTrivialBetaNatAutohomeo h) :=
  ⟨⟨Forcing.boundedLocalizationNotCHConsistent⟩,
    fun h ↦ exists_not_isTrivial_of_boundedLocalization h.1⟩

end TopologyByExample.OpenProblems.Solutions.RemainderSlaloms
