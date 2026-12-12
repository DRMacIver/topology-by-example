/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Singular

/-!
# Cones and recursion on boundaries

The complex of nonempty tuples and the tensor product of two such complexes
have a natural dimension filtration. We build chains recursively on their
boundaries, using the elementary contraction to a vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Tate (F)

variable {I J K α β : Type}

/-- Commuting a linear map with extension of generators. -/
theorem map_extend (L : Chains J →ₗ[F] Chains K) (v : I → Chains J) (c : Chains I) :
    L (extend v c) = extend (fun i ↦ L (v i)) c := by
  refine chainsInduction (P := fun x ↦ L (extend v x) = extend (fun i ↦ L (v i)) x) c
    (by simp) (fun a b ha hb ↦ by simp [ha, hb]) (by simp)

/-- Extension applied after a change of generators. -/
theorem extend_push (v : J → Chains K) (f : I → J) (c : Chains I) :
    extend v (push f c) = extend (v ∘ f) c := by
  refine chainsInduction (P := fun x ↦ extend v (push f x) = extend (v ∘ f) x) c
    (by simp) (fun a b ha hb ↦ by simp [ha, hb]) (by simp)

/-- Agreement on the support suffices for linear extensions. -/
theorem extend_congr {v w : I → Chains J} {c : Chains I}
    (h : ∀ i, c i ≠ 0 → v i = w i) : extend v c = extend w c :=
  agree (fun i hi ↦ by rw [extend_gen, extend_gen, h i hi])

/-- Extend a sum pointwise. -/
theorem extend_add (v w : I → Chains J) (c : Chains I) :
    extend (fun i ↦ v i + w i) c = extend v c + extend w c := by
  refine chainsInduction (P := fun x ↦ extend (fun i ↦ v i + w i) x =
    extend v x + extend w x) c (by simp) (fun a b ha hb ↦ by simp [ha, hb]; ac_rfl) (by simp)

/-- Define a family of chains by a recursion on the boundary. -/
theorem rec_exists (C : Tate.Complex I) (step : I → Chains J → Chains J) :
    ∃ v : I → Chains J, ∀ i, v i = step i (extend v (C.bd i)) := by
  let w : ℕ → I → Chains J := Nat.rec 0 (fun _ f i ↦ step i (extend f (C.bd i)))
  have hw (n : ℕ) (i : I) : w (n + 1) i = step i (extend (w n) (C.bd i)) := rfl
  let v := fun i ↦ w (C.deg i + 1) i
  refine ⟨v, fun i ↦ ?_⟩
  rw [show v i = _ from hw (C.deg i) i]
  exact congrArg (step i) (extend_congr fun j hj ↦ by rw [← C.lower i j hj])

/-- Induction over the terms occurring in the boundary. -/
theorem bd_induction (C : Tate.Complex I) (P : I → Prop)
    (h : ∀ i, (∀ j, C.bd i j ≠ 0 → P j) → P i) (i : I) : P i := by
  induction i using WellFounded.induction (measure C.deg).wf with
  | h i ih => exact h i fun j hj ↦ ih j ((Nat.lt_succ_self _).trans_eq (C.lower i j hj))

/-- First vertex of a tuple. -/
def headV : Face α → α
  | vertex v => v
  | cone v _ => v

@[simp]
theorem headV_change (f : α → β) (s : Face α) :
    headV (changeVerts f s) = f (headV s) := by cases s <;> rfl

@[simp]
theorem dim_change (f : α → β) (s : Face α) : dim (changeVerts f s) = dim s := by
  induction s <;> simp [dim, changeVerts, *]

@[simp]
theorem changeVerts_comp {γ : Type} (g : β → γ) (f : α → β) (s : Face α) :
    changeVerts g (changeVerts f s) = changeVerts (g ∘ f) s := by
  induction s <;> simp [changeVerts, *]

/-- Naturality of coning. -/
theorem push_prefix (f : α → β) (v : α) (c : Chains (Face α)) :
    push (changeVerts f) (prefixMap v c) = prefixMap (f v) (push (changeVerts f) c) := by
  refine chainsInduction (P := fun x ↦ push (changeVerts f) (prefixMap v x) =
    prefixMap (f v) (push (changeVerts f) x)) c (by simp)
    (fun a b ha hb ↦ by simp [ha, hb]) (by simp [prefixMap, changeVerts])

