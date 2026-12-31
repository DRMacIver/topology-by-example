/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Products
public import TopologyByExample.Forcing.TraceForest.DomCCC
import TopologyByExample.Forcing.HereditaryRows.FreeReduction

/-!
# Trimming all the images in one forest

When the embeddings occur in a single earlier model, first bound the
functions controlling the first image vertices for its thin forests.
The resulting restriction works simultaneously for every relevant table.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open FreePoset FreeTower FreeBranches

/-- The relation has partial lifts for all the thin forests with bounded
antichains encoded by tables in `d`. -/
def Covers (V : Set ZFSet.{u}) [TransitiveModel V] (d g T : ZFSet.{u}) : Prop :=
  ∀ x ∈ d, ∀ S ∈ V,
    (∀ a ∈ aleph1In V, ∀ b ∈ aleph1In V,
      ZFSet.pair a b ∈ S ↔ ∃ p ∈ g, ZFSet.pair p (ZFSet.pair a b) ∈ x) →
    Thin V S → (∀ y ∈ aleph1In V, OrderedBelow (aleph1In V) S y) → BoundedAnti V S →
      ∃ e ∈ V, Lift (aleph1In V) S e T

/-- All the parameters of the common restricted forest. -/
def Covered (V : Set ZFSet.{u}) [TransitiveModel V] (d g : ZFSet.{u}) : Prop :=
  ∃ U ∈ V, Thin V U ∧ ∃ F ∈ V, ZFSet.IsFunc (aleph1In V) (aleph1In V) F ∧
    Covers V d g (trim (aleph1In V) (prune (aleph1In V) U) F)

variable {M : CTM.{u}} {Z : Set ZFSet.{u}} [TransitiveModel Z]
  {K : Set ZFSet.{u}} {F d g : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

theorem covered (h : FreeBook.ReceivesEarly M Z K {x | x ∈ d})
    (hg : ∀ p, p ∈ g ↔ p ∈ K) (hw : aleph1In Z = W)
    (hm : F ∈ Z) (hF : ZFSet.IsFunc W W F)
    (hfast : ∀ f ∈ funsIn M.carrier W W, Faster W F f) : Covered Z d g := by
  obtain ⟨P, hp, hk, hs, ho, U, hu, hum, hx⟩ := h
  have hf' : ZFSet.IsFunc (aleph1In Z) (aleph1In Z) F := by rwa [hw]
  refine ⟨U, hu.mem, hu, F, hm, hf', fun x hd S _ hr ht htree ha ↦ ?_⟩
  simp only [hg] at hr
  obtain ⟨hS, e, he, hem⟩ := hx x hd S hr ht
  have h' := embeds_prune hem ht htree
  have ht' := ht.anti hs ho.symm hS
  have ha' := ha.down hs ho.symm
  have hT : prune (aleph1In Z) U ∈ (M.extend _ hk).carrier :=
    prune_mem (ho ▸ aleph1In_mem (M := (M.extend _ hk).carrier)) hum
  obtain ⟨f, hf, hff, hc⟩ := exists_control ht' ha' hT he (h'.of_aleph1_eq ho)
  rw [ho] at hc hff
  refine trim_lift (prune_tree hu) ht (hs he) h' hc hf' ?_
  rw [hw] at hff ⊢
  exact faster_ccc hp hk hF hfast hf hff

end TopologyByExample.Forcing.TraceForest
