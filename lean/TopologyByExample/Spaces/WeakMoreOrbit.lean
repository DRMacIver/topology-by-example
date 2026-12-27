/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreComponentPower
public import TopologyByExample.Spaces.WeakMoreExchange
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# The exact orbit relation for finite centre activity

An orbit is described by the homeomorphism type of the finite power
on its active coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

open LiveBlock

variable {I G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {L : Set I}

theorem orbit_sufficient (hl : L.Finite) {x y : Mixed G L}
    (h : Nonempty ((live x → G) ≃ₜ (live y → G))) :
    ∃ f : Mixed G L ≃ₜ Mixed G L, f x = y := by
  obtain ⟨e⟩ := h
  let a := read (live y) y * (e (read (live x) x))⁻¹
  let t := e.trans (Homeomorph.mulLeft a)
  have ht : t (read (live x) x) = read (live y) y := by
    exact inv_mul_cancel_right _ _
  let hs := (live_finite hl x).union (live_finite hl y)
  obtain ⟨f, hf⟩ := extend_change (L := L) hs subset_union_left subset_union_right t
  refine ⟨f, ?_⟩
  rw [hf x (own_pattern x), LiveBlock.change, ht]
  apply write_read _ (own_pattern y)
  intro i hi
  rw [outside_live x (fun h ↦ hi (.inl h)), outside_live y (fun h ↦ hi (.inr h))]

omit [IsTopologicalGroup G] in
theorem finite_reindex (hl : L.Finite) (x : Mixed G L) :
    Nonempty ((live x → G) ≃ₜ (Fin (live x).ncard → G)) := by
  have := (live_finite hl x).to_subtype
  exact ⟨Homeomorph.piCongrLeft (Y := fun _ : Fin (live x).ncard ↦ G)
    (Finite.equivFin (live x))⟩

theorem orbit_iff [PreconnectedSpace G] (hl : L.Finite) (x y : Mixed G L) :
    (∃ f : Mixed G L ≃ₜ Mixed G L, f x = y) ↔
      Nonempty ((Fin (live x).ncard → G) ≃ₜ (Fin (live y).ncard → G)) := by
  obtain ⟨p⟩ := finite_reindex hl x
  obtain ⟨q⟩ := finite_reindex hl y
  constructor
  · intro h
    obtain ⟨e⟩ := orbit_necessary hl h
    exact ⟨(p.symm.trans e).trans q⟩
  rintro ⟨e⟩
  exact orbit_sufficient hl ⟨(p.trans e).trans q.symm⟩

end TopologyByExample.WeakProduct.Switch
