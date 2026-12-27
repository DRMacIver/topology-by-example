/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.MapLimit
public import TopologyByExample.Theorems.CellLike.FlagSamples
public import TopologyByExample.Theorems.CellLike.TowerTarget

/-!
# Finite detection of an obstruction to homotopy

Pass to the common ultrafilter limit at each level of an
Adams tower. Compatibility between levels and both endpoint
conditions are preserved by this construction.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Filter

namespace Captures

variable {I : Type} {L : Ultrafilter I} {E : I → SSet.{0}} {X : SSet.{0}}
  {e : ∀ i, E i ⟶ X} (D : Captures L E e) {m : ℕ} {T : Adams.Tower m}

include D

theorem target (u : ∀ i, E i ⟶ T.target) :
    ∃ w : X ⟶ T.target, ∀ j n (x : X.obj n), ∀ᶠ i in L,
      ∀ y, (e i).app n y = x →
        (u i ≫ T.atFloor j).app n y = (w ≫ T.atFloor j).app n x := by
  have hf (j : ℕ) (k : SimplexCategoryᵒᵖ) : Finite ((T.E j).obj k) := by
    obtain ⟨⟨n⟩⟩ := k
    exact (T.level j).finite n
  choose w hw using fun j ↦ D.limit (hf j) (fun i ↦ u i ≫ T.atFloor j)
  have he (j : ℕ) : w (j + 1) ≫ T.proj j = w j := by
    apply NatTrans.ext
    funext n
    apply ConcreteCategory.hom_ext
    intro x
    obtain ⟨i, ⟨y, hy⟩, ha, hb⟩ :=
      ((D.cover x).and ((hw j n x).and (hw (j + 1) n x))).exists
    change (T.proj j).app n ((w (j + 1)).app n x) = (w j).app n x
    rw [← hb y hy, ← ha y hy]
    exact ((u i).app n y).property j
  exact ⟨(show T.Assignment X from ⟨w, he⟩).desc, hw⟩

theorem homotopy {u v : X ⟶ T.target}
    (h : ∀ i, Nonempty (Track (e i ≫ u) (e i ≫ v))) : Nonempty (Track u v) := by
  let a := fun i ↦ (h i).some
  obtain ⟨w, hw⟩ := (D.under (Simplex 1)).target (T := T) (fun i ↦ (a i).hom)
  have end_eq (t : Fin 2) (r : X ⟶ T.target)
      (hr : ∀ i, along t _ ≫ (a i).hom = e i ≫ r) : along t _ ≫ w = r := by
    apply T.target_ext
    intro j
    apply NatTrans.ext
    funext n
    apply ConcreteCategory.hom_ext
    intro x
    obtain ⟨i, ⟨y, hy⟩, hi⟩ :=
      ((D.cover x).and (hw j n ((along t _).app n x))).exists
    have ht : (Simplex 1 ◁ e i).app n ((along t _).app n y) = (along t _).app n x :=
      congrArg ((along t _).app n) hy
    have eq := hi _ ht
    change ((along t _ ≫ (a i).hom) ≫ T.atFloor j).app n y =
      ((along t _ ≫ w) ≫ T.atFloor j).app n x at eq
    rw [hr, Category.assoc] at eq
    subst x
    exact eq.symm
  exact ⟨⟨w, end_eq _ _ (fun i ↦ (a i).start), end_eq _ _ (fun i ↦ (a i).finish)⟩⟩

end Captures

theorem Flags.finite_obstruction {P : Type} [PartialOrder P] {m : ℕ} {T : Adams.Tower m}
    {u v : Flags P ⟶ T.target} (h : ¬ Nonempty (Track u v)) :
    ∃ s : Finset P, ¬ Nonempty (Track (incl s ≫ u) (incl s ≫ v)) := by
  by_contra! he
  exact h ((captures id (fun _ ↦ Finset.Subset.refl _)).homotopy (T := T) he)

end TopologyByExample.CellLike
