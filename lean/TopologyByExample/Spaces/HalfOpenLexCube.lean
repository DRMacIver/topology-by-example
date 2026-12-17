/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ContinuumFan
public import TopologyByExample.Spaces.FenceFanProperties
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.OmegaAxes
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Spaces.SparseTwin045
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# The lexicographic Hilbert cube without its greatest element

The remaining initial interval is dense and connected. It is σ-compact
since the deleted point has countable character.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.HalfOpenLexCube

local notation "K" => LexicographicHilbertCube

/-- All points below the maximum of the lexicographic Hilbert cube. -/
def carrier : Set K := Iio ⊤

/-- The half-open cube with the subspace topology. -/
abbrev Space := ↥carrier

instance : Nontrivial Space := by
  obtain ⟨x, hx, ht⟩ := exists_between (bot_lt_top : (⊥ : K) < ⊤)
  exact ⟨⟨⟨⊥, show (⊥ : K) < ⊤ from bot_lt_top⟩, ⟨x, ht⟩,
    fun h ↦ hx.ne (congrArg Subtype.val h)⟩⟩

/-- An initial interval carries the restricted order topology. -/
theorem orderable : ∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder := by
  change ∃ o : LinearOrder (Iio (⊤ : K)), @OrderTopology (Iio (⊤ : K)) _ o.toPreorder
  exact ⟨inferInstance, inferInstance⟩

private theorem op : IsOpen carrier := isOpen_Iio

instance : PreconnectedSpace Space :=
  isPreconnected_iff_preconnectedSpace.mp isPreconnected_Iio

instance : LocallyCompactSpace Space := op.locallyCompactSpace

instance : LocallyConnectedSpace Space := op.locallyConnectedSpace

instance : TotallyPathDisconnectedSpace Space :=
  ⟨fun _ _ h ↦ Subtype.ext (TotallyPathDisconnectedSpace.eq_of_joined _ _
    (h.map continuous_subtypeVal))⟩

instance : SigmaCompactSpace Space := by
  apply isSigmaCompact_iff_sigmaCompactSpace.mp
  have e : carrier = {⊤}ᶜ := by ext x; change x < ⊤ ↔ x ≠ ⊤; exact lt_top_iff_ne_top
  obtain ⟨S, hs, hc, he⟩ := IsGδ.singleton (⊤ : K)
  rw [e, he, compl_sInter, sUnion_image]
  exact isSigmaCompact_biUnion hc fun s h ↦ (hs s h).isClosed_compl.isCompact.isSigmaCompact

private theorem dense : Dense carrier := by
  rw [dense_iff_closure_eq]
  unfold carrier
  have hn : (Iio (⊤ : K)).Nonempty := ⟨⊥, show (⊥ : K) < ⊤ from bot_lt_top⟩
  rw [closure_Iio' hn, Iic_top]

/-- The interval omits a limit point. -/
theorem not_compact : ¬CompactSpace Space := by
  intro h
  have hc : IsCompact carrier := isCompact_iff_compactSpace.mpr h
  exact lt_irrefl (⊤ : K) (show (⊤ : K) ∈ carrier from hc.isClosed.closure_eq ▸ dense ⊤)

/-- Every nonempty open set in the original cube meets the interval. -/
theorem not_ccc :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  apply LexicographicHilbertCube.not_countableChainCondition
  intro S hs hd
  refine (countable_setOf_preimage_nonempty_of_ccc continuous_subtypeVal h
    (fun s h ↦ (hs s h).1) hd).mono fun s h ↦ ?_
  obtain ⟨x, hxs, hx⟩ := dense.inter_open_nonempty _ (hs s h).1 (hs s h).2
  exact ⟨h, ⟨x, hx⟩, hxs⟩

end TopologyByExample.HalfOpenLexCube
