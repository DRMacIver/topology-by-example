/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Avoid
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.BoundedQSet.Separate
import TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.PartitionForcing.Rows
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting

/-!
# An uncountable `Q`-set with `𝔡 = non(ℳ) = ℵ₁`

Start with a model of GCH with a Souslin tree. Iterate `ω₂` times with countable support the
forcings which code a set of countable ordinals and the forcings which add a point outside a given
family of closed sets. In the result `𝔡 = non(ℳ) = ℵ₁ < 𝔠 = 2^ℵ₁ = ℵ₂`, there are an uncountable
`Q`-set and a Souslin tree, and Cantor space is not a union of `ℵ₁` disjoint nonempty closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

/-- A model with an uncountable `Q`-set and a Souslin tree in which point-countable families of
closed sets omit points, with `𝔡 = non(ℳ) = ℵ₁` and `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_qSet :
    ∃ N : CTM.{u}, ExistsQSetIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      Avoiding N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      DominatingNumberEqAleph1In N.carrier ∧ MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  obtain ⟨B, A, e, S⟩ := exists_setting hCH
  let D : Ground M.carrier := ⟨B, A, e, S.memB, S.memA, S.meme⟩
  obtain ⟨G, hG, -⟩ := exists_generic M (iter M D hb) (iter M D hb).one_mem_P
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 := proper_preserves_aleph1 M _ (iter_proper M D hb) hG
  have hs := iter_slalom D hb _ hG
  have ha := iter_avoiding D hb hCH hbf hbs hG
  obtain ⟨h3, h0, -⟩ := csIter_cardinal_upper_bounds _ (iter_cc M D hb hCH) (fun _ _ _ ↦ rfl)
    (iter_proper M D hb) hGCH hG
  have h2 := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem ha.not_ch
  exact ⟨M.extend _ hG, iter_existsQSetIn D hb S hCH hbf hbs hG,
    ⟨W, hsub hW, iter_souslin D hb hW hWT hG⟩, ha, ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
      (powersetIn_mem omega_mem) h3 h2, hs.dominatingNumberEqAleph1In hsub hCH h1,
    hs.meagreUniformityEqAleph1In hsub hCH h1⟩

end BoundedQSet

namespace UniverseProfile

/-- `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁` with `2^ℵ₁ = 𝔠 > ℵ₁`, there are an uncountable `Q`-set and a
Souslin tree, and Cantor space is not a union of `ℵ₁` disjoint nonempty closed sets. -/
theorem realised_qSet_noPartition :
    (withQSet true false false false false false false false).Realised.{u} := by
  obtain ⟨M, hQ, hT, ha, hc, hp, hd, hn⟩ := BoundedQSet.exists_ctm_qSet.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := BoundedQSet.not_closedPartitionIn_of_avoiding ha
  refine realised_withQSet M ?_ (by simp [hT]) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  constructor <;> simp [withQSet, withTree, *]

end UniverseProfile

end TopologyByExample.Forcing
