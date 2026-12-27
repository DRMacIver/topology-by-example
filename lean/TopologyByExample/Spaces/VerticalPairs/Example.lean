/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalPairs.Selection
public import TopologyByExample.Spaces.VerticalPairs.Crossing
public import TopologyByExample.Spaces.VerticalPairs.Connection

/-!
# A connected set of vertical pairs with no nondegenerate connected selection

Retain every marked vertical unchanged. Off the marked lines the
selected points have distinct abscissas, so we can fill out all pairs
with negative ordinates. The selected points enforce connectedness and
the diagonal crossing argument excludes each connected selection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.VerticalPairs

namespace Layout

private theorem fibre (M : Layout) {S : Set (ℝ × ℝ)}
    (hs : ∀ p ∈ S, p.1 ∉ range M.pos) (hi : InjOn Prod.fst S) (x : ℝ) :
    ∃ Y : Set ℝ, Y.ncard = 2 ∧ (∀ m, x = M.pos m → Y = range (M.value m)) ∧
      (∀ y, (x, y) ∈ S → y ∈ Y) ∧
      ∀ y ∈ Y, 0 ≤ y → (x, y) ∈ M.pins ∨ (x, y) ∈ S := by
  by_cases hx : x ∈ range M.pos
  · obtain ⟨m, rfl⟩ := hx
    refine ⟨range (M.value m), ?_, ?_, ?_, ?_⟩
    · rw [ncard_range_of_injective (M.value_injective m)]
      simp
    · intro n h
      rw [M.pos.injective h]
    · exact fun y hy ↦ (hs _ hy ⟨m, rfl⟩).elim
    rintro _ ⟨b, rfl⟩ _
    exact Or.inl (M.pin m b)
  have hr : ∀ m, x = M.pos m → False := fun m h ↦ hx ⟨m, h.symm⟩
  by_cases hy : ∃ y, (x, y) ∈ S
  · obtain ⟨y, hy⟩ := hy
    obtain ⟨z, hz, hzy⟩ : ∃ z : ℝ, z < 0 ∧ z ≠ y := by
      obtain ⟨z, hz⟩ := exists_lt (min 0 y)
      exact ⟨z, hz.trans_le (min_le_left _ _), (hz.trans_le (min_le_right _ _)).ne⟩
    refine ⟨{z, y}, ncard_pair hzy, fun m h ↦ (hr m h).elim, ?_, ?_⟩
    · intro t ht
      exact Or.inr (congrArg Prod.snd (hi ht hy rfl))
    rintro t (rfl | ht) h
    · exact (hz.not_ge h).elim
    rw [mem_singleton_iff.mp ht]
    exact Or.inr hy
  refine ⟨{-1, -2}, ncard_pair (by norm_num), fun m h ↦ (hr m h).elim,
    fun y h ↦ (hy ⟨y, h⟩).elim, ?_⟩
  rintro t ht h
  simp only [mem_insert_iff, mem_singleton_iff] at ht
  rcases ht with rfl | rfl <;> norm_num at h

end Layout

private theorem double_fibre {A C : Set (ℝ × ℝ)}
    (hf : ∀ x : ℝ, {y : ℝ | (x, y) ∈ A}.ncard = 2) (hs : C ⊆ A)
    (hn : ¬ InjOn Prod.fst C) : ∃ x : ℝ, {y : ℝ | (x, y) ∈ C}.ncard = 2 := by
  by_contra! h
  refine hn ?_
  rintro ⟨x, y⟩ hp ⟨z, t⟩ hq he
  change x = z at he
  subst z
  have ha := finite_of_ncard_pos ((show 0 < 2 by decide).trans_eq (hf x).symm)
  have hs' : {y : ℝ | (x, y) ∈ C} ⊆ {y : ℝ | (x, y) ∈ A} := fun _ hy ↦ hs hy
  have hle := (ncard_le_ncard hs' ha).trans_eq (hf x)
  have hlt := hle.lt_of_ne (h x)
  exact Prod.ext rfl ((ncard_le_one (ha.subset hs')).mp (Nat.le_of_lt_succ hlt) y hp t hq)

/-- A connected plane set meeting every vertical in two points whose
nondegenerate connected subsets must contain a whole vertical pair. -/
theorem exists_vertical_pairs :
    ∃ A : Set (ℝ × ℝ), IsConnected A ∧
      (∀ x : ℝ, {y : ℝ | (x, y) ∈ A}.ncard = 2) ∧
      ∀ C ⊆ A, IsConnected C → C.Nontrivial → ∃ x : ℝ, {y : ℝ | (x, y) ∈ C}.ncard = 2 := by
  obtain ⟨M⟩ := exists_layout
  obtain ⟨S, hs, hi, hthin, hh⟩ := M.selection
  choose Y hy hr hsub hpos using M.fibre hs hi
  let A := {p : ℝ × ℝ | p.2 ∈ Y p.1}
  have hf : ∀ x : ℝ, {y : ℝ | (x, y) ∈ A}.ncard = 2 := hy
  refine ⟨A, ?_, hf, ?_⟩
  · apply connected_of_hits
    · intro x
      obtain ⟨y, z, _, he⟩ := ncard_eq_two.mp (hy x)
      exact ⟨y, show y ∈ Y x by rw [he]; simp⟩
    intro F hc hF
    by_cases hd : Disjoint F M.pins
    · obtain ⟨⟨x, y⟩, h, h'⟩ := hh F hc hF hd
      exact ⟨_, h, hsub x y h'⟩
    obtain ⟨_, h, m, b, rfl⟩ := not_disjoint_iff.mp hd
    exact ⟨_, h, show M.value m b ∈ Y (M.pos m) by rw [hr _ m rfl]; exact mem_range_self _⟩
  intro C hCA hc hne
  apply double_fibre hf hCA
  refine M.no_selection hc hne ?_ (fun p h ↦ hpos p.1 p.2 (hCA h)) hthin
  intro m p h he
  have hp : p.2 ∈ Y p.1 := hCA h
  rw [hr _ m he] at hp
  exact hp.imp fun _ h' ↦ h'.symm

end TopologyByExample.VerticalPairs
