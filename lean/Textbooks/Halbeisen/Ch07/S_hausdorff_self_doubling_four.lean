/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07
import Halbeisen.Ch07.S_hausdorff_images

/-!
# Halbeisen 7.S.hausdorff_self_doubling_four: the sphere minus its fixed points is four-piece equidecomposable with two copies of itself

The item is an exercise: the three congruences `A ≅ B`, `A ≅ C` and `A ≅ B ⊔ C` between the parts of the
Hausdorff partition of `S₂ \ F` are taken as the premise, and the claim is that they yield a decomposition of
`S₂ \ F` into four pieces that is also a decomposition of a figure `(S₂ \ F) ⊔ (S₂ \ F)`. The parts `A`, `B`, `C`
are the glossary sets `hausdorffA`, `hausdorffB`, `hausdorffC` for a labelling `L` satisfying the four rules of
`HausdorffLabelling` and a set `M` of representatives; the lightface convention is not used by this argument, so it
is not assumed. The book's figure `(S₂ \ F) ⊔ (S₂ \ F)` is indefinite, so the claim is that some two-copy figure `D`
is four-piece equidecomposable with `S₂ \ F`. The local definition `doubledCopy` gives one such figure (the second copy
is a translate of the first by a vector of length three), and the second theorem records that it is a figure of the
required kind.

The proof uses the partition and the rotation facts of the previous item, `hausdorff_sphere_disjoint_union` and
`hausdorff_B_union_C_eq_phi_image`, which are imported from `S_hausdorff_images`. The four pieces of `S₂ \ F` are
`B`, `C`, `φ[B]` and `φ[C]`: since `B ⊔ C = φ[A]` and `φ` is an involution, the last two form the part `A`. The
four pieces are moved onto `B ⊔ C`, `(B ⊔ C) + v`, `A` and `A + v`, where `v` is the translation vector; each
move is a congruence built from the three premises and the rotation `φ`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF

/-- Halbeisen 7.S.hausdorff_self_doubling_four. A fixed translation vector of length three, used to place a
second copy of a figure away from the first. -/
def translateVec : R3 := WithLp.toLp 2 ![3, 0, 0]

/-- Halbeisen 7.S.hausdorff_self_doubling_four. The figure `X ⊔ X` built from `X`: the set `X` together with
its translate by `translateVec`. -/
def doubledCopy (X : Set R3) : Set R3 :=
  X ∪ (fun x => x + translateVec) '' X

/-- The rotation of a sum is the sum of the rotations. -/
private lemma rotate_add' (g : SO3) (x y : R3) : rotate g (x + y) = rotate g x + rotate g y := by
  simp [rotate, Matrix.mulVec_add]

/-- The inverse rotation undoes a rotation. -/
private lemma rotate_inv_rotate' (g : SO3) (x : R3) : rotate g⁻¹ (rotate g x) = x := by
  rw [← rotate_mul, inv_mul_cancel, rotate_one]

/-- Undoing a rotated translation. -/
private lemma undo_rotate_add (g : SO3) (v x : R3) :
    rotate g⁻¹ (rotate g x + v) + -rotate g⁻¹ v = x := by
  rw [rotate_add', rotate_inv_rotate']
  abel

/-- The identity congruence. -/
private lemma congr_refl' (X : Set R3) : IsCongruent X X :=
  ⟨1, 0, by simp [rotate_one]⟩

/-- Congruence is symmetric. -/
private lemma congr_symm' {X Y : Set R3} (h : IsCongruent X Y) : IsCongruent Y X := by
  obtain ⟨g, v, rfl⟩ := h
  refine ⟨g⁻¹, -rotate g⁻¹ v, ?_⟩
  ext y
  constructor
  · intro hy
    exact ⟨rotate g y + v, ⟨y, hy, rfl⟩, undo_rotate_add g v y⟩
  · rintro ⟨z, ⟨x, hx, rfl⟩, rfl⟩
    show rotate g⁻¹ (rotate g x + v) + -rotate g⁻¹ v ∈ _
    rw [undo_rotate_add g v x]
    exact hx

