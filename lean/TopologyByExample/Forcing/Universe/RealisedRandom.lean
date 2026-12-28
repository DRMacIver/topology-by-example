/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomExtension.Bounding
public import TopologyByExample.Forcing.RandomExtension.Model
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.RandomExtension.Partition
import TopologyByExample.Forcing.SouslinExtension.Models

/-!
# Random reals over a model of CH

After adding `ℵ₂` random reals to a model of CH, `𝔡 = ℵ₁ < non(ℳ)` and Cantor space is a union of
`ℵ₁` disjoint nonempty closed sets. This gives two profiles with a Souslin tree, one for each
value of `2^ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

/-- The values of the cardinals after adding random reals to a model of CH. -/
theorem random_cell (M : CTM.{u}) (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomAleph2 M) G) (hR : RandomProfile (M.extend _ hG)) (p : Bool)
    (hp : p ↔ ¬ PowerAleph1EqContinuumIn (M.extend (randomAleph2 M) hG).carrier) :
    (withTree p true false false false true false true).Cell
      (M.extend (randomAleph2 M) hG).carrier := by
  have hd := (randomPoset_dominatingNumberEqAleph1In_iff M _ _ hG).mpr
    (chIn_implies_dominatingNumberEqAleph1In hCH)
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := randomAleph2_closedPartitionIn M hG hCH
  have h0 := continuumEqAleph2In_implies_not_chIn hR.continuum
  have h1 := hR.splitting
  have h2 := hR.covering
  have h3 := hR.uniformity
  constructor <;> simp [withTree, *]

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a partition of Cantor space into `ℵ₁` closed sets and
`2^ℵ₁ = 𝔠`. -/
theorem realised_random :
    (withTree false true false false false true false true).Realised.{u} := by
  obtain ⟨M, hGCH, hW⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨G, hG, hT, hR, hp⟩ := exists_random_souslinPair M (Or.inr hCH)
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) hW
  exact realised_of_pair _ (random_cell M hCH hG hR false (by simp [hp])) hT (by simp) (by simp)

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a partition of Cantor space into `ℵ₁` closed sets and
`2^ℵ₁ > 𝔠`. -/
theorem realised_random_power :
    (withTree true true false false false true false true).Realised.{u} := by
  obtain ⟨M, hCH, hS, hp⟩ := exists_ctm_ch_large_power.{u}
  have hc := continuum_le_of_ch hCH
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  have hR := randomAleph2_profile M hG hc hS
  exact realised_of_power _ (random_cell M hCH hG hR true
    (by simp [randomAleph2_power_iff M hG hc, hp])) hR.souslin

end TopologyByExample.Forcing.UniverseProfile
