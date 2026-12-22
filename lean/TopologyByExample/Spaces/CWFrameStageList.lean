/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameStageStep
public import Mathlib.LinearAlgebra.Pi

/-!
# Iterating the attachment of products

Keep the map from the initial space and the latest square for each
direction. For indices already used, either axis of the corresponding
square realises the given direction in homology. Each attachment
adds one generator to fourth homology and preserves the other groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame

open FinitePoset DoubleCylinder CWSquare.CylinderMV Function CategoryTheory

/-- A finite order with a map from the initial space and four distinguished squares. -/
structure Stage where
  /-- The current order. -/
  B : Type
  [ord : PartialOrder B]
  [finite : Finite B]
  /-- The initial inclusion. -/
  incl : Z →o B
  /-- For each direction used so far, its most recent square. -/
  square : Fin 4 → S × S →o B

attribute [instance] Stage.ord Stage.finite

namespace Stage

instance (d : Stage) : TopologicalSpace d.B := Topology.upperSet _
instance (d : Stage) : Topology.IsUpperSet d.B := ⟨rfl⟩

/-- Before any attachments the square maps are constant. -/
def start : Stage where
  B := Z
  incl := OrderHom.id
  square _ := OrderHom.const _ (v 0 o)

/-- Adjoin a square along a chosen direction and keep the others. -/
def add (d : Stage) (i : Fin 4) : Stage where
  B := Step (d.incl.comp (v i))
  incl := (Step.prev (d.incl.comp (v i))).comp d.incl
  square j := if j = i then Step.square (d.incl.comp (v i))
    else (Step.prev (d.incl.comp (v i))).comp (d.square j)

/-- Adjoin the squares indicated by a list, starting at the last entry. -/
def build : List (Fin 4) → Stage
  | [] => start
  | i :: l => (build l).add i

/-- Iterated attachment preserves simple connectivity. -/
theorem simple (h : SimplyConnectedSpace Z) (l : List (Fin 4)) :
    SimplyConnectedSpace (build l).B := by
  induction l with
  | nil => exact h
  | cons i l ih =>
    have := ih
    exact Step.simple ((build l).incl.comp (v i))

variable (R : Type) [CommRing R]

theorem map_comp {X Y W : Type} [PartialOrder X] [PartialOrder Y] [PartialOrder W]
    [TopologicalSpace X] [Topology.IsUpperSet X] [TopologicalSpace Y] [Topology.IsUpperSet Y]
    [TopologicalSpace W] [Topology.IsUpperSet W] (f : Y →o W) (g : X →o Y)
    (x : SingularHomology R X 2) :
    singularHomologyMap R (continuousMap (f.comp g)) 2 x =
      singularHomologyMap R (continuousMap f) 2 (singularHomologyMap R (continuousMap g) 2 x) :=
  (push R (continuousMap f) (continuousMap g) 2 x).symm

/-- Every composite of right inclusions induces an isomorphism in degree two. -/
theorem second (l : List (Fin 4)) :
    Bijective (singularHomologyMap R (continuousMap (build l).incl) 2) := by
  induction l with
  | nil =>
    change Bijective (singularHomologyMap R (ContinuousMap.id Z) 2)
    rw [singularHomologyMap_id]
    exact bijective_id
  | cons i l ih =>
    let u := (build l).incl.comp (v i)
    have e := (Step.second u R).comp ih
    have he : ⇑(singularHomologyMap R (continuousMap ((Step.prev u).comp (build l).incl)) 2) =
        singularHomologyMap R (continuousMap (Step.prev u)) 2 ∘
          singularHomologyMap R (continuousMap (build l).incl) 2 :=
      funext fun x ↦ map_comp R _ _ x
    rw [← he] at e
    exact e

/-- There is one fourth homology coordinate per square if the initial group vanishes. -/
def fourth (h : Subsingleton (SingularHomology R Z 4)) (l : List (Fin 4)) :
    SingularHomology R (build l).B 4 ≃ₗ[R] (Fin l.length → R) := by
  induction l with
  | nil =>
    change SingularHomology R Z 4 ≃ₗ[R] (Fin 0 → R)
    exact LinearEquiv.ofSubsingleton _ _
  | cons i l ih =>
    let e := Step.fourth ((build l).incl.comp (v i)) R
    exact (e.trans ((LinearEquiv.refl R R).prodCongr ih)).trans
      (Fin.consLinearEquiv R (n := l.length) fun _ ↦ R)

/-- Vanishing in any other positive degree is preserved throughout the construction. -/
theorem vanish (l : List (Fin 4)) (n : ℕ) (hn : 1 ≤ n) (h₂ : n ≠ 2) (h₄ : n ≠ 4)
    (h : Subsingleton (SingularHomology R Z n)) :
    Subsingleton (SingularHomology R (build l).B n) := by
  induction l with
  | nil => exact h
  | cons i l ih => exact Step.vanish ((build l).incl.comp (v i)) R n hn h₂ h₄ ih

/-- For each direction already used, the corresponding square agrees on either
axis with the indicated composite out of the sphere in degree two. -/
theorem square_axis (l : List (Fin 4)) (i : Fin 4) (hi : i ∈ l)
    (a : S →o S × S) (ha : a = axis₁ ∨ a = axis₂) (x : SingularHomology R S 2) :
    singularHomologyMap R (continuousMap ((build l).square i)) 2
      (singularHomologyMap R (continuousMap a) 2 x) =
    singularHomologyMap R (continuousMap (build l).incl) 2
      (singularHomologyMap R (continuousMap (v i)) 2 x) := by
  induction l with
  | nil => simp at hi
  | cons j l ih =>
    let d := build l
    let u := d.incl.comp (v j)
    change singularHomologyMap R (continuousMap
        (if i = j then Step.square u else (Step.prev u).comp (d.square i))) 2 _ =
      singularHomologyMap R (continuousMap ((Step.prev u).comp d.incl)) 2 _
    rw [map_comp]
    by_cases h : i = j
    · rw [ite_eq_left h, h, ← map_comp R d.incl (v j)]
      rcases ha with rfl | rfl
      · exact Step.axis₁_eq u R x
      · exact Step.axis₂_eq u R x
    · rw [ite_eq_right h, map_comp]
      exact congrArg (singularHomologyMap R (continuousMap (Step.prev u)) 2)
        (ih ((List.mem_cons.mp hi).resolve_left h))

end Stage

end TopologyByExample.CWFrame
