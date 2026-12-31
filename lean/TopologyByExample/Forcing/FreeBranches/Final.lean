/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Basic
public import TopologyByExample.Forcing.ProperModels.Reals
public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
import TopologyByExample.Forcing.DiamondModels.Iteration
import TopologyByExample.Forcing.FarRelationRows.Alternation
import TopologyByExample.Forcing.FarRelationRows.NoTree
import TopologyByExample.Forcing.HereditaryRandom.Name
import TopologyByExample.Forcing.HereditaryRows.FreeReduction
import TopologyByExample.Forcing.SequentialModels.FarReflect

/-!
# Free or bounded sets from cofinally many stages

Each thin relation in the final model belongs to some earlier stage since it
is a subset of the ground set `ω₁ × ω₁`. At a later stage adding free sets it
is still thin by downward absoluteness. The resulting cofinal free set stays
cofinal through the rest of the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel ProperIteration StageReflect MillerReflect FarRelationRows

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- Every relation in the last model has an uncountable free or bounded set. -/
theorem freeOrBoundedIn (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hfree : Cofinally S fun N P ↦ CHIn N.carrier → AddsFree N P)
    (hG : IsGeneric (full S) G) : FreeOrBoundedIn (finalModel hG).carrier := by
  refine FreePoset.freeOrBoundedIn_of_thin fun R hr _ ↦ ?_
  have hW := aleph1In_mem (M := M.carrier)
  have hi := hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In omega_subset_aleph1In hW hW
    (hasInjectionIn_refl hW) (hasInjectionIn_refl hW)
  obtain ⟨α, hα, hR⟩ := DiamondModels.exists_stage_of_small hG hAll hCH (prod_mem hW hW)
    hi hr.mem fun p hp ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := hr.sub p hp
      rw [iter_aleph1 hAll.proper _ hG] at ha hb
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  obtain ⟨β, hβ, hab, h⟩ := hfree α hα
  have hR' := stage_mono hG hα hβ hab hR
  have hω := stage_aleph1In_eq hG hAll hβ
  have ht := hr.anti (stage_subset hG hβ) hω hR'
  have hg := generic_upTo hG hβ
  have hs := isLimitOrdinal_aleph2In.2.2 β hβ
  obtain ⟨H, hH, he⟩ := exists_split_upTo hG hβ hs
  obtain ⟨A, hA, ha, hc, hf⟩ := h hβ _ hg (ProperIteration.csIter_ch S hCH hAll hβ hg)
    R hR' ht H hH
  have hm : A ∈ (finalModel hG).carrier := stage_subset hG hs (he.symm ▸ hA)
  have ha' : A ⊆ aleph1In (finalModel hG).carrier := hω.symm ▸ ha
  exact ⟨A, hm, ha', not_isCountableIn_of_isCofinalAleph1In hm ha' fun γ hγ ↦
    hc γ (hω ▸ hγ), hf⟩

end TopologyByExample.Forcing.FreeBranches
