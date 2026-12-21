/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedInterval
public import TopologyByExample.Spaces.SharedSize
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Spaces.SparseTwin033
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# A well-based space with a closed Fortissimo subspace

The common and private intervals extend the decreasing neighbourhood
bases of the original points. Every compact set meets the original
Fortissimo space in a finite set, so compact tests fail to detect
the missing limit point of the old isolated ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter Cardinal

namespace TopologyByExample.SharedInterval

open Space FortissimoCardinalities

/-- A well-ordered decreasing neighbourhood basis lifts at every original point. -/
theorem wellBased {K : Type} [TopologicalSpace K] [RadialMore.WellBased K] (D : Set K) :
    RadialMore.WellBased (Space D) := by
  constructor
  intro z
  cases z with
  | strip i t =>
    rw [← (stripEmbedding i).map_nhds_eq]
    exact (RadialMore.based_countable (𝓝 t)).map _
  | old x =>
    obtain ⟨J, hj, lo, wf, B, hb⟩ := RadialMore.WellBased.out x
    refine ⟨J, hj, lo, wf, fun j ↦ E D (B j), ?_, ?_⟩
    · apply hasBasis_iff.mpr
      intro W
      rw [(basis_old D x).mem_iff]
      constructor
      · rintro ⟨U, ⟨ho, hx⟩, hs⟩
        obtain ⟨j, h⟩ := hb.mem_iff.mp (ho.mem_nhds hx)
        exact ⟨j, trivial, (E_mono D h).trans hs⟩
      · rintro ⟨j, _, hs⟩
        obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp (hb.mem j)
        exact ⟨U, ⟨ho, hx⟩, (E_mono D hu).trans hs⟩
    · exact fun _ _ h ↦ E_mono D (hb.antitone h)

/-- Fortissimo on the countable ordinals, with a common interval and a private
interval at each point. -/
abbrev Fort := Space (univ : Set (Fortissimo AlephOne))

namespace Fort

/-- All the lifted basic neighbourhoods are connected. -/
theorem locallyConnected : LocallyConnectedSpace Fort := SharedInterval.locallyConnected _

/-- Collapse the private intervals and then contract to the common one. -/
theorem contractible : ContractibleSpace Fort := SharedInterval.contractible _

/-- The original Fortissimo layer and the intervals are distinguished by open sets. -/
theorem t0 : T0Space Fort :=
  SharedInterval.t0 _

/-- Having a private interval at every original point gives semiregularity. -/
theorem semiregular : SemiregularSpace Fort := semiregular_univ _

/-- The common interval supplies a countable local π-base at each old point. -/
theorem piCharacter : CountablePiCharacter Fort := SharedInterval.piCharacter _

/-- No point is isolated. -/
theorem noIsolated : ¬HasIsolatedPoint Fort := SharedInterval.noIsolated _

/-- Lift the decreasing neighbourhood bases of the Fortissimo layer. -/
theorem wellBased : RadialMore.WellBased Fort := by
  have : RadialMore.WellBased (Fortissimo AlephOne) := RadialMore.fort
  exact SharedInterval.wellBased _

/-- Compact subsets see only finitely many points of the closed Fortissimo layer. -/
theorem not_generated : ¬CompactlyGeneratedSpace Fort := by
  intro h
  let D := (univ : Set (Fortissimo AlephOne))
  let A : Set (Fortissimo AlephOne) := {Fortissimo.point}ᶜ
  have he := oldEmbedding D
  have hc : IsClosed (old (D := D) '' A) := by
    apply CompactlyGeneratedSpace.isClosed
    intro K hk
    rw [← image_inter_preimage]
    have hf := Fortissimo.isCompact_iff_finite.mp (he.isCompact_preimage hk)
    exact he.isClosedMap _ (hf.inter_of_right A).isClosed
  have := alephOne_uncountable
  exact Fortissimo.not_isOpen_singleton_point (X := AlephOne)
    (isClosed_compl_iff.mp (he.isClosed_iff_image_isClosed.mpr hc))

/-- The union of the intervals has cardinality at most the continuum and is dense. -/
theorem density : Cardinals.density Fort ≤ 𝔠 := by
  apply SharedInterval.density
  rw [mk_univ, alephOne_cardinal]
  exact aleph_one_le_continuum

end Fort

end TopologyByExample.SharedInterval
