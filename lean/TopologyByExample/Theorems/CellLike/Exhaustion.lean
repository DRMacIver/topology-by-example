/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.AttachmentProduct

/-!
# Gluing over a countable exhaustion of a simplicial set

Every simplex occurs at some finite stage. Values of maps
compatible on successive stages agree whenever two presentations
represent the same simplex of the union.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B X Z : SSet.{0}}

/-- A sequence of nested inclusions covering a simplicial set. -/
structure Exhaustion (B : SSet.{0}) where
  /-- Individual stages. -/
  obj : ℕ → SSet.{0}
  /-- Inclusion in the union. -/
  incl : ∀ n, obj n ⟶ B
  mono : ∀ n, Mono (incl n)
  /-- Inclusion in the next stage. -/
  step : ∀ n, obj n ⟶ obj (n + 1)
  comm : ∀ n, step n ≫ incl (n + 1) = incl n
  cover : ∀ {k : SimplexCategoryᵒᵖ} (x : B.obj k), ∃ n y, (incl n).app _ y = x

namespace Exhaustion

variable (D : Exhaustion B)

instance (n : ℕ) : Mono (D.incl n) := D.mono n

instance (n : ℕ) : Mono (D.step n) := mono_of_mono_fac (D.comm n)

theorem ext {u v : B ⟶ Z} (h : ∀ n, D.incl n ≫ u = D.incl n ≫ v) : u = v := by
  apply NatTrans.ext
  funext k
  apply ConcreteCategory.hom_ext
  intro x
  obtain ⟨n, y, rfl⟩ := D.cover x
  exact congr_hom (NatTrans.congr_app (h n) k) y

section

variable (u : ∀ n, D.obj n ⟶ Z) (h : ∀ n, D.step n ≫ u (n + 1) = u n)
  {k : SimplexCategoryᵒᵖ} {i j : ℕ}

include h

theorem raise (hij : i ≤ j) (x : (D.obj i).obj k) :
    ∃ y, (D.incl j).app _ y = (D.incl i).app _ x ∧ (u j).app _ y = (u i).app _ x := by
  induction j, hij using Nat.le_induction with
  | base => exact ⟨x, rfl, rfl⟩
  | succ j _ ih =>
    obtain ⟨y, hy, he⟩ := ih
    exact ⟨(D.step j).app _ y,
      (congr_hom (NatTrans.congr_app (D.comm j) k) y).trans hy,
      (congr_hom (NatTrans.congr_app (h j) k) y).trans he⟩

theorem agree (x : (D.obj i).obj k) (y : (D.obj j).obj k)
    (he : (D.incl i).app _ x = (D.incl j).app _ y) :
    (u i).app _ x = (u j).app _ y := by
  obtain ⟨x', hx, hu⟩ := D.raise u h (le_max_left i j) x
  obtain ⟨y', hy, hv⟩ := D.raise u h (le_max_right i j) y
  have eq := (mono_iff_injective ((D.incl (max i j)).app k)).mp inferInstance
    (hx.trans (he.trans hy.symm))
  rw [← hu, ← hv, eq]

theorem glue : ∃ w : B ⟶ Z, ∀ n, D.incl n ≫ w = u n := by
  let f (k : SimplexCategoryᵒᵖ) (x : B.obj k) :=
    (u (D.cover x).choose).app k (D.cover x).choose_spec.choose
  have hf {k} (i : ℕ) (y : (D.obj i).obj k) : f k ((D.incl i).app _ y) = (u i).app _ y :=
    D.agree u h _ _ (D.cover _).choose_spec.choose_spec
  have hn {k l} (d : k ⟶ l) (x : B.obj k) : f l (B.map d x) = Z.map d (f k x) := by
    obtain ⟨i, y, rfl⟩ := D.cover x
    rw [← NatTrans.naturality_apply, hf, hf, NatTrans.naturality_apply]
  exact ⟨⟨fun k ↦ ↾(f k), fun _ _ d ↦ ConcreteCategory.hom_ext _ _ (hn d)⟩,
    fun i ↦ NatTrans.ext (funext fun _ ↦ ConcreteCategory.hom_ext _ _ (hf i))⟩

end

/-- The exhaustion obtained by crossing each stage with X. -/
def under (X : SSet.{0}) : Exhaustion (X ⊗ B) where
  obj n := X ⊗ D.obj n
  incl n := X ◁ D.incl n
  mono n := mono_prod_left (D.incl n) X
  step n := X ◁ D.step n
  comm n := by rw [← whiskerLeft_comp, D.comm]
  cover := by
    rintro k ⟨x, b⟩
    obtain ⟨i, y, rfl⟩ := D.cover b
    exact ⟨i, (x, y), rfl⟩

end Exhaustion

end TopologyByExample.CellLike
