/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayTip
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Spaces.RayTip

/-!
# Rigidity of the Khalimsky ray with a tip

The strict specializations determine the entire ray from its first vertex.
The remaining point has no least neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RayTip

open Space

/-- All sets containing every vertex are open. -/
theorem submaximal : SubmaximalSpace Space := by
  intro A hd
  have hv (n : ℕ) : vertex n ∈ A := by
    obtain ⟨_, rfl, h⟩ := hd.inter_open_nonempty _ (open_vertex n) (singleton_nonempty _)
    exact h
  exact ⟨fun _ _ ↦ ⟨hv _, hv _⟩, fun _ ↦ Eventually.of_forall hv⟩

/-- The intersection of the open tails is not open at the tip. -/
theorem not_alexandrov : ¬ AlexandrovDiscrete Space := by
  intro _
  have h := isOpen_iInter open_tail
  obtain ⟨n, hn⟩ := (h.2 (mem_iInter.mpr fun _ ↦ trivial)).exists
  exact Nat.not_succ_le_self n (mem_iInter.mp hn (n + 1))

private def Below (x y : Space) : Prop := x ⤳ y ∧ x ≠ y

private theorem Below.map {x y : Space} (h : Below x y) (e : Space ≃ₜ Space) :
    Below (e x) (e y) := ⟨h.1.map e.continuous, e.injective.ne h.2⟩

private theorem left (n : ℕ) : Below (vertex n) (edge n) :=
  ⟨specializes_iff_forall_open.mpr fun _ h he ↦ (h.1 n he).1, by simp⟩

private theorem right (n : ℕ) : Below (vertex (n + 1)) (edge n) :=
  ⟨specializes_iff_forall_open.mpr fun _ h he ↦ (h.1 n he).2, by simp⟩

private theorem endpoints {x y : Space} (h : Below x y) :
    ∃ n, y = edge n ∧ (x = vertex n ∨ x = vertex (n + 1)) := by
  have hm := specializes_iff_forall_open.mp h.1
  cases y with
  | tip =>
    cases x with
    | tip => exact (h.2 rfl).elim
    | vertex n => exact (Nat.not_succ_le_self n (hm _ (open_tail (n + 1)) trivial)).elim
    | edge n => exact False.elim (hm _ (open_tail 0) trivial)
  | vertex n => exact (h.2 (hm _ (open_vertex n) rfl)).elim
  | edge n =>
    exact ⟨n, rfl, Or.resolve_left (hm _ (open_span n) (.inl rfl)) h.2⟩

private theorem fixed_zero (e : Space ≃ₜ Space) : e (vertex 0) = vertex 0 := by
  have uniq (z) (hz : Below (e (vertex 0)) z) : z = e (edge 0) := by
    have he := hz.map e.symm
    rw [e.symm_apply_apply] at he
    obtain ⟨n, hn, hv⟩ := endpoints he
    obtain rfl : n = 0 := by simpa [eq_comm] using hv
    exact e.symm_apply_eq.mp hn
  have aux (n : ℕ) (h : e (vertex 0) = vertex (n + 1)) : False := by
    have h₁ := uniq (edge n) (h.symm ▸ right n)
    have h₂ := uniq (edge (n + 1)) (h.symm ▸ left (n + 1))
    simpa using h₁.trans h₂.symm
  obtain ⟨n, _, hv | hv⟩ := endpoints ((left 0).map e)
  · cases n with
    | zero => exact hv
    | succ n => exact (aux n hv).elim
  exact (aux n hv).elim

private theorem fixed (e : Space ≃ₜ Space) (n : ℕ) :
    e (vertex n) = vertex n ∧ e (edge n) = edge n := by
  induction n with
  | zero =>
    have h := (left 0).map e
    rw [fixed_zero] at h
    obtain ⟨m, he, hv⟩ := endpoints h
    obtain rfl : m = 0 := by simpa [eq_comm] using hv
    exact ⟨fixed_zero e, he⟩
  | succ n ih =>
    have h := (right n).map e
    rw [ih.2] at h
    obtain ⟨m, he, hv⟩ := endpoints h
    obtain rfl : n = m := Space.edge.inj he
    have hv' := hv.resolve_left (by rw [← ih.1]; simp)
    have h' := (left (n + 1)).map e
    rw [hv'] at h'
    obtain ⟨m, hm, h₁ | h₂⟩ := endpoints h'
    · exact ⟨hv', by rw [hm, Space.vertex.inj h₁]⟩
    have he' := Nat.succ.inj (Space.vertex.inj h₂)
    subst m
    rw [← ih.2] at hm
    simp at hm

/-- The specialization relation fixes each vertex, then each edge and the tip. -/
instance : RigidSpace Space where
  out e := by
    ext x
    change e x = x
    cases x with
    | vertex n => exact (fixed e n).1
    | edge n => exact (fixed e n).2
    | tip =>
      cases h : e tip with
      | tip => rfl
      | vertex n => rw [← (fixed e n).1] at h; simp at h
      | edge n => rw [← (fixed e n).2] at h; simp at h

end TopologyByExample.RayTip
