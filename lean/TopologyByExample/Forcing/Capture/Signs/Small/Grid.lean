/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.TableCheck
public import TopologyByExample.Forcing.Capture.Signs.Small.Ordinary
import Mathlib.Data.Finset.Fin

/-!
# Numerical arrays for the sign tests

Use row zero for the outer probe and the subsequent rows for the inner
probes. The additional array gives the order, depth and places, followed
by a separate list of exceptions for each row and place.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

open Walsh CreatureQSet

variable {κ : Type*} [DecidableEq κ]
  {L : ZFSet.{u}} {b t : ℕ} {P : Finset κ → ℕ → Prop}
  {A : ℕ × ℕ × Finset κ → ℝ} {N : ℕ × ℕ → ℕ} {E : ℕ × ℕ → Finset ℕ}

/-- Data for a single ordinary probe. -/
def Line (b : ℕ) (P : Finset κ → ℕ → Prop) (A : ℕ × ℕ × Finset κ → ℝ)
    (N : ℕ × ℕ → ℕ) :=
  IsProbe (matrix A 0) ∧ ∀ k U, High b (matrix A 0 k) U → P U (N (0, k))

/-- The numerical bounds on the exception array. -/
def Thin (E : ℕ × ℕ → Finset ℕ) :=
  ∀ n j, (E (n, j)).card ≤ w 3 j ∧ ∀ i ∈ E (n, j), i < Num.P j

/-- Data for a full set of probes giving the robust sign requirements. -/
def Grid (L : ZFSet.{u}) (b t : ℕ) (P : Finset κ → ℕ → Prop)
    (A : ℕ × ℕ × Finset κ → ℝ) (N : ℕ × ℕ → ℕ) (E : ℕ × ℕ → Finset ℕ) :=
  (∀ n, IsProbe (matrix A n)) ∧ Thin E ∧ (∀ n, n ≤ N (n, 0)) ∧ (∀ n k, k ≤ N (n, k+2)) ∧
    ∀ n k U, High b (matrix A 0 n) U → High b (matrix A (n+1) k) U →
      ∃ W, Static L t (N (n, 0)) (N (n, 1)) (N (n, k+2)) (E (n, N (n, k+2))) W ∧
        ∀ l ∈ W, P U l

theorem Thin.obstacles (h : Thin E) :
    ∃ K : ℕ → Obstacles, ∀ n j, ((K n).list j).image Fin.val = E (n, j) := by
  refine ⟨fun n ↦ ⟨fun j ↦ (E (n, j)).attachFin (h n j).2, fun j ↦ ?_⟩, fun n j ↦ ?_⟩
  · rw [Finset.card_attachFin]
    exact (h n j).1
  exact Finset.image_val_attachFin (h n j).2

variable {β γ : Type*} [Fintype β]
  {R : ZFSet.{u} → Prop} {x : ZFSet.{u} → β → κ} {e : β → Bool}
  {F : ZFSet.{u} → γ → Series κ} {δ : ℝ}

/-- The predicates to be imposed at each finite assignment. -/
def Request (R : ZFSet.{u} → Prop) (x : ZFSet.{u} → β → κ) (e : β → Bool)
    (F : ZFSet.{u} → γ → Series κ) (δ : ℝ) (U : Finset κ) (l : ℕ) :=
  Pass R x e F (δ/2) (finiteSigns U) (zfNat l)

theorem line_of_certificate {p : Probe κ} {s : ℕ → ℕ}
    (h : CertifiesOrdinary R x e F δ p s) :
    ∃ A N, Line (Fintype.card β) (Request R x e F δ) A N :=
  ⟨fun a ↦ p.tests a.2.1 a.2.2, fun a ↦ s a.2, ⟨p, rfl⟩, h⟩

theorem Line.certificate (h : Line (Fintype.card β) (Request R x e F δ) A N) :
    ∃ p s, CertifiesOrdinary R x e F δ p s ∧ p.tests = matrix A 0 := by
  obtain ⟨p, hp⟩ := h.1
  refine ⟨p, fun i ↦ N (0, i), fun k U hu ↦ h.2 k U ?_, hp⟩
  unfold High
  rw [← hp]
  exact hu

theorem grid_of_certificate {v : Bundle κ} (h : Certifies L R x e F δ t v) :
    ∃ A N E, Grid L (Fintype.card β) t (Request R x e F δ) A N E := by
  let p (n : ℕ) : Probe κ := Nat.casesOn n v.main v.inner
  let f (n : ℕ) : ℕ → ℕ
    | 0 => v.order n
    | 1 => v.depth n
    | k+2 => v.index n k
  let K (a : ℕ × ℕ) := ((v.obstacles a.1).list a.2).image Fin.val
  refine ⟨fun a ↦ (p a.1).tests a.2.1 a.2.2, fun a ↦ f a.1 a.2, K, fun n ↦ ⟨p n, rfl⟩,
    ?_, h.1, h.2.1, h.2.2⟩
  intro n j
  refine ⟨Finset.card_image_le.trans ((v.obstacles n).few j), ?_⟩
  intro i hi
  obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hi
  exact a.isLt

theorem Grid.certificate
    (h : Grid L (Fintype.card β) t (Request R x e F δ) A N E) :
    ∃ v, Certifies L R x e F δ t v ∧ v.main.tests = matrix A 0 ∧
      (∀ n, (v.inner n).tests = matrix A (n+1)) ∧
        ∀ n j, ((v.obstacles n).list j).image Fin.val = E (n, j) := by
  obtain ⟨hp, he, h₁, h₂, hw⟩ := h
  choose p hP using hp
  obtain ⟨K, hk⟩ := he.obstacles
  refine ⟨⟨p 0, fun n ↦ p (n+1), fun n ↦ N (n, 0), fun n ↦ N (n, 1),
    fun n k ↦ N (n, k+2), K⟩, ⟨h₁, h₂, fun n k U hn hu ↦ ?_⟩,
    hP 0, fun n ↦ hP _, hk⟩
  have hv : High (Fintype.card β) (matrix A 0 n) U := by
    unfold High
    rw [← hP]
    exact hn
  have hv' : High (Fintype.card β) (matrix A (n+1) k) U := by
    unfold High
    rw [← hP]
    exact hu
  obtain ⟨W, hW, hw'⟩ := hw n k U hv hv'
  exact ⟨W, (hk n (N (n, k+2))).symm ▸ hW, hw'⟩

end Language

end TopologyByExample.Forcing.CaptureSmall
