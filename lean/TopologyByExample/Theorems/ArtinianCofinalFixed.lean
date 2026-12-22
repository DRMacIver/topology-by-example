/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianCountableFixed
public import TopologyByExample.Theorems.ArtinianChains
import all TopologyByExample.Theorems.ArtinianChains
import TopologyByExample.Theorems.InseparableActions
import Mathlib.Tactic.TypeStar

/-!
# Common invariant classes above every point

In an ultraconnected Artinian space one can bound an entire
homeomorphism orbit by a single specialisation. A least upper bound
of a sequence of such choices has an invariant class.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X] [ArtinianSpace X] [UltraconnectedSpace X]

private theorem orbit_bound (x : X) : ∃ y : X, ∀ e : X ≃ₜ X, e x ⤳ y := by
  let R := 𝓝 '' range (fun e : X ≃ₜ X ↦ e x)
  have : Finite R := (finite_orbit_nhds x).to_subtype
  have ha (r : R) : ∃ z, 𝓝 z = r.val := by
    obtain ⟨z, _, he⟩ := r.property
    exact ⟨z, he⟩
  choose f hf using ha
  obtain ⟨y, -, hy⟩ := common_specialization (finite_range f) x
  refine ⟨y, fun e ↦ ?_⟩
  let i : R := ⟨𝓝 (e x), mem_image_of_mem _ (mem_range_self e)⟩
  have he : Inseparable (f i) (e x) := hf i
  exact he.specializes'.trans (hy _ (mem_range_self i))

variable [CoherentSpace X] [CountablyCompactSpace X]

/-- Every point specialises to a point whose indistinguishability class
is invariant under the whole homeomorphism group. -/
theorem invariant_specialization (x : X) :
    ∃ y : X, x ⤳ y ∧ ∀ e : X ≃ₜ X, Inseparable (e y) y := by
  choose f hf using fun z : X ↦ orbit_bound z
  let u : ℕ → X := Nat.rec x fun _ z ↦ f z
  have step (n : ℕ) (e : X ≃ₜ X) : e (u n) ⤳ u (n + 1) := hf (u n) e
  have mono (m n : ℕ) (h : m ≤ n) : u m ⤳ u n := by
    induction h with
    | refl => exact specializes_rfl
    | step h ih => exact ih.trans (step _ (Homeomorph.refl X))
  obtain ⟨y, hy, hl⟩ := least_bound mono
  refine ⟨y, hy 0, fun e ↦ ?_⟩
  have he : y ⤳ e.symm y := hl _ fun n ↦ by
    simpa using ((step n e).trans (hy (n + 1))).map e.symm.continuous
  have hr : e y ⤳ y := by simpa using he.map e.continuous
  exact hr.antisymm (reverse_specializes e y hr)

/-- In the absence of a focal point, if the group is countable then every
point specialises to a common fixed point. -/
theorem cofinal_fixed [CountableHomeomorphismGroup X] (hn : ¬HasFocalPoint X) (x : X) :
    ∃ y : X, x ⤳ y ∧ ∀ e : X ≃ₜ X, e y = y := by
  obtain ⟨z, hz, ha⟩ := common_specialization HomeoGroups.finite_inseparable_points x
  obtain ⟨t, ht⟩ := not_forall.mp (show ¬∀ t : X, t ⤳ z from fun h ↦ hn ⟨z, h⟩)
  obtain ⟨w, hzw, htw⟩ := UltraconnectedSpace.exists_specializes z t
  obtain ⟨y, hw, hy⟩ := invariant_specialization w
  refine ⟨y, (hz.trans hzw).trans hw, fun e ↦ by_contra fun he ↦ ht ?_⟩
  exact (htw.trans hw).trans (ha y ⟨e y, he, (hy e).symm⟩)

/-- Countably compact coherent ultraconnected Artinian spaces with countable
homeomorphism group and without a focal point have fixed points when nonempty. -/
theorem fixed_of_countable_no_focal [CountableHomeomorphismGroup X]
    (hne : ¬IsEmpty X) (hn : ¬HasFocalPoint X) : HomeomorphismFixedPointProperty X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨y, _, hy⟩ := cofinal_fixed hn x
  exact ⟨fun e ↦ ⟨y, hy e⟩⟩

end TopologyByExample.ArtinianSpace
