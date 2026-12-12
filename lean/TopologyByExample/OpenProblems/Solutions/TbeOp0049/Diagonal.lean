/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# A mod-two higher diagonal on ordered simplices

Take the sum of the higher diagonals, forgetting the grading. Its target is the
space of chains on pairs of faces with differential given by the ordinary tensor
differential plus the identity and transposition. A recurrence adjoining the first
vertex proves the chain identity. This construction is intended for the remaining
symmetric square problem in the Schauder reduction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

/-- A nonempty ordered tuple of vertices. -/
inductive Face (α : Type)
  | vertex (x : α)
  | cone (x : α) (s : Face α)

open Face

/-- Mod-two chains in all degrees on a set of generators. -/
abbrev Chains (I : Type) := I →₀ ZMod 2

variable {I J α : Type}

/-- A generator with coefficient one. -/
def gen (s : I) : Chains I := Finsupp.single s 1

/-- Linear extension of a rule on generators. -/
def extend (v : I → Chains J) := Finsupp.linearCombination (ZMod 2) v

@[simp]
theorem extend_gen (v : I → Chains J) (s : I) : extend v (gen s) = v s := by
  simp [extend, gen]

/-- Check a statement on sums and generators over the two-element field. -/
theorem chainsInduction {P : Chains I → Prop} (c : Chains I) (h₀ : P 0)
    (hadd : ∀ a b, P a → P b → P (a + b)) (h : ∀ s, P (gen s)) : P c := by
  refine Finsupp.induction_linear c h₀ hadd fun s r ↦ ?_
  rcases (by decide : ∀ r : ZMod 2, r = 0 ∨ r = 1) r with rfl | rfl
  · rwa [Finsupp.single_zero]
  · exact h s

/-- Linear coning of chains. -/
def prefixMap (v : α) := extend fun s ↦ gen (cone v s)

/-- Projection of a vertex to `v`, killing all higher degrees. -/
def apex (v : α) := extend fun s : Face α ↦
  match s with
  | vertex _ => gen (vertex v)
  | cone _ _ => 0

/-- The ordinary unaugmented boundary, via the formula for a cone. -/
def boundaryGen : Face α → Chains (Face α)
  | vertex _ => 0
  | cone v s => gen s + prefixMap v (boundaryGen s) + apex v (gen s)

/-- The boundary operator on chains. -/
def boundary (α : Type) := extend (boundaryGen (α := α))

/-- Fix the first factor of a tensor product. -/
def left (s : Face α) := extend fun t : Face α ↦ gen (s, t)

/-- Fix the second factor of a tensor product. -/
def right (t : Face α) := extend fun s : Face α ↦ gen (s, t)

/-- The mod-two differential on pairs, including the identity and the transposition. -/
def delta (α : Type) := extend fun p : Face α × Face α ↦
  right p.2 (boundaryGen p.1) + left p.1 (boundaryGen p.2) + gen p + gen p.swap

/-- The two terms with an initial vertex in the first component. -/
def step (v : α) := extend fun p : Face α × Face α ↦
  gen (cone v p.1, p.2) + gen (cone v p.2, cone v p.1)

/-- The sum of the higher diagonals of one simplex. -/
def diagGen : Face α → Chains (Face α × Face α)
  | vertex v => gen (vertex v, vertex v)
  | cone v s => gen (vertex v, cone v s) + step v (diagGen s)

/-- Linear extension of the higher diagonal. -/
def diag (α : Type) := extend (diagGen (α := α))

/-- Augmentation on the left factor. -/
def projectRight (α : Type) := extend fun p : Face α × Face α ↦
  match p.1 with
  | vertex _ => gen p.2
  | cone _ _ => 0

/-- Augmentation on the right factor. -/
def projectLeft (α : Type) := extend fun p : Face α × Face α ↦
  match p.2 with
  | vertex _ => gen p.1
  | cone _ _ => 0

private theorem projectRight_step (v : α) (d : Chains (Face α × Face α)) :
    projectRight α (step v d) = 0 := by
  refine chainsInduction (P := fun c ↦ projectRight α (step v c) = 0) d
    (by simp) (fun a b ha hb ↦ by simp [ha, hb]) ?_
  rintro ⟨s, t⟩
  simp [step, projectRight]

private theorem projectLeft_step (v : α) (d : Chains (Face α × Face α)) :
    projectLeft α (step v d) = prefixMap v (projectLeft α d) := by
  refine chainsInduction (P := fun c ↦ projectLeft α (step v c) = prefixMap v (projectLeft α c)) d
    (by simp) (fun a b ha hb ↦ by simp [ha, hb]) ?_
  rintro ⟨s, t⟩
  cases t <;> simp [step, projectLeft, prefixMap]

