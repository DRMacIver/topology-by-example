/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.FilteredReals.Internal
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.OpenProblems.Resolved.RemainderNontrivialUnderCH
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations

/-!
# A nontrivial autohomeomorphism of `ℕ*` from a filtration of the sets of natural numbers

If the sets of natural numbers have a filtration of length `ω₂` with countable traces and every
Lindelöf space of size at most `ℵ₁` is Rothberger, then some autohomeomorphism of `βℕ \ ℕ` is not
induced by a bijection between cofinite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

open OpenProblems OpenProblems.Solutions

/-- If the sets of natural numbers have a filtration of length `ω₂` with countable traces and the
real line is not the union of `ℵ₁` meagre sets, then some autohomeomorphism of `ℕ*` is not
trivial. -/
theorem SetTheory.TracedFiltration.exists_not_isTrivial (hA : SetTheory.TracedFiltration)
    (hcov : ℵ₁ < CardinalCharacteristics.meagreCoveringNumber) :
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬IsTrivialBetaNatAutohomeo h := by
  obtain ⟨h, hh⟩ := StoneCechRemainder.exists_homeomorph_not_map_of_tracedFiltration hA hcov
  let r := TbeOp2653.remainderHomeomorph
  refine ⟨(r.trans h).trans r.symm, fun ht ↦ ?_⟩
  obtain ⟨g, hg⟩ := RemainderCH.exists_map_of_isTrivial ht
  obtain ⟨u, hu⟩ := hh g
  refine hu ?_
  have := hg (r.symm u)
  simp only [Homeomorph.trans_apply, r.apply_symm_apply] at this
  exact this

/-- If the sets of natural numbers have a filtration of length `ω₂` with countable traces and every
Lindelöf space of size at most `ℵ₁` is Rothberger, then not all autohomeomorphisms of `ℕ*` are
trivial. -/
theorem SetTheory.TracedFiltration.not_tr (hA : SetTheory.TracedFiltration)
    (hR : UniverseProperty.R) : ¬UniverseProperty.Tr := fun h ↦
  have ⟨g, hg⟩ := hA.exists_not_isTrivial (UniverseProperty.R_iff.mp hR)
  hg (h g)

/-- The statement for transitive models, read in the universe, refutes the triviality of all
autohomeomorphisms of `ℕ*` if every Lindelöf space of size at most `ℵ₁` is Rothberger. -/
theorem Forcing.TracedFiltrationIn.not_tr (hA : TracedFiltrationIn (Set.univ : Set ZFSet.{0}))
    (hR : UniverseProperty.R) : ¬UniverseProperty.Tr :=
  (univ_iff.mp hA).not_tr hR

end TopologyByExample
