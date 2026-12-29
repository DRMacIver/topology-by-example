/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentNormality.Internal
public import TopologyByExample.Forcing.FreeHechler.Iteration
public import TopologyByExample.Forcing.HereditaryRows.Principle
public import TopologyByExample.Forcing.SplittingCompacta.Internal
public import TopologyByExample.Forcing.TreeNormality.UnpredictableModel
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.FreeBook.Splitting
import TopologyByExample.Forcing.FreeHechler.NoQ
import TopologyByExample.Forcing.FreeHechler.Separation
import TopologyByExample.Forcing.FreeHechler.Souslin
import TopologyByExample.Forcing.FreeHechler.Splitting
import TopologyByExample.Forcing.FreeHechler.Unpredictability
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.Universe.Partition

/-!
# Free or bounded sets, separation and unpredictability

In the mixed iteration the Hechler stages raise the bounding and covering numbers. The free
set stages give free or bounded sets, hence also Souslin's hypothesis. Pairs of filters
agreeing on a countable elementary submodel keep the splitting number small and rule out
uncountable Q-sets. Prescribing the height of that submodel gives both separation and
unpredictability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel Hechler CoherentNormality

/-- Common profile of the mixed iterations, with the bounding number left as a parameter. -/
theorem mixed_profile_of_noTree {M : CTM.{u}} {B : Book M} {A : ZFSet.{u}} {G : Set ZFSet.{u}}
    (h : B.HasPresentations A) (hg : ∀ β ∈ aleph2In M.carrier, B.Good β)
    (hGCH : GCHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G) (b : Bool)
    (hb : b ↔ ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier)
    (hn : ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier)
    (hcov : ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier)
    (hT : ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
    (withoutTree false true b true true true false false).Holds (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      SeparationPrincipleIn (M.extend _ hG).carrier ∧
      UnpredictabilityPrincipleIn (M.extend _ hG).carrier := by
  have hQ := h.noQ hg hG
  have hs := h.splitting hg hG
  obtain ⟨hc, hp⟩ := B.cardinals_of_not_meagreCovering hGCH hG hcov
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hcell : (withoutTree false true b true true true false false).Cell
      (M.extend _ hG).carrier := by
    constructor <;> simp [withoutTree, withTree, *]
  exact ⟨holds_of_cell hcell (by simp [withoutTree, hT]) (by simp [withoutTree, withTree, hQ])
    (tower hQ) rfl rfl, hc, h.separation hg hG, h.unpredictability hg hG⟩

/-- The profile with free or bounded sets as the reason that there are no Souslin trees. -/
theorem free_mixed_profile {M : CTM.{u}} {B : Book M} {A : ZFSet.{u}} {G : Set ZFSet.{u}}
    (h : B.HasPresentations A) (hg : ∀ β ∈ aleph2In M.carrier, B.Good β)
    (hGCH : GCHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G) (b : Bool)
    (hb : b ↔ ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier)
    (hn : ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier)
    (hcov : ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier)
    (hF : FreeOrBoundedIn (M.extend _ hG).carrier) :
    (withoutTree false true b true true true false false).Holds (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧ FreeOrBoundedIn (M.extend _ hG).carrier ∧
      SeparationPrincipleIn (M.extend _ hG).carrier ∧
      UnpredictabilityPrincipleIn (M.extend _ hG).carrier := by
  obtain ⟨hp, hc, h'⟩ := mixed_profile_of_noTree h hg hGCH hG b hb hn hcov
    hF.not_existsBinarySouslinTreeIn
  exact ⟨hp, hc, hF, h'⟩

/-- Cofinal Hechler stages raise the bounding and meagre covering numbers. -/
theorem hechler_profile_of_noTree {M : CTM.{u}} {B : Book M} {A : ZFSet.{u}} {G : Set ZFSet.{u}}
    (h : B.HasPresentations A) (hg : ∀ β ∈ aleph2In M.carrier, B.Good β)
    (hGCH : GCHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G)
    (hcof : ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
      Hechler.AlwaysCopy M B.mem B.func (apply B.f α) hα)
    (hT : ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
    (withoutTree false true true true true true false false).Holds (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      SeparationPrincipleIn (M.extend _ hG).carrier ∧
      UnpredictabilityPrincipleIn (M.extend _ hG).carrier := by
  obtain ⟨X, hX, hx⟩ := exists_eventuallySplits (gchIn_implies_chIn hGCH)
  obtain ⟨hb, hcov⟩ := HechlerSouslin.not_bounding_and_not_meagreCovering M B.mem B.func
    hX hx hcof hG
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  exact mixed_profile_of_noTree h hg hGCH hG true (iff_of_true rfl hb) hn hcov hT

/-- Free or bounded sets, separation, unpredictability and supported splitting are jointly
consistent with Souslin's hypothesis, no uncountable Q-sets, `𝔰 = ℵ₁ < 𝔟, cov(ℳ)` and
`𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_hechler_noTree_freeOrBounded_splitting :
    ∃ N : CTM.{u}, (withoutTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier ∧
      SplittingCompacta.SupportedSplittingIn N.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨B, A, h, hg, hcof, hf⟩ := Book.exists_free_hechler M hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hF := hf G hG
  obtain ⟨hp, hc, h'⟩ := hechler_profile_of_noTree h hg hGCH hG hcof
    hF.not_existsBinarySouslinTreeIn
  exact ⟨_, hp, hc, hF, h'.1, h'.2, FreeBook.supportedSplittingIn h hg hG hc.2⟩

assert_standard_axioms exists_hechler_noTree_freeOrBounded_splitting

/-- The same profile with free or bounded sets, separation and unpredictability. -/
theorem exists_hechler_noTree_freeOrBounded_separation :
    ∃ N : CTM.{u}, (withoutTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨N, h, hc, hf, hs, hu, -⟩ := exists_hechler_noTree_freeOrBounded_splitting.{u}
  exact ⟨N, h, hc, hf, hs, hu⟩

assert_standard_axioms exists_hechler_noTree_freeOrBounded_separation

/-- Free or bounded sets are consistent with Souslin's hypothesis, no uncountable Q-sets,
`𝔰 = ℵ₁ < 𝔟, cov(ℳ)` and `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_hechler_noTree_freeOrBounded :
    ∃ N : CTM.{u}, (withoutTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier := by
  obtain ⟨N, h, hc, hf, _⟩ := exists_hechler_noTree_freeOrBounded_separation.{u}
  exact ⟨N, h, hc, hf⟩

end TopologyByExample.Forcing.UniverseProfile