/-- Right projection of the higher diagonal. -/
theorem projectRight_diag (s : Face α) : projectRight α (diagGen s) = gen s := by
  cases s with
  | vertex => simp [diagGen, projectRight]
  | cone => rw [diagGen, map_add, projectRight_step, add_zero]; simp [projectRight]

/-- Left projection of the higher diagonal. -/
theorem projectLeft_diag (s : Face α) : projectLeft α (diagGen s) = gen s := by
  induction s with
  | vertex => simp [diagGen, projectLeft]
  | cone v s ih =>
    rw [diagGen, map_add, projectLeft_step, ih]
    simp [projectLeft, prefixMap]

private theorem step_right (v : α) (b : Face α) (u : Chains (Face α)) :
    step v (right b u) = right b (prefixMap v u) + left (cone v b) (prefixMap v u) := by
  refine chainsInduction (P := fun x ↦ step v (right b x) =
    right b (prefixMap v x) + left (cone v b) (prefixMap v x)) u (by simp)
    (fun a b ha hb ↦ by simp [ha, hb]; ac_rfl) ?_
  intro s
  simp [step, prefixMap, right, left]

private theorem step_left (v : α) (a : Face α) (u : Chains (Face α)) :
    step v (left a u) = left (cone v a) u + right (cone v a) (prefixMap v u) := by
  refine chainsInduction (P := fun x ↦ step v (left a x) =
    left (cone v a) x + right (cone v a) (prefixMap v x)) u (by simp)
    (fun a b ha hb ↦ by simp [ha, hb]; ac_rfl) ?_
  intro s
  simp [step, prefixMap, right, left]

/-- The pair differential on a generator. -/
theorem delta_gen (s t : Face α) : delta α (gen (s, t)) =
    right t (boundaryGen s) + left s (boundaryGen t) + gen (s, t) + gen (t, s) := by
  simp [delta]

private theorem step_gen (v : α) (s t : Face α) : step v (gen (s, t)) =
    gen (cone v s, t) + gen (cone v t, cone v s) := by
  simp [step]

private theorem delta_step (v : α) (d : Chains (Face α × Face α)) :
    delta α (step v d) + step v (delta α d) =
      d + left (vertex v) (projectRight α d) +
        left (vertex v) (prefixMap v (projectLeft α d)) +
        right (vertex v) (prefixMap v (projectRight α d)) := by
  refine chainsInduction (P := fun x ↦ delta α (step v x) + step v (delta α x) =
      x + left (vertex v) (projectRight α x) +
        left (vertex v) (prefixMap v (projectLeft α x)) +
        right (vertex v) (prefixMap v (projectRight α x))) d (by simp) ?_ ?_
  · intro s t hs ht
    simp only [map_add]
    rw [add_add_add_comm, hs, ht]
    ac_rfl
  rintro ⟨a, b⟩
  simp only [map_add, step_gen, delta_gen, boundaryGen, step_right, step_left]
  cases a <;> cases b <;>
    simp only [apex, projectRight, projectLeft, prefixMap, left, right, extend_gen,
      map_zero, add_zero] <;>
    ext i <;> simp only [Finsupp.add_apply] <;> grind

private theorem diag_prefix (v : α) (c : Chains (Face α)) :
    diag α (prefixMap v c) = left (vertex v) (prefixMap v c) + step v (diag α c) := by
  refine chainsInduction (P := fun x ↦ diag α (prefixMap v x) =
    left (vertex v) (prefixMap v x) + step v (diag α x)) c (by simp)
    (fun a b ha hb ↦ by simp [ha, hb]; ac_rfl) ?_
  intro s
  simp [diag, prefixMap, diagGen, left]

private theorem diag_apex (v : α) (s : Face α) :
    diag α (apex v (gen s)) = left (vertex v) (apex v (gen s)) := by
  cases s <;> simp [diag, apex, diagGen, left]

private theorem add_eq_cancel {a b c : Chains I} (h : a + b = c) : a = c + b := by
  rw [← h]
  ext i
  simp only [Finsupp.add_apply]
  grind

/-- The higher diagonal identity on generators. -/
theorem delta_diagGen (s : Face α) : delta α (diagGen s) = diag α (boundaryGen s) := by
  induction s with
  | vertex v =>
    simp only [diagGen, delta_gen, boundaryGen, map_zero, zero_add]
    ext i
    simp only [Finsupp.add_apply, Finsupp.zero_apply]
    grind
  | cone v s ih =>
    have hc := add_eq_cancel (delta_step v (diagGen s))
    rw [ih, projectRight_diag, projectLeft_diag] at hc
    rw [diagGen, map_add, hc, boundaryGen, map_add, map_add, diag_prefix, diag_apex,
      delta_gen, boundaryGen, map_zero, zero_add]
    simp only [boundaryGen, left, right, prefixMap, map_add, extend_gen, diag]
    ext i
    simp only [Finsupp.add_apply]
    grind

