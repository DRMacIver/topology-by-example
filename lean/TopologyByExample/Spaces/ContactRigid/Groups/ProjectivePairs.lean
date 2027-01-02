/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactRigid.Groups.ProjectiveAction
public import Mathlib.Algebra.Group.Action.Prod

/-!
# Adjoining a projective factor to a permutation action

A product of permutation actions need not have finite fixed point sets for
nonidentity elements. On the graph of an injection, however, fixed points can
be counted in either factor. This lets us use a transitive action on one
factor to prescribe whether points can be interchanged, and the projective
action on the other to prescribe periodicity.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section
open Set

namespace TopologyByExample.ProjectiveMixed

open ProjectiveAction

variable {G X K : Type} [Group G] [MulAction G X] [Field K]

/-- Independent coordinate actions, used only locally to avoid instance diamonds. -/
@[instance_reducible] def coord {H Y : Type} [Group H] [MulAction H Y] :
    MulAction (G × H) (X × Y) where
  smul a x := (a.1 • x.1, a.2 • x.2)
  one_smul x := Prod.ext (one_smul G x.1) (one_smul H x.2)
  mul_smul a b x := Prod.ext (mul_smul a.1 b.1 x.1) (mul_smul a.2 b.2 x.2)

attribute [local instance] coord

/-- Projective transitivity. -/
theorem line_trans (x y : Option K) : ∃ g : projective K, g • x = y := by
  obtain ⟨u, hu⟩ := exists_ne x
  obtain ⟨v, hv⟩ := exists_ne y
  obtain ⟨g, h, _⟩ := two x u y v hu.symm hv.symm
  exact ⟨g, h⟩

/-- Transitivity of the independent coordinate actions. -/
theorem transitive (trans : ∀ x y : X, ∃ g : G, g • x = y) (x y : X × Option K) :
    ∃ g : G × projective K, g • x = y := by
  obtain ⟨g, hg⟩ := trans x.1 y.1
  obtain ⟨a, ha⟩ := line_trans x.2 y.2
  exact ⟨(g, a), Prod.ext hg ha⟩

/-- An infinite set on which every nonidentity element has just finitely many fixed points. -/
theorem graph_set [Countable X] [IsAlgClosed K] [NeZero (2 : K)] {D : Set X}
    (hd : D.Infinite) (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite) :
    ∃ E : Set (X × Option K), E.Infinite ∧
      ∀ g : G × projective K, g ≠ 1 → {x ∈ E | g • x = x}.Finite := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat X
  let j := _root_.Infinite.natEmbedding (Option K)
  let f (x : X) := (x, j (e x))
  refine ⟨f '' D, ?_, fun g hg ↦ ?_⟩
  · intro h
    exact hd ((h.image Prod.fst).subset fun x hx ↦ ⟨f x, mem_image_of_mem f hx, rfl⟩)
  by_cases h : g.1 = 1
  · have h' : g.2 ≠ 1 := fun h' ↦ hg (Prod.ext h h')
    apply (finite_fixed g.2 h').of_injOn (f := Prod.snd)
    · exact fun _ hz ↦ congrArg Prod.snd hz.2
    · rintro _ ⟨⟨x, hx, rfl⟩, _⟩ _ ⟨⟨y, hy, rfl⟩, _⟩ hxy
      exact congrArg f (he (j.injective hxy))
  · refine ((fin g.1 h).image f).subset ?_
    rintro _ ⟨⟨x, hx, rfl⟩, h⟩
    exact ⟨x, ⟨hx, congrArg Prod.fst h⟩, rfl⟩

end TopologyByExample.ProjectiveMixed
