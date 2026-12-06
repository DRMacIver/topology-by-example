/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07
import Halbeisen.Ch07.S_hausdorff_images
import Halbeisen.Ch07.S_hausdorff_fixed_countable
import Halbeisen.Ch07.S_hausdorff_generators_facts
import Halbeisen.Ch07.S_hausdorff_unique_reduced_word

/-!
# Halbeisen 7.S.hausdorff_paradox_sphere: Hausdorff's paradoxical partition of the sphere

The item says that the unit sphere `S₂` splits into four parts `A`, `B`, `C`, `F` that are pairwise disjoint
and cover `S₂`, where `F` is countable, `A` is congruent to `B` and to `C`, and `A` is congruent to `B ⊔ C`.
In the Lean rendering the parts are the glossary objects `hausdorffA`, `hausdorffB` and `hausdorffC` built
from a labelling `L` of the Cayley graph of `H` and a set `M` of representatives of the non-fixed orbits, and
`F` is `hausdorffFixed`. The conjunction of these claims about given `L` and `M` is the local definition
`HausdorffParadoxPartition`. The first theorem states it for every labelling obeying the four rules of
`HausdorffLabelling` and every set of representatives; the book's argument uses only those rules. The second
theorem is the existential form: some labelling that also respects the lightface convention, and some set of
representatives, give the partition.

Claims of the item that are not formalized: none. The item has no deferred parts. The proof uses the
earlier items `7.S.hausdorff_fixed_countable`, `7.S.hausdorff_images`, `7.S.hausdorff_generators_facts` and
`7.S.hausdorff_unique_reduced_word`, which are imported. The existential theorem builds its labelling from
the normal forms of the elements of `H` (the reduced words), so that construction uses the uniqueness of
those normal forms. The sets of representatives are chosen one point from each orbit.

Degenerate-case and convention notes: no hypothesis is added beyond those of the glossary notions. The
lightface convention is a condition of the book's labelling, so the existential theorem requires
`HausdorffLightfaceRespected`; the universal theorem does not, because its argument does not use it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Helper lemmas -/

/-- Applying a rotation and then its inverse returns the original set of points. -/
private lemma rotate_inv_image_rotate_image (g : SO3) (A : Set R3) :
    rotate g⁻¹ '' (rotate g '' A) = A := by
  have h : ∀ x : R3, rotate g⁻¹ (rotate g x) = x := fun x => by
    rw [← rotate_mul, inv_mul_cancel, rotate_one]
  simp [Set.image_image, h]

/-- Applying the inverse of a rotation and then the rotation returns the original set of points. -/
private lemma rotate_image_rotate_inv_image (g : SO3) (A : Set R3) :
    rotate g '' (rotate g⁻¹ '' A) = A := by
  have h : ∀ x : R3, rotate g (rotate g⁻¹ x) = x := fun x => by
    rw [← rotate_mul, mul_inv_cancel, rotate_one]
  simp [Set.image_image, h]

/-- A set is congruent to another when it is the image of that one under a rotation. -/
private lemma isCongruent_of_rotate_image {X Y : Set R3} (g : SO3) (h : X = rotate g '' Y) :
    IsCongruent X Y := by
  refine ⟨g, 0, ?_⟩
  simpa using h

-- LOCAL DEF: the claims of the item about the parts built from a labelling `L` and representatives `M`.
/-- Halbeisen 7.S.hausdorff_paradox_sphere. The four parts `A`, `B`, `C`, `F` of the sphere built from
`L` and `M` are pairwise disjoint and cover `S₂`, `F` is countable, and `A` is congruent to `B`, to `C`
and to `B ⊔ C`. new (a grouping of the claims of the item). -/
def HausdorffParadoxPartition (L : HGroup → Fin 3) (M : Set R3) : Prop :=
  Disjoint (hausdorffA L M) (hausdorffB L M) ∧ Disjoint (hausdorffA L M) (hausdorffC L M) ∧
    Disjoint (hausdorffB L M) (hausdorffC L M) ∧
    Disjoint (hausdorffA L M) hausdorffFixed ∧ Disjoint (hausdorffB L M) hausdorffFixed ∧
    Disjoint (hausdorffC L M) hausdorffFixed ∧
    Metric.sphere (0 : R3) 1 =
      hausdorffA L M ∪ hausdorffB L M ∪ hausdorffC L M ∪ hausdorffFixed ∧
    hausdorffFixed.Countable ∧
    IsCongruent (hausdorffA L M) (hausdorffB L M) ∧
    IsCongruent (hausdorffA L M) (hausdorffC L M) ∧
    IsCongruent (hausdorffA L M) (hausdorffB L M ∪ hausdorffC L M)

