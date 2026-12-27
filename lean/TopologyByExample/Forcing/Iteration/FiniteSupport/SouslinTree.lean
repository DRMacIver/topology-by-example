/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport
public import TopologyByExample.Forcing.Preservation.SouslinProduct
import TopologyByExample.Forcing.Iteration.FiniteSupport.ChainCondition
import TopologyByExample.Forcing.Iteration.FiniteSupport.Recursion

/-!
# Finite support iterations of `σ`-centred posets preserve Souslin trees

The product of a finite support iteration of `σ`-centred posets with a ccc poset of the ground model
is ccc. Therefore the Souslin trees of the ground model remain Souslin trees.

* `fsIter_sigmaCentred_prod_hasCCC`: the chain condition of the product.
* `fsIter_sigmaCentred_preserves_binarySouslinTree`: the Souslin trees.
* `b3_exists_dynamic_fsBook`: bookkeeping by recursion for iterations of length `ω₂`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Two conditions `p₁, p₂ ∈ P_{β+1}` are compatible if some `u ∈ P_β` extends their restrictions to
`β` and forces the same element of `ω₁` into their last values. -/
theorem b3_fsIter_succ_amalgamate {M : Set ZFSet.{u}} [TransitiveModel M]
    {book β p₁ p₂ u ζ : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hβ2 : β ∈ aleph2In M)
    (hβIns : insert β β ∈ insert (aleph2In M) (aleph2In M))
    (hp₁ : p₁ ∈ fsDomain M (insert β β)) (hp₂ : p₂ ∈ fsDomain M (insert β β))
    (hu : u ∈ fsDomain M β)
    (hup₁ : (fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).Le u
      (restrict p₁ β))
    (hup₂ : (fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).Le u
      (restrict p₂ β))
    (hζ1 : ζ ∈ aleph1In M)
    (hβGood : FSStageGood M β (fsIterLe M book β) (apply book β) →
      (β ∈ dom p₁ → FSNameMem (fsDomain M β) (fsIterLe M book β) (apply book β) u ζ (apply p₁ β)) ∧
      (β ∈ dom p₂ → FSNameMem (fsDomain M β) (fsIterLe M book β) (apply book β) u ζ (apply p₂ β))) :
    (fsIterPoset M book hBookM hBookFunc (insert β β) hβIns).Compat p₁ p₂ :=
  (fsFrame M).compat_succ hBookM hBookFunc hβ2 hβIns hp₁ hp₂ hu hup₁ hup₂ hζ1 hβGood

/-- Two conditions of `P_α` whose domains meet only below `β ∈ α` are compatible if their
restrictions to `β` are compatible. -/
theorem b3_fsIter_limit_amalgamate {M : Set ZFSet.{u}} [TransitiveModel M]
    {book α β p₁ p₂ u : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβα : β ∈ α)
    (hp₁ : p₁ ∈ fsDomain M α) (hp₂ : p₂ ∈ fsDomain M α)
    (hDisj : dom p₁ ∩ dom p₂ ⊆ β)
    (hu : u ∈ fsDomain M β)
    (hβIns : β ∈ insert (aleph2In M) (aleph2In M))
    (hup₁ : (fsIterPoset M book hBookM hBookFunc β hβIns).Le u (restrict p₁ β))
    (hup₂ : (fsIterPoset M book hBookM hBookFunc β hβIns).Le u (restrict p₂ β)) :
    (fsIterPoset M book hBookM hBookFunc α hα).Compat p₁ p₂ :=
  (fsFrame M).compat_limit hBookM hBookFunc hα hβα hp₁ hp₂ hDisj hu hβIns hup₁ hup₂

/-- If `P_β × Tpos` is ccc in `M` and the iterand of stage `β` is `σ`-centred in the extensions by
`P_β`, then `P_{β+1} × Tpos` is ccc. -/
theorem b3_fsIter_prod_hasCCC_succ (M : CTM.{u}) {book β : ZFSet.{u}}
    (Tpos : ForcingPoset M.carrier)
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hβ2 : β ∈ aleph2In M.carrier)
    (hβIns : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hIH : HasCCC M.carrier
      (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ hβ2)) Tpos))
    (hSCβ : ∀ (hGood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
      (Gβ : Set ZFSet.{u})
      (hGβ : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ hβ2)) Gβ),
      IsSigmaCentredIn (M.extend _ hGβ).carrier
        (fsStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
          (apply_mem_codomain hBookFunc hβ2) hGood.1 hGβ)) :
    HasCCC M.carrier
      (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns) Tpos) :=
  (fsFrame M.carrier).prod_ccc_succ hBookM hBookFunc Tpos hβ2 hβIns ((fsFrame
    M.carrier).stageCCC_of_sigmaCentred hBookM hBookFunc Tpos hβ2 hSCβ) hIH