/-- Congruence is transitive. -/
private lemma congr_trans' {X Y Z : Set R3} (h₁ : IsCongruent X Y) (h₂ : IsCongruent Y Z) :
    IsCongruent X Z := by
  obtain ⟨g, v, rfl⟩ := h₁
  obtain ⟨h, w, rfl⟩ := h₂
  refine ⟨g * h, rotate g w + v, ?_⟩
  rw [Set.image_image]
  congr 1
  funext x
  show rotate g (rotate h x + w) + v = rotate (g * h) x + (rotate g w + v)
  rw [rotate_add', rotate_mul]
  abel

/-- A rotation carries a set to a congruent set. -/
private lemma congr_rotate' (g : SO3) (X : Set R3) : IsCongruent (rotate g '' X) X :=
  ⟨g, 0, by simp⟩

/-- A translate of a set is congruent to it. -/
private lemma congr_add_right' (X : Set R3) (v : R3) : IsCongruent X ((fun x => x + v) '' X) :=
  ⟨1, -v, by rw [Set.image_image]; simp [rotate_one]⟩

/-- The square of the rotation `φ` is the identity. -/
private lemma phi_mul_phi : hausdorffPhi * hausdorffPhi = 1 := by
  apply Subtype.ext
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [hausdorffPhi, hausdorffPhiMat]

/-- The rotation `φ` is an involution on points. -/
private lemma rotate_phi_phi (x : R3) : rotate hausdorffPhi (rotate hausdorffPhi x) = x := by
  rw [← rotate_mul, phi_mul_phi, rotate_one]

/-- The norm of the translation vector is three. -/
private lemma norm_translateVec : ‖translateVec‖ = 3 := by
  rw [EuclideanSpace.norm_eq]
  simp [translateVec, Fin.sum_univ_three]

/-- A set of the sphere minus its fixed points is disjoint from its translate by `translateVec`. -/
private lemma disjoint_translate_sphere_diff_fixed :
    Disjoint (Metric.sphere (0 : R3) 1 \ hausdorffFixed)
      ((fun x => x + translateVec) '' (Metric.sphere (0 : R3) 1 \ hausdorffFixed)) := by
  rw [Set.disjoint_left]
  rintro x hx ⟨y, hy, hxy⟩
  have hx1 : ‖x‖ = 1 := by simpa using hx.1
  have hy1 : ‖y‖ = 1 := by simpa using hy.1
  have hd : x - y = translateVec := by
    subst hxy
    simp
  have h3 := norm_sub_le x y
  rw [hd, norm_translateVec, hx1, hy1] at h3
  norm_num at h3

/-- Halbeisen 7.S.hausdorff_self_doubling_four. The translate of the sphere minus its fixed points, together
with that set itself, is a figure made of two disjoint congruent copies of `S₂ \ F`. This gives a witness for the
two-copy figure in the claim below; it is not a claim of the book. -/
theorem isTwoDisjointCopies_doubledCopy_sphere_diff_fixed :
    IsTwoDisjointCopies (Metric.sphere (0 : R3) 1 \ hausdorffFixed)
      (doubledCopy (Metric.sphere (0 : R3) 1 \ hausdorffFixed)) := by
  refine ⟨Metric.sphere (0 : R3) 1 \ hausdorffFixed,
    (fun x => x + translateVec) '' (Metric.sphere (0 : R3) 1 \ hausdorffFixed),
    disjoint_translate_sphere_diff_fixed, rfl, congr_refl' _,
    congr_symm' (congr_add_right' _ _)⟩

/-- A four-term family indexed by `Fin 4` has the union of its four terms. -/
private lemma union_fin4 {α : Type*} (P₀ P₁ P₂ P₃ : Set α) :
    (⋃ i, ![P₀, P₁, P₂, P₃] i) = P₀ ∪ P₁ ∪ P₂ ∪ P₃ := by
  ext x
  simp [Fin.exists_fin_succ]
  tauto

/-- Rearranging four sets joined by unions. -/
private lemma union_shuffle4 {α : Type*} (a b c d : Set α) :
    ((a ∪ b) ∪ c) ∪ d = ((c ∪ d) ∪ a) ∪ b := by
  ext x
  simp only [Set.mem_union]
  tauto

