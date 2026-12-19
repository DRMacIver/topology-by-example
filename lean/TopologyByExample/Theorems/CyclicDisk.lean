/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CyclicFilling
public import Mathlib.LinearAlgebra.Finsupp.Supported

/-!
# A cellular disk for the cyclic resolution

Take the vertices and edges of a polygon with a free cyclic action and
fill it by a single fixed face. Normalised fillings give a contraction to
any prescribed vertex. We use the total chain group with its basis grading.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWComplexes.CyclicChains.Disk

variable {A B M : Type*} [AddCommGroup M]

/-- Integral formal linear combinations. -/
abbrev Vec (A : Type*) := A →₀ ℤ

/-- A basis vector. -/
def η (a : A) : Vec A := Finsupp.single a 1

/-- Extend an assignment on a basis by linearity. -/
def lin (f : A → M) : Vec A →ₗ[ℤ] M :=
  Finsupp.lsum ℤ fun a ↦ LinearMap.toSpanSingleton ℤ M (f a)

/-- The linear extension agrees with the given map on each basis vector. -/
@[simp] theorem lin_η (f : A → M) (a : A) : lin f (η a) = f a := by
  simp [lin, η]

/-- A projection sends basis vectors to the corresponding basis vectors. -/
@[simp] theorem project_η (f : A → B) (a : A) : project f (η a) = η (f a) := by
  simp [project, η]

/-- Chains supported on basis elements satisfying a predicate. -/
abbrev supp (P : A → Prop) := Finsupp.supported ℤ ℤ {a | P a}

/-- An admissible basis vector satisfies the support restriction. -/
theorem η_mem {P : A → Prop} {a : A} (ha : P a) : η a ∈ supp P :=
  Finsupp.single_mem_supported ℤ 1 ha

/-- Induct on supported chains without extending the support. -/
@[elab_as_elim]
theorem supp_induction {P : A → Prop} {Q : Vec A → Prop} {z : Vec A} (hz : z ∈ supp P)
    (zero : Q 0) (add : ∀ x y, Q x → Q y → Q (x + y))
    (smul : ∀ (r : ℤ) x, Q x → Q (r • x)) (single : ∀ a, P a → Q (η a)) : Q z := by
  have ht : (∑ a ∈ z.support, z a • η a) = z := by
    simp only [η, Finsupp.smul_single, smul_eq_mul, mul_one]
    exact Finsupp.sum_single z
  rw [← ht]
  apply Finset.sum_induction _ _ add zero
  exact fun a ha ↦ smul _ _ (single a ((Finsupp.mem_supported ℤ z).mp hz ha))

/-- Induct on all integral chains by addition and scaling. -/
@[elab_as_elim]
theorem vec_induction {Q : Vec A → Prop} (z : Vec A)
    (zero : Q 0) (add : ∀ x y, Q x → Q y → Q (x + y))
    (smul : ∀ (r : ℤ) x, Q x → Q (r • x)) (single : ∀ a, Q (η a)) : Q z :=
  supp_induction (P := fun _ ↦ True) (z := z)
    ((Finsupp.mem_supported ℤ z).mpr fun _ _ ↦ trivial) zero add smul fun a _ ↦ single a

/-- Check membership of images in a submodule on the allowed basis vectors. -/
theorem map_supp {P : A → Prop} {S : Submodule ℤ M} (f : Vec A →ₗ[ℤ] M)
    {z : Vec A} (hz : z ∈ supp P) (h : ∀ a, P a → f (η a) ∈ S) : f z ∈ S := by
  refine supp_induction (Q := fun x ↦ f x ∈ S) hz ?_ ?_ ?_ h
  · rw [map_zero]; exact S.zero_mem
  · intro x y hx hy; rw [map_add]; exact S.add_mem hx hy
  · intro r x hx; rw [map_smul]; exact S.smul_mem r hx

/-- The cells of the disk. -/
inductive Cell (H : Type*)
  /-- A vertex. -/
  | vertex (a : H)
  /-- An edge starting at a vertex. -/
  | edge (a : H)
  /-- The disk itself. -/
  | face

open Cell

variable {H : Type*}

