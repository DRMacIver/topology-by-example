/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LinkedTracksBranch
public import TopologyByExample.Spaces.LinkedTracksFunctions
public import TopologyByExample.Theorems.SignLimitsBasic
public import TopologyByExample.Theorems.CozeroComplements
import Mathlib.Topology.Connected.Clopen
import Mathlib.Tactic.TypeStar

/-!
# Realising limit operations by linked tracks

A real function on the labels gives a continuous map on all linked tracks
precisely when it preserves prescribed limits. Sign separators for such
functions yield disjoint zero-set enlargements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.LinkedTracks

open Space SignLimits

/-- A space whose continuous real functions have continuous sign
extensions is a zero-set F-space. -/
theorem zeroSetFSpace_of_signs {Z : Type*} [TopologicalSpace Z]
    (h : ∀ f : Z → ℝ, Continuous f → ∃ g : Z → ℝ,
      Continuous g ∧ (∀ x, 0 < f x → g x = 1) ∧ (∀ x, f x < 0 → g x = -1)) :
    ZeroSetFSpace Z := by
  constructor
  intro U V hU hV hd
  obtain ⟨u, hu, eu⟩ := hU
  obtain ⟨v, hv, ev⟩ := hV
  obtain ⟨g, hg, hpos, hneg⟩ := h (fun x ↦ |u x| - |v x|) (hu.abs.sub hv.abs)
  refine ⟨_, _, ⟨fun x ↦ g x - 1, hg.sub continuous_const, rfl⟩,
    ⟨fun x ↦ g x - -1, hg.sub continuous_const, rfl⟩, ?_, ?_, ?_⟩
  · intro x hx
    have hu' : u x ≠ 0 := fun e ↦ (show x ∈ Uᶜ from eu ▸ (show x ∈ u ⁻¹' {0} from e)) hx
    have hv' : v x = 0 := show x ∈ v ⁻¹' {0} from ev.symm ▸
      (show x ∈ Vᶜ from disjoint_left.mp hd hx)
    exact sub_eq_zero.mpr (hpos x (by simpa [hv'] using abs_pos.mpr hu'))
  · intro x hx
    have hv' : v x ≠ 0 := fun e ↦ (show x ∈ Vᶜ from ev ▸ (show x ∈ v ⁻¹' {0} from e)) hx
    have hu' : u x = 0 := show x ∈ u ⁻¹' {0} from eu.symm ▸
      (show x ∈ Uᶜ from disjoint_left.mp hd.symm hx)
    exact sub_eq_zero.mpr (hneg x (by simpa [hu'] using abs_pos.mpr hv'))
  · refine disjoint_left.mpr fun {x} (hx : g x - 1 = 0) (hy : g x - -1 = 0) ↦ ?_
    have hneg : (-1 : ℝ) < 1 := (neg_lt_zero.mpr zero_lt_one).trans zero_lt_one
    exact hneg.ne' ((sub_eq_zero.mp hx).symm.trans (sub_eq_zero.mp hy))

variable {ι X Y : Type} (D : Ultrafilter ι) (L : (ι → X) → X)

/-- Linked tracks for all families with the given limit operation. -/
abbrev Via := Space (tracks D L)

instance [Nonempty X] : Nontrivial (Via D L) := by
  let a : ι → X := fun _ ↦ Classical.arbitrary X
  exact ⟨root (L a), vertex a (Branch.limit D), by simp⟩

/-- Maps into T₁ spaces are exactly the maps on labels preserving limits. -/
theorem functions_via [TopologicalSpace Y] [T1Space Y] (g : Via D L → Y) :
    Continuous g ↔ ∃ f : X → Y, Preserves D L f ∧ g = f ∘ value (tracks D L) := by
  rw [functions]
  simp only [continuous_track, Preserves]

/-- Constant Boolean maps preserving limits give preconnectedness. -/
theorem via_preconnected (h : ∀ f : X → Bool, Preserves D L f → ∀ x y, f x = f y) :
    PreconnectedSpace (Via D L) :=
  preconnected _ fun f hf ↦ h f fun a ↦ (continuous_track D L f a).mp (hf a)

/-- A nonconstant real map preserving limits gives one on the linked space. -/
theorem via_varied (h : ∃ f : X → ℝ, Preserves D L f ∧ ∃ x y, f x ≠ f y) :
    ∃ g : C(Via D L, ℝ), ∃ x y, g x ≠ g y := by
  obtain ⟨f, hf, x, y, hxy⟩ := h
  exact ⟨⟨_, (functions_via D L _).mpr ⟨f, hf, rfl⟩⟩, root x, root y, hxy⟩

/-- The nonconstant real map rules out strong connectedness. -/
theorem via_not_stronglyConnected (h : ∃ f : X → ℝ, Preserves D L f ∧ ∃ x y, f x ≠ f y) :
    ¬StronglyConnectedSpace (Via D L) := by
  obtain ⟨g, x, y, hxy⟩ := via_varied D L h
  intro _
  exact hxy (StronglyConnectedSpace.apply_eq_apply g x y)

/-- The sign separation condition on the labels gives the zero-set F condition. -/
theorem via_zeroSetFSpace (h : ∀ f : X → ℝ, Preserves D L f → ∃ g : X → ℝ,
    Preserves D L g ∧ (∀ x, 0 < f x → g x = 1) ∧ (∀ x, f x < 0 → g x = -1)) :
    ZeroSetFSpace (Via D L) := by
  apply zeroSetFSpace_of_signs
  intro u hu
  obtain ⟨f, hf, rfl⟩ := (functions_via D L u).mp hu
  obtain ⟨g, hg, hp, hn⟩ := h f hf
  exact ⟨_, (functions_via D L _).mpr ⟨g, hg, rfl⟩, fun _ ↦ hp _, fun _ ↦ hn _⟩

end TopologyByExample.LinkedTracks
