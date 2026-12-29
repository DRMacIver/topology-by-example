/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Result
public import TopologyByExample.Forcing.DowCompacta.CentredRun
public import TopologyByExample.Forcing.NSVTower.Sentence
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.NSVTower.CentredModel
import TopologyByExample.Forcing.NSVTower.Extension
import TopologyByExample.Forcing.Preservation.SouslinProduct
import TopologyByExample.Forcing.RandomExtension.Borel

/-!
# A nonsequential compactum with a large tower number and a Souslin tree

Use all σ-centred orders at the reserved stages. The whole iteration
is productively ccc, so it preserves the ground Souslin tree. The
separation orders for the ground tower remain σ-centred as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel PnRows

variable {M : CTM.{u}} {p : Plan M.carrier} {b : Book M}

/-- The neighbourhood iteration with σ-centred insertions is productively ccc. -/
theorem CentredRun.product (h : CentredRun p b) {T : ForcingPoset M.carrier}
    (ht : HasCCC M.carrier T) : HasCCC M.carrier (prodPoset (b.poset b.index_top) T) := by
  refine prod_hasCCC_of_thinIn ht fun J hj ↦ ?_
  obtain ⟨c, hl⟩ := h.exists_lift ht hj
  have hc : HasCCC (M.extend _ hj).carrier ((b.poset b.index_top).after hj) := by
    have ha : c.Index (aleph2In M.carrier) := hl.two ▸ c.index_top
    rw [← hl.poset _ _ ha]
    exact c.hasCCC _
  exact fun A hA hs ha ↦ hc A hA ⟨hs, ha⟩

/-- The σ-centred forcing axiom only needs the bound on the number of names. -/
theorem CentredRun.martin (h : CentredRun p b)
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hg : IsGeneric (b.poset b.index_top) G) :
    MartinAxiomSigmaCentredIn (M.extend _ hg).carrier ∧
      ContinuumEqAleph2In (M.extend _ hg).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hg).carrier := by
  refine martinAxiom_of_centred_book_of_pow hp b h.good (fun F hF γ hγ ↦ ?_) hg
  obtain ⟨d, hd, hγd, he⟩ := h.visits F hF γ hγ
  exact ⟨d, hd, hγd, fun K hk ↦ (he K hk).2⟩

/-- The witness to failure of sequentiality with a large tower number and a Souslin tree. -/
theorem exists_tree :
    ∃ N : CTM.{u}, (UniverseProfile.largeTowerNumber false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsSigmaCentredNSVTowerIn N.carrier ∧
      PrincipleIn N.carrier := by
  obtain ⟨M, hp, hA, T, hT, hST⟩ := exists_ctm_sigmaCentredNSVTower.{u}
  obtain ⟨p⟩ := exists_plan hp
  obtain ⟨b, h⟩ := p.exists_centred
  obtain ⟨G, hg, -⟩ := exists_generic M _ (b.poset b.index_top).one_mem_P
  let N := M.extend _ hg
  obtain ⟨hma, hc, -⟩ := h.martin hp hg
  have ht : ExistsBinarySouslinTreeIn N.carrier :=
    ⟨T, subset_genericExtension _ hg.one_mem hT,
      prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hT hST
        (h.product (souslinTreePoset_hasCCC T hT hST)) hg⟩
  have hn := continuumEqAleph2In_implies_not_chIn hc
  have hlarge : ¬ TowerNumberEqAleph1In N.carrier := fun he ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hn he
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
        (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hma))
  exact ⟨N, UniverseProfile.holds_largeTowerNumber hlarge
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hma hn)
    (fun hm ↦ martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hm ht) false
    (iff_of_false Bool.false_ne_true (not_not_intro ht)), hc,
    hA.extend M _ (b.hasCCC b.index_top) hg, h.runs.principle hg⟩

end TopologyByExample.Forcing.DowCompacta
