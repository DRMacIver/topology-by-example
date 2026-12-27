/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.NormalData
public import TopologyByExample.Theorems.CellLike.Locality

/-!
# Simplicial objects of normalized cochains and cocycles

A simplex is an array of cochains on the corresponding representable,
in prescribed degrees and with an optional cocycle condition. The
universal cochains read off values on identity simplices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open Opposite

variable {K : Type} {X Y : SSet.{0}} {g : K → ℕ} {P : Prop} {m n : ℕ}

/-- Normalized arrays, with closedness required when P holds. -/
def Admissible (g : K → ℕ) (P : Prop) (a : K → Co X) : Prop :=
  ∀ k, Normal (g k) (a k) ∧ (P → d (a k) = 0)

namespace Admissible

variable {a : K → Co X}

theorem normal (h : Admissible g P a) (k : K) : Normal (g k) (a k) := (h k).1

theorem cycle (h : Admissible g True a) (k : K) : d (a k) = 0 := (h k).2 trivial

theorem pullback (h : Admissible g P a) (f : Y ⟶ X) :
    Admissible g P (fun k ↦ pull f (a k)) :=
  fun k ↦ ⟨(h.normal k).pull f, fun hp ↦ by rw [d_pull, (h k).2 hp, map_zero]⟩

theorem add {b : K → Co X} (h : Admissible g P a) (h' : Admissible g P b) :
    Admissible g P (fun k ↦ a k + b k) :=
  fun k ↦ ⟨(h.normal k).add (h'.normal k), fun hp ↦ by
    rw [map_add, (h k).2 hp, (h' k).2 hp, add_zero]⟩

theorem zero (X : SSet.{0}) (g : K → ℕ) (P : Prop) :
    Admissible g P (fun _ ↦ (0 : Co X)) :=
  fun _ ↦ ⟨Normal.zero _, fun _ ↦ map_zero _⟩

end Admissible

/-- The simplicial object representing normalized arrays. -/
def classifier (g : K → ℕ) (P : Prop) : SSet.{0} where
  obj n := {a : K → Co (SSet.stdSimplex.obj n.unop) // Admissible g P a}
  map θ := ↾fun a ↦ ⟨_, a.property.pullback (SSet.stdSimplex.map θ.unop)⟩
  map_id n := by
    apply ConcreteCategory.hom_ext
    intro a
    exact Subtype.ext (funext fun k ↦ by
      change pull (SSet.stdSimplex.map (𝟙 n.unop)) (a.val k) = a.val k
      rw [CategoryTheory.Functor.map_id, pull_id])
  map_comp {n m l} θ η := by
    apply ConcreteCategory.hom_ext
    intro a
    exact Subtype.ext (funext fun k ↦ by
      change pull (SSet.stdSimplex.map (η.unop ≫ θ.unop)) (a.val k) =
        pull (SSet.stdSimplex.map η.unop) (pull (SSet.stdSimplex.map θ.unop) (a.val k))
      rw [SSet.stdSimplex.map_comp, pull_comp])

/-- Product of mod two Eilenberg–Mac Lane objects. -/
abbrev EM (g : K → ℕ) := classifier g True

/-- Product of normalized cochain objects. -/
abbrev Paths (g : K → ℕ) := classifier g False

namespace Classifier

/-- The universal cochains. -/
def universal (g : K → ℕ) (P : Prop) (k : K) : Co (classifier g P) :=
  fun x ↦ x.simplex.val k (Op.top x.dim)

theorem on_simplex (x : classifier g P _⦋n⦌) (k : K) :
    pull (SSet.yonedaEquiv.symm x) (universal g P k) = x.val k := by
  funext y
  have he : SSet.stdSimplex.map (SSet.stdSimplex.objEquiv y.simplex) =
      SSet.yonedaEquiv.symm y.simplex := by
    rw [Equiv.eq_symm_apply, SSet.yonedaEquiv_map, Equiv.symm_apply_apply]
  change pull (SSet.stdSimplex.map (SSet.stdSimplex.objEquiv y.simplex))
    (x.val k) (Op.top y.dim) = _
  rw [he, pull_top]

/-- The simplicial map associated to admissible cochains. -/
def classify {a : K → Co X} (h : Admissible g P a) : X ⟶ classifier g P where
  app n := ↾fun x ↦ ⟨_, h.pullback ((SSet.yonedaEquiv (n := n.unop)).symm x)⟩
  naturality {n m} θ := by
    apply ConcreteCategory.hom_ext
    intro x
    refine Subtype.ext (funext fun k ↦ ?_)
    change pull (SSet.yonedaEquiv.symm (X.map θ.unop.op x)) (a k) =
      pull (SSet.stdSimplex.map θ.unop) (pull (SSet.yonedaEquiv.symm x) (a k))
    rw [SSet.yonedaEquiv_symm_map, pull_comp]

theorem classify_app {a : K → Co X} (h : Admissible g P a) (x : X _⦋n⦌) (k : K) :
    ((classify h).app _ x).val k = pull (SSet.yonedaEquiv.symm x) (a k) := rfl

theorem pull_classify {a : K → Co X} (h : Admissible g P a) (k : K) :
    pull (classify h) (universal g P k) = a k :=
  funext fun x ↦ pull_top (a k) x

theorem val_app (f : X ⟶ classifier g P) (x : X _⦋n⦌) (k : K) :
    (f.app _ x).val k = pull (SSet.yonedaEquiv.symm x) (pull f (universal g P k)) := by
  rw [← pull_comp, SSet.yonedaEquiv_symm_comp, on_simplex]

theorem ext {f f' : X ⟶ classifier g P}
    (h : ∀ k, pull f (universal g P k) = pull f' (universal g P k)) : f = f' := by
  apply NatTrans.ext
  funext n
  apply ConcreteCategory.hom_ext
  intro x
  refine Subtype.ext (funext fun k ↦ ?_)
  rw [val_app, val_app, h]

end Classifier

end TopologyByExample.CellLike
