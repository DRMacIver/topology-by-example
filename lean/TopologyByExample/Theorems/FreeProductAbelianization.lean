/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FreeProductGroups
public import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.Tactic.TypeStar

/-!
# Finiteness and abelianization of free products

The product of two nontrivial letters in different factors has infinite
order, since its positive powers are nonempty reduced words. The
abelianization of a free product is the product of the abelianizations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Monoid
open scoped Monoid.Coprod

namespace TopologyByExample.GroupTheory

universe u

/-- A reduced word starting and ending in distinct factors has infinite order. -/
theorem coprodI_not_isOfFinOrder {ι : Type*} {G : ι → Type*} [∀ i, Group (G i)]
    {i j : ι} (hij : i ≠ j) (w : CoprodI.NeWord G i j) : ¬IsOfFinOrder w.prod := by
  classical
  have hp (n : ℕ) : ∃ v : CoprodI.NeWord G i j, v.prod = w.prod ^ (n + 1) := by
    induction n with
    | zero => exact ⟨w, (pow_one _).symm⟩
    | succ n ih =>
      obtain ⟨v, hv⟩ := ih
      exact ⟨v.append hij.symm w, by rw [CoprodI.NeWord.append_prod, hv, pow_succ _ (n + 1)]⟩
  intro h
  obtain ⟨_ | n, hn, he⟩ := isOfFinOrder_iff_pow_eq_one.mp h
  · exact (lt_irrefl _ hn).elim
  obtain ⟨v, hv⟩ := hp n
  have e : v.toWord = CoprodI.Word.empty :=
    CoprodI.Word.equiv.symm.injective (hv.trans (he.trans CoprodI.Word.prod_empty.symm))
  exact v.toList_ne_nil (congrArg CoprodI.Word.toList e)

/-- Free products of two nontrivial groups are infinite. -/
theorem coprod_infinite {G H : Type u} [Group G] [Group H] [Nontrivial G] [Nontrivial H] :
    Infinite (G ∗ H) := by
  obtain ⟨x, hx⟩ := exists_ne (1 : G)
  obtain ⟨y, hy⟩ := exists_ne (1 : H)
  let B (i : Bool) := bif i then H else G
  let _ (i : Bool) : Group (B i) := by cases i <;> assumption
  let a := CoprodI.NeWord.singleton (M := B) (i := false) x hx
  let b := CoprodI.NeWord.singleton (M := B) (i := true) y hy
  let w := a.append (by decide) b
  refine ⟨fun hf ↦ ?_⟩
  have : Finite (B false ∗ B true) := hf
  have := Finite.of_injective (binaryCoprod B) (binaryCoprod B).injective
  exact coprodI_not_isOfFinOrder (by decide) w (isOfFinOrder_of_finite _)

/-- When the second factor is trivial the first inclusion is an isomorphism. -/
theorem coprod_inl_bijective (G H : Type*) [Group G] [Group H] [Subsingleton H] :
    Function.Bijective (Coprod.inl : G →* G ∗ H) := by
  refine ⟨Coprod.inl_injective, fun x ↦ ⟨Coprod.fst x, ?_⟩⟩
  have e : (Coprod.inl : G →* G ∗ H).comp Coprod.fst = MonoidHom.id _ := by
    apply Coprod.hom_ext
    · rfl
    · exact MonoidHom.ext fun g ↦ by rw [Subsingleton.elim g 1, map_one, map_one]
  exact DFunLike.congr_fun e x

/-- The canonical abelianization splitting for two factors. -/
def coprodAbelianization (G H : Type*) [Group G] [Group H] :
    Group.Abelianization (G ∗ H) ≃* Group.Abelianization G × Group.Abelianization H := by
  let f := (Group.Abelianization.map (Coprod.fst : G ∗ H →* G)).prod
    (Group.Abelianization.map (Coprod.snd : G ∗ H →* H))
  let g := (Group.Abelianization.map (Coprod.inl : G →* G ∗ H)).coprod
    (Group.Abelianization.map (Coprod.inr : H →* G ∗ H))
  refine MonoidHom.toMulEquiv f g ?_ ?_
  · apply Group.Abelianization.hom_ext
    apply Coprod.hom_ext
    · exact MonoidHom.ext fun x ↦ by simp [f, g]
    · exact MonoidHom.ext fun x ↦ by simp [f, g]
  · apply MonoidHom.ext
    rintro ⟨x, y⟩
    obtain ⟨a, rfl⟩ := Group.Abelianization.surjective_of G x
    obtain ⟨b, rfl⟩ := Group.Abelianization.surjective_of H y
    simp [f, g]

end TopologyByExample.GroupTheory
