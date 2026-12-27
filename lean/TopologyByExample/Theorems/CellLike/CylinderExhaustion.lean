/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CylinderRelative
public import TopologyByExample.Theorems.CellLike.StageDescent

/-!
# Testing a union by a countable exhaustion

Given a map of exhaustions, take cylinders stage by stage.
Only a previous lift needs to be retained, since every
simplex belongs to some stage.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Passes

open Cyl

variable {E B Z : SSet.{0}} {f : E ⟶ B}

theorem of_empty (he : ∀ k, IsEmpty (B.obj k)) : Passes Z f := by
  have hc (k : SimplexCategoryᵒᵖ) (x : (Cyl f).obj k) : False :=
    (he k).false ((proj f).app k x)
  apply Good.of_lifts
  intro X Y d _ u v _
  let w : Cyl f ⟶ Maps Y Z :=
    ⟨fun k ↦ ↾fun x ↦ (hc k x).elim,
      fun _ _ _ ↦ ConcreteCategory.hom_ext _ _ fun x ↦ (hc _ x).elim⟩
  exact ⟨w, NatTrans.ext (funext fun k ↦ ConcreteCategory.hom_ext _ _
    fun x ↦ ((he k).false (f.app k x)).elim),
    NatTrans.ext (funext fun k ↦ ConcreteCategory.hom_ext _ _ fun x ↦ (hc k x).elim)⟩

variable (D : Exhaustion E) (U : Exhaustion B)
  (g : ∀ n, D.obj n ⟶ U.obj n) (hg : ∀ n, D.incl n ≫ f = g n ≫ U.incl n)

include hg in
theorem step (n : ℕ) : D.step n ≫ g (n + 1) = g n ≫ U.step n := by
  apply (cancel_mono (U.incl (n + 1))).mp
  rw [Category.assoc, ← hg, ← Category.assoc, D.comm, hg, Category.assoc, U.comm]

/-- Exhaust a mapping cylinder by cylinders of the given stages. -/
def cylinders : Exhaustion (Cyl f) where
  obj n := Cyl (g n)
  incl n := Cyl.map _ _ (hg n)
  mono _ := inferInstance
  step n := Cyl.map _ _ (step D U g hg n)
  comm n := by
    rw [Cyl.comp]
    simp only [D.comm, U.comm]
  cover := by
    rintro k (y | ⟨t, x⟩)
    · obtain ⟨n, z, rfl⟩ := U.cover y
      exact ⟨n, .inl z, rfl⟩
    · obtain ⟨n, z, rfl⟩ := D.cover x
      exact ⟨n, .inr (t, z), rfl⟩

include hg in
theorem exhaustion (hz : Moves Z) (hp : ∀ n, Passes Z (g n)) : Passes Z f := by
  let W := cylinders D U g hg
  apply Good.of_lifts
  intro X Y d _ u v hu
  let L (n : ℕ) := {w : Cyl (g n) ⟶ Maps Y Z //
    base (g n) ≫ w = D.incl n ≫ u ∧ w ≫ restrictMap d Z = W.incl n ≫ v}
  have he (n : ℕ) : (D.incl n ≫ u) ≫ restrictMap d Z = base (g n) ≫ W.incl n ≫ v := by
    change _ = base (g n) ≫ Cyl.map _ _ (hg n) ≫ _
    rw [Category.assoc, hu, ← Category.assoc (base _), base_map, Category.assoc]
  obtain ⟨w, hw⟩ := Good.lift (hp 0) _ _ (he 0)
  have next (n : ℕ) (a : L n) : ∃ b : L (n + 1), W.step n ≫ b.val = a.val := by
    have hw₁ : a.val ≫ restrictMap d Z = W.step n ≫ W.incl (n + 1) ≫ v := by
      rw [a.property.2, ← Category.assoc, W.comm]
    have hw₂ : D.step n ≫ D.incl (n + 1) ≫ u = base (g n) ≫ a.val := by
      rw [a.property.1, ← Category.assoc, D.comm]
    obtain ⟨t, ht, ht', ht''⟩ := relative (step D U g hg n) hz (hp n) (hp (n + 1))
      _ _ a.val (he (n + 1)) hw₁ hw₂
    exact ⟨⟨t, ht, ht'⟩, ht''⟩
  obtain ⟨a, _, ha⟩ := successive (V := L) (fun n x y ↦ W.step n ≫ y.val = x.val)
    ⟨w, hw⟩ next
  obtain ⟨t, ht⟩ := W.glue (fun n ↦ (a n).val) ha
  refine ⟨t, D.ext ?_, W.ext ?_⟩
  · intro n
    rw [← Category.assoc, ← base_map _ _ (hg n), Category.assoc]
    exact (congrArg (fun z ↦ base (g n) ≫ z) (ht n)).trans (a n).property.1
  · intro n
    rw [← Category.assoc, ht]
    exact (a n).property.2

end Passes

end TopologyByExample.CellLike
