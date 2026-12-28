/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Choices.Paths
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Syntax
import Mathlib.Order.Filter.Finite

/-!
# Measurable choice for closed sets of functions

The sequence of retained finite graphs gives a measurable function.
Each finite portion of its graph is contained in a set passing the
required test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X : ZFSet.{u}}

namespace Language

open CaptureFrame CaptureTraces Pruning Filter

variable {m : Language.{u}} {H t x y : ZFSet.{u}}
  {L : ZFSet.{u} → ZFSet.{u} → Prop} {e u : ℕ → ZFSet.{u}}

/-- A state does not give contradictory values to any argument. -/
def Single (H d : ZFSet.{u}) :=
  ∀ x ∈ H, ∀ y ∈ H, ∀ z ∈ H, ZFSet.pair x y ∈ d → ZFSet.pair x z ∈ d → y = z

/-- Every finite part of a function occurs in a permitted state. -/
def Approximated (m : Language.{u}) (L : ZFSet.{u} → ZFSet.{u} → Prop)
    (t : ZFSet.{u}) (f : Oracle.{u}) :=
  ∀ A : Set ZFSet.{u}, A.Finite → (∀ x ∈ A, x ∈ m.objects) →
    ∃ d ∈ m.objects, L t d ∧ ∀ x ∈ A, ZFSet.pair x (f x) ∈ d

/-- Uniform choice for countably many finite tests. -/
def Complete (m : Language.{u}) :=
  ∀ L, Binary m.space m.tests L → ∃ f, m.Visible f ∧ ∀ t ∈ m.space,
    Feasible m.objects (fun t d ↦ Single m.objects d ∧ L t d) t →
      m.Approximated L t (f t)

theorem way_unique (hu : Way H (fun t d ↦ Single H d ∧ L t d) e t u)
    (hx : x ∈ H) (hy : y ∈ H) {z : ZFSet.{u}} (hz : z ∈ H)
    {i j : ℕ} (hi : ZFSet.pair x y ∈ u i) (hj : ZFSet.pair x z ∈ u j) : y = z :=
  (hu.live (max i j)).1 x hx y hy z hz (hu.mono (le_max_left ..) hi)
    (hu.mono (le_max_right ..) hj)

theorem complete (h : Base V X S) (F : Frame V S X (CaptureFrame.tests V X S))
    (hs : Stored V S (CaptureFrame.tests V X S)) (hcc : TraceCCC V X) : (language F).Complete := by
  classical
  intro L hl
  have a := F.alg
  have ha := Core.test F
  have hw := F.naturals
  change Binary S (CaptureFrame.tests V X S) L at hl
  have hl' : Binary S (CaptureFrame.tests V X S) fun t d ↦ Single (core F) d ∧ L t d := by
    unfold Single
    trace_def a [hl]
  obtain ⟨p, hp, e, he, W, hw', hpath⟩ := path_exists h F hs hcc hl'
  have hway := fun t ht ↦ (hpath t ht).2
  choose! u hu htest using hway
  have hh t (ht : t ∈ S) x (hx : x ∈ core F) :
      ∃ y ∈ core F, (p t → ∃ n, ZFSet.pair x y ∈ u t n) ∧ (¬ p t → y = ∅) := by
    by_cases h : p t
    · obtain ⟨y, hy, h'⟩ := (hu t ht h).eventually he x hx
      exact ⟨y, hy, fun _ ↦ h', fun hn ↦ (hn h).elim⟩
    exact ⟨_, (Core.domain F).empty, fun hp ↦ (h hp).elim, fun _ ↦ rfl⟩
  choose! f hf hf' hf'' using hh
  refine ⟨f, ⟨fun t ht x hx ↦ hf t ht x hx, ?_⟩, fun t ht hfeas A ha' hA ↦ ?_⟩
  · have htest' : Ternary S (CaptureFrame.tests V X S) fun t x y ↦ x ∈ core F ∧ y ∈ core F ∧
        ((p t ∧ ∃ i ∈ ZFSet.omega, ∃ d ∈ S, W t i d ∧ ZFSet.pair x y ∈ d) ∨
          (¬ p t ∧ y = ∅)) := by trace_def a [hp, hw']
    refine Read.of_iff a.toDomain htest' fun ρ hρ ↦ and_congr_right fun hx ↦ ?_
    constructor
    · rintro ⟨hy, (⟨h, i, hi, d, hd, hw, hxy⟩ | ⟨h, hy'⟩)⟩
      · obtain ⟨n, _, rfl⟩ := (htest _ (hρ 0) h i hi _ hd).mp hw
        obtain ⟨k, hk⟩ := hf' _ (hρ 0) _ hx h
        exact way_unique (hu _ (hρ 0) h) hx (hf _ (hρ 0) _ hx) hy hk hxy
      exact (hf'' _ (hρ 0) _ hx h).trans hy'.symm
    intro hy
    change f (ρ 0) (ρ 1) = ρ 2 at hy
    rw [← hy]
    refine ⟨hf _ (hρ 0) _ hx, ?_⟩
    by_cases h : p (ρ 0)
    · obtain ⟨n, hn⟩ := hf' _ (hρ 0) _ hx h
      have hd := Core.sub F ((hu _ (hρ 0) h).finite n)
      exact .inl ⟨h, _, zfNat_mem_omega n, _, hd,
        (htest _ (hρ 0) h _ (zfNat_mem_omega n) _ hd).mpr ⟨n, rfl, rfl⟩, hn⟩
    exact .inr ⟨h, hf'' _ (hρ 0) _ hx h⟩
  have h₀ := (hpath t ht).1 hfeas
  have hw := hu t ht h₀
  have hh' : ∀ᶠ n in atTop, ∀ x ∈ A, ZFSet.pair x (f t x) ∈ u t n := by
    refine ha'.eventually_all.mpr fun x hx ↦ ?_
    obtain ⟨k, hk⟩ := hf' t ht x (hA x hx) h₀
    exact (eventually_ge_atTop k).mono fun _ hn ↦ hw.mono hn hk
  obtain ⟨n, hn⟩ := hh'.exists
  exact ⟨_, hw.finite n, (hw.live n).2, hn⟩

end Language

end TopologyByExample.Forcing.CaptureSmall
