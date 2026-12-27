/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SkeletonLayer
public import TopologyByExample.Theorems.CellLike.Exhaustion
public import TopologyByExample.Theorems.CellLike.LayerDescent

/-!
# Skeletal exhaustions of a simplicial bundle

The inverse images of the skeleta of the base and those
skeleta themselves form two exhaustions related by the
bundle projection. Corresponding layers are attached by
a common family of trivialized cells.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X : SSet.{0}} {f : E ⟶ B}

/-- The base exhaustion by its skeleta. -/
def baseStages (B : SSet.{0}) : Exhaustion B where
  obj p := B.skeleton p
  incl p := (B.skeleton p).ι
  mono _ := inferInstance
  step p := SSet.Subcomplex.homOfLE (skeletonLayer B p).le
  comm _ := rfl
  cover := by
    rintro ⟨⟨n⟩⟩ x
    exact ⟨n + 1, ⟨x, B.mem_skeleton _ (Nat.lt_succ_self _)⟩, rfl⟩

/-- The total space exhaustion by inverse images. -/
def totalStages (f : E ⟶ B) : Exhaustion E where
  obj p := overLayer f p
  incl p := (overLayer f p).ι
  mono _ := inferInstance
  step p := SSet.Subcomplex.homOfLE (fun n _ h ↦ B.skeleton.monotone (Nat.le_succ p) n h)
  comm _ := rfl
  cover := by
    rintro ⟨⟨n⟩⟩ x
    exact ⟨n + 1, ⟨x, B.mem_skeleton (f.app _ x) (Nat.lt_succ_self _)⟩, rfl⟩

/-- The projection at a finite stage. -/
def stageMap (f : E ⟶ B) (p : ℕ) : (totalStages f).obj p ⟶ (baseStages B).obj p where
  app n := ↾fun x ↦ ⟨f.app n x.val, x.property⟩
  naturality _ _ d := ConcreteCategory.hom_ext _ _ fun x ↦
    Subtype.ext (congr_hom (f.naturality d) x.val)

theorem stageMap_incl (f : E ⟶ B) (p : ℕ) :
    stageMap f p ≫ (baseStages B).incl p = (totalStages f).incl p ≫ f := rfl

theorem Charts.bundle_layer (C : Charts f X) (p : ℕ) :
    BundleLayer (skeletonLayer B p).attach (C.layer p).attach
      (stageMap f p) (stageMap f (p + 1)) := by
  constructor
  · rfl
  · intro i
    apply (cancel_mono (B.skeleton p).ι).mp
    exact congrArg (fun g ↦ (SSet.boundary p).ι ▷ X ≫ g) (C.over i)
  · intro i
    apply (cancel_mono (B.skeleton (p + 1)).ι).mp
    exact C.over i

end TopologyByExample.CellLike
