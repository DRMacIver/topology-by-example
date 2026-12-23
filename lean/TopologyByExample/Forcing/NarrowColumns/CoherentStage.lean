/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowColumns.CoherentMartin
public import TopologyByExample.Forcing.NarrowColumns.Columns
public import TopologyByExample.Forcing.NarrowSplitting.Family
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.SmallSplitting.MartinCardinals
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# A coherent Souslin tree with a small splitting family and bounded tests

Bookkeep the names of orders on `ω₁` cofinally in an iteration of length `ω₃`,
accepting those whose product with the tree is ccc in the current extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel CoherentTree _root_.TopologyByExample.Forcing.SplittingColumns

/-- The intermediate model for forcing with a coherent Souslin tree last. -/
theorem exists_coherent_stage :
    ∃ (N : CTM.{u}) (S : ZFSet.{u}) (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S),
      Coherent S ∧ MartinAxiomFor N.carrier (b3SouslinTreePoset S hS hT) ∧
      ContinuumEqAleph3In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      SplitsSmall N.carrier ∧ SplittingNumberLeAleph2In N.carrier ∧
      BoundedTestsIn N.carrier (aleph2In N.carrier) := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨S, hS, hT, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hd
  let I := narrow M.carrier
  have hW : I.W = aleph1In M.carrier := rfl
  have hL : I.L = aleph3In M.carrier := rfl
  have h1 := hg _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
  have h2 := hg _ aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨raw, hr, hrf, hhit⟩ := listing_of_card I isCardinalIn_aleph3In
    (omega_subset_alephNatIn 3) (narrow_names h2)
  obtain ⟨book, hb, hbf, h⟩ := exists_treeBook hW hS hr hrf
  have hp := h.policy hW
  let P := I.poset book hb hbf I.L (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hT' := h.preserves hW hS hT hG
  have hw := hW.trans (ccc_aleph1In_eq M P hp.ccc hG).symm
  have href := reflects_tree (S := S) narrow_long hG
  have hma := (hp.rowsAt narrow_long hhit hG href).martin_tree hw (hMN hS) hT'
  have ht := hma.not_towerNumberEqAleph1In (b3SouslinTreePoset_hasCCC _ _ _)
  have hs := splitsSmall_of_stages hL hp.ccc hG fun _ hβ ↦ hp.splits_stage narrow_long
    hhit hG href (pulls_tree_sigma hw (hMN hS) hT') hβ
  obtain ⟨hc, hpow, -⟩ := hs.values (preserve_power h2 hp.ccc narrow_conds hG)
  have hcc (α) (hα : α ∈ insert I.L I.L) :
      HasCCC M.carrier (I.poset book hb hbf α hα) := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα
    · exact hp.ccc
    · exact hp.before_ccc _ hα
  exact ⟨N, S, hMN hS, hT', coherent_of_merging hS hT hm, hma, hc, hpow, hs,
    I.small_splitting hb hbf hG hW hL h1 hcc hs,
    I.boundedTestsIn hb hbf hG hW hL h1 hcc ht⟩

end TopologyByExample.Forcing.Tall

assert_standard_axioms TopologyByExample.Forcing.Tall.exists_coherent_stage
