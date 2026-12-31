/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.FunctionallyCountable
public import TopologyByExample.Theorems.Networks

/-!
# Real images of F-spaces with a countable network

At each point a continuous real function has a local maximum or a local
minimum. Its value is then the supremum or infimum of its values on a
network member containing that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.FSpace

variable {X : Type*} [TopologicalSpace X] [FSpace X]

/-- A continuous real function on an F-space has a local extremum at each point. -/
theorem local_extremum {f : X → ℝ} (hf : Continuous f) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      (IsLeast (f '' U) (f x) ∨ IsGreatest (f '' U) (f x)) := by
  let g : C(X, ℝ) := ⟨fun y ↦ max (f y - f x) 0, (hf.sub continuous_const).max continuous_const⟩
  let k : C(X, ℝ) := ⟨fun y ↦ max (f x - f y) 0, (continuous_const.sub hf).max continuous_const⟩
  have hg (y) : g y = 0 ↔ f y ≤ f x :=
    ⟨fun h ↦ sub_nonpos.mp ((le_max_left _ _).trans h.le),
      fun h ↦ max_eq_right (sub_nonpos.mpr h)⟩
  have hk (y) : k y = 0 ↔ f x ≤ f y :=
    ⟨fun h ↦ sub_nonpos.mp ((le_max_left _ _).trans h.le),
      fun h ↦ max_eq_right (sub_nonpos.mpr h)⟩
  have hd := FSpace.out g k (disjoint_left.mpr fun y h h' ↦
    (le_total (f y) (f x)).elim (fun hle ↦ h ((hg y).mpr hle)) (fun hle ↦ h' ((hk y).mpr hle)))
  by_cases hx : x ∈ closure {y | g y ≠ 0}
  · have hm : x ∉ closure {y | k y ≠ 0} := disjoint_left.mp hd hx
    refine ⟨_, isClosed_closure.isOpen_compl, hm, Or.inl ⟨mem_image_of_mem _ hm, ?_⟩⟩
    rintro _ ⟨y, hy, rfl⟩
    exact (hk y).mp (by_contra fun h ↦ hy (subset_closure h))
  refine ⟨_, isClosed_closure.isOpen_compl, hx, Or.inr ⟨mem_image_of_mem _ hx, ?_⟩⟩
  rintro _ ⟨y, hy, rfl⟩
  exact (hg y).mp (by_contra fun h ↦ hy (subset_closure h))

/-- A continuous real function has countable range whenever the network members
have only countably many distinct images. -/
theorem countable_range_of_countable_images {f : X → ℝ} (hf : Continuous f)
    {N : Set (Set X)} (hn : Cardinals.IsNetwork N) (hc : (Set.image f '' N).Countable) :
    (range f).Countable := by
  refine ((hc.image sInf).union (hc.image sSup)).mono ?_
  rintro _ ⟨x, rfl⟩
  obtain ⟨U, ho, hx, he⟩ := local_extremum hf x
  obtain ⟨B, hb, hxb, hs⟩ := hn x U ho hx
  rcases he with h | h
  · have hl : IsLeast (f '' B) (f x) :=
      ⟨mem_image_of_mem _ hxb, fun _ hy ↦ h.2 (image_mono hs hy)⟩
    exact Or.inl ⟨_, mem_image_of_mem _ hb, hl.csInf_eq⟩
  have hu : IsGreatest (f '' B) (f x) :=
    ⟨mem_image_of_mem _ hxb, fun _ hy ↦ h.2 (image_mono hs hy)⟩
  exact Or.inr ⟨_, mem_image_of_mem _ hb, hu.csSup_eq⟩

/-- In an F-space a countable network supplies all possible real extremal values. -/
theorem functionallyCountable_of_countableNetwork [CountableNetwork X] :
    FunctionallyCountable X := by
  intro f hf
  obtain ⟨N, hc, hn⟩ := CountableNetwork.out (X := X)
  exact countable_range_of_countable_images hf hn (hc.image _)

end TopologyByExample.FSpace
