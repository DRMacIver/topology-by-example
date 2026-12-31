/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FundamentalGroupMaps
public import TopologyByExample.Theorems.FundamentalSections
public import Mathlib.Topology.Covering.Basic
import TopologyByExample.Theorems.PromotedAsphericalUnionVanKampen
import Mathlib.AlgebraicTopology.FundamentalGroupoid.Product

/-!
# Injections of fundamental groups

We use injectivity at every base point, so the criterion applies to
disconnected unions as well. The product criterion follows by comparing
the two projections of each loop.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

variable {X Y Z W : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] [TopologicalSpace W]

/-- Injectivity on the fundamental group at each point of the domain. -/
def Incompressible (f : C(X, Y)) := ∀ x, Injective (FundamentalGroup.map f x)

namespace Incompressible

variable {f : C(X, Y)} {g : C(Y, Z)}

theorem comp (hg : Incompressible g) (hf : Incompressible f) :
    Incompressible (g.comp f) := by
  intro x
  rw [fundamentalGroup_map_comp]
  exact (hg _).comp (hf x)

theorem of_comp (h : Incompressible (g.comp f)) : Incompressible f := by
  intro x a b hab
  apply h
  rw [FundamentalSections.map_comp, FundamentalSections.map_comp, hab]

theorem congr {f' : C(X, Y)} (h : Incompressible f) (e : ∀ x, f x = f' x) :
    Incompressible f' := (ContinuousMap.ext e : f = f') ▸ h

theorem equiv (e : X ≃ₕ Y) : Incompressible e.toFun :=
  fun x ↦ (bijective_fundamentalGroup_map_of_homotopyEquiv e x).1

theorem homeo (e : X ≃ₜ Y) : Incompressible e.toContinuousMap := equiv e.toHomotopyEquiv

theorem id : Incompressible (ContinuousMap.id X) := equiv (.refl _)

theorem homotopic {f' : C(X, Y)} (h : Incompressible f) (he : f.Homotopic f') :
    Incompressible f' := by
  intro x a b hab
  obtain ⟨e, he⟩ := FundamentalSections.homotopic he x
  apply h
  apply e.injective
  rw [he, he, hab]

theorem retract (r : C(Y, X)) (h : ∀ x, r (f x) = x) : Incompressible f :=
  of_comp (g := r) (id.congr fun x ↦ (h x).symm)

theorem covering (h : IsCoveringMap f) : Incompressible f :=
  AsphericalUnion.fundamentalGroup_map_injective f h

theorem prod {k : C(Z, W)} (hf : Incompressible f) (hk : Incompressible k) :
    Incompressible (f.prodMap k) := by
  intro p a b hab
  have h₁ : FundamentalGroup.map (.fst : C(X × Z, X)) p a =
      FundamentalGroup.map .fst p b := by
    apply hf
    rw [← FundamentalSections.map_comp, ← FundamentalSections.map_comp]
    have h := congrArg (FundamentalGroup.map (.fst : C(Y × W, Y)) (f.prodMap k p)) hab
    rw [← FundamentalSections.map_comp, ← FundamentalSections.map_comp] at h
    exact h
  have h₂ : FundamentalGroup.map (.snd : C(X × Z, Z)) p a =
      FundamentalGroup.map .snd p b := by
    apply hk
    rw [← FundamentalSections.map_comp, ← FundamentalSections.map_comp]
    have h := congrArg (FundamentalGroup.map (.snd : C(Y × W, W)) (f.prodMap k p)) hab
    rw [← FundamentalSections.map_comp, ← FundamentalSections.map_comp] at h
    exact h
  apply CategoryTheory.End.ext
  have h₁' : Path.Homotopic.projLeft a.asHom = Path.Homotopic.projLeft b.asHom :=
    congrArg CategoryTheory.End.asHom h₁
  have h₂' : Path.Homotopic.projRight a.asHom = Path.Homotopic.projRight b.asHom :=
    congrArg CategoryTheory.End.asHom h₂
  rw [← Path.Homotopic.prod_projLeft_projRight a.asHom, h₁', h₂',
    Path.Homotopic.prod_projLeft_projRight]

end Incompressible

end TopologyByExample.CWOctagon
