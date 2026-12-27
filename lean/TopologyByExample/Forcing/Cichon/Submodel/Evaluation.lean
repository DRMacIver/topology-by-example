/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.ReadReal
public import TopologyByExample.Forcing.Cichon.Reflection.Generics
public import TopologyByExample.Forcing.Cichon.Submodel.Extensions

/-!
# Reading all names at a common Boolean point

Choose a point extending a generic on the collapsed ambient cone. Its
restrictions to all subalgebras extend their respective generics. A real
name therefore has the same interpretation at every stage along which it
is mapped forward.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

open Filter

namespace TopologyByExample.Forcing.Reflection

open BooleanForcing Preparation CompleteSubalgebra

variable {A B : Type u} [CompleteBooleanAlgebra A] [CompleteBooleanAlgebra B]
  [Nontrivial A] [Nontrivial B] {I : Type v} {s : Hull.{u}}

theorem Copy.extends_preimage (a : Copy s (BooleanForcing.poset A))
    (b : Copy s (BooleanForcing.poset B))
    (f : CompleteLatticeHom A B) (hf : Function.Injective f)
    (h : (coneEmbedding f hf).fn ∈ s.carrier) {G : Set ZFSet.{u}} {w : Point B}
    (hw : ∀ q : Positive B, code q ∈ s.carrier → s.π (code q) ∈ G → w (BooleanForcing.val q))
    (q : Positive A) (hq : code q ∈ s.carrier)
    (hg : s.π (code q) ∈ (a.arrow b (coneEmbedding f hf) h).preimage G) :
    w (f (BooleanForcing.val q)) := by
  have hv := Arrow.visible_apply h (coneEmbedding f hf).isFunc hq (code_mem q)
  have hm := hg.2
  rw [Copy.arrow_apply _ _ _ _ hq (code_mem q)] at hm
  have he : apply (coneEmbedding f hf).fn (code q) = code (onCone f hf q) :=
    coneEmbedding_apply f hf q
  rw [he] at hv hm
  exact hw _ hv hm

namespace ConeDiagram

variable {F : I → CompleteSubalgebra B} (D : ConeDiagram s F) {G : Set ZFSet.{u}}

/-- One ambient point extending a top-level generic, determining coherent
evaluations on the whole diagram. -/
structure Evaluation (G : Set ZFSet.{u}) where
  /-- Genericity at the ambient stage. -/
  generic : IsGeneric D.full.poset G
  /-- The ambient point. -/
  w : Point B
  /-- It accepts every positive element selected by the generic. -/
  extendsGeneric : ∀ q : Positive B, code q ∈ s.carrier →
    s.π (code q) ∈ G → w (BooleanForcing.val q)

theorem exists_evaluation (hg : IsGeneric D.full.poset G) : Nonempty (D.Evaluation G) := by
  obtain ⟨w, hw⟩ := exists_point D.full.restrict hg
  exact ⟨⟨hg, w, hw⟩⟩

namespace Evaluation

variable {D} (e : D.Evaluation G) (hc : BooleanCCC B)

/-- The ambient frame. -/
def ambient : Frame B :=
  ⟨s, D.full.poset, D.full.restrict, D.full_ccc hc, G, e.generic, e.w, e.extendsGeneric⟩

/-- The frame over one subalgebra, by restricting the ambient evaluation. -/
def atStep (i : I) : Frame (F i) :=
  ⟨s, (D.step i).poset, (D.step i).restrict, D.step_ccc hc i, D.part G i, D.generic e.generic i,
    e.w.comp (F i).incl.toBoundedLatticeHom,
    (D.step i).extends_preimage D.full (F i).incl (F i).incl_injective (D.topVis i)
      e.extendsGeneric⟩

theorem carrier (i : I) : (e.atStep hc i).N = (D.N e.generic i).carrier := rfl

theorem read_ambient (i : I) (x : RealName (F i)) :
    Point.real (e.ambient hc).w (mapReal (F i).incl x) =
      Point.real (e.atStep hc i).w x := rfl

theorem read_edge (i j : I) (h : F i ≤ F j) (x : RealName (F i)) :
    Point.real (e.atStep hc j).w (mapReal (inclusion h) x) =
      Point.real (e.atStep hc i).w x := rfl

end Evaluation

end ConeDiagram

end TopologyByExample.Forcing.Reflection
