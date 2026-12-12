/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Support

/-!
# A finite approximation indexed by vertex labels

For each nonempty set of vertex labels we choose a centre and a linear
filling operator. The approximate image of a simplex is obtained by
filling the approximate image of its boundary. Linearity forces the
latter to vanish when a label repeats. Indeed, all faces with fewer
labels already have zero input, and the others use the same operator,
which can be pulled out of the sum over faces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

variable {X : Type*} [TopologicalSpace X] {m n : ℕ}

/-- The labels of the vertices of a singular simplex. -/
def labels (a : X → Fin m) (s : Simplex X n) : Finset (Fin m) :=
  Finset.univ.image fun i ↦ a (s (.single i))

theorem labels_nonempty (a : X → Fin m) (s : Simplex X n) : (labels a s).Nonempty :=
  ⟨_, Finset.mem_image.mpr ⟨0, Finset.mem_univ _, rfl⟩⟩

theorem labels_mono (a : X → Fin m) {s : Simplex X (n + 1)} {t : Simplex X n}
    (ht : t ∈ (bd X n (vec s)).support) : labels a t ⊆ labels a s := by
  obtain ⟨i, rfl⟩ := face_support ht
  intro j hj
  obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hj
  exact Finset.mem_image.mpr ⟨i.succAbove k, Finset.mem_univ _,
    by simp [stdFaceMap, StdSimplex.map_single]⟩

theorem aug_bd (c : Ch X 1) : aug X (bd X 0 c) = 0 := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp [map_add, hx, hy]
  | single s q => simp [bd, Fin.sum_univ_two]

theorem bd_bd (c : Ch X (n + 2)) : bd X n (bd X (n + 1) c) = 0 :=
  LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary ℚ X n) c

/-- Data for a recursive replacement of simplices by singular chains. -/
structure Scheme (X : Type*) [TopologicalSpace X] (m : ℕ) where
  /-- A vertex receives one of finitely many labels. -/
  label : X → Fin m
  /-- Centre associated to each set of labels. -/
  center : Finset (Fin m) → X
  /-- A choice of filling in each dimension and for each set of labels. -/
  fill : ∀ n : ℕ, Finset (Fin m) → Ch X n →ₗ[ℚ] Ch X (n + 1)

namespace Scheme

variable (P : Scheme X m)

/-- Replace vertices by centres and successively fill the boundaries. -/
def approx : ∀ j : ℕ, Ch X j →ₗ[ℚ] Ch X j
  | 0 => Finsupp.linearCombination ℚ fun s ↦ vec (constSimplex 0 (P.center (labels P.label s)))
  | j + 1 => Finsupp.linearCombination ℚ fun s ↦
    P.fill j (labels P.label s) (approx j (bd X j (vec s)))

theorem approx_zero (s : Simplex X 0) :
    P.approx 0 (vec s) = vec (constSimplex 0 (P.center (labels P.label s))) := by
  rw [approx, vec, Finsupp.linearCombination_single, one_smul]

theorem approx_succ (s : Simplex X (n + 1)) :
    P.approx (n + 1) (vec s) = P.fill n (labels P.label s) (P.approx n (bd X n (vec s))) := by
  rw [approx, vec, Finsupp.linearCombination_single, one_smul]
  rfl

theorem approx_aug (c : Ch X 0) : aug X (P.approx 0 c) = aug X c := by
  apply eq_on_support ((aug X).comp (P.approx 0)) (aug X)
  intro s _
  rw [LinearMap.comp_apply, approx_zero, vec, vec, aug_single, aug_single]

theorem finite_approx (j : ℕ) : FiniteOutput (P.approx j) := by
  classical
  induction j with
  | zero =>
    apply finiteOutput_of_columns _ (Finset.univ.image fun a ↦ constSimplex 0 (P.center a))
    intro s
    rw [approx_zero, vec, Finsupp.support_single _ one_ne_zero]
    exact Finset.singleton_subset_iff.mpr (Finset.mem_image.mpr ⟨_, Finset.mem_univ _, rfl⟩)
  | succ j ih =>
    refine finiteOutput_choice (fun a ↦ (P.fill j a).comp ((P.approx j).comp (bd X j)))
      (fun a ↦ (ih.pre _).post _) _ (fun s ↦ ⟨labels P.label s, P.approx_succ s⟩)

private theorem same_labels {s : Simplex X 1} (h : (labels P.label s).card ≤ 1)
    {t : Simplex X 0} (ht : t ∈ (bd X 0 (vec s)).support) :
    labels P.label t = labels P.label s := by
  have hsub := labels_mono P.label ht
  have hp := Finset.card_pos.mpr (labels_nonempty P.label t)
  exact Finset.eq_of_subset_of_card_le hsub (h.trans hp)

/-- A simplex with repeated vertex label has zero approximate boundary.
This does not require any chain map identity for the filling operators. -/
theorem boundary_zero (j : ℕ) (s : Simplex X (j + 1)) (h : (labels P.label s).card ≤ j + 1) :
    P.approx j (bd X j (vec s)) = 0 := by
  induction j with
  | zero =>
    let u := vec (constSimplex 0 (P.center (labels P.label s)))
    have he := eq_on_support (P.approx 0) ((aug X).smulRight u)
      (c := bd X 0 (vec s)) (by
        intro t ht
        rw [approx_zero, P.same_labels h ht, LinearMap.smulRight_apply,
          show aug X (vec t) = 1 from aug_single t 1, one_smul])
    rw [he, LinearMap.smulRight_apply, aug_bd, zero_smul]
  | succ j ih =>
    let M := (P.fill j (labels P.label s)).comp ((P.approx j).comp (bd X j))
    have he := eq_on_support (P.approx (j + 1)) M (c := bd X (j + 1) (vec s)) (by
      intro t ht
      change P.approx (j + 1) (vec t) = P.fill j _ (P.approx j (bd X j (vec t)))
      rw [approx_succ]
      by_cases heq : labels P.label t = labels P.label s
      · rw [heq]
      have hlt := Finset.card_lt_card (show labels P.label t ⊂ labels P.label s from
        ⟨labels_mono P.label ht, fun hst ↦ heq (Finset.Subset.antisymm
          (labels_mono P.label ht) hst)⟩)
      rw [ih t (by omega), map_zero, map_zero])
    rw [he]
    simp only [M, LinearMap.comp_apply, bd_bd, map_zero]

end Scheme

end TopologyByExample.Lefschetz
