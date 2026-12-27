/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Iteration
public import TopologyByExample.Forcing.SmallSplitting.CohenStages
public import TopologyByExample.Forcing.SmallSplitting.IterationProduct
public import TopologyByExample.Forcing.SmallSplitting.LargeIteration
import TopologyByExample.Forcing.Examples.SuslinNSVModel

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

open TransitiveModel IterationData

variable {M : CTM.{u}} {book : ZFSet.{u}} {hB : book ∈ M.carrier}
  {hF : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book}

/-- The name for the Cohen poset is good together with its twist at all stages, if the products of
the iterands with the coded poset are ccc. -/
theorem twistGood_of_isCohenName {dec F : ZFSet.{u}} (hc : IsCohenName M hB hF dec F)
    {T : ForcingPoset M.carrier} (hT : HasCCC M.carrier T) {θ Λ : ZFSet.{u}}
    {f g : ZFSet.{u} → ZFSet.{u}} (hC : IsCode T θ Λ f g)
    (hst : (lmaData hB hF).StagesProdCCC T) {α : ZFSet.{u}} (hα : α ∈ lmaLambda M.carrier) :
    (lmaData hB hF).TwistGood Λ α F := by
  have hI := lawful_lmaData hB hF
  obtain ⟨F₂, hF₂, ht⟩ := exists_isTwistName_of_length (lmaLambda_mem (M := M.carrier)) hC hc.mem
  refine ⟨hc.good α hα, F₂, hF₂, ht, (hI.good_iff α hα F₂ hF₂).mpr fun K hK ↦ ?_⟩
  obtain ⟨h1, h2, h3, -⟩ := (hI.good_iff α hα F hc.mem).mp (hc.good α hα) K hK
  obtain ⟨h1', h2', h3'⟩ := hC.twistRel_preorder h1 h2 h3
  have hs := isStage_of_mem (I := lmaData hB hF) hα
  let P := (lmaData hB hF).stage hs
  have hMK : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension P hK.one_mem
  have hTK : HasCCC (M.extend P hK).carrier (T.lift hMK) := fun A hA hAa ↦
    thinIn_of_prod_hasCCC (hI.hasCCC α hs)
      (prod_hasCCC_comm (prod_hasCCC hI hT hst α hs)) hK A hA hAa.1 hAa.2
  have hdec := hMK hc.dec_mem
  let Q := cohenOnePoset (M.extend P hK).carrier
  have hthin : RelThin (M.extend P hK).carrier (aleph1In M.carrier)
      (twistRel (aleph1In M.carrier) Λ (fsEvalRel M.carrier F (genericSet P K))) := by
    refine hC.relThin_twistRel hMK (Q := Q) hdec hc.dec_func hc.dec_surj (fun ξ hξ η hη ↦ ?_)
      (b3_prod_hasCCC_of_sigmaCentred Q _
        (isSigmaCentredIn_of_isCountableIn Q isCountableIn_rndBinSeqs) hTK)
    refine (hc.eval α hs K hK ξ η).trans (Iff.trans ?_ cohenOnePoset_le_iff.symm)
    exact ⟨fun h ↦ ⟨apply_mem_codomain hc.dec_func hξ, apply_mem_codomain hc.dec_func hη, h.2.2⟩,
      fun h ↦ ⟨hξ, hη, h.2.2⟩⟩
  rw [eval, fsEvalRel_isTwistName ht]
  exact ⟨h1', h2', h3', hthin⟩

end TopologyByExample.Forcing.CoherentTree
