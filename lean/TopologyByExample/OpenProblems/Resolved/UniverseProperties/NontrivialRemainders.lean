/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BoundedLocalization
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FilteredReals.Internal
public import TopologyByExample.Forcing.UltrafilterTower.Internal
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Theorems.BoundedLocalization.OneBound
import TopologyByExample.OpenProblems.Resolved.RemainderNontrivialUnderCH
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations

/-!
# Nontrivial autohomeomorphisms of `ℕ*` from combinatorial principles

An autohomeomorphism of `βℕ \ ℕ` is trivial if it is induced by a bijection between cofinite sets.
Each of the following principles gives an autohomeomorphism which is not trivial.

* Localisation below one bound: `ℵ₁` slaloms of width `w` capture all functions below one function
  which is much larger than `w`. In particular bounded localisation, in which this holds for all
  bounds. The argument is that of S. Shelah and J. Steprāns, *Non-trivial automorphisms of
  `𝒫(ℕ)/[ℕ]^{<ℵ₀}` from variants of small dominating number* (2015). Bounded localisation holds in
  the Sacks, Laver, Miller and Mathias models, where the continuum hypothesis fails.
* The sets of natural numbers have a filtration of length `ω₂` with countable traces, and every
  Lindelöf space of size at most `ℵ₁` is Rothberger.
* Some nonprincipal ultrafilter on `ℕ` has a base of length `ω₁` which decreases modulo finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

namespace OpenProblems.Solutions.RemainderSlaloms

/-- Localisation below one bound gives a nontrivial autohomeomorphism of `ℕ*`. -/
theorem exists_not_isTrivial_of_oneBoundLocalization (hL : SetTheory.OneBoundLocalization) :
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬IsTrivialBetaNatAutohomeo h :=
  let ⟨_, hh⟩ := StoneCechRemainder.exists_homeomorph_not_map_of_oneBoundLocalization hL
  RemainderCH.exists_not_isTrivial_of_not_map hh

/-- Bounded localisation by `ℵ₁` slaloms gives a nontrivial autohomeomorphism of `ℕ*`. -/
theorem exists_not_isTrivial_of_boundedLocalization (hL : SetTheory.BoundedLocalization) :
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬IsTrivialBetaNatAutohomeo h :=
  exists_not_isTrivial_of_oneBoundLocalization hL.oneBoundLocalization

/-- Bounded localisation together with the failure of the continuum hypothesis is certified
consistent with ZFC, and it gives a nontrivial autohomeomorphism of `ℕ*`. -/
theorem not_ch_consistent_and_exists_not_isTrivial :
    Nonempty (Forcing.ConsistentWithZFC
      (SetTheory.BoundedLocalization ∧ ¬Cardinal.continuum.{0} = Cardinal.aleph 1)) ∧
    (SetTheory.BoundedLocalization ∧ ¬Cardinal.continuum.{0} = Cardinal.aleph 1 →
      ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬IsTrivialBetaNatAutohomeo h) :=
  ⟨⟨Forcing.boundedLocalizationNotCHConsistent⟩,
    fun h ↦ exists_not_isTrivial_of_boundedLocalization h.1⟩

assert_standard_axioms exists_not_isTrivial_of_oneBoundLocalization

end OpenProblems.Solutions.RemainderSlaloms

open OpenProblems OpenProblems.Solutions

/-- If the sets of natural numbers have a filtration of length `ω₂` with countable traces and the
real line is not the union of `ℵ₁` meagre sets, then some autohomeomorphism of `ℕ*` is not
trivial. -/
theorem SetTheory.TracedFiltration.exists_not_isTrivial (hA : SetTheory.TracedFiltration)
    (hcov : ℵ₁ < CardinalCharacteristics.meagreCoveringNumber) :
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬IsTrivialBetaNatAutohomeo h :=
  let ⟨_, hh⟩ := StoneCechRemainder.exists_homeomorph_not_map_of_tracedFiltration hA hcov
  RemainderCH.exists_not_isTrivial_of_not_map hh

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

/-- An ultrafilter with an `ω₁`-tower as a base gives a nontrivial autohomeomorphism of `ℕ*`. -/
theorem SetTheory.UltrafilterTower.exists_not_isTrivial (hT : SetTheory.UltrafilterTower) :
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬IsTrivialBetaNatAutohomeo h :=
  let ⟨_, hh⟩ := StoneCechRemainder.exists_homeomorph_not_map_of_ultrafilterTower hT
  RemainderCH.exists_not_isTrivial_of_not_map hh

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
