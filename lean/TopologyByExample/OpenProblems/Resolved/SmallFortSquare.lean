/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CountableProduct

/-!
# A Corson compactum below the continuum

The one-point compactification of a discrete space of cardinality ℵ₁ is
Eberlein compact. Its square is Corson compact and fails complete normality
by Katětov's product obstruction. When CH fails, the square has cardinality
less than the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved

open CompactHausdorff

/-- The positive consistency direction of TBE-OP-10830. -/
public theorem op10830_of_not_ch (h : ¬ continuum.{0} = aleph 1) :
    FrontierMined.Curated100Frontier10830 := by
  let D := WithDiscreteTopology OmegaOne
  let Y := OnePoint D
  have hc : #D = ℵ₁ := by
    rw [mk_congr (WithTopology.equiv OmegaOne ⊥)]
    change #(Ordinal.ToType (Ordinal.omega 1)) = ℵ₁
    rw [mk_toType, Ordinal.card_omega]
  have hw : ¬ LindelofSpace D := by
    intro _
    have := countable_of_Lindelof_of_discrete (X := D)
    exact aleph0_lt_aleph_one.not_ge (hc ▸ mk_le_aleph0 (α := D))
  have : EberleinCompactSpace Y := fort_eberleinCompact
  have : CorsonCompactSpace Y := eberleinCompact_corsonCompact
  have : FrechetUrysohnSpace Y := corsonCompact_frechetUrysohn
  have := sequential_countablyTight (X := Y)
  refine ⟨Y × Y, inferInstance, ?_, corsonCompactSpace_prod,
    not_completelyNormal_prod_countablyTight (onePoint_not_perfectlyNormal_of_not_lindelof hw)
      (fun _ ↦ onePoint_not_firstCountable_of_not_lindelof hw inferInstance)⟩
  have hy : #Y = ℵ₁ := by
    change #(Option D) = ℵ₁
    rw [mk_option, hc, add_one_eq aleph0_lt_aleph_one.le]
  rw [mk_prod, lift_id, hy, Cardinal.mul_eq_self aleph0_lt_aleph_one.le]
  exact lt_of_le_of_ne aleph_one_le_continuum (Ne.symm h)

end TopologyByExample.OpenProblems.Resolved
