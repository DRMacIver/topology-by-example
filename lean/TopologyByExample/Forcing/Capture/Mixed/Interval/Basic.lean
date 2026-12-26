/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Transition.Advance

/-!
# The extension form of the interval assertion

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

/-- It suffices to produce one common strengthening below each
eligible prefix condition. -/
theorem interval_of_strengthening (c : Cut P Q)
    (h : ∀ x ∈ Q.P, (∀ K ∈ T, x ∈ K) → ∀ p ∈ masters P T, p ∈ shadow P Q x →
      ∃ q ∈ masters Q T, Q.Le q p ∧ Q.Le q x) : Interval P Q T := by
  intro x hx hk p hp
  obtain ⟨hm, hs⟩ := ZFSet.mem_inter.mp hp
  refine mem_cover.mpr ⟨(mem_masters.mp hm).1, fun u hu hl ↦ ?_⟩
  obtain ⟨q, hq, hqu, hqx⟩ := h x hx hk _ ((masters_value _ _).down hl hm)
    ((c.principal x).down hl hs)
  exact ⟨_, ZFSet.mem_inter.mpr ⟨hq, (below_iff hx).mp (below hqx)⟩,
    _, hqu.mem_left, hqu, .refl hqu.mem_left⟩

/-- Recover an actual master condition from the Boolean assertion. -/
theorem Interval.strengthen (h : Interval P Q T) (hx : x ∈ Q.P)
    (hk : ∀ K ∈ T, x ∈ K) (hm : p ∈ masters P T) (hs : p ∈ shadow P Q x) :
    ∃ q ∈ masters Q T, Q.Le q p ∧ Q.Le q x := by
  have hb := h _ hx hk (ZFSet.mem_inter.mpr ⟨hm, hs⟩)
  have hp := (mem_masters.mp hm).1
  obtain ⟨a, ha, q, _, hqp, hqa⟩ := (mem_cover.mp hb).2 _ hp (.refl hp)
  obtain ⟨ham, has⟩ := ZFSet.mem_inter.mp ha
  obtain ⟨r, _, hrq, hrx⟩ := (mem_shadow.mp has).2 _ hqa.mem_left hqa
  exact ⟨_, (masters_value _ _).down (hrq.trans hqa) ham, hrq.trans hqp, hrx⟩

/-- The assertion for an empty interval. -/
theorem interval_refl (P : ForcingPoset V) (T : ZFSet.{u}) : Interval P P T :=
  fun _ _ _ ↦ into_cover fun _ h ↦ (mem_masters.mp (ZFSet.mem_inter.mp h).1).1

/-- No tower requirements. -/
theorem interval_empty (c : Cut P Q) (he : ¬∃ K, K ∈ T) : Interval P Q T := by
  refine interval_of_strengthening c fun x _ _ p hm hs ↦ ?_
  have hp := (mem_masters.mp hm).1
  obtain ⟨q, hq, hqp, hqx⟩ := (mem_shadow.mp hs).2 _ hp (.refl hp)
  exact ⟨_, mem_masters.mpr ⟨hq, fun K hk ↦ (he ⟨_, hk⟩).elim⟩, hqp, hqx⟩

/-- Membership in the least model of a tower implies membership in every model. -/
theorem first_model (ht : IsChain V θ T) (hne : ∃ K, K ∈ T) :
    ∃ K ∈ T, ∀ N ∈ T, K ⊆ N := by
  obtain ⟨K, hk, hh⟩ := ht.exists_least hne
  refine ⟨_, hk, fun N hn ↦ ?_⟩
  rcases hh N hn with rfl | hw
  · exact fun _ h ↦ h
  exact ht.subset hk hn hw

/-- Models lifted by a ccc forcing form a tower. -/
theorem Layout.Context.lifted {L : Layout M} (h : L.Context X)
    {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G)
    (ht : IsChain M.carrier θ T) (hs : ∀ K ∈ T, X ⊆ K ∧ i ∈ K)
    (he : Lifts (L.hor hi) G T S) : IsChain (L.world hg).carrier θ S := by
  obtain ⟨A, ha, hh⟩ := h.chain hg ht hs
  exact (show A = S from ZFSet.ext fun x ↦ (hh x).trans (he x).symm) ▸ ha

end TopologyByExample.Forcing.CaptureMixed
