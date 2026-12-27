/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerClopen

/-!
# Simultaneous local moves in products

In a box, use local moves in restricted factors and arbitrary
moves elsewhere. Cutting the product down to the box preserves
all points outside the prescribed neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

variable {X I : Type} [TopologicalSpace X] {H : Set X}

/-- A power of a subset in its ambient product. -/
def allIn (H : Set X) (I : Type) := {x : I → X | ∀ i, x i ∈ H}

namespace Rich

theorem rectangle (h : Rich H) {x y : I → X} (hx : x ∈ allIn H I) (hy : y ∈ allIn H I)
    {s : Finset I} {U : I → Set X} (hu : ∀ i ∈ s, IsClopen (U i))
    (hu' : x ∈ (s : Set I).pi U) (hm : ∀ i ∈ s, CanMove H (x i) (y i) (U i)) :
    CanMove (allIn H I) x y ((s : Set I).pi U) := by
  have h₁ (i : I) : ∃ e : X ≃ₜ X, e (x i) = y i ∧
      (∀ z, e z ∈ H ↔ z ∈ H) ∧ (i ∈ s → ∀ z, e z ∈ U i ↔ z ∈ U i) := by
    by_cases hi : i ∈ s
    · obtain ⟨e, he, hf, ht⟩ := hm i hi
      exact ⟨e, he, ht, fun _ _ ↦ inside hf⟩
    obtain ⟨e, he, -, ht⟩ := h.global _ (hx i) _ (hy i)
    exact ⟨e, he, ht, fun hi' ↦ (hi hi').elim⟩
  choose e he ht hf using h₁
  have hc : IsClopen ((s : Set I).pi U) :=
    ⟨isClosed_set_pi (fun i hi ↦ (hu i hi).1),
      isOpen_set_pi s.finite_toSet (fun i hi ↦ (hu i hi).2)⟩
  apply CanMove.restrict (e := Homeomorph.piCongrRight e) hc hu' (funext he)
  · intro z
    exact ⟨fun h i hi ↦ (hf i hi _).mp (h i hi), fun h i hi ↦ (hf i hi _).mpr (h i hi)⟩
  intro z
  exact ⟨fun h i ↦ (ht i _).mp (h i), fun h i ↦ (ht i _).mpr (h i)⟩

theorem power_rich (h : Rich H) (I : Type) : Rich (allIn H I) := by
  constructor
  · intro x hx y hy
    choose e he _ hf using fun i ↦ h.global (x i) (hx i) (y i) (hy i)
    refine ⟨Homeomorph.piCongrRight e, funext he, fun _ hn ↦ (hn (mem_univ _)).elim, ?_⟩
    exact fun z ↦ ⟨fun hz i ↦ (hf i _).mp (hz i), fun hz i ↦ (hf i _).mpr (hz i)⟩
  intro x hx V hv
  obtain ⟨W, hw, ho, hxw⟩ := mem_nhds_iff.mp hv
  obtain ⟨s, U, hu, hs⟩ := isOpen_pi_iff.mp ho x hxw
  have h₁ (i : I) : ∃ B, IsClopen B ∧ x i ∈ B ∧
      (i ∈ s → B ⊆ U i) ∧ ∀ y ∈ H, y ∈ B → CanMove H (x i) y B := by
    by_cases hi : i ∈ s
    · obtain ⟨B, hb, he, hl, hm⟩ :=
        h.local_move _ (hx i) _ ((hu i hi).1.mem_nhds (hu i hi).2)
      exact ⟨B, hb, he, fun _ ↦ hl, hm⟩
    exact ⟨univ, isClopen_univ, mem_univ _, fun h ↦ (hi h).elim,
      fun _ hy _ ↦ h.global _ (hx i) _ hy⟩
  choose B hb he hl hm using h₁
  have hB : IsOpen ((s : Set I).pi B) :=
    isOpen_set_pi s.finite_toSet (fun i _ ↦ (hb i).2)
  have hm' : x ∈ (s : Set I).pi B := fun i _ ↦ he i
  refine ⟨_, ⟨isClosed_set_pi (fun i _ ↦ (hb i).1), hB⟩, hm',
    (pi_mono fun i hi ↦ hl i hi).trans (hs.trans hw), ?_⟩
  intro y hy' hy
  exact h.rectangle hx hy' (fun i _ ↦ hb i) hm' (fun i hi ↦ hm i _ (hy' i) (hy i hi))

theorem power (h : Rich H) (I : Type) : Moves (allIn H I) := by
  intro x hx U hu
  obtain ⟨B, hb, hm, hs, he⟩ := (h.power_rich I).local_move x hx U hu
  filter_upwards [hb.isOpen.mem_nhds hm] with y hy hy'
  obtain ⟨e, hxy, hf, ht⟩ := he y hy' hy
  exact ⟨e, hxy, hf.mono (compl_subset_compl.mpr hs), ht⟩

end Rich

end TopologyByExample.SplitPower