/-- Cellular grading. -/
def deg : Cell H → ℕ
  | vertex _ => 0
  | edge _ => 1
  | face => 2

/-- Every polygon cell has degree at most two. -/
theorem deg_le (x : Cell H) : deg x ≤ 2 := by cases x <;> simp [deg]

variable [CommGroup H] [Fintype H]

/-- Cellular boundary for the polygon with successor `a ↦ g * a`. -/
def bd (g : H) : Module.End ℤ (Vec (Cell H)) :=
  lin fun
    | vertex _ => 0
    | edge a => η (vertex (g * a)) - η (vertex a)
    | face => ∑ a : H, η (edge a)

/-- Projection onto the chosen base vertex. -/
def reset (a : H) : Module.End ℤ (Vec (Cell H)) :=
  lin fun
    | vertex _ => η (vertex a)
    | _ => 0

/-- A contraction to the vertex `a`, using a cut at the edge labelled by `1`. -/
def hom (g a : H) : Module.End ℤ (Vec (Cell H)) := by
  classical
  exact lin fun
    | vertex b => project edge (fill g 0 1 (η b - η a))
    | edge b => if b = 1 then η face else 0
    | face => 0

/-- The cellular boundary lowers the degree by one. -/
theorem bd_deg (g : H) (x : Cell H) :
    bd g (η x) ∈ supp (fun y ↦ deg y + 1 = deg x) := by
  cases x with
  | vertex b => simp [bd]
  | edge a =>
    rw [bd, lin_η]
    exact Submodule.sub_mem _ (η_mem rfl) (η_mem rfl)
  | face =>
    rw [bd, lin_η]
    exact Submodule.sum_mem _ (fun _ _ ↦ η_mem rfl)

/-- The contraction raises the degree by one. -/
theorem hom_deg (g a : H) (x : Cell H) :
    hom g a (η x) ∈ supp (fun y ↦ deg y = deg x + 1) := by
  cases x with
  | vertex b =>
    rw [hom, lin_η]
    refine map_supp (P := fun _ ↦ True) (project edge)
      ((Finsupp.mem_supported ℤ _).mpr fun _ _ ↦ trivial) ?_
    intro c _
    rw [project_η]
    exact η_mem rfl
  | edge b =>
    classical
    by_cases he : b = 1
    · subst b
      simp only [hom, lin_η, ↓reduceIte]
      exact η_mem rfl
    simp [hom, he]
  | face => simp [hom]

/-- The polygon boundary squares to zero. -/
theorem bd_bd (g : H) (z : Vec (Cell H)) : bd g (bd g z) = 0 := by
  induction z using vec_induction with
  | zero => simp
  | add _ _ hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | smul r _ hx => rw [map_smul, map_smul, hx, smul_zero]
  | single x =>
    cases x with
    | face =>
      simp only [bd, lin_η, map_sum, Finset.sum_sub_distrib]
      exact sub_eq_zero.mpr (Equiv.sum_comp (Equiv.mulLeft g) fun x ↦ η (vertex x))
    | _ => simp [bd]

private theorem bd_edge (g : H) (z : Vec H) :
    bd g (project edge z) = project vertex (diff g z) := by
  induction z using vec_induction with
  | zero => simp
  | add _ _ hx hy => simp only [map_add, hx, hy]
  | smul _ _ hx => simp only [map_smul, hx]
  | single b =>
    have he : translate g (η b) = η (g * b) := project_η (g * ·) b
    simp [bd, diff, he]

private theorem norm_η (x y : H) : norm H (η x) = norm H (η y) := by
  ext a
  simp [η, norm_single_apply]

private theorem norm_face (g : H) :
    project edge (norm H (η 1)) = bd g (η face) := by
  simp only [norm, LinearMap.sum_apply, map_sum, bd, lin_η]
  apply Finset.sum_congr rfl
  intro x _
  change project edge (project (x * ·) (η 1)) = _
  rw [project_η, mul_one, project_η]

variable {g : H} (hg : ∀ a : H, a ∈ Submonoid.powers g)