/-- If `α` is a limit ordinal and `P_β × Tpos` is ccc for `β ∈ α`, then `P_α × Tpos` is ccc. -/
theorem b3_fsIter_prod_hasCCC_limit {M : Set ZFSet.{u}} [TransitiveModel M]
    {book α : ZFSet.{u}} (Tpos : ForcingPoset M)
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hαNe : α ≠ ∅)
    (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hIH : ∀ β (hβα : β ∈ α), HasCCC M
      (b3ProdPoset (fsIterPoset M book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ (by
          rcases ZFSet.mem_insert_iff.mp hα with rfl | h
          · exact hβα
          · exact isOrdinal_aleph2In.isTransitive _ h hβα))) Tpos)) :
    HasCCC M (b3ProdPoset (fsIterPoset M book hBookM hBookFunc α hα) Tpos) :=
  (fsFrame M).prod_ccc_limit Tpos hBookM hBookFunc hα hαNe hαLim hIH

/-- If all active iterands are `σ`-centred in the intermediate extensions, then the product of each
stage of the iteration with a ccc poset of the ground model is ccc. -/
theorem fsIter_sigmaCentred_prod_hasCCC (M : CTM.{u}) {book : ZFSet.{u}}
    (Tpos : ForcingPoset M.carrier) (hTCCC : HasCCC M.carrier Tpos)
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hSC : ∀ (β : ZFSet.{u}) (hβ2 : β ∈ aleph2In M.carrier)
      (hGood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
      (Gβ : Set ZFSet.{u})
      (hGβ : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ hβ2)) Gβ),
      IsSigmaCentredIn (M.extend _ hGβ).carrier
        (fsStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
          (apply_mem_codomain hBookFunc hβ2) hGood.1 hGβ)) :
    ∀ (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      HasCCC M.carrier (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc α hα) Tpos) :=
  fun α hα ↦ (fsFrame M.carrier).prod_ccc hBookM hBookFunc Tpos hTCCC α hα fun β hβ _ ↦
    (fsFrame M.carrier).stageCCC_of_sigmaCentred hBookM hBookFunc Tpos hβ (hSC β hβ)

/-- A finite support iteration whose active iterands are `σ`-centred preserves the Souslin trees of
the ground model. -/
theorem fsIter_sigmaCentred_preserves_binarySouslinTree (M : CTM.{u}) {book T : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hSC : ∀ (β : ZFSet.{u}) (hβ2 : β ∈ aleph2In M.carrier)
      (hGood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
      (Gβ : Set ZFSet.{u})
      (hGβ : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ hβ2)) Gβ),
      IsSigmaCentredIn (M.extend _ hGβ).carrier
        (fsStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
          (apply_mem_codomain hBookFunc hβ2) hGood.1 hGβ))
    {α : ZFSet.{u}} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) G)
    (hTM : T ∈ M.carrier) (hST : IsBinarySouslinTreeIn M.carrier T) :
    IsBinarySouslinTreeIn (M.extend
      (fsIterPoset M.carrier book hBookM hBookFunc α hα) hG).carrier T :=
  b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M
    (fsIterPoset M.carrier book hBookM hBookFunc α hα) hTM hST
    (fsIter_sigmaCentred_prod_hasCCC M (b3SouslinTreePoset T hTM hST)
      (b3SouslinTreePoset_hasCCC T hTM hST) hBookM hBookFunc hSC α hα) hG

/-- **Bookkeeping by recursion** for iterations of length `ω₂`: a definable choice of a name for
each stage and each order gives a bookkeeping function which follows this choice. -/
theorem b3_exists_dynamic_fsBook {M : Set ZFSet.{u}} [TransitiveModel M]
    {Choose : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hChooseDef : Definable3 M Choose)
    (hChooseUniq : ∀ α ∈ M, ∀ leα ∈ M, ∃! F, F ∈ fsNicePreorders M ∧ Choose α leα F) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      ∀ α ∈ aleph2In M, Choose α (fsIterLe M book α) (apply book α) :=
  (fsFrame M).exists_dynamic_book FSBook.empty_nice hChooseDef fun α hα l hl ↦
    hChooseUniq α (TransitiveModel.trans aleph2In_mem hα) l hl

end TopologyByExample.Forcing
