/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.FreshSlots
public import TopologyByExample.Forcing.Capture.Signs.Small.FiniteSigns
public import TopologyByExample.Forcing.Capture.Signs.Small.Grading
import Mathlib.Tactic.Linarith

/-!
# An open requirement for one row, margin and tail

Search for an evaluation above the negative margin on every
finite sign pattern extending the sketch. Density follows from the
finite prescription lemma. Uniform approximation by truncated sums
gives the corresponding comparison at an arbitrary full assignment,
up to any further positive error.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e i j k t : ZFSet.{u}}

variable {x y z W v : ZFSet.{u}} {l : ℕ → ZFSet.{u}}

variable {R C : ZFSet.{u}} {s : Finset ℕ} {u : ℕ → ZFSet.{u}}

open Germ Partition

variable {E g b : ZFSet.{u}}

open Language Walsh Program

variable {Z : ZFSet.{u}} {a : ℕ × ℕ × ℕ} {m : Language.{u}} {f : Frame V S X B}

/-- The requested comparison holds on every finite sign pattern compatible
with the signs already assigned. -/
def Secure (H : Exam ℕ) (d y : ℕ → Prop) (a : ℕ × ℕ × ℕ) :=
  IsProbe (matrix H a.1) → ∃ j, a.2.2 ≤ j ∧ ∀ s : Finset ℕ,
    (∀ i, d i → (i ∈ s ↔ y i)) →
      -threshold a.2.1 < value (matrix H a.1 j) (finiteSigns s)

/-- The comparison for the signs of the list indicated by `v`. -/
def Requires (W R A e v t p : ZFSet.{u}) (a : ℕ × ℕ × ℕ) :=
  Secure (exam e t) (fun i ↦ SetAt W R p (seq v t i))
    (fun i ↦ Lit W R A p (seq v t i)) a

theorem requires_dense (ha : Separates S A) (hr : ZFSet.IsFunc S ZFSet.omega R)
    (hw : Domain W) (hv : Basis S B S v) (ht : t ∈ S) (hf : Fresh W R (seq v t))
    (e : ZFSet.{u}) (a : ℕ × ℕ × ℕ) (hp : Sketch W p) :
    ∃ q, Sketch W q ∧ p ⊆ q ∧ Requires W R A e v t q a := by
  classical
  by_cases h : IsProbe (matrix (exam e t) a.1)
  · obtain ⟨b, hb⟩ := h
    let z i := decide (Lit W R A p (seq v t i))
    have hS := hf p hp
    obtain ⟨j, hj, T, y, hy, h'⟩ := b.dense hS.toFinset z (threshold_pos a.2.1) a.2.2
    obtain ⟨q, hq, hs, hh⟩ := prescribe ha hr hw hp (hv.seq_mem ht) (hv.inj ht) T y
      fun i hi ↦ by
        rw [hy _ (hS.mem_toFinset.mpr hi)]
        exact decide_eq_true_iff.symm
    refine ⟨_, hq, hs, fun _ ↦ ⟨j, hj, fun s h ↦ ?_⟩⟩
    rw [← hb]
    refine h' _ fun i hi ↦ Bool.eq_iff_iff.mpr ?_
    rw [finiteSigns, decide_eq_true_eq]
    exact (h _ (hh _ hi).1).trans (hh _ hi).2
  exact ⟨p, hp, fun _ he ↦ he, fun hh ↦ (h hh).elim⟩

theorem secure_at {H : Exam ℕ} {d y : ℕ → Prop} {z : ℕ → Bool}
    (h : Secure H d y a) (hp : IsProbe (matrix H a.1))
    (hd : (Set.ofPred d).Finite) (hz : ∀ i, d i → (z i = true ↔ y i))
    {ε : ℝ} (he : threshold a.2.1 < ε) :
    ∃ j, a.2.2 ≤ j ∧ -ε < value (matrix H a.1 j) z := by
  classical
  obtain ⟨j, hj, hhi⟩ := h hp
  obtain ⟨b, hb⟩ := hp
  have hw : Weight (matrix H a.1 j) b.degree b.cost := hb ▸ b.limited j
  obtain ⟨T, hT⟩ := hw.trunc (half_pos (sub_pos.mpr he))
  let U := T ∪ hd.toFinset
  let s := U.filter fun i ↦ z i
  have hs i (hi : i ∈ U) : i ∈ s ↔ z i = true :=
    Finset.mem_filter.trans (and_iff_right hi)
  have hi := hhi s fun i hi ↦
    (hs i (Finset.mem_union_right _ (hd.mem_toFinset.mpr hi))).trans (hz i hi)
  have heq : trunc U (matrix H a.1 j) (finiteSigns s) = trunc U (matrix H a.1 j) z :=
    trunc_congr (fun i hi ↦ Bool.eq_iff_iff.mpr
      (decide_eq_true_iff.trans (hs i hi))) _
  have h₁ := hT U Finset.subset_union_left (finiteSigns s)
  rw [heq] at h₁
  refine ⟨j, hj, ?_⟩
  linarith [abs_lt.mp h₁, abs_lt.mp (hT U Finset.subset_union_left z)]

theorem graded_of_requires (hv : Basis S B S v) (ht : t ∈ S)
    (hf : Fresh W R (seq v t))
    (h : ∀ a, ∃ p, Sketch W p ∧ Requires W R A e v t p a ∧ Respects S W R A p Z) :
    Grade e t v Z := by
  apply (meets_iff _ _).mpr
  intro i hi n k
  obtain ⟨m, hm⟩ := (threshold_zero.eventually_lt_const (threshold_pos n)).exists
  obtain ⟨p, hp, hh, hZ⟩ := h (i, m, k)
  refine secure_at hh hi (hf p hp) (fun j hj ↦ ?_) hm
  exact (signs_true _ _ _ _).trans (hZ _ (hv.seq_mem ht j) hj)

end Origin

end TopologyByExample.Forcing.CaptureSmall