/-- Halbeisen 7.S.hausdorff_paradox_sphere. For every labelling of the Cayley graph of `H` obeying the four
labelling rules and every set of representatives of the non-fixed orbits in `S₂`, the parts `A`, `B`, `C`,
`F` form the partition claimed by the item. -/
theorem hausdorff_paradox_sphere_partition (L : HGroup → Fin 3) (hL : HausdorffLabelling L)
    (M : Set R3) (hM : IsHausdorffRepresentatives M) :
    HausdorffParadoxPartition L M := by
  obtain ⟨h1, h2, h3, h4, h5, h6, hcov⟩ := hausdorff_sphere_disjoint_union L hL M hM
  obtain ⟨hBC, hBCimg⟩ := hausdorff_B_union_C_eq_phi_image L hL M hM
  have hB := hausdorff_B_eq_psi_image L hL M hM
  have hC := hausdorff_C_eq_psi_inv_image L hL M hM
  refine ⟨h1, h2, h3, h4, h5, h6, hcov, hausdorff_fixed_countable, ?_, ?_, ?_⟩
  · exact isCongruent_of_rotate_image hausdorffPsi⁻¹
      (by rw [hB]; exact (rotate_inv_image_rotate_image _ _).symm)
  · exact isCongruent_of_rotate_image hausdorffPsi
      (by rw [hC]; exact (rotate_image_rotate_inv_image _ _).symm)
  · exact isCongruent_of_rotate_image hausdorffPhi⁻¹
      (by rw [hBCimg]; exact (rotate_inv_image_rotate_image _ _).symm)

/-! ### The labelling of the Cayley graph and the representatives -/

/-- The label change along a letter of the book's labelling: `ψ^{+1}` adds one and `ψ^{-1}` adds two. -/
private def sgnFin (b : Bool) : Fin 3 := if b then 1 else 2

/-- The label change along `φ`: label `0` goes to `1`, and every other label goes to `0`. -/
private def stepPhiLab (t : Fin 3) : Fin 3 := if t = 0 then 1 else 0

/-- The label of the tail of a normal form, walking from the identity along the letters from the right. -/
private def labelTail (l : List Bool) (e₀ : Fin 3) : Fin 3 :=
  l.foldr (fun b t => stepPhiLab t + sgnFin b) e₀

private lemma labelTail_cons (b : Bool) (l : List Bool) (e₀ : Fin 3) :
    labelTail (b :: l) e₀ = stepPhiLab (labelTail l e₀) + sgnFin b := rfl

/-- The label of the normal form `(e, l, e₀)`: the tail walk, followed by one more `φ` when `e = 1`. -/
private def wordLabel : Fin 2 → List Bool → Fin 3 → Fin 3
  | 0, l, e₀ => labelTail l e₀
  | 1, l, e₀ => stepPhiLab (labelTail l e₀)

/-- A chosen normal form of an element of `H`. -/
private noncomputable def hausdorffNF (ρ : HGroup) : Fin 2 × List Bool × Fin 3 :=
  Classical.epsilon fun k => (ρ : SO3) = hausdorffReducedWord k.1 k.2.1 k.2.2

/-- The labelling of `H` obtained from the normal forms. -/
private noncomputable def hausdorffLabelFn (ρ : HGroup) : Fin 3 :=
  wordLabel (hausdorffNF ρ).1 (hausdorffNF ρ).2.1 (hausdorffNF ρ).2.2

private lemma wordCore_nil : hausdorffWordCore [] = 1 := by
  simp [hausdorffWordCore]

private lemma wordCore_cons (b : Bool) (l : List Bool) :
    hausdorffWordCore (b :: l) = hausdorffPsiSign b * hausdorffPhi * hausdorffWordCore l := by
  simp [hausdorffWordCore, mul_assoc]

private lemma psiSign_true : hausdorffPsiSign true = hausdorffPsi := by
  simp [hausdorffPsiSign]

