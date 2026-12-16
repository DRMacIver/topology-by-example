/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.Develop

/-!
# A symmetrizable fan failing the fourth diagonal selection property

Each row converges to infinitely many intermediate points and these points
converge to the apex. Every open neighbourhood of the apex therefore contains
a tail of each row, although it may omit one point from every row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SymmetricFan

/-- The apex, intermediate points and isolated row points. -/
inductive Point
  | apex
  | bridge (i j : ℕ)
  | row (i k : ℕ)


open Point

instance : Countable Point := by
  let f : Point → Option (Bool × ℕ × ℕ)
    | apex => none
    | bridge i j => some (false, i, j)
    | row i k => some (true, i, k)
  have hi : Function.Injective f := by
    intro x y h
    cases x <;> cases y <;> simp_all [f]
  exact hi.countable

instance : Nontrivial Point := ⟨apex, row 0 0, by simp⟩

/-- A link at level $n$ either meets the apex or joins two points in the same row. -/
def Link (n : ℕ) : Point → Point → Prop
  | apex, bridge _ j | bridge _ j, apex => n ≤ j
  | bridge i _, row l k | row l k, bridge i _ => i = l ∧ n ≤ k
  | _, _ => False

/-- The diagonal together with all neighbours linked at this level. -/
def ball (n : ℕ) (x : Point) := {y | x = y ∨ Link n x y}

private theorem mono (x : Point) : Antitone fun n ↦ ball n x := by
  intro n m h y hy
  rcases hy with rfl | hy
  · exact Or.inl rfl
  right
  cases x <;> cases y <;> simp only [Link] at * <;> grind

instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ n, ball n x ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ h g x hx := by
    obtain ⟨n, hn⟩ := h x hx.1
    obtain ⟨m, hm⟩ := g x hx.2
    exact ⟨max n m, subset_inter ((mono x (le_max_left _ _)).trans hn)
      ((mono x (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨n, hn⟩ := h U hu x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

/-- These balls are symmetric, decreasing and separate points. -/
theorem symmetrizable : Develop.Symmetrizable Point := by
  refine ⟨ball, fun _ _ ↦ Or.inl rfl, ?_, mono, ?_, fun _ ↦ Iff.rfl⟩
  · intro n x y h
    rcases h with rfl | h
    · exact Or.inl rfl
    right
    cases x <;> cases y <;> exact h
  · intro x y h
    by_contra he
    have hs (n) : Link n x y := (h n).resolve_left he
    let index : Point → ℕ
      | apex => 0
      | bridge _ j | row _ j => j
    specialize hs (max (index x) (index y) + 1)
    cases x <;> cases y <;> simp only [Link, index] at hs <;> omega

private theorem tendsto (i : ℕ) : Tendsto (row i) atTop (𝓝 apex) := by
  rw [tendsto_def]
  intro U hu
  obtain ⟨V, hVU, ho, ha⟩ := mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := ho apex ha
  obtain ⟨m, hm⟩ := ho (bridge i n) (hn (Or.inr (le_refl n)))
  exact eventually_atTop.2 ⟨m, fun _ hk ↦ hVU (hm (Or.inr ⟨rfl, hk⟩))⟩

private def avoid (d : ℕ → ℕ) : Set Point := {x | ∀ i, x ≠ row i (d i)}

private theorem open_avoid (d : ℕ → ℕ) : IsOpen (avoid d) := by
  intro x hx
  cases x with
  | apex =>
    refine ⟨0, fun y hy i he ↦ ?_⟩
    subst y
    simp [ball, Link] at hy
  | bridge i j =>
    refine ⟨d i + 1, fun y hy l he ↦ ?_⟩
    subst y
    simp only [ball, mem_ofPred_eq, Link] at hy
    grind
  | row i k =>
    refine ⟨k+1, fun y hy l he ↦ ?_⟩
    subst y
    exact hx l (hy.resolve_right (by simp [Link]))

/-- No set meeting infinitely many rows converges to the apex. -/
theorem not_alphaFour : ¬Alpha.Space .four Point := by
  refine Alpha.not_four_of_fan apex row (fun _ _ _ _ h ↦ by simpa using h)
    tendsto fun d ↦ ?_
  exact ⟨_, (open_avoid d).mem_nhds (show apex ∈ avoid d from fun i ↦ by simp),
    fun n h ↦ h n rfl⟩

end TopologyByExample.SymmetricFan
