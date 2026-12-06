/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07
import Halbeisen.Ch07.S_hausdorff_orbits_fixed_or_not

/-!
# Halbeisen 7.S.hausdorff_images: the parts of the sphere and their rotated images

Fix a labelling of the Cayley graph of `H` and a set `M` of representatives of the non-fixed orbits
in the sphere `S₂`. The labelled parts `A`, `B`, `C` of `S₂ \ F` together with the fixed set `F` form
a disjoint decomposition of `S₂`, and the parts are related by rotations: `B` is the image of `A`
under `ψ`, `C` is the image of `A` under `ψ⁻¹`, and `B ∪ C` is the image of `A` under `φ`. Each
claim uses the four labelling rules of `HausdorffLabelling` only. The lightface clause of the book's
figure is not assumed, because none of these arguments needs it; the statements therefore hold for
every labelling that obeys the four rules, and in particular for the book's labelling. The
representatives `M` are the book's, with `IsHausdorffRepresentatives M`. No claim of the item is left
unformalized.

The proofs go through three observations. A rotation in `H` fixes no point of `S₂ \ F` other than
the identity, so each point of `S₂ \ F` has a unique rotation carrying a representative to it; this
makes the label of a point well defined, which gives the disjointness. Rotations preserve the sphere
and, by the orbit lemma of the previous item, carry `S₂ \ F` to itself. The labelling rules then say
how the label changes under multiplication by `ψ` and by `φ`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set Matrix

/-! ### Helper lemmas -/

/-- The generator `ψ` as an element of `H`. -/
private noncomputable abbrev psiH : HGroup := HausdorffGen.psi.toH

/-- The generator `φ` as an element of `H`. -/
private noncomputable abbrev phiH : HGroup := HausdorffGen.phi.toH

/-- Membership in the fixed set, unfolded. -/
private lemma mem_fixed_iff (y : R3) :
    y ∈ hausdorffFixed ↔
      y ∈ Metric.sphere (0 : R3) 1 ∧ ∃ ρ : HGroup, ρ ≠ 1 ∧ rotate ρ.1 y = y :=
  Iff.rfl

/-- Membership in a labelled piece, unfolded. -/
private lemma mem_piece_iff (L : HGroup → Fin 3) (M : Set R3) (k : Fin 3) (x : R3) :
    x ∈ hausdorffPiece L M k ↔
      (x ∈ Metric.sphere (0 : R3) 1 \ hausdorffFixed ∧
        ∃ y ∈ M, ∃ ρ : HGroup, rotate ρ.1 y = x ∧ L ρ = k) :=
  Iff.rfl

/-- The orbit relation of `H` between two points, from a witness in `H`. -/
private lemma subgroupOrbitRel_of (y x : R3) (g : HGroup) (h : rotate g.1 y = x) :
    SubgroupOrbitRel hausdorffGroup y x := by
  unfold SubgroupOrbitRel
  exact ⟨g.1, g.2, h⟩

/-- The inverse rotation undoes a rotation. -/
private lemma rotate_inv_rotate (g : SO3) (x : R3) : rotate g⁻¹ (rotate g x) = x := by
  rw [← rotate_mul, inv_mul_cancel, rotate_one]

/-- Rotations preserve the Euclidean norm, because their matrices are orthogonal. -/
private lemma rotate_norm_eq (g : SO3) (x : R3) : ‖rotate g x‖ = ‖x‖ := by
  have hg : Matrix.transpose (g : Matrix (Fin 3) (Fin 3) ℝ) * (g : Matrix (Fin 3) (Fin 3) ℝ) = 1 :=
    (Matrix.mem_orthogonalGroup_iff' (Fin 3) ℝ).1 (Matrix.mem_specialOrthogonalGroup_iff.1 g.2).1
  have key : ∀ v : Fin 3 → ℝ,
      ∑ i, ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) i ^ 2 = ∑ i, v i ^ 2 := by
    intro v
    have e : ∑ i, ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) i ^ 2
        = ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) ⬝ᵥ ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) := by
      simp [dotProduct, sq]
    rw [e, dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, hg,
      Matrix.one_mulVec]
    simp [dotProduct, sq]
  rw [EuclideanSpace.norm_eq, EuclideanSpace.norm_eq]
  congr 1
  simpa [rotate, Real.norm_eq_abs, sq_abs] using key (WithLp.ofLp x)

