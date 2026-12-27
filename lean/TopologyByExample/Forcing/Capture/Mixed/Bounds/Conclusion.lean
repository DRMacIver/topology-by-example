/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Cofinality
public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Dense
public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Long
public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Samples

/-!
# Boundedness of the model conditions and dense traces at long limits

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
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

/-- On a supported part of an order the boundedness argument
uses only the relation between model conditions. -/
theorem Supports.traced {P Q : ForcingPoset M.carrier}
    (s : Supports P Q θ K) (hg : IsGeneric Q G)
    (R : ForcingPoset (M.extend Q hg).carrier)
    (U : ForcingPoset (M.extend P (s.cut.generic hg)).carrier)
    (hp : R.P ∈ genericSubmodel Q K G) (hl : R.le ∈ genericSubmodel Q K G)
    (hi : R.P ∩ genericSubmodel Q K G ∈ (M.extend P (s.cut.generic hg)).carrier)
    (hs : R.P ∩ genericSubmodel Q K G ⊆ genericSubmodel P K (part P G))
    (ho : ∀ p ∈ R.P ∩ genericSubmodel Q K G, ∀ q ∈ R.P ∩ genericSubmodel Q K G,
      U.Le p q ↔ R.Le p q) :
    Traced (M.extend P (s.cut.generic hg)).carrier R (genericSubmodel Q K G) := by
  obtain ⟨T, ht, hc, hv⟩ := s.samples hg hi hs
  exact filter_dense (s.knows.lift s.ccc hg) hp hl hi U.le_mem ho ht hc hv

namespace Layout

variable {L : Layout M}

open CaptureNoNew (between)

/-- A horizontal initial segment bounding the model at a long limit
determines truth for all names in the model. -/
theorem Context.supports {hi : i ∈ L.δ} (h : L.Context X) (hd : L.Continuous)
    (hg : IsGeneric (L.hor hi) G) (hl : Limit i) (hn : ¬Short (L.world hg).carrier i)
    (hk : Model M.carrier θ K) (hx : X ⊆ K) (hik : i ∈ K)
    (hj : j ∈ L.δ) (hs : j ⊆ i) (hb : K ∩ i ⊆ j) :
    Supports (L.hor hj) (L.hor hi) θ K :=
  ⟨L.cut hj hi hs, h.ccc hi, h.knows hk hx hi hik, h.horizontal_bound hd hi hl
    (fun hv ↦ hn ((short_iff (h.ccc hi) hg (trans L.mem hi) (L.ord.mem hi)).mpr hv))
      hk hx hik hj hb⟩

/-- The hypotheses for countable trace fusion at every long limit. -/
theorem Context.bounded (h : L.Context X) (hd : L.Continuous) (hi : i ∈ L.δ) :
    L.Bounded X hi := by
  intro G hg hl hn θ K hk hx hik j hj hs hb
  have s := h.supports hd hg hl hn hk hx hik hj hs hb
  have he := h.prefix hg hl hn hk hx hik hj hs hb
  have hv := h.vertical hg hk hx hik hi hik (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) (L.live hg)
  have hu := inter_mem (L.order (s.cut.generic hg)).P_mem
    (genericSubmodel_mem _ hk.elem.1 (s.cut.generic hg))
  have ho := between (L.old_live hg hj hs) (L.live hg) hj hi hs
  rw [L.old_eq] at ho
  have hs' : (L.order hg).P ∩ L.view hg K ⊆ (L.order (s.cut.generic hg)).P := by
    rw [he]
    exact fun _ h ↦ (ZFSet.mem_inter.mp h).1
  refine ⟨he.symm ▸ hu, ?_, s.traced hg (L.order hg) (L.order (s.cut.generic hg))
    hv.points hv.order (he.symm ▸ hu) ?_ ?_⟩
  · rw [L.old_eq]
    exact hs'
  · rw [he]
    exact fun _ h ↦ (ZFSet.mem_inter.mp h).2
  · exact fun _ hp _ hq ↦ (ho.le (hs' hp) (hs' hq)).symm

end Layout

end TopologyByExample.Forcing.CaptureMixed
