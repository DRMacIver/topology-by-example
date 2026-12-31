/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Endpoint
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FreeBook.Splitting
import TopologyByExample.Forcing.FreeNarrow.Iteration
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Small bounding number, large covering number, and free or bounded sets

Iterate finite free set orders with the orders avoiding narrow sets. Both preserve
the long constant runs of a sequence of reals, keeping the bounding number small.
Both also admit the paired generic argument for separation and unpredictability.
Free or bounded sets suffice to rule out Souslin trees.

This file was written by Claude (Anthropic's AI model) and revised by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel Hechler CoherentNormality

/-- Free or bounded sets, separation, unpredictability and supported splitting are jointly
consistent with Souslin's hypothesis, no uncountable `Q`-sets, `𝔟 = 𝔰 = ℵ₁ < non(ℳ), cov(ℳ)` and
`𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_smallBounding_noTree_freeOrBounded_splitting :
    ∃ N : CTM.{u}, (withoutTree false true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier ∧
      SplittingCompacta.SupportedSplittingIn N.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨B, A, h, hg, hkept, hf⟩ := Book.exists_free_narrow M hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  obtain ⟨hn, hcov, hF⟩ := hf G hG
  have hb := Book.bounding_of_kept_questions (gchIn_implies_chIn hGCH) hkept hG
  obtain ⟨hp, hc, hf, hs, hu⟩ := free_mixed_profile h hg hGCH hG false (by simp [hb]) hn hcov hF
  exact ⟨_, hp, hc, hf, hs, hu, FreeBook.supportedSplittingIn h hg hG hc.2⟩

assert_standard_axioms exists_smallBounding_noTree_freeOrBounded_splitting

/-- The same profile with free or bounded sets, separation and unpredictability. -/
theorem exists_smallBounding_noTree_freeOrBounded_separation :
    ∃ N : CTM.{u}, (withoutTree false true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨N, h, hc, hf, hs, hu, -⟩ := exists_smallBounding_noTree_freeOrBounded_splitting.{u}
  exact ⟨N, h, hc, hf, hs, hu⟩

assert_standard_axioms exists_smallBounding_noTree_freeOrBounded_separation

/-- The same profile with the principle of free or bounded sets. -/
theorem exists_smallBounding_noTree_freeOrBounded :
    ∃ N : CTM.{u}, (withoutTree false true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier := by
  obtain ⟨N, h, hc, hf, -⟩ := exists_smallBounding_noTree_freeOrBounded_separation.{u}
  exact ⟨N, h, hc, hf⟩

end TopologyByExample.Forcing.UniverseProfile
