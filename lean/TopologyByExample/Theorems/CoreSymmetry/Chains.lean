/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreSymmetry.Space

/-!
# Recovering the chain labels from specialization

The minimal points are the base level. An arm starts at a nonminimal
point with only minimal strict predecessors. The remaining length of
a chain then identifies its label and the position of each point on it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.CoreSymmetry

namespace Space

variable {G : Type*} [Group G] [TopologicalSpace G] {w : ℕ → G}

/-- The point starts a chain of n strict specialization steps. -/
def Rise (p : Space w) : ℕ → Prop
  | 0 => True
  | n + 1 => ∃ q, p ⤳ q ∧ p ≠ q ∧ Rise q n

theorem rise_image (h : Space w ≃ₜ Space w) {p : Space w} {n : ℕ}
    (hr : Rise p n) : Rise (h p) n := by
  induction n generalizing p with
  | zero => trivial
  | succ n ih =>
    obtain ⟨q, hq, hn, ht⟩ := hr
    exact ⟨h q, hq.map h.continuous, h.injective.ne hn, ih ht⟩

theorem rise_iff (h : Space w ≃ₜ Space w) (p : Space w) (n : ℕ) :
    Rise (h p) n ↔ Rise p n :=
  ⟨fun hr ↦ by simpa using rise_image h.symm hr, rise_image h⟩

variable [ContinuousMul G] [T2Space G]

theorem rise_arm (x : G) (k : ℕ) (i : Fin (k + 2)) (n : ℕ) :
    Rise (arm (w := w) x k i) n ↔ i.val + n < k + 2 := by
  induction n generalizing i with
  | zero => simp only [Rise, add_zero, i.isLt]
  | succ n ih =>
    rw [Rise]
    constructor
    · rintro ⟨(y | ⟨y, l, j⟩), hs, hn, hr⟩
      · exact (spec.mp hs).elim
      obtain ⟨rfl, rfl, hle⟩ := spec.mp hs
      have hne : i.val ≠ j.val := fun he ↦ hn (congrArg _ (Fin.ext he))
      have := (ih j).mp hr
      omega
    · intro h
      let j : Fin (k + 2) := ⟨i.val + 1, by omega⟩
      refine ⟨arm x k j, spec.mpr ⟨rfl, rfl, Nat.le_succ _⟩, ?_, (ih j).mpr ?_⟩
      · simp [j, Fin.ext_iff]
      · change i.val + 1 + n < k + 2
        omega

theorem no_chain (w : ℕ → G) :
    ¬ ∃ y : ℕ → Space w, ∀ i, y i ⤳ y (i + 1) ∧ y i ≠ y (i + 1) := by
  rintro ⟨y, hy⟩
  have hr (n m : ℕ) : Rise (y m) n := by
    induction n generalizing m with
    | zero => trivial
    | succ n ih => exact ⟨_, (hy m).1, (hy m).2, ih _⟩
  cases he : y 1 with
  | base x =>
    obtain ⟨h, hn⟩ := hy 0
    apply hn
    rw [he] at h ⊢
    cases hz : y 0 with
    | base z =>
      rw [hz] at h
      exact congrArg base (spec.mp h)
    | arm =>
      rw [hz] at h
      exact (spec.mp h).elim
  | arm x k i =>
    have := hr (k + 2) 1
    rw [he, rise_arm] at this
    omega

theorem not_clopen_singleton (p : Space w) : ¬ IsClopen ({p} : Set (Space w)) := by
  intro h
  cases p with
  | base x =>
    have hs := spec.mpr (show Below (base (w := w) x) (arm x 0 0) from Or.inl rfl)
    simpa using hs.mem_closed h.1 (mem_singleton _)
  | arm x k i =>
    have hs := spec.mpr (show Below (base (w := w) x) (arm x k i) from Or.inl rfl)
    simpa using hs.mem_open h.2 (mem_singleton _)

/-- A point with no strict predecessor. -/
def Minimal (p : Space w) := ∀ q, q ⤳ p → q = p

theorem minimal_base (x : G) : Minimal (base (w := w) x) := by
  rintro (y | ⟨y, l, j⟩) hs
  · exact congrArg base (spec.mp hs)
  · exact (spec.mp hs).elim

theorem not_minimal (x : G) (k : ℕ) (i : Fin (k + 2)) :
    ¬Minimal (arm (w := w) x k i) := by
  intro h
  have := h (base x) (spec.mpr (Or.inl rfl))
  contradiction

omit [ContinuousMul G] [T2Space G] in
theorem Minimal.image (h : Space w ≃ₜ Space w) {p : Space w} (hm : Minimal p) :
    Minimal (h p) := by
  intro x hx
  obtain ⟨y, rfl⟩ := h.surjective x
  exact congrArg h (hm y (h.isInducing.specializes_iff.mp hx))

theorem not_base_image (h : Space w ≃ₜ Space w) (x : G) (k : ℕ) (i : Fin (k + 2)) :
    ¬ Minimal (h (arm x k i)) := by
  intro hm
  have := hm.image h.symm
  rw [Homeomorph.symm_apply_apply] at this
  exact not_minimal x k i this

end Space

end TopologyByExample.CoreSymmetry