/-- Contraction by adjoining an initial vertex. -/
theorem boundary_prefix (v : α) (c : Chains (Face α)) :
    boundary α (prefixMap v c) = c + prefixMap v (boundary α c) + apex v c := by
  refine chainsInduction (P := fun x ↦ boundary α (prefixMap v x) =
    x + prefixMap v (boundary α x) + apex v x) c (by simp)
    (fun a b ha hb ↦ by simp [ha, hb]; ac_rfl) (by simp [prefixMap, boundary, boundaryGen])

@[simp]
theorem apex_prefix (w v : α) (c : Chains (Face α)) : apex w (prefixMap v c) = 0 := by
  refine chainsInduction (P := fun x ↦ apex w (prefixMap v x) = 0) c (by simp)
    (fun a b ha hb ↦ by simp [ha, hb]) (by simp [apex, prefixMap])

@[simp]
theorem apex_boundaryGen (v : α) (s : Face α) : apex v (boundaryGen s) = 0 := by
  cases s with
  | vertex => simp [boundaryGen]
  | cone w s =>
    rw [boundaryGen, map_add, map_add, apex_prefix]
    cases s <;> simp only [apex, extend_gen, map_zero, add_zero]
    ext i
    simp only [Finsupp.add_apply, Finsupp.zero_apply]
    grind

@[simp]
theorem boundary_apex (v : α) (s : Face α) : boundary α (apex v (gen s)) = 0 := by
  cases s <;> simp [apex, boundary, boundaryGen]

/-- The tuple boundary squares to zero. -/
theorem boundary_sq (s : Face α) : boundary α (boundaryGen s) = 0 := by
  induction s with
  | vertex => simp [boundaryGen]
  | cone v s ih =>
    rw [boundaryGen, map_add, map_add, boundary_apex, boundary_prefix, ih,
      apex_boundaryGen, map_zero, add_zero, add_zero, add_zero]
    rw [boundary, extend_gen]
    ext i
    simp only [Finsupp.add_apply, Finsupp.zero_apply]
    grind

theorem boundary_lower (s : Face α) : Carried (fun t ↦ dim t + 1 = dim s) (boundaryGen s) := by
  induction s with
  | vertex => exact carried_zero _
  | cone v s ih =>
    rw [boundaryGen]
    refine Carried.add (Carried.add (carried_gen rfl) (Carried.map ih ?_)) ?_
    · exact fun t ht ↦ carried_gen (congrArg Nat.succ ht)
    · cases s with
      | vertex w => rw [apex, extend_gen]; exact carried_gen rfl
      | cone => rw [apex, extend_gen]; exact carried_zero _

/-- Tuple complex. -/
def tuples (α : Type) : Tate.Complex (Face α) where
  deg := dim
  bd := boundaryGen
  lower := boundary_lower
  sq := boundary_sq

/-- A pair of nonempty tuples. -/
abbrev Pair (α β : Type) := Face α × Face β

/-- The sum of the dimensions. -/
def sumDim (p : Pair α β) := dim p.1 + dim p.2

/-- The ordinary tensor differential on a pair of tuples. -/
def tensorBd (p : Pair α β) :=
  push (fun a ↦ (a, p.2)) (boundaryGen p.1) + push (fun b ↦ (p.1, b)) (boundaryGen p.2)

private theorem cross_comm (x : Chains (Face α)) (y : Chains (Face β)) :
    extend (fun a ↦ push (fun b ↦ (a, b)) y) x =
      extend (fun b ↦ push (fun a ↦ (a, b)) x) y := by
  refine chainsInduction (P := fun c ↦ extend (fun a ↦ push (fun b ↦ (a, b)) y) c =
    extend (fun b ↦ push (fun a ↦ (a, b)) c) y) x ?_ ?_ ?_
  · rw [map_zero]
    simp only [map_zero]
    exact (Finsupp.linearCombination_zero_apply F y).symm
  · intro a b ha hb
    simp only [map_add, ha, hb]
    rw [extend_add (fun x ↦ push (fun y ↦ (y, x)) a) (fun x ↦ push (fun y ↦ (y, x)) b)]
  · intro a
    simp only [extend_gen, push_gen]
    rfl

