/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneWeakGame
import all TopologyByExample.Theorems.LeafBundle027
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CompactClosuresAndCuts

/-!
# Compact closures and the k-Menger game at infinity

When compact sets have compact closure, a k-Menger strategy suffices
under either of two hypotheses that detect closedness of the countable
unions of point closures used in the selection argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open CompactTests Alpha RadialMore

variable {X : Type*} [TopologicalSpace X]

/-- Under the compact closure hypothesis, hemicompactness characterises
countable character at infinity and yields the corresponding transfers. -/
theorem base_test (h : ∀ K : Set X, IsCompact K → IsCompact (closure K)) :
    ((𝓝 (∞ : OnePoint X)).IsCountablyGenerated ↔ Hemicompact X) ∧
      (Hemicompact X → BaseTransfers X) :=
  ⟨countable_infty_iff h, fun hK ↦ base_transfers ((countable_infty_iff h).mpr hK)⟩

/-- Countable paracompactness and the Lindelöf property yield compact
closures of compact sets. -/
theorem game_paracompact [CountablyParacompactSpace X]
    (h : CoverGames.Wins .compact .fin .history X)
    (ht : CompactlyCoherentSpace X ∨ Pseudo X) {k : Kind} (ha : Space k X) :
    Space k (OnePoint X) := by
  have : LindelofSpace X := CoverGames.menger_lindelof
    (CoverGames.point_of_finite_choices (k := .compact)
      (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton) (fun _ ↦ trivial) h.selection)
  refine alpha_of_game (.of_strategy h) ht (avoids_of_closure ?_) ha
  exact fun _ hk ↦ isClosed_closure.isLindelof.isCompact
    (CountablyParacompactSpace.countablyCompact_closure hk)

/-- In an R₁ space compact sets have compact closure. -/
theorem game_preregular [R1Space X] (h : CoverGames.Wins .compact .fin .history X)
    (ht : CompactlyCoherentSpace X ∨ Pseudo X) {k : Kind} (ha : Space k X) :
    Space k (OnePoint X) :=
  alpha_of_game (.of_strategy h) ht (avoids_of_closure fun _ hk ↦ hk.closure) ha

/-- Use closed compact saturations and compact coherence. -/
theorem game_generated [R0Space X] [CoherentSpace X] [WellFilteredSpace X]
    [CompactlyGeneratedSpace X] (h : CoverGames.Wins .compact .fin .history X)
    {k : Kind} (ha : Space k X) : Space k (OnePoint X) :=
  alpha_of_game (.of_strategy h) (.inl inferInstance) (avoids_of_closure fun _ ↦
    isCompact_closure_of_r0_coherent_wellFiltered_compactlyGenerated) ha

/-- Combine the two ways of applying the compact-finiteness condition. -/
theorem alpha_of_compact_finite
    (h : Hemicompact X ∨ CoverGames.EventualCompactSelection X ∧
      (CompactlyCoherentSpace X ∨ Pseudo X))
    (he : AvoidsCompacts X) {k : Kind} (ha : Space k X) : Space k (OnePoint X) := by
  rcases h with h | ⟨h, ht⟩
  · exact alpha_of_avoids he ha
  exact alpha_of_game h ht he ha

/-- Either hemicompactness or a k-Menger strategy in a k₁-space lets
us use finite intersections of convergent rows with compact sets. -/
theorem alpha_of_test
    (h : Hemicompact X ∨ CoverGames.Wins .compact .fin .history X ∧ CompactlyCoherentSpace X)
    (he : AvoidsCompacts X) {k : Kind} (ha : Space k X) : Space k (OnePoint X) :=
  alpha_of_compact_finite (h.imp_right fun hg ↦ ⟨.of_strategy hg.1, .inl hg.2⟩) he ha

end TopologyByExample.OnePointTests
