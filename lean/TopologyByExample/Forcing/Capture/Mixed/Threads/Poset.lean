/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Mixed.Threads.Meet
public import TopologyByExample.Forcing.Capture.Mixed.Threads.Decode

/-!
# The inverse limit order and its earlier complete suborders

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureThreads

open TransitiveModel CaptureCuts

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

/-- The order of nonempty threads, before adjoining the old representatives. -/
def threads (P : ForcingPoset V) (D : ZFSet.{u}) :=
  ZFSet.sep (fun X ↦ P.one ∈ X ∧
    (∀ p ∈ X, ∀ q ∈ P.P, P.Le p q → q ∈ X) ∧ ∀ A ∈ D, Stable P A X) (powersetIn V P.P)

/-- The condition predicate, with the set-existence clauses included. -/
theorem mem_threads : X ∈ threads P D ↔ Thread P D X := by
  rw [threads, ZFSet.mem_sep, mem_powersetIn P.P_mem]
  refine ⟨fun ⟨⟨hv, hs⟩, ho, hu, ht⟩ ↦
    ⟨hv, hs, ho, fun _ _ hl hp ↦ hu _ hp _ hl.mem_right hl, ht⟩, fun hx ↦
    ⟨⟨hx.mem, hx.sub⟩, hx.one, fun _ hp _ _ hl ↦ hx.up hl hp, hx.stable⟩⟩

/-- The inverse limit exists in the current universe. -/
theorem threads_mem (P : ForcingPoset V) (hd : D ∈ V) : threads P D ∈ V := by
  have hp := P.P_mem
  have ho := P.one_mem
  unfold threads Stable
  exact sep_mem_of_definable (by zfdef [definable_le P]) (powersetIn_mem hp)

namespace System

variable (s : System P D)
include s

/-- The top thread. -/
theorem top : Thread P D P.P := by
  have ht := s.principal P.one_mem_P
  rwa [principal_top] at ht

/-- The inverse limit, ordered by inclusion of the families of possible conditions. -/
def limit : ForcingPoset V where
  P := threads P D
  le := ZFSet.pairSep (· ⊆ ·) (threads P D) (threads P D)
  one := P.P
  P_mem := threads_mem P s.mem
  le_mem := pairSep_mem (by zfdef) (threads_mem P s.mem) (threads_mem P s.mem)
  one_mem := P.P_mem
  one_mem_P := mem_threads.mpr s.top
  le_subset := Filling.pairSep_subset
  le_refl := fun _ hx ↦ Filling.pair_mem_pairSep.mpr ⟨hx, hx, fun _ hr ↦ hr⟩
  le_trans := by
    intro p q r hv hw
    obtain ⟨hp, -, hs⟩ := Filling.pair_mem_pairSep.mp hv
    obtain ⟨-, hr, ht⟩ := Filling.pair_mem_pairSep.mp hw
    exact Filling.pair_mem_pairSep.mpr ⟨hp, hr, fun _ hx ↦ ht (hs hx)⟩
  le_one := fun _ hx ↦ Filling.pair_mem_pairSep.mpr
    ⟨hx, mem_threads.mpr s.top, (mem_threads.mp hx).sub⟩

/-- Order comparison in the inverse limit. -/
theorem le : s.limit.Le X Y ↔ Thread P D X ∧ Thread P D Y ∧ X ⊆ Y := by
  change ZFSet.pair _ _ ∈ ZFSet.pairSep _ _ _ ↔ _
  rw [Filling.pair_mem_pairSep, mem_threads, mem_threads]

/-- Two threads are compatible exactly when they have a common subthread. -/
theorem compat (hx : Thread P D X) (hy : Thread P D Y) :
    s.limit.Compat X Y ↔ ∃ Z, Thread P D Z ∧ Z ⊆ X ∧ Z ⊆ Y := by
  constructor
  · rintro ⟨Z, hz, hv, hw⟩
    exact ⟨_, mem_threads.mp hz, (s.le.mp hv).2.2, (s.le.mp hw).2.2⟩
  rintro ⟨Z, hz, hv, hw⟩
  exact ⟨_, mem_threads.mpr hz, s.le.mpr ⟨hz, hx, hv⟩, s.le.mpr ⟨hz, hy, hw⟩⟩

/-- Inclusion already gives the separative preorder. -/
theorem separative : Normal s.limit := by
  intro X Y h
  have hx := mem_threads.mp h.1
  have hy := mem_threads.mp h.2.1
  refine s.le.mpr ⟨hx, hy, fun p hp ↦ ?_⟩
  have hz := hx.restrict s hp
  by_contra hn
  exact hx.disjoint s hp hn ((s.compat hz hy).mp
    (h.2.2 _ (mem_threads.mpr hz) (s.le.mpr ⟨hz, hx, hx.slice_sub p⟩)))

/-- Retain the earlier conditions and add a tagged copy of every thread. -/
theorem present (hi : i ∈ V) (hf : Fresh P.P i) : Tags P s.limit i (CaptureThreads.principal P) :=
  ⟨hi, hf, def_principal P, fun _ hp ↦ mem_threads.mpr (s.principal hp), principal_top P⟩

/-- Old points have precisely the compatibility relation specified by the thread. -/
theorem old_compat (hx : Thread P D X) (hp : p ∈ P.P) :
    s.limit.Compat (CaptureThreads.principal P p) X ↔ p ∈ X :=
  (s.compat (s.principal hp) hx).trans (hx.compatible s hp)

/-- The earlier orders are complete suborders, including at a countable limit. -/
theorem cut (hi : i ∈ V) (hf : Fresh P.P i) (h : Earlier Q P D) :
    Cut Q (s.present hi hf).poset := by
  refine (s.present hi hf).cut h.toCut ?_ ?_ ?_
  · intro p hp q hq
    rw [s.le, and_iff_right (s.principal (h.sub hp)), and_iff_right (s.principal (h.sub hq)),
      principal_le s.normal (h.sub hp) (h.sub hq), h.le hp hq]
  · intro p hp q hq hc
    exact h.reflect hp hq (mem_principal.mp ((s.old_compat (s.principal (h.sub hq))
      (h.sub hp)).mp hc)).symm
  intro X hx
  have ht := mem_threads.mp hx
  obtain ⟨p, hp, -, hv⟩ := ht.refine h Q.one_mem_P (h.top.symm ▸ ht.one)
  exact ⟨_, hp, fun _ hq hl ↦ (s.old_compat ht (h.sub hq)).mpr (hv _ hq hl)⟩

end System

end TopologyByExample.Forcing.CaptureThreads
