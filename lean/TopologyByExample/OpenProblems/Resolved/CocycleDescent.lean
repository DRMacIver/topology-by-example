/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LocalCocycle
import Mathlib.Tactic

/-!
# Descent of local cocycles along maps with connected fibres

Let `p` be a closed map onto a compact Hausdorff space `X` with connected fibres. If a local
cocycle of the total space is trivial over a neighbourhood of every point of `X` and `X` is
acyclic, then the cocycle is trivial.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Cocycle

variable {A : Type} [AddCommGroup A] {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]

/-- A neighbourhood of a fibre of a closed map contains the preimage of a neighbourhood. -/
theorem exists_nhds_preimage_subset {p : Z → X} (hcl : IsClosedMap p) {x : X}
    {G : Set Z} (hG : IsOpen G) (h : p ⁻¹' {x} ⊆ G) : ∃ O ∈ 𝓝 x, p ⁻¹' O ⊆ G := by
  refine ⟨(p '' Gᶜ)ᶜ, (hcl _ hG.isClosed_compl).isOpen_compl.mem_nhds ?_, fun w hw ↦ ?_⟩
  · rintro ⟨w, hw, hwx⟩
    exact hw (h hwx)
  · by_contra h'
    exact hw ⟨w, h', rfl⟩

/-- Two trivializations of a cocycle over neighbourhoods of a point differ by a constant over a
smaller neighbourhood. -/
theorem exists_nhds_sub_eq {p : Z → X} (hcl : IsClosedMap p) (hs : Function.Surjective p)
    {c : Z → Z → A} {x : X} (hconn : IsPreconnected (p ⁻¹' {x})) {V W : Set X} (hV : V ∈ 𝓝 x)
    (hW : W ∈ 𝓝 x) {β γ : Z → A} (hβ : ∀ w ∈ p ⁻¹' V, BoundsAt β c w)
    (hγ : ∀ w ∈ p ⁻¹' W, BoundsAt γ c w) :
    ∃ O ∈ 𝓝 x, ∀ w ∈ p ⁻¹' O, ∀ w' ∈ p ⁻¹' O, γ w - β w = γ w' - β w' := by
  have hloc : ∀ w ∈ p ⁻¹' {x}, ∀ᶠ y in 𝓝 w, γ y - β y = γ w - β w := by
    intro w hw
    have hw' : p w = x := hw
    filter_upwards [(hβ w (by rw [mem_preimage, hw']; exact mem_of_mem_nhds hV)).eventually,
      (hγ w (by rw [mem_preimage, hw']; exact mem_of_mem_nhds hW)).eventually] with y h1 h2
    rw [h1, sub_eq_sub_iff_add_eq_add] at h2
    rw [sub_eq_sub_iff_add_eq_add, ← h2, add_comm]
  obtain ⟨w₀, hw₀⟩ := hs x
  obtain ⟨O, hO, h⟩ := exists_nhds_preimage_subset hcl
    (isOpen_interior (s := {w | γ w - β w = γ w₀ - β w₀})) fun w hw ↦ by
      rw [mem_interior_iff_mem_nhds]
      have h1 := eq_of_locally hconn (fun y hy ↦ (hloc y hy).filter_mono nhdsWithin_le_nhds) hw hw₀
      filter_upwards [hloc w hw] with y hy
      exact hy.trans h1
  exact ⟨O, hO, fun w hw w' hw' ↦ (interior_subset (h hw)).trans (interior_subset (h hw')).symm⟩

/-- Descent of cocycles along closed maps with connected fibres. -/
theorem exists_boundsAt_of_descent [CompactSpace X] [T2Space X] {p : Z → X} (hp : Continuous p)
    (hcl : IsClosedMap p) (hs : Function.Surjective p) (hconn : ∀ x, IsPreconnected (p ⁻¹' {x}))
    (hX : Acyclic A X) {c : Z → Z → A}
    (hβ : ∀ x, ∃ V ∈ 𝓝 x, ∃ β : Z → A, ∀ w ∈ p ⁻¹' V, BoundsAt β c w) :
    ∃ b : Z → A, ∀ w, BoundsAt b c w := by
  choose V hV β hβ using hβ
  choose V' hV' hV'c hV'V using fun x ↦
    exists_mem_nhds_isClosed_subset (interior_mem_nhds.2 (hV x))
  obtain ⟨J, hJ⟩ := isCompact_univ.elim_nhds_subcover V' fun x _ ↦ hV' x
  have hκ : ∀ x, ∃ k ∈ J, x ∈ V' k := fun x ↦ by simpa using hJ.2 (mem_univ x)
  choose κ hκJ hκV using hκ
  choose s hs using hs
  -- near a point all chosen trivializations differ by constants
  have hO : ∀ x, ∃ O ∈ 𝓝 x, ∀ y ∈ O, ∀ w ∈ p ⁻¹' O, ∀ w' ∈ p ⁻¹' O,
      β (κ y) w - β x w = β (κ y) w' - β x w' := by
    intro x
    have h : ∀ k ∈ J, ∃ O ∈ 𝓝 x, ∀ y ∈ O, y ∈ V' k → ∀ w ∈ p ⁻¹' O, ∀ w' ∈ p ⁻¹' O,
        β k w - β x w = β k w' - β x w' := by
      intro k _
      by_cases hx : x ∈ V' k
      · obtain ⟨O, hO, h⟩ := exists_nhds_sub_eq hcl (fun x ↦ ⟨s x, hs x⟩) (hconn x) (hV x)
          (mem_interior_iff_mem_nhds.1 (hV'V k hx)) (hβ x) (hβ k)
        exact ⟨O, hO, fun _ _ _ ↦ h⟩
      · exact ⟨(V' k)ᶜ, (hV'c k).isOpen_compl.mem_nhds hx, fun y hy h ↦ (hy h).elim⟩
    choose! O hO h using h
    refine ⟨⋂ k ∈ J, O k, (Filter.biInter_finset_mem J).2 hO, fun y hy w hw w' hw' ↦ ?_⟩
    have hk := hκJ y
    exact h _ hk y (mem_iInter₂.1 hy _ hk) (hκV y) w (mem_iInter₂.1 hw _ hk) w'
      (mem_iInter₂.1 hw' _ hk)
  choose O hO hOβ using hO
  let c' : X → X → A := fun y z ↦ β (κ y) (s z) - β (κ y) (s y)
  have hc' : ∀ x, ∀ y ∈ O x, ∀ z ∈ O x, c' y z = β x (s z) - β x (s y) := fun x y hy z hz ↦ by
    have := hOβ x y hy (s z) (by rwa [mem_preimage, hs]) (s y) (by rwa [mem_preimage, hs])
    rw [sub_eq_sub_iff_add_eq_add] at this
    rw [sub_eq_sub_iff_add_eq_add, this, add_comm]
  obtain ⟨b, hb⟩ := hX c' fun x ↦ ⟨O x, hO x, fun y hy z hz w hw ↦ by
    rw [hc' x y hy z hz, hc' x z hz w hw, hc' x y hy w hw]
    abel⟩
  refine ⟨fun w ↦ b (p w) + (β (κ (p w)) w - β (κ (p w)) (s (p w))), fun w ↦ ?_⟩
  obtain ⟨U, hU, hbU⟩ := hb (p w)
  obtain ⟨T, hT, hbT⟩ := hβ (p w) w (mem_preimage.2 (mem_of_mem_nhds (hV (p w))))
  have h : ∀ y ∈ p ⁻¹' O (p w), β (κ (p y)) y - β (κ (p y)) (s (p y)) =
      β (p w) y - β (p w) (s (p y)) := fun y hy ↦ by
    have := hOβ (p w) (p y) hy y hy (s (p y)) (by rwa [mem_preimage, hs])
    rwa [sub_eq_sub_iff_sub_eq_sub] at this
  refine ⟨T ∩ p ⁻¹' (U ∩ O (p w)), inter_mem hT (hp.continuousAt (inter_mem hU (hO _))),
    fun y hy z hz ↦ ?_⟩
  have h1 := hbU _ hy.2.1 _ hz.2.1
  rw [hc' (p w) _ hy.2.2 _ hz.2.2] at h1
  beta_reduce
  rw [h y hy.2.2, h z hz.2.2, hbT y hy.1 z hz.1, eq_add_of_sub_eq h1.symm]
  abel

end TopologyByExample.OpenProblems.Resolved.Cocycle
