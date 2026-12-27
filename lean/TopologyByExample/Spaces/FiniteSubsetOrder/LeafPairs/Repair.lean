/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.LeafPairs.Orbits
public import TopologyByExample.Spaces.FiniteSubsetOrder.LeafPairs.Obstructions
public import TopologyByExample.Spaces.FiniteSubsetOrder.LeafPairs.Covers
public import TopologyByExample.Spaces.FiniteSubsetOrder.LeafPairs.Invariants
public import TopologyByExample.Theorems.OpenExtensionOrbitCount
public import TopologyByExample.Theorems.OpenExtensionRegular
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.PairDensity

/-!
# A compact example with ten orbits

A new point with only the whole space as a neighbourhood forces compactness
and is fixed by all homeomorphisms. It preserves the cardinal data and
semiregularity, and leaves the obstruction to coherence intact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FiniteSubsetOrder.LeafPairs

open Node HomeoGroups Cardinal Set
open scoped Cardinal

variable {I : Type} [LinearOrder I]

omit [LinearOrder I] in
/-- The space has selectors even when the index set is empty. -/
theorem nonempty : Nonempty (Node I) := ⟨pick (fun _ ↦ false)⟩

/-- The original space has no point with only the whole space as a neighbourhood. -/
theorem no_focal : ¬HasFocalPoint (Node I) := by
  rintro ⟨p, hp⟩
  have h (x : Node I) : p ≤ x := Topology.IsUpperSet.specializes_iff_le.mp (hp x)
  have he := h (core (upper ∅))
  have hf := h (pick fun _ ↦ false)
  cases p with
  | core _ => cases hf
  | pick _ => cases he
  | leaf _ _ => cases he

section

variable [Uncountable I]

/-- The open extension still has a regular open base. -/
theorem compact_semiregular : SemiregularSpace (OpenExtension (Node I)) :=
  OpenExtension.semiregularSpace_iff.mpr ⟨semiregular, no_focal⟩

/-- There is one more homeomorphism orbit. -/
theorem ten_orbits : Nat.card (Quotient (homeoOrbitSetoid (OpenExtension (Node I)))) = 10 := by
  have : FinitelyManyOrbitsSpace (Node I) := finite_orbits
  rw [openExtension_orbit_count, nine_orbits]

/-- The old compact saturated sets are still compact and saturated. -/
theorem compact_not_coherent : ¬CoherentSpace (OpenExtension (Node I)) :=
  fun h ↦ not_coherent (OpenExtension.coherentSpace_iff.mp h)

/-- Every homeomorphism still has finite order. -/
theorem compact_torsion [WellFoundedLT I] : TorsionHomeomorphismGroup (OpenExtension (Node I)) :=
  openExtension_torsion_iff.mpr torsion

end

/-- The open extension has countable π-character. -/
theorem compact_pi_character : CountablePiCharacter (OpenExtension (Node I)) :=
  CountablePiCharacter.of_first

/-- Each infinite subset has an accumulation point. -/
theorem compact_limitPointCompact :
    ∀ D : Set (OpenExtension (Node I)), D.Infinite → ∃ x, AccPt x (Filter.principal D) :=
  OpenExtension.limitPointCompact

/-- In particular, every uncountable subset has an accumulation point. -/
theorem compact_countableExtent :
    ∀ D : Set (OpenExtension (Node I)), ¬D.Countable → ∃ x, AccPt x (Filter.principal D) :=
  fun D hD ↦ compact_limitPointCompact D fun h ↦ hD h.countable

/-- The extension is weakly Lindelöf. -/
theorem compact_weaklyLindelof : WeaklyLindelofSpace (OpenExtension (Node I)) :=
  WeaklyLindelofSpace.of_lindelof

/-- The extension is meta-Lindelöf. -/
theorem compact_metaLindelof : MetaLindelofSpace (OpenExtension (Node I)) := by
  have : ParaLindelofSpace (OpenExtension (Node I)) := para_of_lindelof
  exact meta_of_para

/-- Use the initial ordinal of the continuum as index set. -/
abbrev Base : Type := (𝔠 : Cardinal.{0}).ord.ToType

instance : Uncountable Base := by
  rw [← aleph0_lt_mk_iff, mk_ord_toType]
  exact aleph0_lt_continuum

/-- There are exactly two to the continuum many points. -/
theorem size : #(Node Base) = 2 ^ 𝔠 := by
  rw [cardinality, mk_ord_toType]

/-- The density of the example is at most the continuum. -/
theorem small_density : Cardinals.density (Node Base) ≤ 𝔠 :=
  (density.trans (mk_ord_toType _)).le

/-- The extension has the same cardinality. -/
theorem compact_size : #(OpenExtension (Node Base)) = 2 ^ 𝔠 := by
  rw [OpenExtension, mk_option, size]
  exact add_eq_left (aleph0_le_continuum.trans (cantor _).le)
    (one_le_aleph0.trans (aleph0_le_continuum.trans (cantor _).le))

/-- Adding the closed point preserves the density bound. -/
theorem compact_small_density : Cardinals.density (OpenExtension (Node Base)) ≤ 𝔠 :=
  SmallDensity.openExtension.mpr small_density

end TopologyByExample.FiniteSubsetOrder.LeafPairs
