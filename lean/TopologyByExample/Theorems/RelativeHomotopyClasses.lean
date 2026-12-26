/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Basic
import Mathlib.Tactic.TypeStar

/-!
# Relative homotopy classes with prescribed values

Take homotopy classes of continuous extensions, keeping all prescribed
values fixed. Postcomposition acts on the boundary data and the classes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.RelativeHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {S : Set Y} {b : S → X}


/-- A continuous extension of the prescribed values. -/
abbrev Extension (b : S → X) := {f : C(Y, X) // ∀ y : S, f y = b y}

/-- Relative homotopy of extensions. -/
def relation (b : S → X) : Setoid (Extension b) where
  r f g := f.val.HomotopicRel g.val S
  iseqv := ⟨fun _ ↦ .refl _, fun h ↦ h.symm, fun h k ↦ h.trans k⟩

/-- Homotopy classes of maps extending the specified boundary data. -/
abbrev Classes (b : S → X) := Quotient (relation b)

/-- The class of an extension. -/
def project (f : Extension b) : Classes b := Quotient.mk _ f

/-- Equality of classes is relative homotopy. -/
theorem project_eq_iff {f g : Extension b} :
    project f = project g ↔ f.val.HomotopicRel g.val S :=
  ⟨Quotient.exact, @Quotient.sound _ (relation b) f g⟩

variable {Z W : Type*} [TopologicalSpace Z] [TopologicalSpace W]

/-- An extension postcomposed with a continuous map. -/
def mapExtension (p : C(X, Z)) (f : Extension b) : Extension (p ∘ b) :=
  ⟨p.comp f.val, fun y ↦ congrArg p (f.property y)⟩

/-- Postcompose a relative class, transforming the boundary values in the same way. -/
def map (p : C(X, Z)) (b : S → X) : Classes b → Classes (p ∘ b) :=
  Quotient.lift (fun f ↦ project (mapExtension p f)) fun _ _ h ↦
    project_eq_iff.mpr (ContinuousMap.HomotopicRel.comp_continuousMap h p)

@[simp] theorem map_project (p : C(X, Z)) (f : Extension b) :
    map p b (project f) = project (mapExtension p f) := rfl

@[simp] theorem map_id (x : Classes b) :
    map (ContinuousMap.id X) b x = x :=
  Quotient.inductionOn x fun _ ↦ rfl

theorem map_comp (p : C(X, Z)) (q : C(Z, W)) (x : Classes b) :
    map (q.comp p) b x = map q (p ∘ b) (map p b x) :=
  Quotient.inductionOn x fun _ ↦ rfl

end TopologyByExample.RelativeHomotopy
