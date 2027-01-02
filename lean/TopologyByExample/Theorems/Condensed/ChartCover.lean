/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.LocalLifting
public import TopologyByExample.Theorems.Condensed.Quasicompact
public import TopologyByExample.Theorems.CompactTests.DoubledPoint
import Mathlib.CategoryTheory.Limits.Preserves.Shapes.BinaryProducts
import Mathlib.Condensed.Explicit
import Mathlib.Topology.Category.CompHausLike.Cartesian

/-!
# The two charts cover the condensation of the doubled space

A compact Hausdorff probe lifts locally to the topological sum of the charts.
For compact Hausdorff summands, a map out of the condensed sum is determined by
its two restrictions, since a sheaf sends binary coproducts to products.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory Limits Opposite

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable {X : Type u} [TopologicalSpace X]

/-- The cover by two copies of a T₁ space induces an epimorphism after condensation. -/
theorem epi_coverMap [T1Space X] (p : X) : Epi (map (Charts.coverMap p)) := by
  apply (epi_map_iff _).mpr
  intro S h
  obtain ⟨T, τ, h₁, h₂, r, g, hr, hg⟩ := Charts.exists_lift_coverMap h
  exact ⟨CompHaus.of T, r, g, hr, DFunLike.congr_fun hg⟩

/-- Maps out of the condensation of a sum of compact Hausdorff spaces agree
if they agree after restriction to each summand. -/
theorem hom_ext_sum {A B : CompHaus.{u}} {Z : CondensedSet.{u}}
    {a b : obj (A ⊕ B) ⟶ Z}
    (hl : map (⟨Sum.inl, continuous_inl⟩ : C(A, A ⊕ B)) ≫ a =
      map (⟨Sum.inl, continuous_inl⟩ : C(A, A ⊕ B)) ≫ b)
    (hr : map (⟨Sum.inr, continuous_inr⟩ : C(B, A ⊕ B)) ≫ a =
      map (⟨Sum.inr, continuous_inr⟩ : C(B, A ⊕ B)) ≫ b) : a = b := by
  let c := CompHausLike.coproductCocone A B
  let h := mapIsLimitOfPreservesOfIsLimit Z.obj c.inl.op c.inr.op
    (BinaryCofan.IsColimit.op (CompHausLike.coproductIsColimit A B))
  let f (g : obj (A ⊕ B) ⟶ Z) : PUnit.{u + 2} ⟶ Z.obj.obj (op c.pt) :=
    ↾fun _ ↦ homEquiv c.pt Z g
  have he : f a = f b := by
    apply BinaryFan.IsLimit.hom_ext h
    · ext
      exact (homEquiv_precomp c.inl a).symm.trans
        ((congrArg (homEquiv A Z) hl).trans (homEquiv_precomp c.inl b))
    · ext
      exact (homEquiv_precomp c.inr a).symm.trans
        ((congrArg (homEquiv B Z) hr).trans (homEquiv_precomp c.inr b))
  exact (homEquiv c.pt Z).injective (ConcreteCategory.congr_hom he PUnit.unit)

/-- Both charts together form a jointly epimorphic family in ordinary condensed sets. -/
theorem jointlyEpi_charts [CompactSpace X] [T2Space X] (p : X) :
    JointlyEpi (Y := fun _ : ULift.{u + 1} Bool ↦ obj X)
      (fun i ↦ map (Charts.sheet p i.down)) := by
  intro Z a b h
  have := epi_coverMap p
  apply (cancel_epi (map (Charts.coverMap p))).mp
  exact hom_ext_sum (A := CompHaus.of X) (B := CompHaus.of X) (h ⟨false⟩) (h ⟨true⟩)

end TopologyByExample.CondensedTopology.Ordinary
