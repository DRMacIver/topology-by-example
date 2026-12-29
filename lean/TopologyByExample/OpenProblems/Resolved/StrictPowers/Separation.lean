/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.Principle
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.StrictPowers.Gap
import TopologyByExample.Forcing.HereditaryRandom.Principle
import TopologyByExample.Forcing.JointProfiles.RandomCohen

/-!
# The strict power inequality with separable perfectly normal compacta

The free or bounded set principle holds in a model with a power gap at ℵ₁.
Applied to the points and neighbourhoods of a left-separated sequence,
it rules out nonseparable perfectly normal Hausdorff compacta.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.StrictPowers

open Cardinal Forcing Forcing.TransitiveModel PearlTopologyProceedings2

/-- The strict power inequality holds together with the free or bounded set principle. -/
noncomputable def compactConsistent :
    ConsistentWithZFC ((2 : Cardinal.{0}) ^ ℵ₀ < 2 ^ ℵ₁ ∧
      FreeOrBoundedIn (Set.univ : Set ZFSet.{0})) :=
  (joint (R := FreeOrBoundedIn) FreeOrBoundedIn.exists_sentence Iff.rfl (by
    obtain ⟨V, κ, hκ, hω, G, hG, hMA, _, hc, h₂, _, hp⟩ := exists_random_martin_power.{0}
    have hu : ¬ Forcing.SmallIn V.carrier κ := fun h ↦ not_hasInjectionIn_aleph2In_aleph1In
      (smallIn_of_subset aleph2In_mem hκ (hc.1.isTransitive _ h₂) h)
    exact ⟨_, hp.largePower.mp rfl, randomPoset_freeOrBoundedIn hκ hω hu hMA hG⟩)).some

/-- TBE-OP-1021 fails. The inequality holds but every perfectly normal compactum is separable. -/
theorem compact
    (h : (2 : Cardinal.{0}) ^ ℵ₀ < 2 ^ ℵ₁ ∧ FreeOrBoundedIn (Set.univ : Set ZFSet.{0})) :
    ¬ ArhangelskiiS16WeakChImpliesNonseparablePerfectlyNormalCompact := by
  intro hex
  obtain ⟨X, t, hc, ht, hp, hs⟩ := hex h.1
  exact hs h.2.freeOrBounded.separableSpace_of_perfectlyNormal

end TopologyByExample.OpenProblems.Resolved.StrictPowers
