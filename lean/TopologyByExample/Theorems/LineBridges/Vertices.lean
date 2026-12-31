/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Graph

/-!
# Continuous images of a row of bridges

The marks and bridges form an alternating ray of points
that cannot be separated by disjoint neighbourhoods. A
continuous map may collapse consecutive vertices or turn
back but it cannot jump over the next vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

/-- Alternately visit the marks and bridges, starting at the initial mark. -/
def vertex (i : I) (n : ℕ) :=
  if n % 2 = 0 then D.point (i, n / 2) else D.joint (i, n / 2)

omit [T2Space Y] in
theorem mark_vertex (i : I) (n : ℕ) : D.vertex i (2 * n) = D.point (i, n) := by
  simp [vertex, show 2 * n % 2 = 0 by omega]

omit [T2Space Y] in
theorem joint_vertex (i : I) (n : ℕ) : D.vertex i (2 * n + 1) = D.joint (i, n) := by
  simp only [vertex, show (2 * n + 1) % 2 = 1 by omega, one_ne_zero, ite_false,
    show (2 * n + 1) / 2 = n by omega]

private theorem parity (k : ℕ) : ∃ n, k = 2 * n ∨ k = 2 * n + 1 :=
  ⟨k / 2, by omega⟩

theorem neighbours (i : I) (n : ℕ) : Adjacent (D.vertex i n) (D.vertex i (n + 1)) := by
  obtain ⟨k, rfl | rfl⟩ := parity n
  · rw [D.mark_vertex, D.joint_vertex]
    exact D.previous _
  rw [D.joint_vertex, show 2 * k + 1 + 1 = 2 * (k + 1) by omega, D.mark_vertex]
  exact (D.following (i, k)).symm

private theorem on_row {x y : D.Space} (h : Adjacent x y) :
    ∃ i n, x = D.vertex i n := by
  rcases x with z | ⟨i, n⟩
  · obtain ⟨⟨i, n⟩, -, rfl | rfl⟩ := D.at_base h
    · exact ⟨i, 2 * n, (D.mark_vertex _ _).symm⟩
    exact ⟨i, 2 * (n + 1), (D.mark_vertex _ _).symm⟩
  exact ⟨i, 2 * n + 1, (D.joint_vertex _ _).symm⟩

private theorem next_vertex {i : I} {n : ℕ} {z : D.Space}
    (h : ¬ Disjoint (𝓝 (D.vertex i n)) (𝓝 z)) :
    ∃ k, z = D.vertex i k ∧ k ≤ n + 1 ∧ n ≤ k + 1 := by
  by_cases e : D.vertex i n = z
  · exact ⟨n, e.symm, Nat.le_succ _, Nat.le_succ _⟩
  have ha : Adjacent (D.vertex i n) z := ⟨e, h⟩
  obtain ⟨k, rfl | rfl⟩ := parity n
  · rw [D.mark_vertex] at ha
    obtain ⟨⟨j, m⟩, rfl, hm | hm⟩ := D.at_base ha
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj (D.distinct hm)
      exact ⟨_, (D.joint_vertex _ _).symm, by omega⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (D.distinct hm)
    exact ⟨_, (D.joint_vertex _ _).symm, by omega⟩
  rw [D.joint_vertex] at ha
  rcases D.at_joint ha with rfl | rfl
  · exact ⟨2 * k, (D.mark_vertex _ _).symm, by omega⟩
  exact ⟨2 * (k + 1), (D.mark_vertex _ _).symm, by omega⟩

/-- Every chain of inseparable pairs is constant or follows one row
with steps of size at most one. -/
theorem follow (a : ℕ → D.Space) (h : ∀ n, ¬ Disjoint (𝓝 (a n)) (𝓝 (a (n + 1)))) :
    (∀ n, a n = a 0) ∨
      ∃ (i : I) (p : ℕ → ℕ), (∀ n, a n = D.vertex i (p n)) ∧
        (∀ n, p (n + 1) ≤ p n + 1) ∧ ∀ n, p n ≤ p (n + 1) + 1 := by
  by_cases hx : ∃ i n, a 0 = D.vertex i n
  · right
    obtain ⟨i, k, hk⟩ := hx
    have step (n : ℕ) (m : {m // a n = D.vertex i m}) :
        ∃ r, a (n + 1) = D.vertex i r ∧ r ≤ m.val + 1 ∧ m.val ≤ r + 1 :=
      D.next_vertex (by rw [← m.property]; exact h _)
    choose q hq hle hge using step
    let p (n) : {m // a n = D.vertex i m} :=
      Nat.rec (motive := fun l ↦ {m // a l = D.vertex i m})
        ⟨k, hk⟩ (fun l m ↦ ⟨q l m, hq l m⟩) n
    exact ⟨i, fun n ↦ (p n).val, fun n ↦ (p n).property, fun n ↦ hle n (p n),
      fun n ↦ hge n (p n)⟩
  left
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
    by_contra e
    apply hx
    exact D.on_row ⟨Ne.symm e, by rw [← ih]; exact h n⟩

theorem image_chain {X J : Type} [TopologicalSpace X] (E : Rows X J)
    (i : I) {f : D.Space → E.Space} (hf : Continuous f) (n : ℕ) :
    ¬ Disjoint (𝓝 (f (D.vertex i n))) (𝓝 (f (D.vertex i (n + 1)))) :=
  fun hd ↦ (D.neighbours i n).2
    (Filter.disjoint_of_map (hd.mono (hf.tendsto _) (hf.tendsto _)))

end Rows

end TopologyByExample.LineBridges
