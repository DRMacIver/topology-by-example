/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Iteration
public import TopologyByExample.Forcing.Examples.LargeMAModel
import TopologyByExample.Forcing.CantorSpace.Basic
import TopologyByExample.Forcing.CantorSpace.Category
import TopologyByExample.Forcing.CantorSpace.CountableForcing
import TopologyByExample.Forcing.CoherentTree.Martin
import TopologyByExample.Forcing.Extension.ProductComm
import TopologyByExample.Forcing.NSVTower.CentredModel
import TopologyByExample.Forcing.NSVTower.CentredSentence
import TopologyByExample.Forcing.Souslin.ProductCCC

/-!
# The product of the Cohen poset and a ccc poset at a stage of an iteration

The Cohen poset is countable, so that its product with each ccc poset is ccc. In an iteration in
which the products of the iterands with a poset `T` are ccc, the poset `T` stays ccc at all stages.
So the name for the Cohen poset is good together with its twist by `T` at all stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

variable {M : CTM.{u}} {book : ZFSet.{u}} {hB : book ∈ M.carrier}
  {hF : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book}

/-- The name for the Cohen poset is good together with its twist at all stages, if the products of
the iterands with the coded poset are ccc. -/
theorem twistGood_of_isCohenName {dec F : ZFSet.{u}} (hc : IsCohenName M hB hF dec F)
    {T : ForcingPoset M.carrier} (hT : HasCCC M.carrier T) {θ Λ : ZFSet.{u}}
    {f g : ZFSet.{u} → ZFSet.{u}} (hC : IsCode T θ Λ f g)
    (hst : ∀ (β : ZFSet.{u}) (hβ : β ∈ lmaLambda M.carrier),
      (lmaFrame M.carrier).StageCCC hB hF T hβ) {α : ZFSet.{u}} (hα : α ∈ lmaLambda M.carrier) :
    TwistGood (lmaFrame M.carrier) Λ α (lmaIterLe M.carrier book α) F := by
  obtain ⟨F₂, hF₂, ht⟩ :=
    exists_isTwistName hC ((lmaFrame M.carrier).conds_mem lmaLambda_mem) hc.mem
  have hs := ZFSet.mem_insert_of_mem (lmaLambda M.carrier) hα
  have hcc := lmaIter_hasCCC M hB hF α hs
  refine ⟨hc.good α hα, F₂, hF₂, ht, FSFrame.cccPreorders_good hB lmaLambda_mem isOrdinal_lmaLambda
    hF hα hF₂ fun K hK ↦ ?_⟩
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hTK : HasCCC (M.extend _ hK).carrier (T.lift hMK) :=
    lift_hasCCC_of_prod hcc ((lmaFrame M.carrier).prod_ccc hB hF T hT α hs fun β hβ _ ↦ hst β hβ) hK
  have hR := hc.eval α hs K hK
  let Q := cohenOnePoset (M.extend _ hK).carrier
  change BoundedPreorder _ (aleph1In M.carrier)
    (nameValue (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) F₂ _)
  rw [nameValue_isTwistName ht]
  refine boundedPreorder_twistRel hC (ccc_aleph1In_eq M _ hcc hK)
    (fun ξ hξ ↦ (hR ξ ξ).mpr ⟨hξ, hξ, subset_rfl⟩) (fun ξ hξ ↦ (hR ξ ∅).mpr ⟨hξ,
      omega_subset_aleph1In ZFSet.omega_zero, by rw [hc.dec_empty]; exact ZFSet.empty_subset _⟩)
    (fun ξ η ζ h h' ↦ (hR ξ ζ).mpr ⟨((hR ξ η).mp h).1, ((hR η ζ).mp h').2.1,
      ((hR η ζ).mp h').2.2.trans ((hR ξ η).mp h).2.2⟩)
    (hC.relThin_twistRel hMK (Q := Q) (hMK hc.dec_mem) hc.dec_func (fun s hs ↦
      let ⟨ξ, hξ, h⟩ := hc.dec_surj s hs; ⟨ξ, omega_subset_aleph1In hξ, h⟩) (fun ξ hξ η hη ↦ ?_)
      (prod_hasCCC_of_sigmaCentred Q _
        (isSigmaCentredIn_of_isCountableIn Q isCountableIn_rndBinSeqs) hTK))
  refine (hR ξ η).trans (Iff.trans ?_ cohenOnePoset_le_iff.symm)
  exact ⟨fun h ↦ ⟨apply_mem_codomain hc.dec_func hξ, apply_mem_codomain hc.dec_func hη, h.2.2⟩,
    fun h ↦ ⟨hξ, hη, h.2.2⟩⟩

end TopologyByExample.Forcing.CoherentTree
