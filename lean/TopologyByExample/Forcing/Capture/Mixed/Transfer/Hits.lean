/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Interval

/-!
# Master conditions and intersections with a generic filter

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

/-- A master generic meeting a set in the elementary model meets it there.
The set need not be dense. -/
theorem master_hit (hk : Model V θ K) (hp : P.P ∈ K) (hl : P.le ∈ K)
    (hg : IsGeneric P G) (hm : IsNGenericIn V P K p) (hpg : p ∈ G)
    (ha : A ∈ K) (hh : Hit G A) : Hit G (A ∩ K) := by
  let D := ZFSet.sep (fun q ↦ (∃ a ∈ A, P.Le q a) ∨ ¬∃ a ∈ A, P.Compat q a) P.P
  have hd : D ∈ K :=
    hk.sep hp ((PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).or
      (PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 2 4).and
        (PureDelta0.pair_mem 0 1 4)))).not)
      [A, P.le, P.P] (by simp [ha, hl, hp]) (fun _ _ ↦ Iff.rfl)
  have hv : P.IsDense D := by
    intro q hq
    by_cases h : ∃ a ∈ A, P.Compat q a
    · obtain ⟨a, haa, r, hr, hrq, hra⟩ := h
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hr, Or.inl ⟨_, haa, hra⟩⟩, hrq⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hq, Or.inr h⟩, P.le_refl q hq⟩
  obtain ⟨q, hq, hq'⟩ := generic_meets_dense_inter_submodel P hk.elem.1 (hk.trans hd)
    hd ZFSet.sep_subset hv hm hg hpg
  obtain ⟨hdq, hqk⟩ := ZFSet.mem_inter.mp hq'
  rcases (ZFSet.mem_sep.mp hdq).2 with h | h
  · obtain ⟨a, hak, haa, hqa⟩ := hk.witness ha (PureDelta0.pair_mem 1 0 2)
      [q, P.le] (by simp [hqk, hl]) (P := fun a ↦ P.Le q a) (fun _ _ ↦ Iff.rfl) h
    exact ⟨_, hg.upward hq hqa.mem_right hqa, ZFSet.mem_inter.mpr ⟨haa, hak⟩⟩
  obtain ⟨a, hag, haa⟩ := hh
  obtain ⟨r, hr, hrq, hra⟩ := hg.directed hq hag
  exact (h ⟨_, haa, _, hg.subset hr, hrq, hra⟩).elim

/-- The generic filter criterion for master conditions. -/
theorem master_iff {P : ForcingPoset M.carrier} (hk : K ∈ M.carrier) (hp : p ∈ P.P) :
    IsNGenericIn M.carrier P K p ↔ ∀ G, IsGeneric P G → p ∈ G → Meets P K G := by
  constructor
  · intro h G hg hpg D hd hs hv
    exact generic_meets_dense_inter_submodel P hk (trans hk hd) hd hs hv h hg hpg
  intro h
  refine ⟨hp, fun D hd hs hv q hq ↦ ?_⟩
  obtain ⟨G, hg, hqg⟩ := exists_generic M P hq.mem_left
  obtain ⟨d, hdg, hd'⟩ := h G hg (hg.upward hqg hp hq) D hd hs hv
  obtain ⟨r, hr, hrq, hrd⟩ := hg.directed hqg hdg
  exact ⟨_, hd', _, hg.subset hr, hrq, hrd⟩

/-- Masterhood descends along inclusion of models that have the
same intersection with the order. -/
theorem master_down (h : K ⊆ N) (hs : ∀ x ∈ P.P, x ∈ N → x ∈ K)
    (hp : IsNGenericIn V P N p) : IsNGenericIn V P K p := by
  refine ⟨hp.1, fun D hd hs' hv q hq ↦ ?_⟩
  obtain ⟨d, hd', hq'⟩ := hp.2 D (h hd) hs' hv q hq
  obtain ⟨hdD, hdn⟩ := ZFSet.mem_inter.mp hd'
  exact ⟨_, ZFSet.mem_inter.mpr ⟨hdD, hs _ (hs' hdD) hdn⟩, hq'⟩

end TopologyByExample.Forcing.CaptureMixed
