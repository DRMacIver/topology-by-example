/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Earlier

/-!
# Transport along the horizontal forcing

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages
open NoNewReals (IsChain)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

open CaptureNoNew

/-- Transport an interval by checking just the endpoints and the
two directions of masterhood that are used. -/
theorem Interval.transport (h : Interval P Q T)
    {P' Q' : ForcingPoset W} {U U' : ForcingPoset M.carrier}
    (hh : V ⊆ W) (hp : P' = later P hh) (hq : Q' = later Q hh)
    (he : Lifts U G A T) (he' : Lifts U' J A S)
    (ht : ∀ K ∈ A,
      (∀ p, IsNGenericIn W P' (genericSubmodel U' K J) p →
        IsNGenericIn W P' (genericSubmodel U K G) p) ∧
      (∀ x ∈ Q'.P, x ∈ genericSubmodel U' K J → x ∈ genericSubmodel U K G) ∧
      ∀ q, IsNGenericIn W Q' (genericSubmodel U K G) q →
        IsNGenericIn W Q' (genericSubmodel U' K J) q) :
    Interval P' Q' S := by
  subst P' Q'
  intro x hx hx' p hv
  obtain ⟨hm, hs⟩ := ZFSet.mem_inter.mp hv
  obtain ⟨hp, hh'⟩ := mem_masters.mp hm
  have hm' : p ∈ masters P T := by
    refine mem_masters.mpr ⟨hp, fun N hn ↦ ?_⟩
    obtain ⟨K, hk, rfl⟩ := (he _).mp hn
    exact (ht K hk).1 _ (hh' _ ((he' _).mpr ⟨_, hk, rfl⟩))
  have hk : ∀ N ∈ T, x ∈ N := by
    intro N hn
    obtain ⟨K, hk, rfl⟩ := (he _).mp hn
    exact (ht K hk).2.1 _ hx (hx' _ ((he' _).mpr ⟨_, hk, rfl⟩))
  refine cover_mono (later P hh) (later Q hh)
    (A := masters Q T ∩ shadow Q Q x) ?_ (h _ hx hk (ZFSet.mem_inter.mpr ⟨hm', hs⟩))
  intro q hq
  obtain ⟨ha, hb⟩ := ZFSet.mem_inter.mp hq
  obtain ⟨hc, hd⟩ := mem_masters.mp ha
  refine ZFSet.mem_inter.mpr ⟨mem_masters.mpr ⟨hc, fun N hn ↦ ?_⟩, hb⟩
  obtain ⟨K, hk, rfl⟩ := (he' _).mp hn
  exact (ht K hk).2.2 _ (hd _ ((he _).mpr ⟨_, hk, rfl⟩))

namespace Layout

variable {L : Layout M}

/-- Earlier intervals hold with the later reading of every model.
For the left endpoint compare both readings to the original one. -/
theorem TowerLaw.across {hj : j ∈ L.δ} (h : L.TowerLaw X hj)
    {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G) (ha : a ∈ L.δ)
    (haj : a ⊆ j) (hji : j ⊆ i) (hai : a ⊆ i)
    (hj' : L.Transfer X hj) (hi' : L.Transfer X hi)
    (ht : IsChain M.carrier θ T) (hs : ∀ K ∈ T, X ⊆ K ∧ i ∈ K ∧ j ∈ K ∧ a ∈ K)
    (he : Lifts (L.hor hi) G T S) :
    Interval (L.old hg ha hai) (L.old hg hj hji) S := by
  let c := L.cut hj hi hji
  have hg' := c.generic hg
  have hv := h _ hg' _ ha haj _ _ _ ht
    (fun K hk ↦ ⟨(hs K hk).1, (hs K hk).2.2⟩) (lifts_family _ _ T)
  refine hv.transport (c.extension G) (old_before hg ha hj haj hji hai)
    (L.old_eq hg hj hji) (lifts_family _ _ T) he fun K hk ↦ ?_
  obtain ⟨hx, hiK, hjK, haK⟩ := hs K hk
  have hm := ht.model K hk
  obtain ⟨-, hf, hu⟩ := hi' G hg _ hj hji _ K hm hx hiK hjK
  refine ⟨fun p hp ↦ ?_, hf, fun q ↦ (hu q).mp⟩
  have h₁ := (hi' G hg _ ha hai _ K hm hx hiK haK).2.2 p
  have h₂ := (hj' _ hg' _ ha haj _ K hm hx hjK haK).2.2 p
  have h₃ := h₁.mpr hp
  rw [old_before hg ha hj haj hji hai] at h₃ ⊢
  change IsNGenericIn _ _ (genericSubmodel _ _ (part _ (part _ G))) _ ↔ _ at h₂
  rw [(L.cut ha hj haj).part_part] at h₂
  exact h₂.mp h₃

end Layout

end TopologyByExample.Forcing.CaptureMixed
