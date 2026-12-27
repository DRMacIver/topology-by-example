/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Lifting

/-!
# Coverings of simply connected spaces

A path in the total space between two points of one fibre projects to a loop. If the base
is simply connected, the loop has trivial monodromy, so the two points coincide. In particular
a path-connected covering of a simply connected space is a homeomorphism. This argument only
uses lifting of paths and homotopies, with no local connectivity assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function

namespace IsCoveringMap

variable {E X : Type*} [TopologicalSpace E] [TopologicalSpace X] {p : E → X}

/-- A covering with nonempty total space over a path-connected base is surjective.
Transport a point of the total space along a path to the requested fibre. -/
theorem surjective_of_pathConnectedSpace [Nonempty E] [PathConnectedSpace X]
    (hp : IsCoveringMap p) : Surjective p := by
  obtain ⟨e⟩ := ‹Nonempty E›
  intro x
  let e' := hp.monodromy (.mk (PathConnectedSpace.somePath (p e) x)) ⟨e, rfl⟩
  exact ⟨e', e'.property⟩

/-- Each path component of a covering of a simply connected space meets any fibre at most once. -/
theorem eq_of_joined_of_simplyConnectedSpace [SimplyConnectedSpace X] (hp : IsCoveringMap p)
    {e e' : E} (h : Joined e e') (he : p e = p e') : e = e' := by
  obtain ⟨γ⟩ := h
  have hm := hp.monodromy_eq_of_map_eq (γ := .refl (p e))
    (ex := ⟨e, rfl⟩) (ey := ⟨e', he.symm⟩) (.mk γ) (Subsingleton.elim _ _)
  rw [hp.monodromy_refl] at hm
  exact congrArg Subtype.val hm

/-- A path-connected covering of a simply connected space is injective. -/
theorem injective_of_simplyConnectedSpace [PathConnectedSpace E] [SimplyConnectedSpace X]
    (hp : IsCoveringMap p) : Injective p :=
  fun e e' ↦ hp.eq_of_joined_of_simplyConnectedSpace (PathConnectedSpace.joined e e')

/-- A path-connected covering of a simply connected space is a homeomorphism. -/
theorem isHomeomorph_of_simplyConnectedSpace [PathConnectedSpace E] [SimplyConnectedSpace X]
    (hp : IsCoveringMap p) : IsHomeomorph p :=
  ⟨hp.continuous, hp.isOpenMap, hp.injective_of_simplyConnectedSpace,
    hp.surjective_of_pathConnectedSpace⟩

end IsCoveringMap
