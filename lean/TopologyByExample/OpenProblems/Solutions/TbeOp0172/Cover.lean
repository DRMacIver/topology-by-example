/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Graph

/-!
# Connected finite graph coverings

Over each vertex, each possible step downstairs determines a unique step upstairs.
Consequently a graph map into a cover is determined by its projection and one value.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

/-- A connected covering graph with the one-edge lifting property. -/
structure Cover (A : Graph) where
  /-- The connected covering graph. -/
  E : Graph
  /-- Projection to the base. -/
  f : E.V → A.V
  onto : Surjective f
  hom : ∀ {x y}, E.adj x y → A.adj (f x) (f y)
  lift : ∀ x y, A.adj (f x) y → ∃! z, E.adj x z ∧ f z = y

namespace Cover

variable {A B : Graph}

instance : CoeFun (Cover A) (fun c => c.E.V → A.V) := ⟨Cover.f⟩

/-- The one-sheeted cover. -/
def trivial (A : Graph) : Cover A where
  E := A
  f := id
  onto := surjective_id
  hom h := h
  lift _ y h := ⟨y, ⟨h, rfl⟩, fun _ hy => hy.2⟩

/-- A map of covering spaces over a graph map. -/
structure Map (C : Cover A) (D : Cover B) (f : A.V → B.V) where
  /-- The map between total spaces. -/
  toFun : C.E.V → D.E.V
  hom : ∀ {x y}, C.E.adj x y → D.E.adj (toFun x) (toFun y)
  comm : ∀ x, D (toFun x) = f (C x)

variable {C : Cover A} {D : Cover B} {f : A.V → B.V}

instance : CoeFun (Map C D f) (fun _ => C.E.V → D.E.V) := ⟨Map.toFun⟩

theorem lift_unique (C : Cover A) {x y z : C.E.V}
    (h : C.E.adj x y) (i : C.E.adj x z) (e : C y = C z) : y = z :=
  (C.lift x (C z) (C.hom i)).unique ⟨h, e⟩ ⟨i, rfl⟩

theorem Map.unique (u v : Map C D f) (x : C.E.V) (e : u x = v x) :
    ∀ y, u y = v y := by
  intro y
  refine (C.E.conn (fun a => u a = v a) ?_ x y).mp e
  intro a b hab
  constructor
  · intro ha
    exact D.lift_unique (u.hom hab) (ha.symm ▸ v.hom hab) ((u.comm b).trans (v.comm b).symm)
  · intro hb
    exact D.lift_unique (u.hom (C.E.symm hab)) (hb.symm ▸ v.hom (C.E.symm hab))
      ((u.comm a).trans (v.comm a).symm)

end Cover

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