/-- Rearranging six sets joined by unions. -/
private lemma union_shuffle6 {α : Type*} (a b c p q r : Set α) :
    (((b ∪ c) ∪ (p ∪ q)) ∪ a) ∪ r = ((a ∪ b) ∪ c) ∪ ((r ∪ p) ∪ q) := by
  ext x
  simp only [Set.mem_union]
  tauto

/-- The four-piece decomposition, from the partition `X = A ⊔ B ⊔ C` and the rotation `φ` with
`B ⊔ C = φ[A]`: the pieces `B`, `C`, `φ[B]`, `φ[C]` of `X` are moved onto `B ⊔ C`, `(B ⊔ C) + v`, `A` and
`A + v`. -/
private lemma four_pieces (X A B C : Set R3) (v : R3)
    (hX : X = A ∪ B ∪ C) (hAB : Disjoint A B) (hAC : Disjoint A C) (hBC : Disjoint B C)
    (hφ : B ∪ C = rotate hausdorffPhi '' A) (hXv : Disjoint X ((fun x => x + v) '' X))
    (hcAB : IsCongruent A B) (hcAC : IsCongruent A C) (hcABC : IsCongruent A (B ∪ C)) :
    EquidecomposableWith 4 X (X ∪ (fun x => x + v) '' X) := by
  have hφA : rotate hausdorffPhi '' (B ∪ C) = A := by
    rw [hφ, Set.image_image]
    simp [rotate_phi_phi]
  have hinjφ : Function.Injective (rotate hausdorffPhi) :=
    Function.LeftInverse.injective (g := rotate hausdorffPhi) rotate_phi_phi
  have hinjv : Function.Injective (fun x : R3 => x + v) := add_left_injective v
  have hAsplit : rotate hausdorffPhi '' B ∪ rotate hausdorffPhi '' C = A := by
    rw [← Set.image_union]
    exact hφA
  have hAX : A ⊆ X := by
    rw [hX]; intro x hx; exact Or.inl (Or.inl hx)
  have hBCX : B ∪ C ⊆ X := by
    rw [hX]; intro x hx
    rcases hx with h | h
    · exact Or.inl (Or.inr h)
    · exact Or.inr h
  have hφB : rotate hausdorffPhi '' B ⊆ A := by
    rw [← hφA]; exact Set.image_mono Set.subset_union_left
  have hφC : rotate hausdorffPhi '' C ⊆ A := by
    rw [← hφA]; exact Set.image_mono Set.subset_union_right
  have hBCA : Disjoint (B ∪ C) A := Set.disjoint_union_left.2 ⟨hAB.symm, hAC.symm⟩
  -- disjointness of the pieces of `X`
  have hBφB : Disjoint B (rotate hausdorffPhi '' B) := Disjoint.mono_right hφB hAB.symm
  have hBφC : Disjoint B (rotate hausdorffPhi '' C) := Disjoint.mono_right hφC hAB.symm
  have hCφB : Disjoint C (rotate hausdorffPhi '' B) := Disjoint.mono_right hφB hAC.symm
  have hCφC : Disjoint C (rotate hausdorffPhi '' C) := Disjoint.mono_right hφC hAC.symm
  have hφBφC : Disjoint (rotate hausdorffPhi '' B) (rotate hausdorffPhi '' C) :=
    (Set.disjoint_image_iff hinjφ).2 hBC
  -- disjointness of the pieces of the target
  have hXtX : Disjoint X ((fun x => x + v) '' X) := hXv
  have hT01 : Disjoint (B ∪ C) ((fun x => x + v) '' (B ∪ C)) :=
    Disjoint.mono hBCX (Set.image_mono hBCX) hXtX
  have hT03 : Disjoint (B ∪ C) ((fun x => x + v) '' A) :=
    Disjoint.mono hBCX (Set.image_mono hAX) hXtX
  have hT12 : Disjoint ((fun x => x + v) '' (B ∪ C)) A :=
    Disjoint.mono (Set.image_mono hBCX) hAX hXtX.symm
  have hT13 : Disjoint ((fun x => x + v) '' (B ∪ C)) ((fun x => x + v) '' A) :=
    (Set.disjoint_image_iff hinjv).2 hBCA
  have hT23 : Disjoint A ((fun x => x + v) '' A) :=
    Disjoint.mono hAX (Set.image_mono hAX) hXtX
  have hT02 : Disjoint (B ∪ C) A := hBCA
  -- the four pieces of `X`
  refine ⟨![B, C, rotate hausdorffPhi '' B, rotate hausdorffPhi '' C],
    ![B ∪ C, (fun x => x + v) '' (B ∪ C), A, (fun x => x + v) '' A], ?_, ?_, ?_, ?_, ?_⟩
  · intro i j hij
    fin_cases i <;> fin_cases j
    all_goals first
      | exact absurd rfl hij
      | assumption
      | (apply Disjoint.symm; assumption)
  · rw [union_fin4, hX, ← hAsplit]
    exact union_shuffle4 _ _ _ _
  · intro i j hij
    fin_cases i <;> fin_cases j
    all_goals first
      | exact absurd rfl hij
      | assumption
      | (apply Disjoint.symm; assumption)
  · rw [union_fin4, hX]
    simp only [Set.image_union]
    exact union_shuffle6 _ _ _ _ _ _

  · intro i
    fin_cases i
    · exact congr_trans' (congr_symm' hcAB) hcABC
    · exact congr_trans' (congr_trans' (congr_symm' hcAC) hcABC) (congr_add_right' _ v)
    · exact congr_trans' (congr_rotate' _ B) (congr_symm' hcAB)
    · exact congr_trans' (congr_trans' (congr_rotate' _ C) (congr_symm' hcAC))
        (congr_add_right' A v)
/-- Halbeisen 7.S.hausdorff_self_doubling_four. Assume that the parts `A`, `B`, `C` of the Hausdorff partition
of `S₂ \ F` satisfy `A ≅ B`, `A ≅ C` and `A ≅ B ⊔ C`. Then there is a figure `D` made of two disjoint copies of
`S₂ \ F` such that `S₂ \ F` is four-piece equidecomposable with `D`. -/
theorem hausdorff_self_doubling_four (L : HGroup → Fin 3) (M : Set R3)
    (hL : HausdorffLabelling L) (hM : IsHausdorffRepresentatives M)
    (hAB : IsCongruent (hausdorffA L M) (hausdorffB L M))
    (hAC : IsCongruent (hausdorffA L M) (hausdorffC L M))
    (hABC : IsCongruent (hausdorffA L M) (hausdorffB L M ∪ hausdorffC L M)) :
    ∃ D : Set R3, IsTwoDisjointCopies (Metric.sphere (0 : R3) 1 \ hausdorffFixed) D ∧
      EquidecomposableWith 4 (Metric.sphere (0 : R3) 1 \ hausdorffFixed) D := by
  obtain ⟨hAB0, hAC0, hBC0, hAF, hBF, hCF, hsph⟩ := hausdorff_sphere_disjoint_union L hL M hM
  obtain ⟨-, hφ⟩ := hausdorff_B_union_C_eq_phi_image L hL M hM
  have hX : Metric.sphere (0 : R3) 1 \ hausdorffFixed =
      hausdorffA L M ∪ hausdorffB L M ∪ hausdorffC L M := by
    ext x
    constructor
    · rintro ⟨hs, hF⟩
      rw [hsph] at hs
      rcases hs with (((h | h) | h) | h)
      · exact Or.inl (Or.inl h)
      · exact Or.inl (Or.inr h)
      · exact Or.inr h
      · exact absurd h hF
    · intro h
      have hF : ∀ S : Set R3, Disjoint S hausdorffFixed → x ∈ S → x ∉ hausdorffFixed :=
        fun S hS hxS => Set.disjoint_left.1 hS hxS
      rcases h with ((h | h) | h)
      · exact ⟨by rw [hsph]; simp [h], hF _ hAF h⟩
      · exact ⟨by rw [hsph]; simp [h], hF _ hBF h⟩
      · exact ⟨by rw [hsph]; simp [h], hF _ hCF h⟩
  refine ⟨doubledCopy (Metric.sphere (0 : R3) 1 \ hausdorffFixed),
    isTwoDisjointCopies_doubledCopy_sphere_diff_fixed, ?_⟩
  exact four_pieces _ _ _ _ translateVec hX hAB0 hAC0 hBC0 hφ
    disjoint_translate_sphere_diff_fixed hAB hAC hABC

end Halbeisen