include hg in
private theorem fill_vertex (a b : H) :
    diff g (fill g 0 1 (η b - η a)) = η b - η a := by
  have hm : alt g 1 (η b - η a) = 0 := by
    rw [alt, ite_eq_right (by decide), map_sub, norm_η b a, sub_self]
  exact (show alt g 0 _ = _ from alt_fill hg 0 1 _ hm)

include hg in
private theorem fill_edge (a b : H) :
    fill g 0 1 (η (g * b) - η a) - fill g 0 1 (η b - η a) =
      η b - norm H (Finsupp.single 1 (η b 1)) := by
  apply sub_eq_zero.mp
  apply normalized_kernel hg 0 1
  · have hf (c : H) : fill g 0 1 (η c - η a) 1 = 0 :=
      fill_normalized g 0 1 _
    simp [Normalized, hf, norm_single_apply]
  · have he : translate g (η b) = η (g * b) := project_η (g * ·) b
    rw [alt, ite_eq_left (by decide), map_sub, map_sub, map_sub, fill_vertex hg,
      fill_vertex hg, diff_norm, sub_zero, diff, LinearMap.sub_apply, he, LinearMap.id_apply]
    abel

include hg in
/-- The contraction gives a chain homotopy from the identity to the vertex projection. -/
theorem contract (a : H) (z : Vec (Cell H)) :
    bd g (hom g a z) + hom g a (bd g z) = z - reset a z := by
  classical
  induction z using vec_induction with
  | zero => simp
  | add _ _ hx hy =>
    simp only [map_add]
    rw [add_add_add_comm, hx, hy]
    abel
  | smul _ _ hx =>
    simp only [map_smul, ← smul_add, hx, smul_sub]
  | single x =>
    cases x with
    | vertex b =>
      rw [hom, lin_η, bd_edge, fill_vertex hg, map_sub, project_η, project_η]
      simp [bd, reset]
    | edge b =>
      have hde : bd g (η (edge b)) = η (vertex (g * b)) - η (vertex b) := lin_η _ _
      rw [hde, map_sub, hom, lin_η, lin_η, lin_η, ← map_sub, fill_edge hg, map_sub, project_η]
      by_cases he : b = 1
      · subst b
        have hf : bd g (η face) = project edge (norm H (η 1)) := (norm_face g).symm
        have h1 : η (1 : H) 1 = 1 := Finsupp.single_eq_same
        simp only [reset, lin_η, h1, hf, ↓reduceIte, sub_zero]
        exact add_sub_cancel _ _
      have h2 : η b 1 = 0 := Finsupp.single_eq_of_ne (Ne.symm he)
      simp [reset, he, h2]
    | face => simp [bd, hom, reset, map_sum]

/-- The contraction vanishes at the chosen vertex. -/
theorem hom_vertex (g a : H) : hom g a (η (vertex a)) = 0 := by
  simp [hom, fill_zero]

omit [Fintype H] in
/-- Rotate a polygon by a group element. -/
def rotate (t : H) : Cell H → Cell H
  | vertex a => vertex (t * a)
  | edge a => edge (t * a)
  | face => face

omit [Fintype H] in
/-- Rotation preserves cellular degree. -/
@[simp] theorem deg_rotate (t : H) (c : Cell H) : deg (rotate t c) = deg c := by
  cases c <;> rfl

omit [Fintype H] in
/-- The product of rotations acts by composition. -/
theorem rotate_mul (s t : H) (c : Cell H) : rotate (s * t) c = rotate s (rotate t c) := by
  cases c <;> simp [rotate, mul_assoc]

omit [Fintype H] in
/-- Rotation by the identity fixes every cell. -/
theorem rotate_one (c : Cell H) : rotate 1 c = c := by
  cases c <;> simp [rotate]

/-- Rotation commutes with the polygon boundary. -/
theorem bd_rotate (g t : H) (c : Cell H) :
    bd g (η (rotate t c)) = project (rotate t) (bd g (η c)) := by
  cases c with
  | vertex a => simp [bd, rotate]
  | edge a => simp [bd, rotate, mul_left_comm]
  | face =>
    simp only [rotate, bd, lin_η, map_sum, project_η]
    exact (Equiv.sum_comp (Equiv.mulLeft t) fun a ↦ η (edge a)).symm

end TopologyByExample.CWComplexes.CyclicChains.Disk
