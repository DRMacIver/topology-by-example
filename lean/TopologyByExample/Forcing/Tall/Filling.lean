/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FillingAxiom.Relations
public import TopologyByExample.Forcing.MixedIteration.Output
public import TopologyByExample.Forcing.MixedIteration.Preserve
public import TopologyByExample.Forcing.Tall.Test
public import TopologyByExample.Forcing.Tall.Transfer
import TopologyByExample.Forcing.MixedIteration.Posets

/-!
# Long iterations of filling orders

The full relation fills whenever the family does. Thus the fallback in the general
test construction preserves the inductive hypothesis too. At the end pull back every
small filling order to the width and apply the usual filter theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel Filling

variable {N : Set ZFSet.{u}} [TransitiveModel N] {f W : ZFSet.{u}}

/-- The test for a proposed filling order. -/
@[expose] def FillAccept (f W : ZFSet.{u}) (N : Set ZFSet.{u}) (R : ZFSet.{u}) : Prop :=
  Accept N W W R ∧ RelTest f W N R

theorem pulls_filling (hW : W = aleph1In N) (hf : IsFunction f) :
    Pulls N W (FillAccept f W N) (fun Q ↦ FillsRel N W f Q.P Q.le) := by
  subst W
  intro Q h R π hπ hπf hπ0 hπs hr
  exact ⟨pulls_accept Q (hasCCC_of_fillsRel hf h) R π hπ hπf hπ0 hπs hr,
    (relTest_iff aleph1In_mem).mpr (h.pullback aleph1In_mem aleph1In_mem hπ hπf hπs hr)⟩

theorem pulls_filling_sigma (hW : W = aleph1In N) (hf : IsFunction f) (h : Fills N W f) :
    Pulls N W (FillAccept f W N) (IsSigmaCentredIn N) := by
  subst W
  exact fun Q hc ↦ pulls_filling rfl hf Q (fillsRel_of_isSigmaCentredIn h hc)

variable {M : CTM.{u}} {I : FSFrame M.carrier} {book raw : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}

theorem reflects_filling (hl : Long I) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    Reflects I hb hbf hG (FillAccept f I.W) :=
  reflects_test (A := RelTest f I.W) hl hG fun hs h ↦ h.anti hs

/-- The family fills at every stage, including the final one. -/
theorem TestBook.fills [I.AllPreorders] (b : TestBook I (RelTest f I.W) hb hbf raw)
    (hW : I.W = aleph1In M.carrier) (hf : f ∈ M.carrier) (h : Fills M.carrier I.W f)
    {α} {hα : α ∈ insert I.L I.L} {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) G) :
    Fills (M.extend _ hG).carrier I.W f := by
  rw [hW] at h ⊢
  refine I.fills hα (b.policy hW).all_ccc hG hf h fun β hβ _ _ K hK hk ↦ ?_
  have ho : I.W ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem I.W_mem
  have hfull := (relTest_iff ho).mpr (fillsRel_full ho ho I.zero (hW ▸ hk))
  have ha := (relTest_iff ho).mp (((b β hβ).2 K hK).passes nameValue_subset hfull)
  rw [hW] at ha ⊢
  exact ha

/-- The only further requirement is that proposals occur arbitrarily late. -/
theorem TestBook.filterProperty [I.AllPreorders] (b : TestBook I (RelTest f I.W) hb hbf raw)
    (hW : I.W = aleph1In M.carrier) (hl : Long I) (hf : f ∈ M.carrier) (hfi : IsFunction f)
    (h : Fills M.carrier I.W f) (hrec : Recurs I.W f)
    (hhit : ∀ F ∈ I.names, ∀ β ∈ I.L, ∃ α ∈ I.L, β ∈ α ∧ apply raw α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    FilterProperty (M.extend _ hG) f := by
  have hp := b.policy hW
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hw := hW.trans (ccc_aleph1In_eq M _ hp.ccc hG).symm
  have hm := (hp.rowsAt hl hhit hG (reflects_filling hl hG)).meetAt (hs I.W_mem) I.zero
    (pulls_filling hw hfi)
  refine filterProperty_of_filters (hs hf) hfi (hw ▸ hrec) (hw ▸ b.fills hW hf h hG) ?_
  rw [← hw]
  exact fun _ hQ hR ↦ hm.hasFiltersFor hR hQ

end TopologyByExample.Forcing.Tall
