/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Bundle
public import TopologyByExample.Forcing.TreeNormality.UnpredictableModel

/-!
# Fusion at stationary heights in the final model

Translate closure under functions to club stationarity. Then put
the dense choice and bound functions in a model whose height lies
in the prescribed stationary set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit NoNewReals

theorem stationary {V : Set ZFSet.{u}} [TransitiveModel V] {E : ZFSet.{u}}
    (he : E ⊆ aleph1In V) (hs : CoherentNormality.Stationary V (aleph1In V) E) :
    IsStationaryIn V E := by
  refine ⟨he, fun C hC hc ↦ ?_⟩
  obtain ⟨f, hf, hff, hch⟩ := exists_selector_of_definable
    (aleph1In_mem (M := V)) aleph1In_mem
    (P := fun a b ↦ b ∈ C ∧ a ∈ b) (by zfdef) fun a ha ↦ by
      obtain ⟨b, hb, h⟩ := hc.2.1 _ ha
      exact ⟨b, hc.1 hb, hb, h⟩
  obtain ⟨e, h1, he, ⟨b, _, hb⟩, hu⟩ := hs _ hf hff
  refine ⟨e, he, hc.2.2 _ h1 (fun h ↦ ZFSet.notMem_empty b (h ▸ hb)) (fun a ha ↦ ?_)⟩
  have ha' := isOrdinal_aleph1In.subset_of_mem h1 ha
  exact ⟨_, (hch _ ha').1, (hch _ ha').2,
    hu a ha _ (apply_mem_codomain hff ha') (pair_apply_mem_of_isFunc hff ha')⟩

variable {M : CTM.{u}} {D : Edges.{u}} {B a p E : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem Run.bundle (h : Run M D B) (hG : IsGeneric h.order G) (ha : a ∈ aleph2In M.carrier)
    (hp : p ∈ G) (hs : IsStationaryIn (M.extend _ hG).carrier E)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ (M.extend _ hG).carrier) :
    ∃ θ K U, Bundle h hG a p θ K U ∧ Model.height (M.extend _ hG).carrier K ∈ E ∧
      ∀ x ∈ l, x ∈ K := by
  have hm : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hf := h.free hG ha hp
  obtain ⟨F, hF⟩ := hf.offers
  obtain ⟨H, hH⟩ := hf.heights hF
  obtain ⟨θ, K, hK, he, hk⟩ := exists_model_height_list hs
    (p :: F :: H :: h.tail G a p :: fillTable M.carrier (aleph2In M.carrier) h.order.P :: l)
    (by
      simp only [List.forall_mem_cons]
      exact ⟨hm (trans h.order.P_mem (hG.subset hp)), hF.mem, hH.mem, hf.mem,
        hm (fillTable_mem aleph2In_mem h.order.P_mem), hl⟩)
  simp only [List.forall_mem_cons] at hk
  obtain ⟨hpk, hfk, hhk, hq, ht, hl'⟩ := hk
  obtain ⟨U, hu⟩ := hf.fusion (h.last_valid hG) hF hH hK hfk hhk hq
    (ZFSet.mem_inter.mpr ⟨h.start_tail hG ha hp, hpk⟩)
  exact ⟨θ, K, U, ⟨ha, hK, hq, ht, hu⟩, he, hl'⟩

end TopologyByExample.Forcing.VariableLadders