theorem tensor_sq (p : Pair α β) : extend tensorBd (tensorBd p) = 0 := by
  rcases p with ⟨a,b⟩
  rw [tensorBd, map_add, extend_push, extend_push]
  simp only [Function.comp_def, tensorBd]
  rw [extend_add (fun x ↦ push (fun z ↦ (z, b)) (boundaryGen x))
      (fun x ↦ push (fun z ↦ (x, z)) (boundaryGen b)),
    extend_add (fun x ↦ push (fun z ↦ (z, x)) (boundaryGen a))
      (fun x ↦ push (fun z ↦ (a, z)) (boundaryGen x)),
    ← map_extend _ boundaryGen, ← map_extend _ boundaryGen, cross_comm]
  simp only [← show boundary α = extend boundaryGen from rfl,
    ← show boundary β = extend boundaryGen from rfl, boundary_sq, map_zero, zero_add, add_zero]
  ext i
  simp only [Finsupp.add_apply, Finsupp.zero_apply]
  grind

theorem tensor_lower (p : Pair α β) :
    Carried (fun q ↦ sumDim q + 1 = sumDim p) (tensorBd p) := by
  refine Carried.add (Carried.map (boundary_lower _) ?_) (Carried.map (boundary_lower _) ?_)
  · intro i hi
    exact carried_gen (by simp only [sumDim]; omega)
  · intro i hi
    exact carried_gen (by simp only [sumDim]; omega)

/-- Complex of pairs with the ordinary tensor differential. -/
def pairs (α β : Type) : Tate.Complex (Pair α β) where
  deg := sumDim
  bd := tensorBd
  lower := tensor_lower
  sq := tensor_sq


/-- The tensor differential is natural in the vertices. -/
theorem push_tensor {γ δ : Type} (f : α → γ) (g : β → δ) (p : Pair α β) :
    push (Prod.map (changeVerts f) (changeVerts g)) (tensorBd p) =
      tensorBd (Prod.map (changeVerts f) (changeVerts g) p) := by
  simp only [tensorBd, map_add, push_push, Prod.map, ← push_boundaryGen]
  rfl

/-- Transposition preserves the tensor differential. -/
theorem swap_tensor (p : Pair α β) :
    push Prod.swap (tensorBd p) = tensorBd p.swap := by
  simp only [tensorBd, map_add, push_push, Prod.swap]
  rw [add_comm]
  rfl

private theorem vertex_sum_boundary (v : β) (s : Face α) :
    extend (fun t : Face α ↦ if dim t = 0 then gen (vertex v) else 0) (boundaryGen s) = 0 := by
  let f : α → β := fun _ ↦ v
  have h := congrArg (push (changeVerts f)) (apex_boundaryGen (headV s) s)
  rw [map_zero, apex, map_extend] at h
  refine Eq.trans (extend_congr ?_) h
  intro t _
  cases t <;> simp [dim, changeVerts, f]

theorem vertex_sum_tensor (v : K) (p : Pair α β) :
    extend (fun q : Pair α β ↦ if sumDim q = 0 then gen (vertex v) else 0) (tensorBd p) = 0 := by
  rw [tensorBd, map_add, extend_push, extend_push]
  refine (congrArg₂ (· + ·) (x' := (0 : Chains (Face K))) (y' := 0) ?_ ?_).trans (zero_add _)
  · by_cases h : dim p.2 = 0
    · simpa only [Function.comp_def, sumDim, h, add_zero] using vertex_sum_boundary v p.1
    · simp only [Function.comp_def, sumDim, Nat.add_eq_zero_iff, h, and_false, ↓reduceIte]
      exact Finsupp.linearCombination_zero_apply F _
  · by_cases h : dim p.1 = 0
    · simpa only [Function.comp_def, sumDim, h, zero_add] using vertex_sum_boundary v p.2
    · simp only [Function.comp_def, sumDim, Nat.add_eq_zero_iff, h, false_and, ↓reduceIte]
      exact Finsupp.linearCombination_zero_apply F _

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal
