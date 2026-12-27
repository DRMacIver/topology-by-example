/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Context.Read
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Reflection

/-!
# Transport of master conditions across a horizontal quotient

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


namespace Layout

variable {L : Layout M}

/-- Commuting the two generics lifts master conditions to the
larger elementary model without changing the set of conditions in it. -/
theorem Access.across {hi : i ∈ L.δ} (h : L.Access X)
    (hg : IsGeneric (L.hor hi) G) (hk : Model M.carrier θ K) (hx : X ⊆ K) (hik : i ∈ K)
    (hj : j ∈ L.δ) (hjk : j ∈ K) (hs : j ⊆ i)
    (hl : l ∈ L.δ) (hlk : l ∈ K) (hlj : l ⊆ insert j j)
    {P : ForcingPoset (L.world ((L.cut hj hi hs).generic hg)).carrier}
    (hp : L.Live (part (L.hor hj) G) l P)
    (h₁ : PreservesOne P) (hc : Keeps P (quotient (L.cut hj hi hs) ((L.cut hj hi hs).generic hg))) :
    let N := genericSubmodel (L.hor hj) K (part (L.hor hj) G)
    let N' := L.view hg K
    let R := later P (W := (L.world hg).carrier) ((L.cut hj hi hs).extension G)
    (∀ p ∈ P.P, p ∈ N' → p ∈ N) ∧
      ∀ p, IsNGenericIn (L.world hg).carrier R N p ↔ IsNGenericIn (L.world hg).carrier R N' p := by
  have c := L.cut hj hi hs
  have hq := h.knows hk hx hi hik
  have hu := h.knows hk hx hj hjk
  have hv := h.vertical (c.generic hg) hk hx hjk hl hlk hlj hp
  have hsub := view_sub (K := K) c hg
  have hold (p) (ha : p ∈ P.P) (hb : p ∈ L.view hg K) :=
    old_values c hq (h.ccc hi) hg hv.points hb ha
  obtain ⟨hz, hz'⟩ := hu.quotient_data hq c (h.ccc hj) (c.generic hg)
  refine ⟨hold, fun p ↦ ⟨?_, master_down hsub hold⟩⟩
  intro hm
  refine (master_iff (h.model hg hk hx hik).elem.1 hm.1).mpr ?_
  intro J hJ hpJ D hd _ hd'
  obtain ⟨A, ha, E, he, F, hf, hr⟩ := h.read hg hk hx hik hj hjk hs hl hlk hlj hp hd
  obtain ⟨hj₀, hq'⟩ := commute_quotient c hg (R := P) hJ
  obtain ⟨d, hdJ, hdK⟩ := hv.meet h₁ hc hz hz' hj₀ hm hpJ hq' (fun _ ↦ mem_genericSet hg.subset)
    ha he hf hr (hJ.meets_dense D ((h.model hg hk hx hik).trans hd) hd')
  obtain ⟨he', hK⟩ := ZFSet.mem_inter.mp hdK
  exact ⟨_, hdJ, ZFSet.mem_inter.mpr ⟨he', hsub hK⟩⟩

/-- Comparison at a proper earlier cut suffices. At the same cut the
two lifts coincide. -/
theorem Access.transfer {hi : i ∈ L.δ} (h : L.Access X)
    (hc : ∀ G, ∀ hg : IsGeneric (L.hor hi) G, ∀ j, ∀ hj : j ∈ L.δ, ∀ hj' : j ∈ i,
      let c := L.cut hj hi ((L.ord.mem hi).subset_of_mem hj')
      let hg' := c.generic hg
      PreservesOne (L.order hg') ∧ Keeps (L.order hg') (quotient c hg')) :
    L.Transfer X hi := by
  intro G hg j hj hs θ K hk hx hik hjk
  rcases ((L.ord.mem hj).subset_iff_eq_or_mem (L.ord.mem hi)).mp hs with rfl | hj'
  · dsimp only
    rw [part_self hg.toIsFilter]
    exact ⟨fun _ h ↦ h, fun _ _ h ↦ h, fun _ ↦ Iff.rfl⟩
  obtain ⟨h₁, hq⟩ := hc _ hg j hj hj'
  refine ⟨view_sub (L.cut hj hi hs) hg, ?_⟩
  rw [L.old_eq hg hj hs]
  exact h.across hg hk hx hik hj hjk hs hj hjk (fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz)
    (L.live ((L.cut hj hi hs).generic hg)) h₁ hq

/-- At a successor cut the new order was formed in the preceding
universe. Apply the same argument to that order. -/
theorem Access.transferNext {hj : j ∈ L.δ} {hi : insert j j ∈ L.δ} (h : L.Access X)
    (hc : ∀ G, ∀ hg : IsGeneric (L.hor hi) G,
      let c := L.cut hj hi (fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz)
      let hg' := c.generic hg
      ∃ P : ForcingPoset (L.world hg').carrier,
        L.Live (part (L.hor hj) G) (insert j j) P ∧
          PreservesOne P ∧ Keeps P (quotient c hg')) :
    L.TransferNext X hj hi := by
  intro G hg θ K hk hx hik hjk
  obtain ⟨P, hp, h₁, hq⟩ := hc _ hg
  have hs : j ⊆ insert j j := fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz
  have c := L.cut hj hi hs
  have he : L.order hg = later P (W := (L.world hg).carrier) (c.extension G) :=
    record_inj ((L.live hg).code.symm.trans
      ((CaptureStages.lift c ((L.next_code hj).name (L.code_mem hi))).2.symm.trans hp.code))
  have hv := h.across hg hk hx hik hj hjk hs hi hik (fun _ hz ↦ hz) hp h₁ hq
  dsimp only
  rw [he]
  exact ⟨hv.1, fun p ↦ (hv.2 p).mp⟩

end Layout

end TopologyByExample.Forcing.CaptureMixed