private lemma psiSign_false : hausdorffPsiSign false = hausdorffPsi⁻¹ := by
  simp [hausdorffPsiSign]

private lemma red0 (l : List Bool) (e₀ : Fin 3) :
    hausdorffReducedWord 0 l e₀ = hausdorffWordCore l * hausdorffPsiPow0 e₀ := by
  simp [hausdorffReducedWord]

private lemma red1 (l : List Bool) (e₀ : Fin 3) :
    hausdorffReducedWord 1 l e₀ = hausdorffPhi * (hausdorffWordCore l * hausdorffPsiPow0 e₀) := by
  simp [hausdorffReducedWord, mul_assoc]

private lemma psi_sq_mul (X : SO3) : hausdorffPsi * (hausdorffPsi * X) = hausdorffPsi⁻¹ * X := by
  rw [← mul_assoc, ← sq, hausdorffPsi_sq_eq_inv]

private lemma psi_inv_mul_mul (X : SO3) : hausdorffPsi * (hausdorffPsi⁻¹ * X) = X := by
  rw [mul_inv_cancel_left]

private lemma phi_mul_phi (X : SO3) : hausdorffPhi * (hausdorffPhi * X) = X := by
  rw [← mul_assoc, ← sq, hausdorffPhi_sq_eq_one, one_mul]

