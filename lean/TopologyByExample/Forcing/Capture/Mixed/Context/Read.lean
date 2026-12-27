/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Context.Relations
public import TopologyByExample.Forcing.Capture.Mixed.Context.Sources

/-!
# Reading a later dense set at an earlier stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}


namespace Layout

variable {L : Layout M}

/-- Codes for later subsets of a vertical order can be chosen in the
earlier lifted elementary model. This includes the successor order formed
just before a horizontal step. -/
theorem Access.read {hi : i ∈ L.δ} (h : L.Access X)
    (hg : IsGeneric (L.hor hi) G) (hk : Model M.carrier θ K) (hx : X ⊆ K) (hik : i ∈ K)
    (hj : j ∈ L.δ) (hjk : j ∈ K) (hs : j ⊆ i)
    (hl : l ∈ L.δ) (hlk : l ∈ K) (hlj : l ⊆ insert j j)
    {P : ForcingPoset (L.world ((L.cut hj hi hs).generic hg)).carrier}
    (hp : L.Live (part (L.hor hj) G) l P) (hd : D ∈ L.view hg K) :
    let N := genericSubmodel (L.hor hj) K (part (L.hor hj) G)
    ∃ A ∈ N, ∃ E ∈ N, ∃ F ∈ N, Represents P.P D A E F (genericSet (L.hor hi) G) := by
  obtain ⟨α, hα, hr⟩ := h.space
  have c := L.cut hj hi hs
  have hn := h.knows hk hx hj hjk
  have hm := h.knows hk hx hi hik
  have hjg := c.generic hg
  have he : L.code l ∈ K := L.name_at hl ▸ model_apply hk (h.tables hx).2.2.2 hlk
  obtain ⟨b, hb, hb', hv, hrb⟩ :=
    hn.first (h.ccc hj) hjg he (L.name_before hj hl hlj) hp.code
  have ha := model_dom_mem hk hb
  obtain ⟨F, hf, hf'⟩ := hn.evaluation hjg ha (component hb')
  have hn' : IsName (L.hor hi).P b := (CaptureStages.lift (G := G) c hb').1
  have hv' : val G b = P.P := (CaptureStages.lift c hb').2.symm.trans hv
  have hvs : dom b ⊆ vStageIn M.carrier α := by
    intro t ht
    have hmem : ZFSet.pair l (L.code l) ∈ L.names := mem_wfRecGraph.mpr ⟨_, hl, rfl⟩
    exact (mem_vStageIn_iff hα.mem hα.ord).mpr ⟨trans (hk.trans ha) ht,
      (rank_lt_of_mem_dom ht).trans (hrb.trans ((rank_lt_of_pair_mem_right hmem).trans hα.names))⟩
  have hvs' : (L.hor hi).P ⊆ vStageIn M.carrier α := fun _ hy ↦
    (mem_vStageIn_iff hα.mem hα.ord).mpr ⟨trans (L.hor hi).P_mem hy,
      (ZFSet.rank_lt_of_mem hy).trans (hα.hor hi)⟩
  have hi' : P.P ∈ L.view hg K :=
    (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_, hb, hn', hv'⟩
  have hf'' (a) (hu : a ∈ dom b) (y) : ZFSet.pair a y ∈ F ↔ val G a = y := by
    rw [hf' a hu, (CaptureStages.lift c (component hb' _ hu)).2]
  have hu (x) (hs : x ∈ P.P) : ∃ a ∈ dom b, val G a = x := by
    obtain ⟨a, p, ht, -, rfl⟩ := mem_val.mp (hv'.symm ▸ hs : x ∈ val G b)
    exact ⟨_, mem_dom.mpr ⟨_, ht⟩, rfl⟩
  obtain ⟨E, he', ht⟩ := hm.represent (h.ccc hi) hg ha (component hn') hα.mem
    (hx hr) hvs hvs' hf'' hu hi' hd (view_sub c hg hf)
  exact ⟨_, hn.sub hjg ha, _, hn.sub hjg he', _, hf, ht⟩

end Layout

end TopologyByExample.Forcing.CaptureMixed
