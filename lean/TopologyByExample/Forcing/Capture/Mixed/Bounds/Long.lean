/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Index
public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Table
public import TopologyByExample.Forcing.Capture.Mixed.Context.Sources
public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Earlier

/-!
# Conditions of a model at a limit of uncountable cofinality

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

open CaptureNoNew (between)

/-- At a long limit the horizontal forcing is the direct union. -/
def Continuous (L : Layout M) :=
  ∀ i, ∀ hi : i ∈ L.δ, Limit i → ¬Short M.carrier i →
    ∀ p ∈ (L.hor hi).P, ∃ j, ∃ hj : j ∈ i, p ∈ (L.hor (L.ord.mem_trans hj hi)).P

/-- At a long limit the vertical forcing is the direct union. -/
theorem direct {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G)
    (hl : Limit i) (hn : ¬Short (L.world hg).carrier i) (hp : p ∈ (L.order hg).P) :
    ∃ j, ∃ hj : j ∈ i,
      p ∈ (L.old hg (L.ord.mem_trans hj hi) ((L.ord.mem hi).subset_of_mem hj)).P := by
  let s := earlier hg (fun _ _ ↦ L.valid _)
  have h : L.order hg = s.result hl.1 (cut_mem hg) :=
    record_inj ((L.live hg).code.symm.trans
      (at_limit hg hl fun _ _ ↦ L.valid _).code)
  rw [h, s.result_long _ _ hn] at hp
  obtain ⟨j, hj, hp'⟩ := s.points.mp hp
  refine ⟨_, hj, ?_⟩
  have he := (L.previous_value (L.empty hg) hj).trans
    (L.old_live hg (L.ord.mem_trans hj hi) ((L.ord.mem hi).subset_of_mem hj)).code
  rwa [← record_inj ((s.code hj).symm.trans he)]

/-- A cut bounding the model indices contains all the horizontal
conditions belonging to the model. -/
theorem Context.horizontal_bound (h : L.Context X) (hd : L.Continuous)
    (hi : i ∈ L.δ) (hl : Limit i) (hn : ¬Short M.carrier i)
    (hk : Model M.carrier θ K) (hx : X ⊆ K) (hik : i ∈ K)
    (hj : j ∈ L.δ) (hs : K ∩ i ⊆ j) :
    ∀ p ∈ (L.hor hi).P, p ∈ K → p ∈ (L.hor hj).P := by
  intro p hp hpk
  obtain ⟨a, hak, ha, hv⟩ := find_index hk (h.tables hx).2.1 hpk hik
    (fun _ ha ↦ L.hor (L.ord.mem_trans ha hi)) (fun _ ha ↦ L.read (L.ord.mem_trans ha hi))
    (hd i hi hl hn p hp)
  exact (L.cut (L.ord.mem_trans ha hi) hj
    ((L.ord.mem hj).subset_of_mem (hs (ZFSet.mem_inter.mpr ⟨hak, ha⟩)))).sub hv

/-- Vertical conditions in the model occur at earlier model cuts. -/
theorem Context.earlier {hi : i ∈ L.δ} (h : L.Context X) (hg : IsGeneric (L.hor hi) G)
    (hl : Limit i) (hn : ¬Short (L.world hg).carrier i)
    (hk : Model M.carrier θ K) (hx : X ⊆ K) (hik : i ∈ K)
    (hp : p ∈ (L.order hg).P) (hpk : p ∈ L.view hg K) :
    ∃ j ∈ K, ∃ hj : j ∈ i,
      p ∈ (L.old hg (L.ord.mem_trans hj hi) ((L.ord.mem hi).subset_of_mem hj)).P := by
  obtain ⟨a, hak, ha, hv⟩ := find_index (h.model hg hk hx hik) (h.previous hg hk hx hik)
    hpk (h.sub hg hk hx hik hik)
    (fun _ ha ↦ L.old hg (L.ord.mem_trans ha hi) ((L.ord.mem hi).subset_of_mem ha))
    (fun _ ha ↦ (L.previous_value (L.empty hg) ha).trans (L.old_live hg _ _).code)
    (direct hg hl hn hp)
  exact ⟨_, (h.knows hk hx hi hik).old (h.ccc hi) hg hik hak ha, ha, hv⟩

/-- All model conditions at the limit have names in the smaller forcing.
The bounding index itself need not belong to the model. -/
theorem Context.prefix {hi : i ∈ L.δ} (h : L.Context X) (hg : IsGeneric (L.hor hi) G)
    (hl : Limit i) (hn : ¬Short (L.world hg).carrier i)
    (hk : Model M.carrier θ K) (hx : X ⊆ K) (hik : i ∈ K)
    (hj : j ∈ L.δ) (hs : j ⊆ i) (hb : K ∩ i ⊆ j) :
    (L.order hg).P ∩ L.view hg K =
      (L.order ((L.cut hj hi hs).generic hg)).P ∩
        genericSubmodel (L.hor hj) K (part (L.hor hj) G) := by
  rw [show (L.order ((L.cut hj hi hs).generic hg)).P = (L.old hg hj hs).P by
    rw [L.old_eq]; rfl]
  ext p
  rw [ZFSet.mem_inter, ZFSet.mem_inter]
  refine ⟨fun ⟨hp, hpk⟩ ↦ ?_, fun ⟨hp, hpk⟩ ↦
    ⟨(between (L.old_live hg hj hs) (L.live hg) hj hi hs).sub hp, view_sub (L.cut hj hi hs) hg hpk⟩⟩
  obtain ⟨a, hak, ha, hv⟩ := h.earlier hg hl hn hk hx hik hp hpk
  have ha' := L.ord.mem_trans ha hi
  have hs' := (L.ord.mem hi).subset_of_mem ha
  have hab := (L.ord.mem hj).subset_of_mem (hb (ZFSet.mem_inter.mpr ⟨hak, ha⟩))
  refine ⟨(between (L.old_live hg ha' hs') (L.old_live hg hj hs) ha' hj hab).sub hv, ?_⟩
  have c := L.cut ha' hi hs'
  have hu := h.vertical (c.generic hg) hk hx hak ha' hak
    (fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz) (L.live (c.generic hg))
  rw [L.old_eq] at hv
  have hr := old_values c (h.knows hk hx hi hik) (h.ccc hi) hg hu.points hpk hv
  have hw := view_sub (L.cut ha' hj hab) ((L.cut hj hi hs).generic hg) (K := K)
  rw [(L.cut ha' hj hab).part_part] at hw
  exact hw hr

end Layout

end TopologyByExample.Forcing.CaptureMixed
