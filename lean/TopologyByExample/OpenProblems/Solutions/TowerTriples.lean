/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.UltrafilterLevelsGDelta
import TopologyByExample.Theorems.CoverPairs

/-!
# Selection principles on the tail of the ultrafilter tower

The tail has a Markov strategy for the compact-cover game because all its
compact sets are finite. It also has Gδ points and a large isolated level.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.FrontierMined

open UltrafilterLevels CoverGames

private theorem compact_game : Wins .compact .fin .sequence remainder := by
  have := remainder_anticompact
  have := remainder_relative
  exact markovK_of_anticompact_relative.strategic.selection

private theorem point_game : Wins .point .fin .history remainder := by
  have := remainder_relative
  exact markov_of_sigmaRelative.strategic

private theorem omega_game : Wins .omega .fin .sequence remainder := by
  have := remainder_relative
  exact omega_of_sigmaRelative

/-- TBE-OP-11270. The large isolated level lies in a k-Lindelöf space. -/
public theorem tower_11270 : RankedTriple0009 :=
  ⟨remainder, inferInstance, remainder_large.not_gt, remainder_gdelta, compact_game.countable⟩

/-- TBE-OP-11289. Finite compact sets allow the k-Menger selections. -/
public theorem tower_11289 : RankedTriple0144 :=
  ⟨remainder, inferInstance, ((cantor 𝔠).trans remainder_large).not_ge,
    remainder_gdelta, compact_game⟩

/-- TBE-OP-11313. Every dense set contains all the isolated free ultrafilters. -/
public theorem tower_11313 : RankedTriple0244 :=
  ⟨remainder, inferInstance, remainder_density, remainder_gdelta, compact_game.countable⟩

/-- TBE-OP-11336. Each inning suffices to cover one level. -/
public theorem tower_11336 : RankedTriple0362 :=
  ⟨remainder, inferInstance, ((cantor 𝔠).trans remainder_large).not_ge,
    remainder_gdelta, point_game⟩

/-- TBE-OP-11349. The Menger strategy yields the corresponding selections. -/
public theorem tower_11349 : RankedTriple0422 :=
  ⟨remainder, inferInstance, remainder_large.not_gt, remainder_gdelta, point_game.selection⟩

/-- TBE-OP-11363. The large tail admits countable subcovers of ω-covers. -/
public theorem tower_11363 : RankedTriple0498 :=
  ⟨remainder, inferInstance, remainder_large.not_ge, remainder_gdelta, omega_game.countable⟩

/-- TBE-OP-11439. The large density persists with ω-Menger selections. -/
public theorem tower_11439 : RankedTriple0735 :=
  ⟨remainder, inferInstance, remainder_density, remainder_gdelta, omega_game⟩

end TopologyByExample.OpenProblems.FrontierMined
