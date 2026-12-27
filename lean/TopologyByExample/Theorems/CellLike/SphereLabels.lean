/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FlagFunctor
public import TopologyByExample.Theorems.CellLike.SphereTest

/-!
# Monotone labels for simplicial maps to a boundary

The standard simplex is the flag complex of a finite ordinal.
A map to its boundary is determined by its labels on vertices.
On each flag some ordinal has to be missing.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Sphere

variable {P Q : Type} [PartialOrder P] [PartialOrder Q] {m : ℕ}

/-- Read a standard simplex as a weakly increasing list. -/
def lists (n : ℕ) : Simplex n ⟶ Flags (Fin (n + 1)) where
  app _ := ↾fun x ↦ SSet.stdSimplex.asOrderHom x
  naturality _ _ _ := rfl

/-- The labels of a simplicial map. -/
def label (f : Flags P ⟶ Sphere m) : P →o Fin (m + 2) :=
  Flags.asOrder (f ≫ incl m ≫ lists _)

theorem label_eval (f : Flags P ⟶ Sphere m) {k : SimplexCategoryᵒᵖ}
    (x : Vtx k →o P) (i : Vtx k) :
    (SSet.stdSimplex.asOrderHom (f.app k x).val) i = label f (x i) :=
  Flags.list_at (f ≫ incl m ≫ lists _) x i

theorem label_pre (f : Flags P ⟶ Sphere m) (e : Q →o P) :
    label (Flags.map e ≫ f) = (label f).comp e :=
  OrderHom.ext _ _ (funext fun _ ↦ rfl)

theorem ext {f g : Flags P ⟶ Sphere m} (h : label f = label g) : f = g := by
  apply NatTrans.ext
  funext k
  apply ConcreteCategory.hom_ext
  intro x
  apply Subtype.ext
  apply SSet.stdSimplex.objEquiv.injective
  ext i
  exact congrArg Fin.val <| (label_eval f (Flags.list x) i).trans
    (((congrFun (congrArg DFunLike.coe h) ((Flags.list x) i))).trans
      (label_eval g (Flags.list x) i).symm)

/-- A monotone labelling misses a vertex on every simplex. -/
def Valid (a : P →o Fin (m + 2)) : Prop :=
  ∀ (k : SimplexCategoryᵒᵖ) (x : Vtx k →o P), ∃ j, ∀ i, a (x i) ≠ j

theorem valid_label (f : Flags P ⟶ Sphere m) : Valid (label f) := by
  intro k x
  have h := (f.app k x).property
  obtain ⟨j, hj⟩ := (SSet.mem_boundary_iff_notMem_range
    (n := m + 1) (d := k.unop.len) (f.app k x).val).mp h
  exact ⟨j, fun i hi ↦ hj ⟨i, (label_eval f x i).trans hi⟩⟩

end Sphere

end TopologyByExample.CellLike
