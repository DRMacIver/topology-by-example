/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.CoprodI
public import Mathlib.GroupTheory.Coprod.Basic
public import Mathlib.GroupTheory.OrderOfElement
import TopologyByExample.Theorems.SparseTwin011
import Mathlib.Tactic.TypeStar

/-!
# Free products of two groups

Compare the indexed and binary free products by their universal properties.
A free product has no torsion precisely when the same holds in every
factor. Nonidentity elements from distinct factors do not commute, as
seen from their two-letter reduced words.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Monoid
open scoped Monoid.Coprod

namespace TopologyByExample.GroupTheory

/-- The indexed free product over two indices, in binary form. -/
def binaryCoprod (G : Bool → Type*) [∀ i, Monoid (G i)] :
    CoprodI G ≃* G false ∗ G true :=
  let g : ∀ i, G i →* G false ∗ G true := fun i ↦
    match i with
    | false => Coprod.inl
    | true => Coprod.inr
  let f := CoprodI.lift g
  let h : G false ∗ G true →* CoprodI G := Coprod.lift
    (CoprodI.of (M := G) (i := false)) (CoprodI.of (M := G) (i := true))
  MonoidHom.toMulEquiv f h
    (CoprodI.ext_hom _ _ fun i ↦ by cases i <;> rfl) (Coprod.hom_ext rfl rfl)

theorem binaryCoprod_false (G : Bool → Type*) [∀ i, Monoid (G i)] (x : G false) :
    binaryCoprod G (CoprodI.of (M := G) (i := false) x) = Coprod.inl x := rfl

theorem binaryCoprod_true (G : Bool → Type*) [∀ i, Monoid (G i)] (x : G true) :
    binaryCoprod G (CoprodI.of (M := G) (i := true) x) = Coprod.inr x := rfl

/-- An indexed free product is torsion-free precisely when all its factors are. -/
theorem coprodI_torsionFree_iff {ι : Type*} [Nonempty ι] (G : ι → Type*) [∀ i, Group (G i)] :
    IsMulTorsionFree (CoprodI G) ↔ ∀ i, IsMulTorsionFree (G i) := by
  constructor
  · intro _ i
    exact (CoprodI.of_injective (M := G) i).isMulTorsionFree _
  intro h
  let φ (i : ι) : Unit →* G i := 1
  have := PushoutI.isMulTorsionFree (φ := φ) (fun _ ↦ Function.injective_of_subsingleton _)
  let f : CoprodI G →* PushoutI φ := PushoutI.ofCoprodI
  let g : PushoutI φ →* CoprodI G :=
    PushoutI.lift (fun i ↦ CoprodI.of (M := G) (i := i)) 1
      (fun _ ↦ MonoidHom.ext fun _ ↦ map_one _)
  have hgf : g.comp f = MonoidHom.id _ :=
    CoprodI.ext_hom _ _ fun i ↦ MonoidHom.ext fun x ↦ by simp [g, f]
  have hi : Function.Injective f :=
    Function.LeftInverse.injective (g := g) fun x ↦ DFunLike.congr_fun hgf x
  exact hi.isMulTorsionFree f

/-- Letters in distinct factors cannot commute unless one of them is trivial. -/
theorem coprodI_not_commute {ι : Type*} {G : ι → Type*} [∀ i, Group (G i)]
    {i j : ι} (hij : i ≠ j) {x : G i} {y : G j} (hx : x ≠ 1) (hy : y ≠ 1) :
    ¬Commute (CoprodI.of (M := G) (i := i) x) (CoprodI.of (M := G) (i := j) y) := by
  classical
  let a := CoprodI.NeWord.singleton (M := G) (i := i) x hx
  let b := CoprodI.NeWord.singleton (M := G) (i := j) y hy
  intro h
  have e : (a.append hij b).prod = (b.append hij.symm a).prod := by
    simpa only [CoprodI.NeWord.append_prod, a, b, CoprodI.NeWord.prod_singleton] using h.eq
  have he : (a.append hij b).toWord = (b.append hij.symm a).toWord :=
    CoprodI.Word.equiv.symm.injective e
  exact hij (Option.some.inj (congrArg CoprodI.Word.fstIdx he))

universe u

variable (G H : Type u) [Group G] [Group H]

private def pair (i : Bool) := bif i then H else G

private instance (i : Bool) : Group (pair G H i) := by
  cases i
  · exact ‹Group G›
  · exact ‹Group H›

/-- A free product of two groups is torsion-free precisely when both groups are. -/
theorem coprod_torsionFree_iff :
    IsMulTorsionFree (G ∗ H) ↔ IsMulTorsionFree G ∧ IsMulTorsionFree H := by
  constructor
  · intro _
    exact ⟨(Coprod.inl_injective (M := G) (N := H)).isMulTorsionFree _,
      (Coprod.inr_injective (M := G) (N := H)).isMulTorsionFree _⟩
  rintro ⟨hg, hh⟩
  have : IsMulTorsionFree (CoprodI (pair G H)) := (coprodI_torsionFree_iff _).mpr (by
    rintro (_ | _)
    · exact hg
    · exact hh)
  let e : CoprodI (pair G H) ≃* G ∗ H := binaryCoprod _
  exact e.symm.injective.isMulTorsionFree e.symm.toMonoidHom

/-- Nontrivial letters from opposite factors do not commute. -/
theorem coprod_not_commute {x : G} {y : H} (hx : x ≠ 1) (hy : y ≠ 1) :
    ¬Commute (Coprod.inl x : G ∗ H) (Coprod.inr y) := by
  let e : CoprodI (pair G H) ≃* G ∗ H := binaryCoprod _
  intro h
  exact coprodI_not_commute (G := pair G H) (i := false) (j := true)
    (by decide) hx hy (h.map e.symm.toMonoidHom)

/-- When the first factor is trivial the second inclusion is an isomorphism. -/
theorem coprod_inr_bijective [Subsingleton G] :
    Function.Bijective (Coprod.inr : H →* G ∗ H) := by
  refine ⟨Coprod.inr_injective, fun x ↦ ⟨Coprod.snd x, ?_⟩⟩
  have e : (Coprod.inr : H →* G ∗ H).comp Coprod.snd = MonoidHom.id _ := by
    apply Coprod.hom_ext
    · exact MonoidHom.ext fun g ↦ by rw [Subsingleton.elim g 1, map_one, map_one]
    · rfl
  exact DFunLike.congr_fun e x

end TopologyByExample.GroupTheory
