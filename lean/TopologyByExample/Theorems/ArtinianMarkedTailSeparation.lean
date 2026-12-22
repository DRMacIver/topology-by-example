/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedTailActions
public import TopologyByExample.Theorems.ArtinianProductClosed

/-!
# Separation after adding upper tails

The extension retracts onto the old open subspace. In the finite case,
putting a tail with only uncountable nonempty closed sets above each
closed point removes all countable nonempty closed sets. An unextended
closed point can still obstruct pseudonormality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.UpperTails

universe u

variable {X ι T : Type u} {a : ι → X} [TopologicalSpace X] [TopologicalSpace T]

/-- Normality restricts to the original retract. -/
theorem normal [NormalSpace (UpperTails a T)] : NormalSpace X := by
  constructor
  intro U V hu hv hd
  have hc := continuous_project (a := a) (T := T)
  exact ((normal_separation (hu.preimage hc) (hv.preimage hc)
    (hd.preimage project)).preimage old_open.continuous).mono
      (fun _ hx ↦ hx) fun _ hx ↦ hx

/-- Extremal disconnectedness restricts to the original open subspace. -/
theorem extremal [ExtremallyDisconnected (UpperTails a T)] : ExtremallyDisconnected X := by
  have h := old_open (a := a) (T := T)
  refine ⟨fun U hu ↦ ?_⟩
  rw [h.isEmbedding.isInducing.closure_eq_preimage_closure_image]
  exact (ExtremallyDisconnected.open_closure _ (h.isOpenMap _ hu)).preimage h.continuous

/-- The tails supply no new closed points. -/
theorem closed_iff [Nonempty T] (hn : ¬HasClosedPoint T) (z : UpperTails a T) :
    IsClosed ({z} : Set (UpperTails a T)) ↔
      ∃ x, z = old x ∧ IsClosed ({x} : Set X) ∧ x ∉ range a := by
  cases z with
  | old x => simp [old_closed]
  | tip i t =>
    rw [← image_singleton, ← (tip_closed i).isClosed_iff_image_isClosed]
    exact iff_of_false (fun h ↦ hn ⟨_, h⟩) (by simp)

/-- With all old closed points extended, countable closed sets disappear if
each tail has the corresponding property. -/
theorem pseudo [Finite X] [T0Space X] [Nonempty T] (ha : ∀ x, IsClosed ({x} : Set X) → x ∈ range a)
    (ht : ∀ K : Set T, IsClosed K → K.Nonempty → ¬K.Countable) :
    PseudonormalSpace (UpperTails a T) := by
  constructor
  intro D F hc hd _ _
  have he (i : ι) (t : T) (h : tip i t ∈ D) : False :=
    ht (tip i ⁻¹' D) (hd.preimage (tip_closed i).continuous) ⟨t, h⟩
      (hc.preimage (tip_closed i).injective)
  have hd' : D = ∅ := by
    by_contra hn
    obtain ⟨x | ⟨i, t⟩, hx⟩ := ne_empty_iff_nonempty.mp hn
    · obtain ⟨y, hy, hc⟩ := MarkedFibres.closed_above x
      obtain ⟨i, rfl⟩ := ha y hc
      exact he i (Classical.arbitrary T) (((old_spec.mpr hy).trans (across _ _)).mem_closed hd hx)
    exact he i t hx
  subst D
  exact ⟨∅, univ, isOpen_empty, isOpen_univ, subset_rfl, subset_univ _, empty_disjoint _⟩

/-- An uncovered member of a conflicting pair obstructs pseudonormality. -/
theorem not_pseudo [Nonempty T] {x y z : X} (hy : x ⤳ y) (hz : x ⤳ z)
    (hcy : IsClosed ({y} : Set X)) (hcz : IsClosed ({z} : Set X))
    (hne : y ≠ z) (ha : y ∉ range a) : ¬PseudonormalSpace (UpperTails a T) := by
  intro h
  have hd : Disjoint ({old y} : Set (UpperTails a T)) (project ⁻¹' {z}) :=
    disjoint_left.mpr fun _ he hh ↦ hne ((congrArg project (mem_singleton_iff.mp he)).symm.trans hh)
  obtain ⟨U, V, hu, hv, hf, hg, he⟩ := h.out (countable_singleton _) (old_closed.mpr ⟨hcy, ha⟩)
    (hcz.preimage continuous_project) hd
  exact disjoint_left.mp he ((old_spec.mpr hy).mem_open hu (hf (mem_singleton _)))
    ((old_spec.mpr hz).mem_open hv (hg (mem_singleton _)))

end TopologyByExample.UpperTails