/-- Dimension of a nonempty ordered simplex. -/
def dim : Face α → ℕ
  | vertex _ => 0
  | cone _ s => dim s + 1

/-- A nonempty face, with the inherited vertex order. -/
inductive Subface : Face α → Face α → Prop
  | first (v : α) : Subface (vertex v) (vertex v)
  | keep (v : α) {s t : Face α} : Subface s t → Subface (cone v s) (cone v t)
  | drop (v : α) {s t : Face α} : Subface s t → Subface s (cone v t)
  | apex (v : α) (t : Face α) : Subface (vertex v) (cone v t)

/-- Every simplex is its own face. -/
theorem Subface.refl (s : Face α) : Subface s s := by
  induction s with
  | vertex => exact .first _
  | cone v s ih => exact .keep v ih

/-- Taking faces cannot raise degree. -/
theorem Subface.dim_le {s t : Face α} (h : Subface s t) : dim s ≤ dim t := by
  induction h <;> simp_all [dim]; omega

/-- Support condition for a chain. -/
def Carried (P : I → Prop) (c : Chains I) : Prop := ∀ i, c i ≠ 0 → P i

/-- Every condition holds on the support of zero. -/
theorem carried_zero (P : I → Prop) : Carried P 0 := by simp [Carried]

/-- Verify the support condition on a generator. -/
theorem carried_gen {P : I → Prop} {s : I} (h : P s) : Carried P (gen s) := by
  classical
  intro i hi
  by_cases hsi : s = i
  · exact hsi ▸ h
  · simp [gen, hsi] at hi

/-- A support condition is stable under addition. -/
theorem Carried.add {P : I → Prop} {a b : Chains I} (ha : Carried P a)
    (hb : Carried P b) : Carried P (a + b) := by
  intro i hi
  by_cases h : a i = 0
  · exact hb i (by simpa [h] using hi)
  exact ha i h

/-- Support condition under linear extension. -/
theorem Carried.map {P : I → Prop} {Q : J → Prop} {v : I → Chains J}
    {a : Chains I} (ha : Carried P a) (h : ∀ i, P i → Carried Q (v i)) :
    Carried Q (extend v a) := by
  intro j hj
  by_contra hn
  apply hj
  rw [extend, Finsupp.linearCombination_apply, Finsupp.sum_apply, Finsupp.sum]
  refine Finset.sum_eq_zero fun i hi ↦ ?_
  have h0 : v i j = 0 := by
    by_contra hne
    exact hn (h i (ha i (Finsupp.mem_support_iff.mp hi)) j hne)
  simp [h0]

/-- The two proper-face terms in each step never fall below the input dimension
and at least one factor is a proper face. -/
def Lower (s : Face α) (p : Face α × Face α) : Prop :=
  Subface p.1 s ∧ Subface p.2 s ∧ dim s ≤ dim p.1 + dim p.2 ∧
    (dim p.1 < dim s ∨ dim p.2 < dim s)

private theorem carried_step (v : α) {s : Face α} {d : Chains (Face α × Face α)}
    (hd : Carried (Lower s) d) : Carried (Lower (cone v s)) (step v d) := by
  refine Carried.map hd ?_
  rintro ⟨a, b⟩ ⟨ha, hb, h, hlt⟩
  refine Carried.add (carried_gen ?_) (carried_gen ?_)
  · refine ⟨.keep v ha, .drop v hb, ?_, Or.inr (Nat.lt_succ_of_le hb.dim_le)⟩
    simp only [dim] at *
    omega
  · refine ⟨.keep v hb, .keep v ha, ?_⟩
    simp only [dim] at *
    omega

/-- The highest-degree term occurs once. All other pairs consist of faces of the
input, at least one of them proper, of total degree at least that of the input. -/
theorem diagGen_decomposition (s : Face α) :
    ∃ d, diagGen s = gen (s, s) + d ∧ Carried (Lower s) d := by
  induction s with
  | vertex v => exact ⟨0, by simp [diagGen], carried_zero _⟩
  | cone v s ih =>
    obtain ⟨d, hd, h⟩ := ih
    refine ⟨gen (vertex v, cone v s) + gen (cone v s, s) + step v d, ?_,
      Carried.add (Carried.add (carried_gen ?_) (carried_gen ?_)) (carried_step v h)⟩
    · rw [diagGen, hd, map_add, step_gen]
      ac_rfl
    · refine ⟨.apex v s, .refl _, ?_⟩
      simp [dim]
    · refine ⟨.refl _, .drop v (.refl _), ?_⟩
      simp [dim]

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal
