/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PrincipalCharts

/-!
# Adjoining normalized primitives on a simplicial set

Take the pullback of the path object over the map classifying the
obstruction cochains. The pointwise description retains explicit
simplices and their coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X D : SSet.{0}} {K : Type} {g : K → ℕ} {a : K → Co B}

namespace PullPair

/-- The simplicial set of compatible pairs. -/
def locus (s : B ⟶ D) (t : E ⟶ D) : (B ⊗ E).Subcomplex where
  obj n := {z | s.app n z.1 = t.app n z.2}
  map {n m} θ := by
    intro z hz
    have h : s.app n z.1 = t.app n z.2 := hz
    exact ((congr_hom (s.naturality θ) z.1).trans
      (congrArg (D.map θ) h)).trans (congr_hom (t.naturality θ) z.2).symm

variable (s : B ⟶ D) (t : E ⟶ D)

/-- First coordinate. -/
def left : (locus s t : SSet) ⟶ B := (locus s t).ι ≫ fst _ _

/-- Second coordinate. -/
def right : (locus s t : SSet) ⟶ E := (locus s t).ι ≫ snd _ _

theorem condition : left s t ≫ s = right s t ≫ t := by
  apply NatTrans.ext
  funext n
  apply ConcreteCategory.hom_ext
  intro x
  exact x.property

variable {s t}

/-- Pair of compatible maps. -/
def pair {u : X ⟶ B} {v : X ⟶ E} (e : u ≫ s = v ≫ t) :
    X ⟶ (locus s t : SSet) where
  app n := ↾fun x ↦ ⟨(u.app _ x, v.app _ x), congrArg (fun f : X ⟶ D ↦ f.app n x) e⟩
  naturality {n m} θ := by
    apply ConcreteCategory.hom_ext
    intro x
    have hu := congrArg (fun f : X.obj n ⟶ B.obj m ↦ f x) (u.naturality θ)
    have hv := congrArg (fun f : X.obj n ⟶ E.obj m ↦ f x) (v.naturality θ)
    exact Subtype.ext (Prod.ext hu hv)

theorem ext {u v : X ⟶ (locus s t : SSet)}
    (h : u ≫ left s t = v ≫ left s t) (e : u ≫ right s t = v ≫ right s t) : u = v := by
  apply NatTrans.ext
  funext n
  apply ConcreteCategory.hom_ext
  intro x
  exact Subtype.ext (Prod.ext (congrArg (fun f : X ⟶ B ↦ f.app n x) h)
    (congrArg (fun f : X ⟶ E ↦ f.app n x) e))

end PullPair

namespace Admissible

open PullPair Classifier

variable (h : Admissible (raise g) True a)

/-- The extension freely adjoining primitives. -/
abbrev space : SSet.{0} := (locus (classify h) (differential g) : SSet)

/-- Forget the chosen primitives. -/
abbrev projection : h.space ⟶ B := left (classify h) (differential g)

/-- The coordinate in the path object. -/
abbrev coordinate : h.space ⟶ Paths g := right (classify h) (differential g)

/-- Universal solution to the prescribed coboundary equations. -/
def adjoin : Principal h.projection g where
  a := a
  b k := pull h.coordinate (coord g k)
  closed := h
  normal k := (Classifier.normal g False k).pull h.coordinate
  boundary k := by
    have he : pull (classify h) (cocycle (raise g) k) = a k := pull_classify h k
    rw [d_pull, ← pull_differential, ← pull_comp,
      show h.coordinate ≫ differential g = h.projection ≫ classify h from
        (condition _ _).symm, pull_comp, he]
  property {Y} u z hn hd := by
    have hd' (k) : d (z k) = pull (u ≫ classify h) ((Principal.path g).a k) := by
      change d (z k) = pull (u ≫ classify h) (universal (raise g) True k)
      rw [pull_comp, pull_classify, hd]
    obtain ⟨v, ⟨hv, he⟩, _⟩ := (Principal.path g).property _ _ hn hd'
    refine ⟨PullPair.pair hv.symm, ⟨rfl, fun k ↦ he k⟩, ?_⟩
    rintro w ⟨hw, hz⟩
    refine PullPair.ext hw (ext_paths fun k ↦ ?_)
    exact (show pull (w ≫ h.coordinate) (coord g k) = z k from hz k).trans (he k).symm

end Admissible

end TopologyByExample.CellLike
