/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.PsiSplit
public import TopologyByExample.Theorems.BanachCK.PsiMaps

/-!
# Isomorphisms of function spaces of Ψ-compacta under Martin's axiom

Given a bijection of two infinite families, lift the corresponding coordinate
isomorphism in both directions. The kernel is the space of null sequences
and each space absorbs a copy of it. The diagonal principle therefore gives
the required isomorphism. For the square, split the branch coordinates into
two copies and lift the two partial bijections separately.

This gives the two conclusions in §4 of *Sailing over three problems of
Koszmider* by Cabello Sánchez, Castillo, Marciszewski, Plebanek and
Salguero-Alarcón, using bounded lifts obtained directly from Martin's axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal
open scoped ZeroAtInfty

namespace TopologyByExample.PsiSpace

open BanachCK

variable {A B : Set (Set ℕ)} [Infinite A] [Infinite B]

/-- Under `MA(κ)`, two infinite almost disjoint families of cardinality `κ`
have isomorphic spaces of functions vanishing at infinity. -/
theorem nonempty_equiv_of_ma (hma : SetTheory.MartinsAxiomKappa (#A))
    (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (hB : CardinalCharacteristics.IsAlmostDisjointFamily B) (he : #A = #B) :
    Nonempty (C₀(PsiSpace A, ℝ) ≃L[ℝ] C₀(PsiSpace B, ℝ)) := by
  obtain ⟨e⟩ := Cardinal.eq.mp he
  have hk := aleph0_le_mk A
  obtain ⟨T, -, ht⟩ := exists_lift_matching hma hk le_rfl hA.1 hA.2 hB.2
    (fun a ↦ some (e a)) (fun b ↦ some (e.symm b))
    (by intro a b; simp [e.eq_symm_apply, eq_comm])
  obtain ⟨S, -, hs⟩ := exists_lift_matching hma hk he.ge hB.1 hB.2 hA.2
    (fun b ↦ some (e.symm b)) (fun a ↦ some (e a))
    (by intro b a; simp [e.eq_symm_apply, eq_comm])
  let ec : (A → ℝ) ≃ₗ[ℝ] (B → ℝ) :=
    { toFun f := f ∘ e.symm
      invFun g := g ∘ e
      map_add' _ _ := rfl
      map_smul' _ _ := rfl
      left_inv f := funext fun a ↦ congrArg f (e.symm_apply_apply a)
      right_inv g := funext fun b ↦ congrArg g (e.apply_symm_apply b) }
  obtain ⟨a⟩ := ‹Infinite A›.nonempty
  obtain ⟨b⟩ := ‹Infinite B›.nonempty
  obtain ⟨ax⟩ := nonempty_absorb_c0 hA.2 a (hA.1 a a.property)
  obtain ⟨ay⟩ := nonempty_absorb_c0 hB.2 b (hB.1 b b.property)
  exact ⟨equivOfLifts (coordinates A) (coordinates B) ec T S
    (fun f ↦ funext (ht f)) (fun g ↦ funext (hs g))
    (isolatedEquiv hA.2).symm.toContinuousLinearEquiv
    (isolatedEquiv hB.2).symm.toContinuousLinearEquiv ax ay⟩

/-- Equal sizes give isomorphic function spaces of the one-point compactifications. -/
theorem nonempty_onePoint_equiv_of_ma (hma : SetTheory.MartinsAxiomKappa (#A))
    (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (hB : CardinalCharacteristics.IsAlmostDisjointFamily B) (he : #A = #B) :
    Nonempty (C(OnePoint (PsiSpace A), ℝ) ≃L[ℝ] C(OnePoint (PsiSpace B), ℝ)) := by
  obtain ⟨a⟩ := ‹Infinite A›.nonempty
  obtain ⟨b⟩ := ‹Infinite B›.nonempty
  obtain ⟨ea⟩ := nonempty_onePoint_equiv hA.2 a (hA.1 a a.property)
  obtain ⟨eb⟩ := nonempty_onePoint_equiv hB.2 b (hB.1 b b.property)
  obtain ⟨e⟩ := nonempty_equiv_of_ma hma hA hB he
  exact ⟨(ea.trans e).trans eb.symm⟩

private noncomputable def doubleCoordinates {I : Type} (e : I ⊕ I ≃ I) :
    (I → ℝ) ≃ₗ[ℝ] ((I → ℝ) × (I → ℝ)) where
  toFun f := (fun i ↦ f (e (.inl i)), fun i ↦ f (e (.inr i)))
  invFun g i := Sum.elim g.1 g.2 (e.symm i)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv f := by
    funext i
    obtain ⟨i | i, rfl⟩ := e.surjective i <;> simp
  right_inv g := by simp

/-- Under `MA(κ)`, the functions vanishing at infinity on a Ψ-space with
`κ` branches form a Banach space isomorphic to its square. -/
theorem nonempty_equiv_prod_of_ma (hma : SetTheory.MartinsAxiomKappa (#A))
    (hA : CardinalCharacteristics.IsAlmostDisjointFamily A) :
    Nonempty (C₀(PsiSpace A, ℝ) ≃L[ℝ] (C₀(PsiSpace A, ℝ) × C₀(PsiSpace A, ℝ))) := by
  have hk := aleph0_le_mk A
  obtain ⟨e⟩ : Nonempty (A ⊕ A ≃ A) := Cardinal.eq.mp (by
    simp only [mk_sum, lift_id, add_eq_self hk])
  let l (a : A) : Option A := Sum.elim some (fun _ ↦ none) (e.symm a)
  let r (a : A) : Option A := Sum.elim (fun _ ↦ none) some (e.symm a)
  let u (a : A) := some (e (.inl a))
  let v (a : A) := some (e (.inr a))
  have hl (a b : A) : l a = some b ↔ u b = some a := by
    obtain ⟨a | a, rfl⟩ := e.surjective a <;> simp [l, u, eq_comm]
  have hr (a b : A) : r a = some b ↔ v b = some a := by
    obtain ⟨a | a, rfl⟩ := e.surjective a <;> simp [r, v, eq_comm]
  have lift := exists_lift_matching hma hk le_rfl hA.1 hA.2 hA.2
  obtain ⟨T₁, -, ht₁⟩ := lift l u hl
  obtain ⟨T₂, -, ht₂⟩ := lift r v hr
  obtain ⟨S₁, -, hs₁⟩ := lift u l (fun a b ↦ (hl b a).symm)
  obtain ⟨S₂, -, hs₂⟩ := lift v r (fun a b ↦ (hr b a).symm)
  let p := coordinates A
  let f := doubleCoordinates e
  have ht (x) : p.prodMap p ((T₁.prod T₂) x) = f (p x) :=
    Prod.ext (funext (ht₁ x)) (funext (ht₂ x))
  have hs (y) : p ((S₁.coprod S₂) y) = f.symm (p.prodMap p y) := by
    funext a
    change S₁ y.1 (point a) + S₂ y.2 (point a) =
      Sum.elim (p y.1) (p y.2) (e.symm a)
    rw [hs₁, hs₂]
    obtain ⟨a | a, rfl⟩ := e.surjective a <;> simp [l, r, p, coordinates]
  obtain ⟨a⟩ := ‹Infinite A›.nonempty
  obtain ⟨ax⟩ := nonempty_absorb_c0 hA.2 a (hA.1 a a.property)
  let ay := (ContinuousLinearEquiv.prodAssoc ℝ C₀(PsiSpace A, ℝ) C₀(PsiSpace A, ℝ)
    C₀(ℕ, ℝ)).trans ((ContinuousLinearEquiv.refl ℝ _).prodCongr ax)
  let kp := (isolatedEquiv hA.2).symm.toContinuousLinearEquiv
  let kq := ((kerProdEquiv p p).toContinuousLinearEquiv.trans (kp.prodCongr kp)).trans
    C0.doubleEquiv
  exact ⟨equivOfLifts p (p.prodMap p) f (T₁.prod T₂) (S₁.coprod S₂) ht hs kp kq ax ay⟩

/-- The function space on the one-point compactification is isomorphic to its square. -/
theorem nonempty_onePoint_equiv_prod_of_ma (hma : SetTheory.MartinsAxiomKappa (#A))
    (hA : CardinalCharacteristics.IsAlmostDisjointFamily A) :
    Nonempty (C(OnePoint (PsiSpace A), ℝ) ≃L[ℝ]
      (C(OnePoint (PsiSpace A), ℝ) × C(OnePoint (PsiSpace A), ℝ))) := by
  obtain ⟨a⟩ := ‹Infinite A›.nonempty
  obtain ⟨ea⟩ := nonempty_onePoint_equiv hA.2 a (hA.1 a a.property)
  obtain ⟨e⟩ := nonempty_equiv_prod_of_ma hma hA
  exact ⟨(ea.trans e).trans (ea.symm.prodCongr ea.symm)⟩

end TopologyByExample.PsiSpace
