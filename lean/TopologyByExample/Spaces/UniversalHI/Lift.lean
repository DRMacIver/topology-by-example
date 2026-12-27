/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.UniversalHI.Height
public import TopologyByExample.Spaces.UniversalHI.Colour
import Mathlib.Tactic.Linarith

/-!
# A common connected lift for maps from all hereditarily indecomposable continua

Take a component meeting every fibre. If a map reaches a single-sheet point,
any lift must land in this component. Otherwise all three lifts are available
everywhere and one of them meets the component at a chosen point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.UniversalHI

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → ℝ}
    {p : X → Y}

theorem height_at [Nonempty X] [CompactSpace X] [T2Space X]
    (hn : HasNestedSubcontinua X) (hp : Continuous p) (hf : Continuous f)
    {D : Set (Y × unitInterval)} (hd : D ⊆ sheets f) (hD : ∀ y, ∃ t, (y, t) ∈ D) :
    ∃ r : X → unitInterval, Continuous r ∧ (∀ x, Allowed (f (p x)) (r x)) ∧
      ∃ x, (p x, r x) ∈ D := by
  by_cases hm : ∀ x, f (p x) ∈ Icc (-3) 3
  · obtain ⟨x⟩ : Nonempty X := inferInstance
    obtain ⟨t, ht⟩ := hD (p x)
    rcases hd ht with ⟨_, he⟩ | ⟨_, he⟩ | ⟨_, he⟩
    · change t = 0 at he
      subst t
      exact ⟨fun _ ↦ 0, continuous_const, fun x ↦ .inl ⟨(hm x).2, rfl⟩, x, ht⟩
    · change t = middle (f (p x)) at he
      subst t
      exact ⟨_, continuous_middle.comp (hf.comp hp), fun x ↦ .inr (.inl ⟨hm x, rfl⟩), x, ht⟩
    · change t = 1 at he
      subst t
      exact ⟨fun _ ↦ 1, continuous_const, fun x ↦ .inr (.inr ⟨(hm x).1, rfl⟩), x, ht⟩
  obtain ⟨r, hr, hr'⟩ := exists_height hn (hf.comp hp)
  obtain ⟨x, hx⟩ := not_forall.mp hm
  obtain ⟨t, ht⟩ := hD (p x)
  refine ⟨r, hr, hr', x, ?_⟩
  have he : r x = t := by
    have h : Allowed (f (p x)) t := hd ht
    rcases lt_or_ge (f (p x)) (-3) with hl | hl
    · exact ((hr' x).zero hl).trans (h.zero hl).symm
    have hu : 3 < f (p x) := lt_of_not_ge fun e ↦ hx ⟨hl, e⟩
    exact ((hr' x).one hu).trans (h.one hu).symm
  rwa [he]

theorem lift_to_component [ConnectedSpace X] [CompactSpace X] [T2Space X]
    (hn : HasNestedSubcontinua X) (hp : Continuous p) (hf : Continuous f)
    {z : Y × unitInterval} (hD : ∀ y, ∃ t, (y, t) ∈ connectedComponentIn (sheets f) z) :
    ∃ r : X → unitInterval, Continuous r ∧ ∀ x, (p x, r x) ∈ connectedComponentIn (sheets f) z := by
  obtain ⟨r, hr, hr', x, hx⟩ := height_at hn hp hf (connectedComponentIn_subset _ _) hD
  have hc : IsPreconnected (range (fun u ↦ (p u, r u))) :=
    (isConnected_range (hp.prodMk hr)).isPreconnected
  have hs : range (fun u ↦ (p u, r u)) ⊆ sheets f := by
    rintro _ ⟨u, rfl⟩
    exact hr' u
  rw [connectedComponentIn_eq hx]
  exact ⟨r, hr, fun y ↦ hc.subset_connectedComponentIn (mem_range_self x) hs (mem_range_self y)⟩

/-- One fold over a continuum. The same compact connected subspace admits lifts
of maps from all compact Hausdorff continua with nested subcontinua. -/
theorem exists_extension [CompactSpace Y] [ConnectedSpace Y] [T2Space Y] (hf : Continuous f) :
    ∃ D ⊆ sheets f, IsCompact D ∧ IsConnected D ∧ (∀ y, ∃ t, (y, t) ∈ D) ∧
      ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [ConnectedSpace X] [T2Space X],
        HasNestedSubcontinua X → ∀ p : X → Y, Continuous p →
          ∃ r : X → unitInterval, Continuous r ∧ ∀ x, (p x, r x) ∈ D := by
  by_cases h : ∃ x, f x < -3
  · obtain ⟨x, hx⟩ := h
    have hx' : (x, 0) ∈ sheets f := .inl ⟨by dsimp; linarith, rfl⟩
    have hd := component_covers hf hx
    refine ⟨_, connectedComponentIn_subset _ (x, 0), ?_,
      isConnected_connectedComponentIn_iff.mpr hx', hd,
      fun _ _ _ _ _ hn _ hp ↦ lift_to_component hn hp hf hd⟩
    have : CompactSpace (sheets f) := isCompact_iff_compactSpace.mp (closed_sheets hf).isCompact
    rw [connectedComponentIn_eq_image hx']
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  push Not at h
  let i (y : Y) := (y, (1 : unitInterval))
  have hi : Continuous i := continuous_id.prodMk continuous_const
  refine ⟨range i, ?_, isCompact_range hi, isConnected_range hi, fun y ↦ ⟨1, mem_range_self y⟩,
    fun _ _ _ _ _ _ p _ ↦ ⟨fun _ ↦ 1, continuous_const, fun x ↦ mem_range_self (p x)⟩⟩
  rintro _ ⟨y, rfl⟩
  exact .inr (.inr ⟨h y, rfl⟩)

end TopologyByExample.UniversalHI
