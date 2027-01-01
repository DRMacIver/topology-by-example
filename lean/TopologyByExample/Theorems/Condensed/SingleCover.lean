/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.CategoryTheory.Limits.Shapes.Opposites.Products
public import Mathlib.Condensed.Explicit
public import TopologyByExample.Theorems.Condensed.Quasicompact
public import TopologyByExample.Theorems.Condensed.Yoneda

/-!
# Covering a quasicompact condensed set by a test object

Every section gives a map from a representable. After reducing the family of all
such maps to a finite family, we combine their sections over a finite coproduct.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open CategoryTheory Limits Opposite

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

private theorem exists_section_coproduct (X : CondensedSet.{u}) {n : ℕ}
    (K : Fin n → CompHaus.{u}) (x : ∀ i, X.obj.obj (op (K i))) :
    ∃ y : X.obj.obj (op (∐ K)), ∀ i, X.obj.map (Sigma.ι K i).op y = x i := by
  let h := isLimitFanMkObjOfIsLimit X.obj (fun i ↦ op (K i))
    (fun i ↦ (Sigma.ι K i).op) (Cofan.IsColimit.op (coproductIsCoproduct K))
  let g : ∀ i, PUnit.{u + 2} ⟶ X.obj.obj (op (K i)) := fun i ↦ ↾fun _ ↦ x i
  exact ⟨Fan.IsLimit.lift h g PUnit.unit, fun i ↦ ConcreteCategory.congr_hom
    (Fan.IsLimit.fac h g i) PUnit.unit⟩

variable {X : CondensedSet.{u}}

/-- A finite jointly epimorphic family of representables gives one epimorphism from
the representable of their finite coproduct, including when the family is empty. -/
theorem exists_epi_of_finite {ι : Type (u + 1)} [Finite ι] (K : ι → CompHaus.{u})
    (f : ∀ i, obj (K i) ⟶ X) (hf : JointlyEpi (Y := fun i ↦ obj (K i)) f) :
    ∃ (L : CompHaus.{u}) (g : obj L ⟶ X), Epi g := by
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin ι
  let A := K ∘ e.symm
  obtain ⟨y, hy⟩ := exists_section_coproduct X A
    (fun i ↦ homEquiv (A i) X (f (e.symm i)))
  let g := (homEquiv (∐ A) X).symm y
  have h (i : Fin n) : map (Sigma.ι A i).hom.hom ≫ g = f (e.symm i) := by
    apply (homEquiv (A i) X).injective
    rw [homEquiv_precomp, show homEquiv (∐ A) X g = y from Equiv.apply_symm_apply _ _, hy]
  refine ⟨∐ A, g, ⟨fun a b hab ↦ hf a b ?_⟩⟩
  intro i
  obtain ⟨j, rfl⟩ := e.symm.surjective i
  rw [← h, Category.assoc, Category.assoc, hab]

/-- A quasicompact condensed set admits a single compact Hausdorff cover. -/
theorem Quasicompact.exists_epi (h : Quasicompact X) :
    ∃ (K : CompHaus.{u}) (f : obj K ⟶ X), Epi f := by
  let ι := Σ K : CompHaus.{u}, obj K ⟶ X
  let Y : ι → CondensedSet.{u} := fun i ↦ obj i.1
  let f : ∀ i, Y i ⟶ X := fun i ↦ i.2
  have hf : JointlyEpi f := by
    intro Z a b hab
    apply Condensed.hom_ext
    rintro ⟨K⟩
    ext x
    obtain ⟨g, rfl⟩ := (homEquiv K X).surjective x
    exact congrArg (homEquiv K Z) (hab ⟨K, g⟩)
  obtain ⟨s, hs⟩ := h ι Y f hf
  exact exists_epi_of_finite (fun i : s ↦ i.val.1) (fun i ↦ f i.val) hs

end TopologyByExample.CondensedTopology.Ordinary
