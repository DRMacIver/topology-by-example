/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.BlockAtAlephTwo
public import TopologyByExample.Forcing.Internal.Reals.MengerApproximation
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Miller.CardinalsReaping
import TopologyByExample.Forcing.Miller.Category
import TopologyByExample.Forcing.MillerModels.ApproximationModels
import TopologyByExample.Forcing.MillerModels.BigFamilyModels
import TopologyByExample.Forcing.MillerModels.CodingModels
import TopologyByExample.Forcing.MillerModels.Models
import TopologyByExample.Forcing.SilverModels.CodingQSets
import TopologyByExample.Forcing.SilverModels.Models
import TopologyByExample.Forcing.SilverModels.Unsplit
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Menger productivity at fixed universe profiles

At continuum ℵ₂, productivity requires small bounding and covering numbers
and a large dominating number. We give ten profiles meeting these conditions
in which the value of productivity can be prescribed either way. Each pair of
models has the same continuum, the same profile and opposite values of the
sentence for Menger productivity. The positive side uses Miller principles,
the negative side uses the lack of a small reaping family in the Silver models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Mp

open UniverseProfile

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- At continuum ℵ₂, productivity implies `𝔟 = cov(ℳ) = ℵ₁ < 𝔡`. -/
theorem invariants (h : Mp M) (hc : ContinuumEqAleph2In M) :
    BoundingNumberEqAleph1In M ∧ MeagreCoveringEqAleph1In M ∧ ¬ DominatingNumberEqAleph1In M :=
  ⟨(reaping h hc).boundingNumberEqAleph1In, (reaping h hc).meagreCoveringEqAleph1In,
    fun hd ↦ not_of_dominatingNumberEqAleph1In hd h⟩

/-- The three necessary bits of the universe profile. -/
theorem profile {v : UniverseProfile} (h : Mp M) (hc : ContinuumEqAleph2In M)
    (hv : v.Holds M) : v.largeBounding = false ∧ v.largeCovering = false ∧ v.largeDominating := by
  obtain ⟨hb, hcov, hd⟩ := invariants h hc
  exact ⟨Bool.eq_false_of_not_eq_true fun h ↦ hv.largeBounding.mp h hb,
    Bool.eq_false_of_not_eq_true fun h ↦ hv.largeCovering.mp h hcov, hv.largeDominating.mpr hd⟩

/-- The eight profiles without uncountable Q-sets in the two families of Miller models.
The arguments specify whether `2^ℵ₁ > 𝔠`, whether `𝔰 = ℵ₁`, and Souslin's hypothesis. -/
@[expose] def millerProfile (power s sh : Bool) : UniverseProfile :=
  { withTree power s false true false (!s) false false with souslinHypothesis := sh }

/-- Both values of productivity in each of eight profiles with no uncountable Q-sets. -/
theorem exists_matched (power s sh productive : Bool) :
    ∃ N : CTM.{u}, (millerProfile power s sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ (Mp N.carrier ↔ productive) := by
  cases productive
  · obtain ⟨N, hv, hc, hn⟩ : ∃ N : CTM.{u}, (millerProfile power s sh).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier := by
      cases s <;> cases sh
      · obtain ⟨N, hv, hc, hn, -⟩ := exists_unsplit_tree_not_millerReaping.{u} power
        exact ⟨N, hv, hc, hn⟩
      · obtain ⟨N, hv, hc, hn, -⟩ := exists_unsplit_noTree_not_millerReaping.{u} power
        exact ⟨N, hv, hc, hn⟩
      · exact exists_miller_tree_not_millerReaping power
      · exact exists_miller_noTree_not_millerReaping power
    exact ⟨N, hv, hc, by simp [not_of_not_reaping hn hc.2]⟩
  · obtain ⟨N, hv, hc, hr, hg, ha⟩ : ∃ N : CTM.{u}, (millerProfile power s sh).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
          MillerApproximationIn N.carrier := by
      cases s <;> cases sh
      · exact exists_filterMiller_tree_principles power
      · exact exists_filterMiller_noTree_principles power
      · obtain ⟨N, hv, hc, -, hp⟩ := exists_miller_tree_principles.{u} power
        exact ⟨N, hv, hc, hp⟩
      · obtain ⟨N, hv, hc, -, hp⟩ := exists_miller_noTree_principles.{u} power
        exact ⟨N, hv, hc, hp⟩
    exact ⟨N, hv, hc, by simp [of_miller hr hg ha]⟩

/-- Both values of productivity in two profiles with an uncountable Q-set. -/
theorem exists_matched_qSet (sh productive : Bool) :
    ∃ N : CTM.{u}, (withQSet true false true false false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ (Mp N.carrier ↔ productive) := by
  cases productive
  · obtain ⟨N, hv, hc, hn⟩ := exists_qSet_coding_not_millerReaping.{u} sh
    exact ⟨N, hv, hc, by simp [not_of_not_reaping hn hc.2]⟩
  · obtain ⟨N, hv, hc, hr, hg, ha⟩ := exists_qSet_coding_principles.{u} sh
    exact ⟨N, hv, hc, by simp [of_miller hr hg ha]⟩

assert_standard_axioms exists_matched
assert_standard_axioms exists_matched_qSet

end TopologyByExample.Forcing.Internal.Mp
