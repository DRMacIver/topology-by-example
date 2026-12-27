/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Threads.Detection
public import TopologyByExample.Forcing.Capture.Mixed.TracePlay.Path

/-!
# Fusion along the model cuts

The chosen pieces determine a condition in the thread order.
Testing at sufficiently late cuts shows that it extends every
chosen condition.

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

open CaptureStages CaptureIteration

variable {O : ZFSet.{u}}

namespace Board

variable {s : Board P I U Z}

/-- The board describes cofinally many cuts of an inverse limit. -/
structure Realizes (s : Board P I U Z) (Q : ForcingPoset V) (D : ZFSet.{u}) : Prop where
  inv : Inverse Q P D
  early : ∀ j, ∀ hj : j ∈ I, Earlier (s.old j hj) Q D
  cofinal : ∀ R, Earlier R Q D →
    ∃ i ∈ I, ∀ j, ∀ hj : j ∈ I, i ∈ j → Cut R (s.old j hj)

namespace Path

variable (r : Path s)

/-- Collect a subset of a given set using the chosen conditions and pieces. -/
theorem collect (hx : X ∈ V) {H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable3 V H) : ∃ Y ∈ V, ∀ y, y ∈ Y ↔
      y ∈ X ∧ ∃ m, H (r.point m) (r.piece m) y := by
  obtain ⟨F, hf, he⟩ := r.series
  have hf' := ran_mem hf
  let R y := ∃ a ∈ V, ∃ g ∈ V, ∃ p ∈ V, ∃ A ∈ V, slot a g p A ∈ ran F ∧ H p A y
  have hr : Definable1 V R := by unfold R slot; zfdef [hd]
  refine ⟨_, sep_mem_of_definable hr hx, fun y ↦ ?_⟩
  rw [ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro ⟨a, -, g, -, p, -, A, -, h, hh⟩
    obtain ⟨n, hn⟩ := mem_ran.mp h
    obtain ⟨m, hv⟩ := (he _).mp hn
    obtain ⟨rfl, rfl, rfl, rfl⟩ := slot_inj.mp (ZFSet.pair_inj.mp hv).2
    exact ⟨m, hh⟩
  rintro ⟨m, hm⟩
  obtain ⟨ha, hg, hp, hA⟩ := (r.good m).entry
  exact ⟨_, ha, _, hg, _, hp, _, hA, mem_ran.mpr ⟨_, (he _).mpr ⟨m, rfl⟩⟩, hm⟩

/-- The union of all chosen Boolean pieces is an internal set. -/
theorem pieces : ∃ Y ∈ V, ∀ p, p ∈ Y ↔ ∃ m, p ∈ r.piece m := by
  have hd : Definable3 V fun _ A p ↦ p ∈ A := by zfdef
  obtain ⟨Y, hy, he⟩ := r.collect P.P_mem hd
  refine ⟨_, hy, fun p ↦ (he p).trans ⟨And.right, fun h ↦ ⟨?_, h⟩⟩⟩
  obtain ⟨m, hm⟩ := h
  exact (s.cut _ (r.mark m)).sub ((r.good m).value.sub hm)

/-- Conditions decrease along the path. -/
theorem mono {k m : ℕ} (h : k ≤ m) : P.Le (r.point m) (r.point k) := by
  induction h with
  | refl => exact .refl (s.sub (r.good k).point)
  | @step m _ ih => exact (r.le m).trans ih

/-- Realize all prescribed projections and bound all conditions. -/
theorem fuse (hr : s.Realizes Q D) :
    ∃ p ∈ P.P, shadow (s.old _ (r.mark 0)) P p = r.piece 0 ∧
      ∀ m, P.Le p (r.point m) := by
  have hs : Schedule Q D (fun m ↦ s.old _ (r.mark m)) r.piece := by
    refine ⟨fun m ↦ hr.early _ (r.mark m),
      fun m ↦ s.between _ (r.mark m) _ (r.mark _) (r.next m), ?_,
      fun m ↦ (r.good m).value, (r.good 0).positive, r.project, r.pieces⟩
    intro R he
    obtain ⟨i, hi, h⟩ := hr.cofinal R he
    obtain ⟨m, hm⟩ := r.cofinal i hi
    exact ⟨_, h _ (r.mark m) hm⟩
  obtain ⟨p, hp, he⟩ := hs.fuse hr.inv
  refine ⟨_, hp, he 0, fun m ↦ hr.inv.toDetected.compare hp (s.sub (r.good m).point)
    fun q hq ↦ ?_⟩
  obtain ⟨k, hmk, hq'⟩ := hs.eventually hr.inv.sys hq m
  refine ⟨_, s.cut _ (r.mark k), hq', ?_⟩
  rw [he k]
  exact fun _ h ↦ shadow_mono _ (r.mono hmk) ((r.good k).below h)

end Path

end Board

end TopologyByExample.Forcing.CaptureNoNew
