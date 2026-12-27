/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Exact
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Connected.Clopen

/-!
# Transport of potentials in a square

When a parity cochain is exact on sufficiently small sets, a potential on
one horizontal side can be transported across the square. The two vertical
sides control the change in its endpoint sum. This uses connectedness
alone, with no local connectedness assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y] {ρ : ℝ}

/-- Every pair of points has distance less than `ρ`. -/
def Mesh (ρ : ℝ) (S : Set X) : Prop := ∀ x ∈ S, ∀ y ∈ S, dist x y < ρ

theorem mesh_pair {x y : X} (h : dist x y < ρ) : Mesh ρ ({x, y} : Set X) := by
  have hp := dist_nonneg.trans_lt h
  simp only [Mesh, mem_insert_iff, mem_singleton_iff]
  rintro _ (rfl | rfl) _ (rfl | rfl) <;> first
    | exact h
    | simpa only [dist_self] using hp
    | exact (dist_comm _ _).trans_lt h

theorem Mesh.prod {S : Set X} {T : Set Y} (hs : Mesh ρ S) (ht : Mesh ρ T) :
    Mesh ρ (S ×ˢ T) := by
  intro x hx y hy
  rw [Prod.dist_eq]
  exact max_lt (hs _ hx.1 _ hy.1) (ht _ hx.2 _ hy.2)

theorem propagate [PreconnectedSpace X] (hρ : 0 < ρ) {P : X → Prop}
    (h : ∀ x y, dist x y < ρ → P x → P y) {a : X} (ha : P a) (b : X) : P b := by
  have hc : IsClopen {x | P x} := by
    constructor
    · apply isOpen_compl_iff.mp
      exact Metric.isOpen_iff.mpr fun x hx ↦
        ⟨ρ, hρ, fun y hy ↦ fun hp ↦ hx (h y x (Metric.mem_ball.mp hy) hp)⟩
    · exact Metric.isOpen_iff.mpr fun x hx ↦
        ⟨ρ, hρ, fun y hy ↦ h x y ((dist_comm _ _).trans_lt (Metric.mem_ball.mp hy)) hx⟩
  exact Set.eq_univ_iff_forall.mp (hc.eq_univ ⟨a, ha⟩) b

private theorem transport_aux (a b c d : Bit) (h : a + b = c + d) :
    b = a + c + d := by
  revert a b c d
  decide

/-- A nonzero boundary crossing obstructs local exactness on the square. -/
theorem no_square [PreconnectedSpace X] {a b : X} {J : X × X → X × X → Bit}
    {e : X → Bit} (he : e a ≠ e b) (hρ : 0 < ρ)
    (h : ∀ S, Mesh ρ S → ExactOn J S)
    (hl : ∀ y y', J (a, y) (a, y') = 0) (hr : ∀ y y', J (b, y) (b, y') = 0)
    (hb : ∀ x x', J (x, a) (x', a) = 0)
    (ht : ∀ x x', J (x, b) (x', b) = e x + e x') : False := by
  let P (y : X) := ∃ f : X → Bit, f a = f b ∧
    ∀ x x', dist x x' < ρ → J (x, y) (x', y) = f x + f x'
  have ha : P a := ⟨fun _ ↦ 0, rfl, fun x x' _ ↦ by simp [hb]⟩
  have hi : ∀ y y', dist y y' < ρ → P y → P y' := by
    rintro y y' hy ⟨f, hf, hj⟩
    refine ⟨fun x ↦ f x + J (x, y) (x, y'), ?_, fun x x' hx ↦ ?_⟩
    · simp only [hl, hr, hf]
    · have hs := h _ ((mesh_pair hx).prod (mesh_pair hy))
      have h' := hs.rectangle (a := (x, y)) (b := (x', y)) (c := (x, y')) (d := (x', y'))
        (by simp) (by simp) (by simp) (by simp)
      rw [hj x x' hx] at h'
      rw [transport_aux _ _ _ _ h', add_assoc, add_add_add_comm]
  obtain ⟨f, hf, hj⟩ := propagate hρ hi ha b
  have hp : ∀ x y, dist x y < ρ → f x + e x = f y + e y := by
    intro x y hxy
    have h' := hj x y hxy
    rw [ht] at h'
    rw [← add_eq_zero_iff, add_add_add_comm, h', twice_zero]
  have hc := propagate hρ (P := fun x ↦ f a + e a = f x + e x)
    (fun x y hxy h' ↦ h'.trans (hp x y hxy)) (a := a) rfl b
  rw [hf] at hc
  exact he (add_left_cancel hc)

end TopologyByExample.MeanChainable
