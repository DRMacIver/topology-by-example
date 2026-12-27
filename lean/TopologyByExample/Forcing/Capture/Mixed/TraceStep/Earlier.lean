/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Bundle
public import TopologyByExample.Forcing.Capture.Mixed.Uniform.Transfer

/-!
# Changing the horizontal universe

Order data at earlier cuts is unchanged. The transfer hypothesis
also preserves the Boolean value of masterhood for each member of a
segment, even though the models in that segment have grown.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open NoNewReals (Tower)
open NoNewReals.Tower (seg mem_seg)

variable {Λ : Layout M}

open CaptureStages

/-- An earlier live stage embeds completely into a later live stage
in the same universe. -/
theorem between (h : Λ.Live G a P) (h' : Λ.Live G i Q)
    (ha : a ∈ Λ.δ) (hi : i ∈ Λ.δ) (hai : a ⊆ i) : Cut P Q := by
  rcases ((Λ.ord.mem ha).subset_iff_eq_or_mem (Λ.ord.mem hi)).mp hai with rfl | he
  · rw [record_inj (h.code.symm.trans h'.code)]
    exact Cut.refl _
  exact h'.cut he h.code

/-- At the current cut the old and original readings agree. -/
theorem old_here {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G) (hs : i ⊆ i) :
    Λ.old hg hi hs = Λ.order hg :=
  record_inj ((Λ.old_live hg hi hs).code.symm.trans (Λ.live hg).code)

/-- Order data two cuts back can be retrieved through the intermediate cut. -/
theorem old_before {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G)
    (ha : a ∈ Λ.δ) (hb : b ∈ Λ.δ) (hab : a ⊆ b) (hbi : b ⊆ i) (hai : a ⊆ i) :
    Λ.old hg ha hai = later (W := (Λ.world hg).carrier)
      (Λ.old ((Λ.cut hb hi hbi).generic hg) ha hab) ((Λ.cut hb hi hbi).extension G) := by
  have he : val G (Λ.code a) = val (part (Λ.hor hb) G) (Λ.code a) := by
    rw [← Λ.value ha hb hab (part (Λ.hor hb) G), (Λ.cut ha hb hab).part_part,
      Λ.value ha hi hai]
  exact record_inj ((Λ.old_live hg ha hai).code.symm.trans
    (he.trans (Λ.old_live ((Λ.cut hb hi hbi).generic hg) ha hab).code))

/-- The base model has the data of the two indicated orders. -/
theorem equipped (hx : Λ.Context X) {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G)
    (hm : Model M.carrier θ K) (hs : X ⊆ K) (hik : i ∈ K) (ha : a ∈ Λ.δ)
    (hak : a ∈ K) (hai : a ⊆ i) : Equipped (Λ.old hg ha hai) (Λ.order hg) θ (Λ.view hg K) := by
  obtain ⟨hp, hl, -⟩ := hx.data hg hm hs hik ha hak (fun _ h ↦ ZFSet.mem_insert_of_mem _ (hai h))
    (Λ.old_live hg ha hai)
  obtain ⟨hq, hr, -⟩ := hx.data hg hm hs hik hi hik (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
    (Λ.live hg)
  exact ⟨hx.model hg hm hs hik, hp, hl, hq, hr⟩

/-- Transfer of each individual masterhood requirement implies
equality of the two regular open sets. -/
theorem same_masters {P₁ P₂ : ForcingPoset M.carrier}
    (hs : ∀ N ∈ T, ∀ p,
      IsNGenericIn V P (genericSubmodel P₁ N J) p ↔
        IsNGenericIn V P (genericSubmodel P₂ N G) p) :
    masters P (family P₁ J T) = masters P (family P₂ G T) := by
  ext p
  rw [mem_masters, mem_masters]
  refine and_congr_right fun _ ↦ ⟨fun h _ hn ↦ ?_, fun h _ hn ↦ ?_⟩
  · obtain ⟨N, hv, rfl⟩ := (lifts_family _ _ _ _).mp hn
    exact (hs _ hv _).mp (h _ ((lifts_family _ _ _ _).mpr ⟨_, hv, rfl⟩))
  obtain ⟨N, hv, rfl⟩ := (lifts_family _ _ _ _).mp hn
  exact (hs _ hv _).mpr (h _ ((lifts_family _ _ _ _).mpr ⟨_, hv, rfl⟩))

namespace Bundle

variable (h : Bundle Λ X θ θ' K n) {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G)
  (ht : Λ.Transfer X hi)

include h ht

/-- The segment may be lifted at either cut when computing the event
for an earlier trace. -/
theorem same_event (ha : a ∈ Λ.δ) (hak : a ∈ K) (hik : i ∈ K)
    (hai : a ⊆ i) (b j g : ZFSet.{u}) :
    event (Λ.old hg ha hai) (window (Λ.hor ha) (part (Λ.hor ha) G) n b j) g =
      event (Λ.old hg ha hai) (window (Λ.hor hi) G n b j) g := by
  unfold event
  refine congrArg (· ∩ bounds _ _) (same_masters fun N hn ↦ ?_)
  obtain ⟨hs, he⟩ := h.member hn
  obtain ⟨k, -, -, hv⟩ := mem_seg.mp hn
  exact (ht _ hg _ ha hai _ _ (h.tower.model _ _ hv) hs (he hik) (he hak)).2.2

/-- Traces on earlier orders can be used at the later model. -/
theorem old_trace (ha : a ∈ Λ.δ) (hak : a ∈ K) (hik : i ∈ K) (hai : a ⊆ i)
    (hj : IsGeneric (Λ.hor ha) (part (Λ.hor ha) G))
    (hs : Trace (Λ.order hj) (Λ.view hj K) g)
    (hb : ∃ p, p ∈ bounds (Λ.order hj) g) :
    Trace (Λ.old hg ha hai) (Λ.view hg K) g := by
  obtain ⟨hp, hl, -⟩ := h.base.data hj h.model h.sub hak ha hak
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) (Λ.live hj)
  obtain ⟨hu, hd, hm⟩ := ht G hg _ ha hai _ _ h.model h.sub hik hak
  rw [Λ.old_eq hg ha hai] at hd hm ⊢
  exact (hs.transfer (h.lift_model hj hak) hp hl hu hd (fun p ↦ (hm p).mp) hb).later _

end Bundle

end TopologyByExample.Forcing.CaptureNoNew
