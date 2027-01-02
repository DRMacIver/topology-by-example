/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerApproximation
public import TopologyByExample.Forcing.Internal.Reals.MengerDiagonal
public import TopologyByExample.Forcing.Miller.Model
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The Miller iteration switches Menger productivity

In any ground model of CH our pair of Menger subspaces witnesses failure of
productivity. The countable support iteration of Miller forcing of length ω₂
makes products of all Menger subspaces Menger, including the new subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Mp

/-- The iteration changes the truth of the same sentence between a model and
each of its Miller extensions. -/
theorem miller_extension {M : CTM.{u}} (hc : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (millerIterPoset M) G) :
    ¬ Mp M.carrier ∧ Mp (M.extend _ hG).carrier := by
  obtain ⟨hr, hg, ha⟩ := millerPrinciplesIn_miller M hc hG
  exact ⟨not_of_chIn hc, of_miller hr hg ha⟩

/-- A ground model and a forcing extension with opposite answers. -/
theorem exists_change : ∃ M : CTM.{u}, ∃ G : Set ZFSet.{u},
    ∃ hG : IsGeneric (millerIterPoset M) G, ¬ Mp M.carrier ∧ Mp (M.extend _ hG).carrier := by
  obtain ⟨M, hc⟩ := exists_ctm_ch_constructible.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  exact ⟨M, G, hG, miller_extension hc hG⟩

/-- Countable transitive models of either sign of Menger productivity. -/
theorem exists_model (productive : Bool) : ∃ M : CTM.{u}, Mp M.carrier ↔ productive := by
  obtain ⟨M, G, hG, hn, hp⟩ := exists_change.{u}
  cases productive
  · exact ⟨M, by simp [hn]⟩
  · exact ⟨M.extend _ hG, by simp [hp]⟩

assert_standard_axioms exists_change

end TopologyByExample.Forcing.Internal.Mp
