/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Recursion

/-!
# Degree-preserving operations on pairs of singular chains

Projecting each operation on a pair of standard simplices to the sum of their degrees preserves
the boundary and augmentation equations. Extending those values by naturality and bilinearity
gives a degree-preserving operation.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

/-- A natural degree-preserving cross product of chains with the usual boundary and augmentation. -/
structure Cross (K X : Type) [Field K] [TopologicalSpace X] extends Op K X .both where
  /-- The differential satisfies the graded product rule. -/
  boundary : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (f : C(A, X)) (g : C(B, X)) (x : Total K A) (y : Total K B),
    bd (app f g x y) = diff (app f g) x y
  /-- The augmentation of a product is the product of the augmentations. -/
  augmentation : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (f : C(A, X)) (g : C(B, X)) (x : Total K A) (y : Total K B),
    aug (app f g x y) = aug x * aug y
  /-- The product of homogeneous chains lies in the sum of their degrees. -/
  degree : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (f : C(A, X)) (g : C(B, X)) (m n : ℕ) (x : Total K A) (y : Total K B),
    part m x = x → part n y = y → part (m + n) (app f g x y) = app f g x y

variable {K X A B : Type} [Field K] [TopologicalSpace X] [TopologicalSpace A]
  [TopologicalSpace B]

private def graded (F : Op K X .both) : Op K X .both :=
  extendOp fun m n f g ↦ part (m + n) (F.app f g (top m) (top n))

private theorem graded_gen (F : Op K X .both) (f : C(A, X)) (g : C(B, X))
    {m n : ℕ} (p : C(Delta m, A)) (q : C(Delta n, B)) :
    (graded F).app f g (gen p) (gen q) = part (m + n) (F.app f g (gen p) (gen q)) := by
  rw [(graded F).on_gen, F.on_gen, part_push]
  exact congrArg (push (Target.both.map p q))
    (extendOp_top (j := .both) (fun i j u v ↦ part (i + j) (F.app u v (top i) (top j)))
      m n (f.comp p) (g.comp q))

private theorem graded_part (F : Op K X .both) (f : C(A, X)) (g : C(B, X))
    (m n : ℕ) (x : Total K A) (y : Total K B) :
    (graded F).app f g (part m x) (part n y) =
      part (m + n) (F.app f g (part m x) (part n y)) := by
  let L := (((graded F).app f g).comp (part m)).compl₂ (part n)
  let R := (((F.app f g).comp (part m)).compl₂ (part n)).compr₂ (part (m + n))
  change L x y = R x y
  apply bilinear_ext _ x y
  intro i j p q
  change (graded F).app f g (part m (gen p)) (part n (gen q)) =
    part (m + n) (F.app f g (part m (gen p)) (part n (gen q)))
  by_cases hi : i = m
  · subst i
    by_cases hj : j = n
    · subst j
      simpa only [part_gen] using graded_gen F f g p q
    · simp [part_gen_of_ne hj]
  · simp [part_gen_of_ne hi]

private theorem graded_of_degree (F : Op K X .both) (f : C(A, X)) (g : C(B, X))
    (m n : ℕ) (x : Total K A) (y : Total K B) (hx : part m x = x) (hy : part n y = y) :
    (graded F).app f g x y = part (m + n) (F.app f g x y) := by
  simpa only [hx, hy] using graded_part F f g m n x y

private theorem graded_bd_gen (F : Op K X .both) (f : C(A, X)) (g : C(B, X))
    (hd : ∀ (x : Total K A) (y : Total K B), bd (F.app f g x y) = diff (F.app f g) x y)
    {m n : ℕ} (p : C(Delta m, A)) (q : C(Delta n, B)) :
    bd ((graded F).app f g (gen p) (gen q)) =
      diff ((graded F).app f g) (gen p) (gen q) := by
  by_cases h0 : m + n = 0
  · have hm : m = 0 := by omega
    have hn : n = 0 := by omega
    subst m
    subst n
    rw [graded_gen]
    simp [part, diff_apply]
  obtain ⟨k, hk⟩ : ∃ k, m + n = k + 1 := ⟨m + n - 1, by omega⟩
  rw [graded_gen, hk, ← part_bd, hd, diff_apply, diff_apply, map_add]
  congr 1
  · cases m with
    | zero => simp
    | succ m =>
      have hm : part m (bd (gen p : Total K A)) = bd (gen p) := by
        rw [part_bd, part_gen]
      have hmn : m + n = k := by omega
      rw [graded_of_degree F f g m n _ _ hm (part_gen n q), hmn]
  · cases n with
    | zero => simp
    | succ n =>
      have hm : part m (parity (gen p : Total K A)) = parity (gen p) := by
        simp only [parity_gen, map_smul, part_gen]
      have hn : part n (bd (gen q : Total K B)) = bd (gen q) := by
        rw [part_bd, part_gen]
      have hmn : m + n = k := by omega
      rw [graded_of_degree F f g m n _ _ hm hn, hmn]

/-- The boundary and augmentation equations of a natural bilinear chain operation
can be realized by a degree-preserving operation. -/
theorem graded_cross (F : Op K X .both)
    (hd : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
      (f : C(A, X)) (g : C(B, X)) (x : Total K A) (y : Total K B),
      bd (F.app f g x y) = diff (F.app f g) x y)
    (ha : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
      (f : C(A, X)) (g : C(B, X)) (x : Total K A) (y : Total K B),
      aug (F.app f g x y) = aug x * aug y) : Nonempty (Cross K X) := by
  refine ⟨{ toOp := graded F, boundary := ?_, augmentation := ?_, degree := ?_ }⟩
  · intro A B _ _ f g x y
    exact bilinear_ext (F := ((graded F).app f g).compr₂ bd)
      (G := diff ((graded F).app f g))
      (fun _ _ p q ↦ graded_bd_gen F f g (hd f g) p q) x y
  · intro A B _ _ f g x y
    let L := ((graded F).app f g).compr₂ aug
    let R := ((LinearMap.mul K K).comp (aug : Total K A →ₗ[K] K)).compl₂ (aug : Total K B →ₗ[K] K)
    change L x y = R x y
    apply bilinear_ext _ x y
    intro m n p q
    change aug ((graded F).app f g (gen p) (gen q)) =
      aug (gen p : Total K A) * aug (gen q : Total K B)
    rw [graded_gen]
    cases m with
    | zero =>
      cases n with
      | zero => exact (aug_part_zero _).trans (ha f g (gen p) (gen q))
      | succ n => simp
    | succ m =>
      rw [Nat.succ_add]
      simp
  · intro A B _ _ f g m n x y hx hy
    rw [graded_of_degree F f g m n x y hx hy]
    simp [part]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
