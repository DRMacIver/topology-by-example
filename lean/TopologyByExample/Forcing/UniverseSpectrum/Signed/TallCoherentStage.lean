/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.TallStage
public import TopologyByExample.Forcing.NarrowColumns.CoherentMartin
public import TopologyByExample.Forcing.NarrowSplitting.Family
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.SmallSplitting.MartinCardinals
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Preserving a coherent tree in the iteration of length ω₃

Choose the tree by diamond and list the names of the small orders.
The test at each stage checks the chain condition of their product with
that tree. The argument follows `NarrowColumns.CoherentStage`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel CoherentTree Tall

/-- Data for the last step with a coherent tree. -/
def CoherentStage (N : CTM.{u}) : Prop :=
  ColumnsStage N ∧
    ∃ (S : ZFSet.{u}) (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S),
      Coherent S ∧ MartinAxiomFor N.carrier (b3SouslinTreePoset S hS hT)

theorem builds_coherent_stage : CTM.Builds Ground.{u} CoherentStage := by
  refine CTM.Builds.single fun M hg ↦ ?_
  obtain ⟨S, hS, hT, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hg.2
  let I := narrow M.carrier
  have hW : I.W = aleph1In M.carrier := rfl
  have hL : I.L = aleph3In M.carrier := rfl
  obtain ⟨h1, h2⟩ := hg.powers
  obtain ⟨raw, hr, hrf, hhit⟩ := listing_of_card I isCardinalIn_aleph3In
    (omega_subset_alephNatIn 3) (narrow_names h2)
  obtain ⟨book, hb, hbf, h⟩ := exists_treeBook hW hS hr hrf
  have hp := h.policy hW
  have hcc (α) (hα : α ∈ insert I.L I.L) :
      HasCCC M.carrier (I.poset book hb hbf α hα) := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα
    · exact hp.ccc
    · exact hp.before_ccc _ hα
  let P := I.poset book hb hbf I.L (ZFSet.mem_insert _ _)
  refine ⟨P, fun G hG ↦ ?_⟩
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
  exact ⟨hg.powers.strict hG hs.large, ⟨ht, hc, hpow, hs,
    I.small_splitting hb hbf hG hW hL h1 hcc hs,
    I.boundedTestsIn hb hbf hG hW hL h1 hcc ht⟩,
    S, hMN hS, hT', coherent_of_merging hS hT hm, hma⟩

end TopologyByExample.Forcing.Signed
