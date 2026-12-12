/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Basic

/-!
# Operations on pairs of singular chains

For each pair of spaces mapping to a base space we use bilinear operations with
values in chains of their product, or of either factor. Naturality lets us specify
such an operation on pairs of universal simplices.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]


/-- The three target spaces used in the comparison of natural chain operations. -/
inductive Target
  | left | right | both

namespace Target

/-- The value of a target at a pair of spaces. -/
abbrev obj (j : Target) (A B : Type) : Type :=
  match j with
  | left => A
  | right => B
  | both => A × B

variable {A B C' E : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace C'] [TopologicalSpace E]

instance (j : Target) : TopologicalSpace (obj j A B) := by
  cases j
  · exact ‹TopologicalSpace A›
  · exact ‹TopologicalSpace B›
  · exact inferInstanceAs (TopologicalSpace (A × B))

/-- The map induced on target spaces. -/
def map (j : Target) (p : C(A, C')) (q : C(B, E)) : C(obj j A B, obj j C' E) :=
  match j with
  | left => p
  | right => q
  | both => p.prodMap q

@[simp] theorem map_id (j : Target) :
    j.map (ContinuousMap.id A) (ContinuousMap.id B) = ContinuousMap.id _ := by
  cases j <;> rfl

@[simp] theorem map_comp (j : Target) (p : C(A, C')) (q : C(B, E))
    (r : C(X, A)) (s : C(Y, B)) :
    (j.map p q).comp (j.map r s) = j.map (p.comp r) (q.comp s) := by
  cases j <;> rfl

end Target

variable {A B A' B' : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace A'] [TopologicalSpace B'] {j : Target}

/-- A natural bilinear operation on singular chains over a fixed space. -/
structure Op (K X : Type) [Field K] [TopologicalSpace X] (j : Target) where
  /-- Evaluation at the given pair of structure maps. -/
  app : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B], C(A, X) → C(B, X) →
    Total K A →ₗ[K] Total K B →ₗ[K] Total K (j.obj A B)
  /-- Compatibility with pushforwards in both variables. -/
  nat : ∀ {A B A' B' : Type} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace A'] [TopologicalSpace B'] (f : C(A, X)) (g : C(B, X))
    (p : C(A', A)) (q : C(B', B)) (a : Total K A') (b : Total K B'),
    app f g (push p a) (push q b) =
      push (j.map p q) (app (f.comp p) (g.comp q) a b)

/-- The input boundary of a bilinear operation. -/
def diff {M : Type} [AddCommGroup M] [Module K M]
    (T : Total K A →ₗ[K] Total K B →ₗ[K] M) :
    Total K A →ₗ[K] Total K B →ₗ[K] M :=
  T.comp bd + (T.comp parity).compl₂ bd

theorem diff_apply {M : Type} [AddCommGroup M] [Module K M]
    (T : Total K A →ₗ[K] Total K B →ₗ[K] M) (x : Total K A) (y : Total K B) :
    diff T x y = T (bd x) y + T (parity x) (bd y) := rfl

@[simp] theorem diff_diff {M : Type} [AddCommGroup M] [Module K M]
    (T : Total K A →ₗ[K] Total K B →ₗ[K] M) (x : Total K A) (y : Total K B) :
    diff (diff T) x y = 0 := by simp [diff_apply]

theorem Op.diff_nat (F : Op K X j) (f : C(A, X)) (g : C(B, X))
    (p : C(A', A)) (q : C(B', B)) (a : Total K A') (b : Total K B') :
    diff (F.app f g) (push p a) (push q b) =
      push (j.map p q) (diff (F.app (f.comp p) (g.comp q)) a b) := by
  simp only [diff_apply, bd_push, parity_push, F.nat, map_add]

/-- The distinguished chain of the standard simplex. -/
def top (n : ℕ) : Total K (Delta n) := gen (ContinuousMap.id _)

@[simp] theorem push_top {n : ℕ} (f : C(Delta n, A)) :
    push f (top n : Total K _) = gen f := by simp [top]

theorem Op.on_gen (F : Op K X j) (f : C(A, X)) (g : C(B, X))
    {m n : ℕ} (p : C(Delta m, A)) (q : C(Delta n, B)) :
    F.app f g (gen p) (gen q) =
      push (j.map p q) (F.app (f.comp p) (g.comp q) (top m) (top n)) := by
  simpa using F.nat f g p q (top m) (top n)

/-- Data on the standard models. -/
abbrev Values (K X : Type) [Field K] [TopologicalSpace X] (j : Target) :=
  ∀ m n : ℕ, C(Delta m, X) → C(Delta n, X) → Total K (j.obj (Delta m) (Delta n))

/-- Extend an operation on universal simplices by bilinearity. -/
def extendApp (v : Values K X j) (f : C(A, X)) (g : C(B, X)) :
    Total K A →ₗ[K] Total K B →ₗ[K] Total K (j.obj A B) :=
  Finsupp.lift _ K _ fun p : Simplex A ↦ Finsupp.lift _ K _ fun q : Simplex B ↦
    push (j.map p.2 q.2) (v p.1 q.1 (f.comp p.2) (g.comp q.2))

@[simp] theorem extendApp_gen (v : Values K X j) (f : C(A, X)) (g : C(B, X))
    {m n : ℕ} (p : C(Delta m, A)) (q : C(Delta n, B)) :
    extendApp v f g (gen p) (gen q) = push (j.map p q) (v m n (f.comp p) (g.comp q)) := by
  simp [extendApp, gen]

/-- Naturality of the extension. -/
def extendOp (v : Values K X j) : Op K X j where
  app := extendApp v
  nat f g p q a b := by
    induction a using total_induction with
    | zero => simp
    | add a a' ha ha' => simp [ha, ha']
    | smul r a ha => simp [ha]
    | single m s =>
      induction b using total_induction with
      | zero => simp
      | add b b' hb hb' => simp only [map_add, hb, hb']
      | smul r b hb => simp only [map_smul, hb]
      | single n t => simp [ContinuousMap.comp_assoc]

@[simp] theorem extendOp_top (v : Values K X j) (m n : ℕ)
    (f : C(Delta m, X)) (g : C(Delta n, X)) :
    (extendOp v).app f g (top m) (top n) = v m n f g := by simp [extendOp, top]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