/-- Rotations carry the sphere to itself. -/
private lemma rotate_mem_sphere (g : SO3) {x : R3} (hx : x ∈ Metric.sphere (0 : R3) 1) :
    rotate g x ∈ Metric.sphere (0 : R3) 1 := by
  rw [mem_sphere_zero_iff_norm] at hx ⊢
  rw [rotate_norm_eq, hx]

/-- Rotations in `H` carry `S₂ \ F` to itself. -/
private lemma rotate_mem_nonfixed (g : HGroup) {x : R3}
    (hx : x ∈ Metric.sphere (0 : R3) 1 \ hausdorffFixed) :
    rotate g.1 x ∈ Metric.sphere (0 : R3) 1 \ hausdorffFixed :=
  hausdorffOrbit_subset_nonfixed x (rotate g.1 x) hx (rotate_mem_sphere g.1 hx.1)
    (subgroupOrbitRel_of _ _ g rfl)

/-- A point of `S₂ \ F` is moved by at most one element of `H`: two elements of `H` carrying a
point of `S₂ \ F` to the same point are equal. -/
private lemma rotate_eq_of_free {y : R3} (hy : y ∈ Metric.sphere (0 : R3) 1 \ hausdorffFixed)
    {g h : HGroup} (hgh : rotate g.1 y = rotate h.1 y) : g = h := by
  by_contra hne
  refine hy.2 ((mem_fixed_iff y).2 ⟨hy.1, h⁻¹ * g, fun h1 => hne (inv_mul_eq_one.1 h1).symm, ?_⟩)
  rw [Subgroup.coe_mul, Subgroup.coe_inv, rotate_mul, hgh, rotate_inv_rotate]

