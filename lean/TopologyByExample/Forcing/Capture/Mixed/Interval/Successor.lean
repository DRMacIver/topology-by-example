/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Interval.Extend
public import TopologyByExample.Forcing.Capture.Mixed.Interval.Mark
public import TopologyByExample.Forcing.Capture.Mixed.Interval.Transport
public import TopologyByExample.Forcing.Capture.Mixed.Transition.Advance

/-!
# The tower assertion at successor stages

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

namespace Layout

variable {L : Layout M}

/-- At an earlier cut the data of the vertical forcing belong to the model. -/
theorem Context.knows_old (h : L.Context X) {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G)
    (hk : Model M.carrier θ K) (hx : X ⊆ K) (hik : i ∈ K)
    (hj : j ∈ L.δ) (hjk : j ∈ K) (hs : j ⊆ i) :
    Knows (L.old hg hj hs) θ (L.view hg K) :=
  h.vertical hg hk hx hik hj hjk (fun _ hy ↦ ZFSet.mem_insert_of_mem _ (hs hy))
    (L.old_live hg hj hs)

/-- At the current cut the data of the vertical forcing belong to the model. -/
theorem Context.knows_here (h : L.Context X) {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G)
    (hk : Model M.carrier θ K) (hx : X ⊆ K) (hik : i ∈ K) :
    Knows (L.order hg) θ (L.view hg K) :=
  h.vertical hg hk hx hik hi hik (fun _ hy ↦ ZFSet.mem_insert_of_mem _ hy) (L.live hg)

namespace Guided

variable (h : L.Guided X)
include h

/-- The last vertical interval, transported to the new universe. -/
theorem last_interval {hi : i ∈ L.δ} {hj : insert i i ∈ L.δ}
    (hf : L.Preserved hi) (hu : L.Transfer X hj)
    (hg : IsGeneric (L.hor hj) G) (hs : i ⊆ insert i i)
    (ht : IsChain M.carrier θ T) (hk : ∀ K ∈ T, X ⊆ K ∧ insert i i ∈ K ∧ i ∈ K)
    (he : Lifts (L.hor hj) G T S) :
    Interval (L.old hg hi hs) (L.order hg) S := by
  let c := L.cut hi hj hs
  have hg' := c.generic hg
  obtain ⟨R, hr, hm⟩ := h.marked hf _ hg'
  let t := presentAt (L.live hg') R
  have hv := h.lifted hg' ht (fun K hn ↦ ⟨(hk K hn).1, (hk K hn).2.2⟩)
    (lifts_family _ _ _)
  have hd : ∀ N ∈ family (L.hor hi) (part (L.hor hi) G) T,
      Knows (L.order hg') θ N ∧ CaptureLift.Tagged t θ N := by
    intro N hn
    obtain ⟨K, hK, rfl⟩ := (lifts_family _ _ _ _).mp hn
    obtain ⟨hx, hjK, hiK⟩ := hk K hK
    have ha := ht.model K hK
    have hb := h.vertical hg' ha hx hiK hj hjK (fun _ h ↦ h)
      ((L.valid hi).successor (L.live hg') hr)
    exact ⟨h.knows_here hg' ha hx hiK, hb.toModel, h.sub hg' ha hx hiK hjK,
      hb.points, hb.order⟩
  have hw := mark_interval hv hd (L.live hg').normal (hf.quiet hg') hm
  refine hw.transport (c.extension G) (L.old_eq hg hi hs) (next_eq hg hi hs hg' hr)
    (lifts_family _ _ _) he fun K hK ↦ ?_
  obtain ⟨hx, hjK, hiK⟩ := hk K hK
  exact ⟨fun p ↦ ((hu _ hg _ hi hs _ _ (ht.model _ hK) hx hjK hiK).2.2 p).mpr,
    h.transfer_next hj hf _ hg _ _ (ht.model _ hK) hx hjK hiK⟩

/-- The tower law is preserved by the marking successor. -/
theorem tower_successor {hi : i ∈ L.δ} (hj : insert i i ∈ L.δ)
    (hf : L.Preserved hi) (hw : L.TowerLaw X hi)
    (hu : L.Transfer X hi) (hv : L.Transfer X hj) : L.TowerLaw X hj := by
  intro G hg a ha haj θ T S ht hk he
  rcases ((L.ord.mem ha).subset_iff_eq_or_mem (L.ord.mem hj)).mp haj with rfl | h'
  · rw [old_here]
    exact interval_refl _ _
  have hai : a ⊆ i := ((L.ord.mem ha).subset_iff_eq_or_mem (L.ord.mem hi)).mpr
    (ZFSet.mem_insert_iff.mp h')
  have hs : i ⊆ insert i i := fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx
  have hiK := fun K hn ↦ predecessor (ht.model K hn) (L.ord.mem hi) (hk K hn).2.1
  have h₁ := hw.across hg ha hai hs haj hu hv ht
    (fun K hn ↦ ⟨(hk K hn).1, (hk K hn).2.1, hiK K hn, (hk K hn).2.2⟩) he
  have h₂ := h.last_interval hf hv hg hs ht
    (fun K hn ↦ ⟨(hk K hn).1, (hk K hn).2.1, hiK K hn⟩) he
  refine h₁.trans h₂ (between (L.old_live hg ha haj) (L.old_live hg hi hs) ha hi hai)
    (between (L.old_live hg hi hs) (L.live hg) hi hj hs)
    (h.lifted hg ht (fun K hn ↦ ⟨(hk K hn).1, (hk K hn).2.1⟩) he) fun N hn ↦ ?_
  obtain ⟨K, hK, rfl⟩ := (he _).mp hn
  obtain ⟨hx, hjK, haK⟩ := hk K hK
  have hm := ht.model K hK
  exact ⟨h.knows_old hg hm hx hjK ha haK haj, h.knows_old hg hm hx hjK hi (hiK K hK) hs,
    h.knows_here hg hm hx hjK⟩

end Guided

end Layout

end TopologyByExample.Forcing.CaptureMixed
