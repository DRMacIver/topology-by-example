/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Lift
public import TopologyByExample.Theorems.BooleanLuzin.Category
public import TopologyByExample.Theorems.DenseSets

/-!
# Clopen traces preserve mixing and density

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open BooleanLuzin
open RigidTraces (Branch Free)

namespace Action

variable {G : Type} [Group G] (a : Action G) (r : Free)

/-- Each nonempty open set contains the entire inverse image of some
nonempty ordinary open patch. -/
theorem patch {U : Set (a.Lift r)} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ D : Set Branch, IsOpen D ∧ D.Nonempty ∧ project ⁻¹' D ⊆ U := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨D, hd, hm, hs⟩ := (model _ _).isOpen_iff.mp ho x hx
  exact ⟨D, hd, nonempty_of_mem hm, fun _ hy ↦ hs (mem_trace hd hy)⟩

/-- Orbit density along any prescribed set of labels is unchanged. -/
theorem dense_iff (B : Set G) : Dense (a.pt r '' B) ↔ Dense (a.orbit '' B) := by
  constructor
  · refine fun h ↦ dense_iff_inter_open.mpr fun U ho hn ↦ ?_
    obtain ⟨g, hg⟩ := a.dense.exists_mem_open ho hn
    obtain ⟨_, hx, k, hk, rfl⟩ :=
      h.inter_open_nonempty _ (ho.preimage continuous_project) ⟨a.pt r g, hg⟩
    exact ⟨_, hx, k, hk, rfl⟩
  refine fun h ↦ dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  obtain ⟨D, hd, hm, hs⟩ := a.patch r ho hn
  obtain ⟨_, hx, k, hk, rfl⟩ := h.inter_open_nonempty _ hd hm
  exact ⟨_, hs (show a.pt r k ∈ _ from hx), k, hk, rfl⟩

/-- Translations are topologically mixing in the finer topology. -/
theorem mixing_lift (U V : Set (a.Lift r)) (ho : IsOpen U) (hn : U.Nonempty)
    (hv : IsOpen V) (hm : V.Nonempty) :
    ∀ᶠ g in cofinite, ∃ x ∈ U, a.left r g x ∈ V := by
  obtain ⟨D, hd, hD, hs⟩ := a.patch r ho hn
  obtain ⟨E, he, hE, ht⟩ := a.patch r hv hm
  refine (a.mixing D E hd hD he hE).mono fun g ⟨x, hx, hx'⟩ ↦ ?_
  obtain ⟨k, hk, hk'⟩ := a.dense.exists_mem_open
    (hd.inter (he.preimage (a.move g).continuous)) ⟨x, hx, hx'⟩
  refine ⟨a.pt r k, hs hk, ht ?_⟩
  rw [mem_preimage, left_pt, project_pt, orbit_mul]
  exact hk'

theorem no_isolated [Infinite G] : ¬ HasIsolatedPoint (a.Lift r) := by
  rintro ⟨x, hx⟩
  obtain ⟨k, rfl⟩ := (a.pt r).surjective x
  have h := a.mixing_lift r _ _ hx (singleton_nonempty _) hx (singleton_nonempty _)
  obtain ⟨g, ⟨_, h₁, h₂⟩, hg⟩ := (h.and (eventually_cofinite_ne 1)).exists
  obtain rfl := mem_singleton_iff.mp h₁
  rw [left_pt, mem_singleton_iff, (a.pt r).injective.eq_iff] at h₂
  exact hg (mul_right_cancel (h₂.trans (one_mul _).symm))

theorem pi_weight : CountablePiWeight (a.Lift r) :=
  countablePiWeight (a.direction r) CountablePiWeight.of_second a.dense

theorem extremal : ExtremallyDisconnected (a.Lift r) :=
  extremallyDisconnected (a.direction r) a.dense

/-- The closure of an accepted ordinary patch can avoid a projected
nowhere dense set off its centre. -/
theorem nodec : NodecSpace (a.Lift r) := by
  intro A hn
  have h := nowhereDense_image (a.direction r) (S := range a.orbit) a.dense hn
  have ho := isClosed_closure (s := project '' A) |>.isOpen_compl
  have hd := interior_eq_empty_iff_dense_compl.mp h
  refine isOpen_compl_iff.mp ((model _ _).isOpen_iff.mpr fun x hx ↦ ?_)
  obtain ⟨V, hv, hv', hs⟩ := a.remote r x.val.property ho hd
  refine ⟨V, hv', hv, fun z hz ha ↦ ?_⟩
  rcases hs (BooleanLuzin.mem_closure hz) with he | hm
  · exact hx (project_injective he ▸ ha)
  exact hm (subset_closure (mem_image_of_mem _ ha))

/-- The lift of a free dense orbit of a mixing action of an infinite group. -/
theorem lift_properties [Infinite G] :
    (∀ g k, a.left r g (a.pt r k) = a.pt r (g * k)) ∧
    (∀ U V : Set (a.Lift r), IsOpen U → U.Nonempty → IsOpen V → V.Nonempty →
      ∀ᶠ g in cofinite, ∃ x ∈ U, a.left r g x ∈ V) ∧
    ¬ HasIsolatedPoint (a.Lift r) ∧ T2Space (a.Lift r) ∧ ZeroDimensionalSpace (a.Lift r) ∧
    ExtremallyDisconnected (a.Lift r) ∧ NodecSpace (a.Lift r) ∧ CountablePiWeight (a.Lift r) :=
  ⟨a.left_pt r, a.mixing_lift r, a.no_isolated r, inferInstance, inferInstance, a.extremal r,
    a.nodec r, a.pi_weight r⟩

end Action

end TopologyByExample.ShiftOrbit