/-- The label of a point of `S₂ \ F` is well defined. -/
private lemma piece_disjoint (L : HGroup → Fin 3) (M : Set R3)
    (hM : IsHausdorffRepresentatives M) {k k' : Fin 3} (hkk : k ≠ k') :
    Disjoint (hausdorffPiece L M k) (hausdorffPiece L M k') := by
  rw [Set.disjoint_left]
  intro x hx hx'
  rw [mem_piece_iff] at hx hx'
  obtain ⟨hxS, y, hyM, ρ, hρx, hρk⟩ := hx
  obtain ⟨-, y', hyM', σ, hσx, hσk⟩ := hx'
  obtain ⟨z, -, hzu⟩ := hM.2 x hxS
  have hy : y = z := hzu y ⟨hyM, subgroupOrbitRel_of _ _ ρ hρx⟩
  have hy' : y' = z := hzu y' ⟨hyM', subgroupOrbitRel_of _ _ σ hσx⟩
  have hyy : y = y' := hy.trans hy'.symm
  have hσy : rotate σ.1 y = x := by
    rw [hyy]
    exact hσx
  have hρσ : ρ = σ := rotate_eq_of_free (hM.1 hyM) (hρx.trans hσy.symm)
  exact hkk (hρk.symm.trans ((congrArg L hρσ).trans hσk))

/-- The fixed set is disjoint from every piece. -/
private lemma piece_disjoint_fixed (L : HGroup → Fin 3) (M : Set R3) (k : Fin 3) :
    Disjoint (hausdorffPiece L M k) hausdorffFixed := by
  rw [Set.disjoint_left]
  intro x hx hF
  exact ((mem_piece_iff L M k x).1 hx).1.2 hF

/-- Every point of a piece lies on the sphere. -/
private lemma piece_sphere (L : HGroup → Fin 3) (M : Set R3) {k : Fin 3} {x : R3}
    (hx : x ∈ hausdorffPiece L M k) : x ∈ Metric.sphere (0 : R3) 1 :=
  ((mem_piece_iff L M k x).1 hx).1.1

/-- The edge `φ` from `ρ` to `φρ`. -/
private lemma phi_edge (ρ : HGroup) : CayleyEdge ρ (phiH * ρ) HausdorffGen.phi := by
  unfold CayleyEdge
  rfl

/-- The edge `ψ` from `ρ` to `ψρ`. -/
private lemma psi_edge (ρ : HGroup) : CayleyEdge ρ (psiH * ρ) HausdorffGen.psi := by
  unfold CayleyEdge
  rfl

/-- The part labelled `k + 1` is the image of the part labelled `k` under `ψ`. -/
private lemma piece_succ (L : HGroup → Fin 3) (hL : HausdorffLabelling L) (M : Set R3)
    (hM : IsHausdorffRepresentatives M) (k : Fin 3) :
    hausdorffPiece L M (k + 1) = rotate hausdorffPsi '' hausdorffPiece L M k := by
  ext x
  constructor
  · intro hx
    rw [mem_piece_iff] at hx
    obtain ⟨hxS, y, hyM, ρ, hρx, hρk⟩ := hx
    obtain ⟨ρ', hρ'⟩ : ∃ ρ' : HGroup, psiH * ρ' = ρ := ⟨psiH⁻¹ * ρ, mul_inv_cancel_left _ _⟩
    subst hρ'
    have hL' : L ρ' + 1 = k + 1 := (hL.2.2.2 ρ' (psiH * ρ') (psi_edge ρ')).symm.trans hρk
    have hk : L ρ' = k := add_right_cancel hL'
    refine ⟨rotate ρ'.1 y, (mem_piece_iff L M k _).2 ⟨rotate_mem_nonfixed ρ' (hM.1 hyM), y, hyM,
      ρ', rfl, hk⟩, ?_⟩
    rw [← rotate_mul]
    exact hρx
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨hzS, y, hyM, ρ, hρz, hρk⟩ := (mem_piece_iff L M k z).1 hz
    refine (mem_piece_iff L M (k + 1) _).2 ⟨rotate_mem_nonfixed psiH hzS, y, hyM, psiH * ρ, ?_, ?_⟩
    · show rotate (hausdorffPsi * ρ.1) y = rotate hausdorffPsi z
      rw [rotate_mul, hρz]
    · rw [hL.2.2.2 ρ (psiH * ρ) (psi_edge ρ), hρk]

/-- The part labelled `0` is the image of the part labelled `2`... -/
private lemma piece_preimage_phi (L : HGroup → Fin 3) (hL : HausdorffLabelling L) (M : Set R3)
    (hM : IsHausdorffRepresentatives M) {k : Fin 3} (hk : k ≠ 0) {x : R3}
    (hx : x ∈ hausdorffPiece L M k) :
    ∃ z ∈ hausdorffPiece L M 0, rotate hausdorffPhi z = x := by
  rw [mem_piece_iff] at hx
  obtain ⟨hxS, y, hyM, σ, hσx, hσk⟩ := hx
  obtain ⟨ρ, hρ⟩ : ∃ ρ : HGroup, phiH * ρ = σ := ⟨phiH⁻¹ * σ, mul_inv_cancel_left _ _⟩
  subst hρ
  have h0 : L ρ = 0 := by
    by_contra hρ0
    exact hk (hσk.symm.trans (hL.2.1 ρ (phiH * ρ) (phi_edge ρ) hρ0))
  refine ⟨rotate ρ.1 y, (mem_piece_iff L M 0 _).2 ⟨rotate_mem_nonfixed ρ (hM.1 hyM), y, hyM,
    ρ, rfl, h0⟩, ?_⟩
  rw [← rotate_mul]
  exact hσx

/-! ### The statements -/

/-- Halbeisen 7.S.hausdorff_images. For a labelling `L` of the Cayley graph of `H` and a set `M` of
representatives, the sphere `S₂` is the disjoint union of the parts `A`, `B`, `C` and the fixed set
`F`. -/
theorem hausdorff_sphere_disjoint_union (L : HGroup → Fin 3) (hL : HausdorffLabelling L)
    (M : Set R3) (hM : IsHausdorffRepresentatives M) :
    Disjoint (hausdorffA L M) (hausdorffB L M) ∧ Disjoint (hausdorffA L M) (hausdorffC L M) ∧
      Disjoint (hausdorffB L M) (hausdorffC L M) ∧
      Disjoint (hausdorffA L M) hausdorffFixed ∧ Disjoint (hausdorffB L M) hausdorffFixed ∧
      Disjoint (hausdorffC L M) hausdorffFixed ∧
      Metric.sphere (0 : R3) 1 =
        hausdorffA L M ∪ hausdorffB L M ∪ hausdorffC L M ∪ hausdorffFixed := by
  -- The decomposition uses only the freeness of `H` on `S₂ \ F`, not the labelling rules.
  have _ := hL
  refine ⟨piece_disjoint L M hM (by decide), piece_disjoint L M hM (by decide),
    piece_disjoint L M hM (by decide), piece_disjoint_fixed L M 0,
    piece_disjoint_fixed L M 1, piece_disjoint_fixed L M 2, ?_⟩
  have key : ∀ v : Fin 3, v = 0 ∨ v = 1 ∨ v = 2 := by decide
  ext x
  constructor
  · intro hx
    by_cases hF : x ∈ hausdorffFixed
    · exact Set.mem_union_right _ hF
    · obtain ⟨z, ⟨hzM, hzo⟩, -⟩ := hM.2 x ⟨hx, hF⟩
      obtain ⟨g, hg, hgz⟩ := hzo
      have hmem : x ∈ hausdorffPiece L M (L ⟨g, hg⟩) :=
        (mem_piece_iff L M _ x).2 ⟨⟨hx, hF⟩, z, hzM, ⟨g, hg⟩, hgz, rfl⟩
      rcases key (L ⟨g, hg⟩) with h | h | h
      · rw [h] at hmem
        exact Set.mem_union_left _ (Set.mem_union_left _ (Set.mem_union_left _ hmem))
      · rw [h] at hmem
        exact Set.mem_union_left _ (Set.mem_union_left _ (Set.mem_union_right _ hmem))
      · rw [h] at hmem
        exact Set.mem_union_left _ (Set.mem_union_right _ hmem)
  · rintro (((hx | hx) | hx) | hx)
    · exact piece_sphere L M hx
    · exact piece_sphere L M hx
    · exact piece_sphere L M hx
    · exact ((mem_fixed_iff x).1 hx).1

/-- Halbeisen 7.S.hausdorff_images. The part `B` is the image of the part `A` under the rotation `ψ`. -/
theorem hausdorff_B_eq_psi_image (L : HGroup → Fin 3) (hL : HausdorffLabelling L)
    (M : Set R3) (hM : IsHausdorffRepresentatives M) :
    hausdorffB L M = rotate hausdorffPsi '' hausdorffA L M :=
  piece_succ L hL M hM 0

/-- Halbeisen 7.S.hausdorff_images. The part `C` is the image of the part `A` under the inverse
rotation `ψ⁻¹`. -/
theorem hausdorff_C_eq_psi_inv_image (L : HGroup → Fin 3) (hL : HausdorffLabelling L)
    (M : Set R3) (hM : IsHausdorffRepresentatives M) :
    hausdorffC L M = rotate hausdorffPsi⁻¹ '' hausdorffA L M := by
  have h : hausdorffA L M = rotate hausdorffPsi '' hausdorffC L M := piece_succ L hL M hM 2
  rw [h, Set.image_image]
  simp only [rotate_inv_rotate, Set.image_id']

/-- Halbeisen 7.S.hausdorff_images. The disjoint union of the parts `B` and `C` is the image of the
part `A` under the rotation `φ`. -/
theorem hausdorff_B_union_C_eq_phi_image (L : HGroup → Fin 3) (hL : HausdorffLabelling L)
    (M : Set R3) (hM : IsHausdorffRepresentatives M) :
    Disjoint (hausdorffB L M) (hausdorffC L M) ∧
      hausdorffB L M ∪ hausdorffC L M = rotate hausdorffPhi '' hausdorffA L M := by
  refine ⟨piece_disjoint L M hM (by decide), ?_⟩
  have key : ∀ v : Fin 3, v ≠ 0 → v = 1 ∨ v = 2 := by decide
  ext x
  constructor
  · intro hx
    rcases hx with hB | hC
    · exact piece_preimage_phi L hL M hM (by decide) hB
    · exact piece_preimage_phi L hL M hM (by decide) hC
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨hzS, y, hyM, ρ, hρz, hρ0⟩ := (mem_piece_iff L M 0 z).1 hz
    have heq : rotate (phiH * ρ).1 y = rotate hausdorffPhi z := by
      show rotate (hausdorffPhi * ρ.1) y = rotate hausdorffPhi z
      rw [rotate_mul, hρz]
    have hx : rotate hausdorffPhi z ∈ hausdorffPiece L M (L (phiH * ρ)) :=
      (mem_piece_iff L M _ _).2 ⟨rotate_mem_nonfixed phiH hzS, y, hyM, phiH * ρ, heq, rfl⟩
    have hne : L (phiH * ρ) ≠ 0 := hL.2.2.1 ρ (phiH * ρ) (phi_edge ρ) hρ0
    rcases key _ hne with h | h
    · rw [h] at hx
      exact Set.mem_union_left _ hx
    · rw [h] at hx
      exact Set.mem_union_right _ hx

end Halbeisen
