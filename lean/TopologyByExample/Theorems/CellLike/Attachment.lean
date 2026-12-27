/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Prism

/-!
# Attaching a family of cells

Use the pointwise characterization of a family attached
along a common boundary inclusion. Every simplex outside
the previous stage has a unique presentation in one of the
new cells. This gives the universal property directly.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {A A' B B' Z : SSet.{0}} {j : A ⟶ A'} {e : B ⟶ B'} {I : Type}

/-- Attaching cells indexed by I to an existing stage B. -/
structure Attachment (j : A ⟶ A') (e : B ⟶ B') (I : Type) where
  /-- Attaching maps. -/
  face : I → (A ⟶ B)
  /-- Characteristic maps. -/
  cell : I → (A' ⟶ B')
  comm : ∀ i, face i ≫ e = j ≫ cell i
  cover : ∀ {n : SimplexCategoryᵒᵖ} (x : B'.obj n),
    (∃ y, e.app _ y = x) ∨ ∃ i y, (cell i).app _ y = x
  meets : ∀ {n : SimplexCategoryᵒᵖ} (i : I) (x : A'.obj n) (y : B.obj n),
    (cell i).app _ x = e.app _ y → ∃ z, j.app _ z = x
  single : ∀ {n : SimplexCategoryᵒᵖ} (i k : I) (x y : A'.obj n),
    (¬ ∃ z, j.app _ z = x) → (cell i).app _ x = (cell k).app _ y → i = k ∧ x = y

namespace Attachment

variable (D : Attachment j e I)

theorem ext {u v : B' ⟶ Z} (h : e ≫ u = e ≫ v)
    (hc : ∀ i, D.cell i ≫ u = D.cell i ≫ v) : u = v := by
  apply NatTrans.ext
  funext n
  apply ConcreteCategory.hom_ext
  intro x
  rcases D.cover x with ⟨y, rfl⟩ | ⟨i, y, rfl⟩
  · exact congr_hom (NatTrans.congr_app h n) y
  · exact congr_hom (NatTrans.congr_app (hc i) n) y

variable [Mono e] (u : B ⟶ Z) (v : I → (A' ⟶ Z)) (h : ∀ i, D.face i ≫ u = j ≫ v i)

include h

theorem point {n : SimplexCategoryᵒᵖ} (x : B'.obj n) : ∃ z : Z.obj n,
    (∀ y, e.app _ y = x → u.app _ y = z) ∧
    (∀ i y, (D.cell i).app _ y = x → (v i).app _ y = z) := by
  by_cases hx : ∃ y, e.app _ y = x
  · obtain ⟨y, rfl⟩ := hx
    refine ⟨u.app _ y, fun y' h' ↦ congrArg _ ((mono_iff_injective (e.app _)).mp
      inferInstance h'), ?_⟩
    intro i a ha
    obtain ⟨z, rfl⟩ := D.meets i a y ha
    have hp := congr_hom (NatTrans.congr_app (D.comm i) n) z
    have hy : (D.face i).app _ z = y :=
      (mono_iff_injective (e.app _)).mp inferInstance (hp.trans ha)
    rw [← hy]
    exact (congr_hom (NatTrans.congr_app (h i) n) z).symm
  · obtain ⟨i, y, rfl⟩ := (D.cover x).resolve_left hx
    refine ⟨(v i).app _ y, fun y' h' ↦ (hx ⟨y', h'⟩).elim, ?_⟩
    intro k a ha
    have hi : ¬ ∃ z, j.app _ z = y := by
      rintro ⟨z, rfl⟩
      exact hx ⟨_, congr_hom (NatTrans.congr_app (D.comm i) n) z⟩
    obtain ⟨rfl, rfl⟩ := D.single i k y a hi ha.symm
    rfl

theorem glue : ∃ t : B' ⟶ Z, e ≫ t = u ∧ ∀ i, D.cell i ≫ t = v i := by
  let f (n : SimplexCategoryᵒᵖ) (x : B'.obj n) := (D.point u v h x).choose
  have he {n} (x : B.obj n) : f n (e.app _ x) = u.app _ x :=
    ((D.point u v h _).choose_spec.1 x rfl).symm
  have hc {n} (i : I) (x : A'.obj n) : f n ((D.cell i).app _ x) = (v i).app _ x :=
    ((D.point u v h _).choose_spec.2 i x rfl).symm
  have hn {n m} (d : n ⟶ m) (x : B'.obj n) : f m (B'.map d x) = Z.map d (f n x) := by
    rcases D.cover x with ⟨y, rfl⟩ | ⟨i, y, rfl⟩
    · rw [← NatTrans.naturality_apply, he, he, NatTrans.naturality_apply]
    · rw [← NatTrans.naturality_apply, hc, hc, NatTrans.naturality_apply]
  refine ⟨⟨fun n ↦ ↾(f n), fun _ _ d ↦ ConcreteCategory.hom_ext _ _ (hn d)⟩, ?_, ?_⟩
  · exact NatTrans.ext (funext fun _ ↦ ConcreteCategory.hom_ext _ _ he)
  · exact fun i ↦ NatTrans.ext (funext fun _ ↦ ConcreteCategory.hom_ext _ _ (hc i))

end Attachment

end TopologyByExample.CellLike
