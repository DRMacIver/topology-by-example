/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Mixed.Threads.Limit
public import TopologyByExample.Forcing.Capture.Mixed.Threads.Outline

/-!
# Fusion of coherent Boolean choices

Only the union of the prescribed pieces has to be internal to the model
at which the limit is formed. There is no need to assume the particular
indexing of the cuts is internal.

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

/-- A coherent list of positive choices at cofinally many cuts. -/
structure Schedule (P : ForcingPoset V) (D : ZFSet.{u}) (U : ℕ → ForcingPoset V)
    (b : ℕ → ZFSet.{u}) : Prop where
  /-- Each location is an earlier cut. -/
  atCut : ∀ n, Earlier (U n) P D
  /-- These locations are increasing. -/
  step : ∀ n, Cut (U n) (U (n + 1))
  /-- These locations are cofinal. -/
  cofinal : ∀ Q, Earlier Q P D → ∃ n, Cut Q (U n)
  /-- Every prescribed piece is a value. -/
  value : ∀ n, Value (U n) (b n)
  /-- The initial choice is nonzero. -/
  positive : ∃ p, p ∈ b 0
  /-- Exact agreement between neighbouring cuts. -/
  next : ∀ n, cover (U n) (U (n + 1)) (b (n + 1)) = b n
  /-- The data for the thread are available. -/
  internal : ∃ K ∈ V, ∀ q, q ∈ K ↔ ∃ n, q ∈ b n

namespace Schedule

variable {U : ℕ → ForcingPoset V} {v : ℕ → ZFSet.{u}} (h : Schedule P D U v)
include h

/-- Transitive closure of the successive inclusions. -/
theorem mono {m n : ℕ} (hl : m ≤ n) : Cut (U m) (U n) := by
  induction hl with
  | refl => exact .refl _
  | @step n _ ih => exact ih.trans (h.step n)

/-- Every later value projects exactly to the specified earlier value. -/
theorem project {m n : ℕ} (hl : m ≤ n) : cover (U m) (U n) (v n) = v m := by
  induction hl with
  | refl => exact (h.value _).eq
  | @step n hn ih => rw [← (h.mono hn).project (h.step n), h.next, ih]

/-- Compatibility at an earlier cut can be tested at a later cut. -/
theorem over {m n : ℕ} (hl : m ≤ n) (hp : p ∈ (U m).P) :
    Over (U m) p (v m) ↔ Over (U n) p (v n) := by
  rw [← h.project hl]
  exact (h.mono hl).over hp

/-- Recover the prescribed value at each location by taking the upward closure. -/
theorem represents (hk : ∀ q, q ∈ K ↔ ∃ n, q ∈ v n) (n : ℕ) :
    Represents (U n) (possible P K) (v n) := by
  intro p hp
  constructor
  · intro hx
    obtain ⟨q, hq, hl⟩ := mem_possible.mp hx
    obtain ⟨m, hv⟩ := (hk q).mp hq
    have hq' := (h.value m).sub hv
    rcases le_total n m with hnm | hmn
    · have hl' := ((h.atCut m).le hq' ((h.mono hnm).sub hp)).mp hl
      exact (h.over hnm hp).mpr ⟨_, hv, _, hq', hl', .refl hq'⟩
    have hl' := ((h.atCut n).le ((h.mono hmn).sub hq') hp).mp hl
    exact ((h.over hmn hq').mp ⟨_, hv, .refl hq'⟩).weaken hl'
  rintro ⟨a, ha, q, -, hqp, hqa⟩
  exact mem_possible.mpr ⟨_, (hk q).mpr ⟨_, (h.value n).down hqa ha⟩,
    (h.atCut n).mono hqp⟩

/-- The family represented by a coherent list is a thread. -/
theorem thread (s : System P D) (hm : K ∈ V) (hk : ∀ q, q ∈ K ↔ ∃ n, q ∈ v n) :
    Thread P D (possible P K) := by
  obtain ⟨p, hp⟩ := h.positive
  refine make_thread s (possible_mem P hm) ZFSet.sep_subset (mem_possible.mpr
    ⟨p, (hk _).mpr ⟨_, hp⟩, P.le_one p ((h.atCut 0).sub ((h.value 0).sub hp))⟩)
    (fun _ _ hl hx ↦ possible_up hl hx) fun Q g ↦ ?_
  obtain ⟨n, ht⟩ := h.cofinal _ g
  exact ⟨_, ht, _, h.represents hk n⟩

/-- Fusion realizes all the prescribed projections at once. -/
theorem fuse (g : Inverse P R D) : ∃ r ∈ R.P, ∀ n, shadow (U n) R r = v n := by
  obtain ⟨K, hm, hk⟩ := h.internal
  obtain ⟨r, hr, hv⟩ := g.realize _ (h.thread g.sys hm hk)
  exact ⟨_, hr, fun n ↦ (h.represents hk n).shadow_eq (h.value n) (g.cut (h.atCut n))
    fun _ hp ↦ hv _ ((h.atCut n).sub hp)⟩

end Schedule

end TopologyByExample.Forcing.CaptureThreads
