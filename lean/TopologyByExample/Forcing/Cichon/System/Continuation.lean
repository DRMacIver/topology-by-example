/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.ForcingDiagram
public import TopologyByExample.Forcing.Boolean.Quotient.Extension
public import TopologyByExample.Forcing.Boolean.Quotient.CCC

/-!
# Continuations at arbitrary vertices

Any chosen filter at a vertex extends to an ambient generic.
Every generic for a quotient along an edge is part of such a run,
with exactly the prescribed filter at the starting vertex. Thus
properties of the full diagram apply with arbitrary choices of a
starting filter and a continuation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

universe v

namespace ForcingDiagram

variable {I : Type v} [Preorder I] {M : CTM.{u}} (D : ForcingDiagram M I)
    {G H K : Set ZFSet.{u}} {i j : I}

/-- The step from one specified vertex to another along a single run. -/
def step (hg : IsGeneric D.full G) (h : i ≤ j) : CTM.Step (D.model hg i) (D.model hg j) :=
  (D.map h).quotientStepOfEq ((D.incl i).preimage_isGeneric hg)
    ((D.incl j).preimage_isGeneric hg) (D.part_map G h)

theorem ccc_step (hc : D.CCC) (hg : IsGeneric D.full G) (h : i ≤ j) :
    HasCCC (D.model hg i).carrier (D.step hg h).poset :=
  (D.map h).quotient_hasCCC _ (hc.vertex j)

theorem model_eq (hg : IsGeneric D.full G) (hh : IsGeneric (D.obj i) H) (he : D.part G i = H) :
    D.model hg i = M.extend _ hh := by
  subst H
  rfl

theorem extend_vertex (hh : IsGeneric (D.obj i) H) :
    ∃ G, ∃ hg : IsGeneric D.full G, D.part G i = H ∧ D.model hg i = M.extend _ hh := by
  obtain ⟨G, hg, he⟩ := (D.incl i).exists_generic_over hh
  exact ⟨G, hg, he, D.model_eq hg hh he⟩

theorem reachable_iff (i : I) (N : CTM.{u}) :
    D.Reachable i N ↔ ∃ G, ∃ hg : IsGeneric D.full G, D.model hg i = N := by
  constructor
  · rintro ⟨H, hh, rfl⟩
    obtain ⟨G, hg, -, he⟩ := D.extend_vertex hh
    exact ⟨G, hg, he⟩
  · rintro ⟨G, hg, rfl⟩
    exact D.reachable hg i

/-- Lift a two-stage run, preserving both filters and both models. -/
theorem extend_edge (h : i ≤ j) (hh : IsGeneric (D.obj i) H)
    (hk : IsGeneric ((D.map h).quotient hh) K) :
    ∃ G, ∃ hg : IsGeneric D.full G, D.part G i = H ∧ D.part G j = K ∧
      D.model hg i = M.extend _ hh ∧ D.model hg j = (M.extend _ hh).extend _ hk := by
  obtain ⟨G, hg, he, heq⟩ := D.extend_vertex ((D.map h).generic_of_quotient hh hk)
  have hi : D.part G i = H := by
    rw [← D.part_map G h, he]
    exact (D.map h).preimage_of_quotient hh hk
  exact ⟨G, hg, hi, he, D.model_eq hg hh hi,
    heq.trans ((D.map h).extend_generic_of_quotient hh hk).symm⟩

/-- Transport a two-model property to all quotient runs. -/
theorem on_edge (h : i ≤ j) (φ : CTM.{u} → CTM.{u} → Prop)
    (hf : ∀ G, ∀ hg : IsGeneric D.full G, φ (D.model hg i) (D.model hg j))
    (hh : IsGeneric (D.obj i) H) (hk : IsGeneric ((D.map h).quotient hh) K) :
    φ (M.extend _ hh) ((M.extend _ hh).extend _ hk) := by
  obtain ⟨G, hg, -, -, hi, hj⟩ := D.extend_edge h hh hk
  rw [← hj, ← hi]
  exact hf G hg

end ForcingDiagram

end TopologyByExample.Forcing
