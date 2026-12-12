/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Diagonal
public import Mathlib.Algebra.BigOperators.Fin

/-!
# Ordered tuples and naturality

We relate the higher diagonal on tuples to the ordinary indexed face operators.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face

variable {I J α β γ : Type}

/-- Pushforward of a chain under a map of generators. -/
def push (f : I → J) := extend fun i ↦ gen (f i)

@[simp]
theorem push_gen (f : I → J) (i : I) : push f (gen i) = gen (f i) := by simp [push]

/-- Mapping all vertices. -/
def changeVerts (f : α → β) : Face α → Face β
  | vertex v => vertex (f v)
  | cone v s => cone (f v) (changeVerts f s)

/-- Indexed lists of vertices as faces. -/
def pack : (n : ℕ) → (Fin (n + 1) → α) → Face α
  | 0, f => vertex (f 0)
  | n + 1, f => cone (f 0) (pack n (f ∘ Fin.succ))

/-- The indexed list of vertices of a face. -/
def unpack : (s : Face α) → Fin (dim s + 1) → α
  | vertex v => fun _ ↦ v
  | cone v s => Fin.cons v (unpack s)

@[simp]
theorem pack_unpack (s : Face α) : pack (dim s) (unpack s) = s := by
  induction s with
  | vertex => rfl
  | cone v s ih =>
    change pack (dim s + 1) (Fin.cons v (unpack s)) = _
    rw [pack, Fin.cons_zero, show Fin.cons v (unpack s) ∘ Fin.succ = unpack s from by
      funext i; simp, ih]

@[simp]
theorem unpack_pack (n : ℕ) (f : Fin (n + 1) → α) :
    (⟨dim (pack n f), unpack (pack n f)⟩ : Σ m, Fin (m + 1) → α) = ⟨n, f⟩ := by
  induction n with
  | zero =>
    have : (fun _ : Fin 1 ↦ f 0) = f := funext fun i ↦ congrArg f (by omega)
    exact congrArg (Sigma.mk 0) this
  | succ n ih =>
    let L : (Σ m : ℕ, Fin (m + 1) → α) → (Σ m : ℕ, Fin (m + 1) → α) :=
      fun p ↦ ⟨p.1 + 1, Fin.cons (f 0) p.2⟩
    refine (congrArg L (ih (f ∘ Fin.succ))).trans ?_
    exact congrArg (Sigma.mk (n + 1)) (by
      funext i; refine Fin.cases ?_ ?_ i <;> simp)

@[simp]
theorem dim_pack (n : ℕ) (f : Fin (n + 1) → α) : dim (pack n f) = n :=
  congrArg Sigma.fst (unpack_pack n f)

@[simp]
theorem changeVerts_pack (f : α → β) (n : ℕ) (g : Fin (n + 1) → α) :
    changeVerts f (pack n g) = pack n (f ∘ g) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [pack, changeVerts, ih, Function.comp_apply]; rfl

/-- The ordinary boundary in indexed coordinates. -/
theorem boundaryGen_pack (n : ℕ) (f : Fin (n + 2) → α) :
    boundaryGen (pack (n + 1) f) = ∑ i, gen (pack n (f ∘ Fin.succAbove i)) := by
  induction n with
  | zero =>
    rw [Fin.sum_univ_two]
    simp only [pack, boundaryGen, map_zero, add_zero, apex, extend_gen]
    rfl
  | succ n ih =>
    rw [pack, boundaryGen, ih, map_sum]
    conv_rhs => rw [Fin.sum_univ_succ]
    have h : apex (f 0) (gen (pack (n + 1) (f ∘ Fin.succ))) = 0 := by
      rw [pack]
      simp [apex]
    rw [h, add_zero, show (0 : Fin (n + 3)).succAbove = Fin.succ from by funext i; simp]
    congr 1
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    have he : (f ∘ Fin.succ) ∘ i.succAbove =
        (f ∘ i.succ.succAbove) ∘ Fin.succ := by
      funext j
      simp only [Function.comp_apply]
      congr 1
      simp only [Fin.succAbove]
      split_ifs <;> simp_all [Fin.lt_def]
      omega
    simp [prefixMap, pack, he]

/-- Agreement on the support suffices to compare images. -/
theorem agree {M : Type} [AddCommMonoid M] [Module (ZMod 2) M]
    {A B : Chains I →ₗ[ZMod 2] M} {c : Chains I}
    (h : ∀ i, c i ≠ 0 → A (gen i) = B (gen i)) : A c = B c := by
  have hc : c = ∑ i ∈ c.support, c i • gen i := by
    simpa [gen, Finsupp.sum, Finsupp.smul_single] using c.sum_single.symm
  rw [hc, map_sum, map_sum]
  refine Finset.sum_congr rfl fun i hi ↦ ?_
  rw [map_smul, map_smul, h i (Finsupp.mem_support_iff.mp hi)]

/-- Evaluate a cochain on a mod-two chain. -/
abbrev form (f : I → ZMod 2) := Finsupp.linearCombination (ZMod 2) f

@[simp]
theorem form_gen (f : I → ZMod 2) (i : I) : form f (gen i) = f i := by simp [form, gen]

/-- Specialization of support agreement to cochains. -/
theorem form_congr {f g : I → ZMod 2} {c : Chains I} (h : ∀ i, c i ≠ 0 → f i = g i) :
    form f c = form g c := by
  exact agree (fun i hi ↦ by simpa only [form_gen] using h i hi)

/-- Naturality of the higher diagonal. -/
theorem push_diagGen (f : α → β) (s : Face α) :
    push (Prod.map (changeVerts f) (changeVerts f)) (diagGen s) = diagGen (changeVerts f s) := by
  induction s with
  | vertex => simp [diagGen, changeVerts]
  | cone v s ih =>
    let L := push (Prod.map (changeVerts f) (changeVerts f))
    have h (c : Chains (Face α × Face α)) : L (step v c) = step (f v) (L c) := by
      refine chainsInduction (P := fun x ↦ L (step v x) = step (f v) (L x)) c
        (by simp) (fun a b ha hb ↦ by simp [ha, hb]) ?_
      rintro ⟨a, b⟩
      simp [step, L, changeVerts]
    rw [diagGen, changeVerts, diagGen, map_add, push_gen, h]
    simp [L, changeVerts, ih]

/-- A relabeling respects ordinary boundaries. -/
theorem push_boundaryGen (f : α → β) (s : Face α) :
    push (changeVerts f) (boundaryGen s) = boundaryGen (changeVerts f s) := by
  have h (n : ℕ) (g : Fin (n + 1) → α) :
      push (changeVerts f) (boundaryGen (pack n g)) = boundaryGen (changeVerts f (pack n g)) := by
    cases n with
    | zero => simp [pack, changeVerts, boundaryGen]
    | succ n => simp only [changeVerts_pack, boundaryGen_pack, map_sum, push_gen]; rfl
  simpa using h (dim s) (unpack s)


end TopologyByExample.OpenProblems.Schauder.HigherDiagonal
