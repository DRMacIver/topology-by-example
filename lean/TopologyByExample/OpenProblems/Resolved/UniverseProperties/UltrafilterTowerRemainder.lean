/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.UltrafilterTower.Internal
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.OpenProblems.Resolved.RemainderNontrivialUnderCH

/-!
# A nontrivial autohomeomorphism of `ℕ*` from an ultrafilter with a tower as a base

If some nonprincipal ultrafilter on `ℕ` has a base of length `ω₁` which decreases modulo finite
sets, then some autohomeomorphism of `βℕ \ ℕ` is not induced by a bijection between cofinite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open OpenProblems OpenProblems.Solutions

/-- An ultrafilter with an `ω₁`-tower as a base gives a nontrivial autohomeomorphism of `ℕ*`. -/
theorem SetTheory.UltrafilterTower.exists_not_isTrivial (hT : SetTheory.UltrafilterTower) :
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬IsTrivialBetaNatAutohomeo h := by
  obtain ⟨h, hh⟩ := StoneCechRemainder.exists_homeomorph_not_map_of_ultrafilterTower hT
  let r := TbeOp2653.remainderHomeomorph
  refine ⟨(r.trans h).trans r.symm, fun ht ↦ ?_⟩
  obtain ⟨g, hg⟩ := RemainderCH.exists_map_of_isTrivial ht
  obtain ⟨u, hu⟩ := hh g
  refine hu ?_
  have := hg (r.symm u)
  simp only [Homeomorph.trans_apply, r.apply_symm_apply] at this
  exact this

/-- If some nonprincipal ultrafilter on `ℕ` has a base of length `ω₁` which decreases modulo finite
sets, then not all autohomeomorphisms of `ℕ*` are trivial. -/
theorem SetTheory.UltrafilterTower.not_tr (hT : SetTheory.UltrafilterTower) :
    ¬UniverseProperty.Tr := fun h ↦
  have ⟨g, hg⟩ := hT.exists_not_isTrivial
  hg (h g)

/-- The statement for transitive models, read in the universe, refutes the triviality of all
autohomeomorphisms of `ℕ*`. -/
theorem Forcing.UltrafilterTowerIn.not_tr
    (hT : UltrafilterTowerIn (Set.univ : Set ZFSet.{0})) : ¬UniverseProperty.Tr :=
  (univ_iff.mp hT).not_tr

end TopologyByExample
