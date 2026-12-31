/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompactNetworkType
public import TopologyByExample.Theorems.AlphaSpreadGame
public import TopologyByExample.Theorems.AlphaNetworkLimits
public import TopologyByExample.Theorems.RelativeClosedPoints
import all TopologyByExample.Theorems.AlphaNetworkLimits
import TopologyByExample.Theorems.CoverPairs
import TopologyByExample.Theorems.ParacompactRelative

/-!
# Compact first-countability tests in the k-Menger game

A compact set containing a tail of each converging sequence at a point
can supply a countable weak base there. In the paracompact case such
compact tests are available in a strategically k-Menger α₄-space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.AlphaNetwork

open CompactTests CoverGames Alpha SigmaLocallyFiniteKNetwork

variable {X : Type*} [TopologicalSpace X]

/-- A weak base from compact sets absorbing all convergence. -/
theorem weak_ambient [SequentialSpace X]
    (hf : ∀ K : Set X, IsCompact K → FirstCountableTopology K)
    (h : ∀ x : X, ∃ K : Set X, IsCompact K ∧ saturation {x} ⊆ K ∧
      ∀ S, Converges x S → (S \ K).Finite) : RadialMore.Weak X := by
  have aux (x : X) : ∃ B : ℕ → Set X, (∀ n, Absorbs x (B n)) ∧ Antitone B ∧
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, B n ⊆ U := by
    obtain ⟨K, hk, hx, hs⟩ := h x
    have := hf K hk
    have : (𝓝[K] x).IsCountablyGenerated := by
      rw [nhdsWithin_eq_map_subtypeVal (hx (mem_saturation_singleton x))]
      infer_instance
    obtain ⟨B, hb⟩ := (𝓝[K] x).exists_antitone_basis
    refine ⟨B, ?_, hb.antitone, fun U ho hxu ↦
      hb.mem_iff.mp (mem_nhdsWithin_of_mem_nhds (ho.mem_nhds hxu))⟩
    intro n
    obtain ⟨V, hv, hm⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp (hb.mem n)
    refine ⟨fun y hy ↦ hm ⟨?_, hx hy⟩, fun S hS ↦ ?_⟩
    · rw [saturation_singleton_eq] at hy
      exact (specLE_iff_specializes.mp hy).pure_le_nhds hv
    refine Set.Finite.subset ?_ (sdiff_subset_sdiff_right hm)
    rw [sdiff_inter]
    exact (hS V hv).union (hs S hS)
  choose B hb hm href using aux
  refine ⟨B, fun x n ↦ (hb x n).1 (mem_saturation_singleton x), hm,
    fun U ↦ ⟨fun ho x hx ↦ href x U ho hx, fun hu ↦ isClosed_compl_iff.mp ?_⟩⟩
  refine IsSeqClosed.isClosed fun _ x ha he hx ↦ ?_
  obtain ⟨n, hn⟩ := hu x hx
  obtain ⟨i, hi⟩ := (hb x n).meets he
  exact ha i (hn hi)

variable [Space .four X]

/-- In the game, collectionwise Hausdorffness suffices in the presence of closed points. -/
theorem game_collectionwise [CollectionwiseHausdorffSpace X] [T2Space X]
    (hw : Wins .compact .fin .history X) (hc : CompactSetsCountable X) : Space .one X := by
  have : LindelofSpace X := menger_lindelof hw.selection.point_finite
  have h : CollectionwiseHausdorffSpace.ClosureCriteria X :=
    ⟨fun x ↦ ⟨x, subset_closure rfl, isClosed_singleton⟩, fun hf hK ↦ hf.isLindelof.isCompact hK⟩
  refine of_compact_tails ?_ fun K hk ↦ ?_
  · intro x S hs
    obtain ⟨V, hv, hx, ha⟩ := relative_absorption hw x
    exact ⟨closure V, h.compactClosure hv, subset_closure (hx (mem_saturation_singleton x)),
      fun n ↦ (ha _ (hs n)).subset (sdiff_subset_sdiff_right subset_closure)⟩
  have := first_on_compact_quotient (.inl inferInstance)
    (compactHL (.inr (.inr (.inr hc)))) K hk
  exact Alpha.firstCountable

variable [ParacompactSpace X]

/-- In a sequential space first countability on the compact tests gives a weak base. -/
theorem weak_game [SequentialSpace X] (hw : Wins .compact .fin .history X)
    (hf : ∀ K : Set X, IsCompact K → FirstCountableTopology K) : RadialMore.Weak X := by
  refine weak_ambient hf fun x ↦ ?_
  obtain ⟨V, hv, hx, ha⟩ := relative_absorption hw x
  exact ⟨closure V, hv.isCompact_closure_of_paracompact, hx.trans subset_closure,
    fun S hs ↦ (ha S hs).subset (sdiff_subset_sdiff_right subset_closure)⟩

/-- Countable compact subsets are first countable under either separation hypothesis. -/
theorem game_small (hs : R1Space X ∨ KOneHausdorff X) (hw : Wins .compact .fin .history X)
    (hc : CompactSetsCountable X) : Space .one X := by
  refine AlphaSpread.game_of_compact hw fun K hk ↦ ?_
  have := first_on_compact_quotient hs (compactHL (.inr (.inr (.inr hc)))) K hk
  exact Alpha.firstCountable

variable [KOneHausdorff X]

/-- Countable pseudocharacter or hereditary Lindelöfness suffices for the first α-property. -/
theorem game (hw : Wins .compact .fin .history X)
    (h : (∀ x : X, IsGδ ({x} : Set X)) ∨ HereditarilyLindelofSpace X) : Space .one X := by
  refine AlphaSpread.game_of_compact hw fun K hk ↦ ?_
  have := first_on_compact (h.imp_right fun hl ↦ compactHL (.inl hl)) K hk
  exact Alpha.firstCountable

/-- In the sequential case, countable pseudocharacter also yields a countable weak base. -/
theorem weak_points [SequentialSpace X] (hw : Wins .compact .fin .history X)
    (hp : ∀ x : X, IsGδ ({x} : Set X)) : RadialMore.Weak X :=
  weak_game hw (first_on_compact (.inl hp))

end TopologyByExample.AlphaNetwork