/-- Left multiplication by `ψ` on a normal form, with the normal form of the product and its label. -/
private lemma psi_mul_reduced (e : Fin 2) (l : List Bool) (e₀ : Fin 3) :
    ∃ (e' : Fin 2) (l' : List Bool) (e₀' : Fin 3),
      hausdorffPsi * hausdorffReducedWord e l e₀ = hausdorffReducedWord e' l' e₀' ∧
        wordLabel e' l' e₀' = wordLabel e l e₀ + 1 := by
  rcases (show e = 0 ∨ e = 1 by fin_cases e <;> simp) with rfl | rfl
  · cases l with
    | nil =>
      rcases (show e₀ = 0 ∨ e₀ = 1 ∨ e₀ = 2 by fin_cases e₀ <;> simp) with rfl | rfl | rfl
      · refine ⟨0, [], 1, ?_, ?_⟩
        · rw [red0, red0, wordCore_nil]
          simp [hausdorffPsiPow0]
        · decide
      · refine ⟨0, [], 2, ?_, ?_⟩
        · have h2 : hausdorffPsi * hausdorffPsi = hausdorffPsi⁻¹ := by
            rw [← sq, hausdorffPsi_sq_eq_inv]
          rw [red0, red0, wordCore_nil]
          simp [hausdorffPsiPow0, h2]
        · decide
      · refine ⟨0, [], 0, ?_, ?_⟩
        · rw [red0, red0, wordCore_nil]
          simp [hausdorffPsiPow0]
        · decide
    | cons b l' =>
      cases b
      · refine ⟨1, l', e₀, ?_, ?_⟩
        · rw [red0, red1, wordCore_cons, psiSign_false]
          simp only [mul_assoc]
          exact psi_inv_mul_mul _
        · simp only [wordLabel, labelTail_cons]
          generalize labelTail l' e₀ = t
          revert t
          decide
      · refine ⟨0, false :: l', e₀, ?_, ?_⟩
        · rw [red0, red0, wordCore_cons, wordCore_cons, psiSign_true, psiSign_false]
          simp only [mul_assoc]
          exact psi_sq_mul _
        · simp only [wordLabel, labelTail_cons]
          generalize labelTail l' e₀ = t
          revert t
          decide
  · refine ⟨0, true :: l, e₀, ?_, ?_⟩
    · rw [red1, red0, wordCore_cons, psiSign_true]
      simp only [mul_assoc]
    · simp only [wordLabel, labelTail_cons]
      generalize labelTail l e₀ = t
      revert t
      decide

/-- Left multiplication by `φ` on a normal form, with the normal form of the product; the labels
of the two elements are related by the `φ`-rule. -/
private lemma phi_mul_reduced (e : Fin 2) (l : List Bool) (e₀ : Fin 3) :
    ∃ (e' : Fin 2) (l' : List Bool) (e₀' : Fin 3),
      hausdorffPhi * hausdorffReducedWord e l e₀ = hausdorffReducedWord e' l' e₀' ∧
        (wordLabel e' l' e₀' = 0 ↔ wordLabel e l e₀ ≠ 0) := by
  rcases (show e = 0 ∨ e = 1 by fin_cases e <;> simp) with rfl | rfl
  · refine ⟨1, l, e₀, ?_, ?_⟩
    · rw [red0, red1]
    · simp only [wordLabel]
      generalize labelTail l e₀ = t
      revert t
      decide
  · refine ⟨0, l, e₀, ?_, ?_⟩
    · rw [red1, red0, phi_mul_phi]
    · simp only [wordLabel]
      generalize labelTail l e₀ = t
      revert t
      decide

private lemma label_eq_of (ρ : HGroup) (e : Fin 2) (l : List Bool) (e₀ : Fin 3)
    (h : (ρ : SO3) = hausdorffReducedWord e l e₀) : hausdorffLabelFn ρ = wordLabel e l e₀ := by
  have hspec : (ρ : SO3) = hausdorffReducedWord (hausdorffNF ρ).1 (hausdorffNF ρ).2.1
      (hausdorffNF ρ).2.2 := by
    obtain ⟨e₁, l₁, e₂, h₁⟩ := hausdorff_reduced_word_exists ρ
    exact Classical.epsilon_spec
      (⟨(e₁, l₁, e₂), h₁⟩ : ∃ k : Fin 2 × List Bool × Fin 3,
        (ρ : SO3) = hausdorffReducedWord k.1 k.2.1 k.2.2)
  obtain ⟨h1, h2, h3⟩ := hausdorff_reduced_word_unique ρ _ _ _ _ _ _ hspec h
  unfold hausdorffLabelFn
  rw [h1, h2, h3]

private lemma psi_rule (ρ σ : HGroup) (h : CayleyEdge ρ σ .psi) :
    hausdorffLabelFn σ = hausdorffLabelFn ρ + 1 := by
  have hσ' : (σ : SO3) = hausdorffPsi * (ρ : SO3) := h
  have hspec : (ρ : SO3) = hausdorffReducedWord (hausdorffNF ρ).1 (hausdorffNF ρ).2.1
      (hausdorffNF ρ).2.2 := by
    obtain ⟨e₁, l₁, e₂, h₁⟩ := hausdorff_reduced_word_exists ρ
    exact Classical.epsilon_spec
      (⟨(e₁, l₁, e₂), h₁⟩ : ∃ k : Fin 2 × List Bool × Fin 3,
        (ρ : SO3) = hausdorffReducedWord k.1 k.2.1 k.2.2)
  obtain ⟨e', l', e₀', hred, hlab⟩ :=
    psi_mul_reduced (hausdorffNF ρ).1 (hausdorffNF ρ).2.1 (hausdorffNF ρ).2.2
  have hσ : (σ : SO3) = hausdorffReducedWord e' l' e₀' := by
    rw [hσ', hspec, hred]
  rw [label_eq_of σ e' l' e₀' hσ, label_eq_of ρ _ _ _ hspec, hlab]

private lemma phi_rule_iff (ρ σ : HGroup) (h : CayleyEdge ρ σ .phi) :
    hausdorffLabelFn σ = 0 ↔ hausdorffLabelFn ρ ≠ 0 := by
  have hσ' : (σ : SO3) = hausdorffPhi * (ρ : SO3) := h
  have hspec : (ρ : SO3) = hausdorffReducedWord (hausdorffNF ρ).1 (hausdorffNF ρ).2.1
      (hausdorffNF ρ).2.2 := by
    obtain ⟨e₁, l₁, e₂, h₁⟩ := hausdorff_reduced_word_exists ρ
    exact Classical.epsilon_spec
      (⟨(e₁, l₁, e₂), h₁⟩ : ∃ k : Fin 2 × List Bool × Fin 3,
        (ρ : SO3) = hausdorffReducedWord k.1 k.2.1 k.2.2)
  obtain ⟨e', l', e₀', hred, hlab⟩ :=
    phi_mul_reduced (hausdorffNF ρ).1 (hausdorffNF ρ).2.1 (hausdorffNF ρ).2.2
  have hσ : (σ : SO3) = hausdorffReducedWord e' l' e₀' := by
    rw [hσ', hspec, hred]
  rw [label_eq_of σ e' l' e₀' hσ, label_eq_of ρ _ _ _ hspec]
  exact hlab

private lemma hausdorff_labelling_fn : HausdorffLabelling hausdorffLabelFn := by
  have one : ((1 : HGroup) : SO3) = hausdorffReducedWord 0 [] 0 := by
    rw [red0, wordCore_nil]
    simp [hausdorffPsiPow0]
  have h1 : hausdorffLabelFn 1 = 0 := by
    rw [label_eq_of 1 0 [] 0 one]
    decide
  refine ⟨h1, fun ρ σ h hne => ?_, fun ρ σ h h0 => ?_, fun ρ σ h => psi_rule ρ σ h⟩
  · exact (phi_rule_iff ρ σ h).2 hne
  · exact fun hσ => (phi_rule_iff ρ σ h).1 hσ h0

private lemma hausdorff_lightface_fn : HausdorffLightfaceRespected hausdorffLabelFn := by
  intro ρ hmem h0
  obtain ⟨l, e₀, _, hρ⟩ := hmem
  have hφ : ((HausdorffGen.phi.toH * ρ : HGroup) : SO3) = hausdorffReducedWord 1 l e₀ := by
    rw [Subgroup.coe_mul]
    show hausdorffPhi * (ρ : SO3) = _
    rw [hρ, red1, red0]
  rw [label_eq_of ρ 0 l e₀ hρ] at h0
  rw [label_eq_of _ 1 l e₀ hφ]
  simp only [wordLabel] at h0 ⊢
  rw [h0]
  decide

/-- The sets of representatives of the non-fixed orbits exist, by choosing one point of each orbit. -/
private lemma exists_hausdorff_representatives : ∃ M : Set R3, IsHausdorffRepresentatives M := by
  let S := ↥(Metric.sphere (0 : R3) 1 \ hausdorffFixed)
  let E := subgroupOrbitRel_equivalence hausdorffGroup
  let s : Setoid S :=
    ⟨fun a b => SubgroupOrbitRel hausdorffGroup a.1 b.1,
      ⟨fun a => E.refl a.1, fun h => E.symm h, fun h1 h2 => E.trans h1 h2⟩⟩
  refine ⟨Subtype.val '' {a : S | (Quotient.mk s a).out = a}, ?_, ?_⟩
  · rintro _ ⟨a, _, rfl⟩
    exact a.2
  · intro x hx
    let a : S := ⟨x, hx⟩
    let b : S := (Quotient.mk s a).out
    have hb : b ≈ a := Quotient.mk_out a
    have hbeq : (Quotient.mk s b).out = b := by
      rw [Quotient.sound hb]
    refine ⟨b.1, ⟨⟨b, hbeq, rfl⟩, hb⟩, ?_⟩
    rintro y ⟨⟨c, hc, rfl⟩, hcx⟩
    have hcb : c = b := by
      calc c = (Quotient.mk s c).out := hc.symm
        _ = (Quotient.mk s a).out := by
          rw [Quotient.sound (show c ≈ a from hcx)]
    rw [hcb]

private lemma hausdorff_paradox_sphere_exists_aux :
    ∃ L : HGroup → Fin 3, ∃ M : Set R3, HausdorffLabelling L ∧ HausdorffLightfaceRespected L ∧
      IsHausdorffRepresentatives M ∧ HausdorffParadoxPartition L M := by
  obtain ⟨M, hM⟩ := exists_hausdorff_representatives
  exact ⟨hausdorffLabelFn, M, hausdorff_labelling_fn, hausdorff_lightface_fn, hM,
    hausdorff_paradox_sphere_partition _ hausdorff_labelling_fn M hM⟩

/-- Halbeisen 7.S.hausdorff_paradox_sphere. The unit sphere can be partitioned as the item states: there are
a labelling of the Cayley graph of `H` respecting the lightface convention and a set of representatives
of the non-fixed orbits whose parts give the partition. -/
theorem hausdorff_paradox_sphere_exists :
    ∃ L : HGroup → Fin 3, ∃ M : Set R3, HausdorffLabelling L ∧ HausdorffLightfaceRespected L ∧
      IsHausdorffRepresentatives M ∧ HausdorffParadoxPartition L M :=
  hausdorff_paradox_sphere_exists_aux

end Halbeisen
