/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Fibres

/-!
# Weak bases and symmetric balls across fibres

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open Develop RadialMore

namespace Fibres

variable {X I : Type*} {p : X → I}

/-- Keep the central ball inside the fibre, and all fibres over the
other labels in the base ball. -/
def joined (p : X → I) (B : ℕ → I → Set I)
    (C : ∀ i, ℕ → (p ⁻¹' {i}) → Set (p ⁻¹' {i})) (n : ℕ) (x : X) : Set X :=
  across p B n x ∪ inside p C n x

variable {B : ℕ → I → Set I} {C : ∀ i, ℕ → (p ⁻¹' {i}) → Set (p ⁻¹' {i})}

theorem joined_balls (hb : Balls B) (hc : ∀ i, Balls (C i)) : Balls (joined p B C) :=
  ⟨fun _ _ ↦ .inl (.inl rfl), fun x _ _ he ↦ union_subset_union
    ((across_balls p hb).anti x he) ((inside_balls hc).anti x he)⟩

theorem joined_symm (hb : ∀ n i j, j ∈ B n i → i ∈ B n j)
    (hc : ∀ i n x y, y ∈ C i n x → x ∈ C i n y) (n : ℕ) (x y : X)
    (hy : y ∈ joined p B C n x) : x ∈ joined p B C n y := by
  rcases hy with (rfl | ⟨hy, he⟩) | hy
  · exact .inl (.inl rfl)
  · exact .inl (.inr ⟨hb _ _ _ hy, Ne.symm he⟩)
  let u : p ⁻¹' {p x} := ⟨x, rfl⟩
  let v : p ⁻¹' {p x} := ⟨y, inside_label hy⟩
  exact .inr ((inside_mem C n v u).mpr (hc _ n u v ((inside_mem C n u v).mp hy)))

theorem joined_sep (hb : Balls B) (hd : ∀ i j, (∀ n, j ∈ B n i) → i = j)
    (he : ∀ i x y, (∀ n, y ∈ C i n x) → x = y) (x y : X)
    (hy : ∀ n, y ∈ joined p B C n x) : x = y := by
  have hl : p y = p x := by
    refine (hd _ _ fun n ↦ ?_).symm
    rcases hy n with (rfl | ⟨h, _⟩) | h
    · exact hb.self _ _
    · exact h
    rw [inside_label h]
    exact hb.self _ _
  by_contra hne
  let u : p ⁻¹' {p x} := ⟨x, rfl⟩
  let v : p ⁻¹' {p x} := ⟨y, hl⟩
  apply hne
  refine congrArg Subtype.val (he _ u v fun n ↦ (inside_mem C n u v).mp ?_)
  exact (hy n).resolve_left fun h ↦ (h.resolve_left (Ne.symm hne)).2 hl

variable [TopologicalSpace X] [TopologicalSpace I]

theorem joined_iff (hp : Fibres p) (hb : Balls B) (hc : ∀ i, Balls (C i))
    (hbo : ∀ U, IsOpen U ↔ Pass B U) (hco : ∀ i U, IsOpen U ↔ Pass (C i) U) (U : Set X) :
    IsOpen U ↔ Pass (joined p B C) U := by
  unfold joined
  rw [pass_union (across_balls p hb) (inside_balls hc), pass_across hp.onto hbo,
    pass_inside hco, and_comm, hp.test]

/-- Weak first countability lifts from the base and all fibres. -/
theorem weak (hp : Fibres p) [Weak I] [∀ i, Weak (p ⁻¹' {i})] : Weak X := by
  obtain ⟨B, hb, ha, ho⟩ := Weak.out (X := I)
  choose C hc hd hf using fun i ↦ Weak.out (X := ↥(p ⁻¹' {i}))
  let D := fun n i ↦ B i n
  let E := fun i n (x : p ⁻¹' {i}) ↦ C i x n
  have hD : Balls D := ⟨fun n i ↦ hb i n, ha⟩
  have hE : ∀ i, Balls (E i) := fun i ↦ ⟨fun n x ↦ hc i x n, hd i⟩
  have h := joined_balls hD hE
  exact ⟨fun x n ↦ joined p D E n x, fun x n ↦ h.self n x, h.anti, hp.joined_iff hD hE ho hf⟩

/-- Symmetrizability lifts from the base and all fibres. -/
theorem symmetrizable (hp : Fibres p) [Symmetrizable I]
    [∀ i, Symmetrizable (p ⁻¹' {i})] : Symmetrizable X := by
  obtain ⟨B, hb, hs, ha, ht, ho⟩ := Symmetrizable.out (X := I)
  choose C hc hk hd he hf using fun i ↦ Symmetrizable.out (X := ↥(p ⁻¹' {i}))
  have hB : Balls B := ⟨hb, ha⟩
  have hC : ∀ i, Balls (C i) := fun i ↦ ⟨hc i, hd i⟩
  have h := joined_balls hB hC
  exact ⟨joined p B C, h.self, joined_symm hs hk, h.anti, joined_sep hB ht he,
    hp.joined_iff hB hC ho hf⟩

end Fibres

end TopologyByExample.FiniteRows
