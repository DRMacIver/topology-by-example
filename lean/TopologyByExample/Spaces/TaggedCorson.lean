/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.PuncturedTopology
public import TopologyByExample.Theorems.Independence.EscapingTags
public import TopologyByExample.Theorems.Independence.TagSelections
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.Diamond
import TopologyByExample.Forcing.Precaliber.Universe

/-!
# The punctured tagged Corson space under failure of Martin's axiom

Use a complex on the first uncountable ordinal, repeat each vertex
countably often, and omit the empty support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace TaggedCorson

/-- A complex on an uncountable set restricts to one on the countable ordinals. -/
theorem complex_omegaOne (h : ExistsCccComplex) :
    ∃ C : Set (Finset OmegaOne), IsCccComplex C := by
  obtain ⟨E, C, hE, hc⟩ := h
  have he : #OmegaOne ≤ #E := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType ≤ #E
    rw [mk_toType, Ordinal.card_omega]
    exact le_of_not_gt fun hl ↦ not_countable (α := E)
      (mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp hl))
  obtain ⟨e⟩ := he
  exact ⟨_, hc.comap e⟩

variable (h : ¬ SetTheory.MartinsAxiomKappa (aleph 1))

include h in
/-- Failure of Martin's axiom at `ℵ₁` gives a ccc complex on the countable ordinals. -/
theorem complex_of_failure : ∃ C : Set (Finset OmegaOne), IsCccComplex C :=
  complex_omegaOne (CccPrecaliber.existsCccComplex_iff_not_martinsAxiomKappa_aleph_one.mpr h)

/-- The complex chosen using the precaliber characterization. -/
def faces : Set (Finset OmegaOne) := Classical.choose (complex_of_failure h)

theorem valid : IsCccComplex (faces h) := Classical.choose_spec (complex_of_failure h)

/-- The space of nonempty homogeneous subsets after tagging. -/
abbrev Space := Punctured.Space (Punctured.copies (faces h))

theorem tagged : IsCccComplex (Punctured.copies (faces h)) :=
  Punctured.copies_complex (valid h)

/-- A single tagged vertex is a nonempty allowed support. -/
instance : Nonempty (Space h) := ⟨Punctured.vertex (tagged h) (⊥, 0)⟩

theorem ccc : TopologicalCcc (Space h) := Punctured.ccc (tagged h)

theorem wgroup : EmbedsInWGroup (Space h) := Punctured.wgroup (tagged h)

theorem metalindelof : MetaLindelofSpace (Space h) := Punctured.metalindelof (tagged h)

theorem strong : StronglyZeroDimensionalSpace (Space h) := Punctured.strong (tagged h)

theorem projective : ProjectivelySigmaCompact (Space h) := Punctured.projective (tagged h)

theorem not_countableExtent :
    ¬ ∀ s : Set (Space h), ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  Punctured.not_countableExtent (tagged h)

theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace (Space h) :=
  (Punctured.independent_levels (valid h)).not_countablyMetacompact

theorem not_finiteDimensional : ¬ FiniteDimensionalSpace (Space h) :=
  (Punctured.independent_levels (valid h)).not_finiteDimensional

theorem not_gdelta_points : ¬ ∀ x : Space h, IsGδ ({x} : Set (Space h)) :=
  Punctured.not_gdelta_points (valid h)

theorem crowded : ¬ HasIsolatedPoint (Space h) := Punctured.crowded (valid h)

theorem not_pseudonormal : ¬ PseudonormalSpace (Space h) :=
  Punctured.not_pseudonormal (valid h)

theorem not_feeblyCompact : ¬ FeeblyCompactSpace (Space h) :=
  Punctured.not_feeblyCompact (valid h)

theorem not_dieudonne : ¬ DieudonneCompleteSpace (Space h) :=
  Punctured.not_dieudonne (valid h)

end TaggedCorson

end TopologyByExample.Independence
