/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianActions
import TopologyByExample.Theorems.StabilizerEvaluation
import TopologyByExample.Theorems.TinyBundle057
import Mathlib.Tactic.TypeStar

/-!
# Exchanging two branches by a homeomorphism

In a completely normal Artinian T₀ space any two points of one orbit can
be exchanged by an involution. Only points above the split between the
two branches need to move. A trivial stabilizer forces the whole
homeomorphism group to be abelian.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X] {x y w z : X}

private def branch (x y : X) : Set X :=
  {w | ∃ a : X, w ⤳ a ∧ x ⤳ a ∧ ¬ y ⤳ a}

private theorem mem_branch (hw : w ∈ branch x y) (hz : z ⤳ w) : z ∈ branch x y := by
  obtain ⟨a, ha, hx, hy⟩ := hw
  exact ⟨a, hz.trans ha, hx, hy⟩

variable [CompletelyNormalSpace X]

private theorem disjoint_branch (hw : w ∈ branch x y) : w ∉ branch y x := by
  obtain ⟨a, ha, hx, hy⟩ := hw
  rintro ⟨b, hb, hy', hx'⟩
  rcases SatQ.specializes_total ha hb with h | h
  · exact hx' (hx.trans h)
  exact hy (hy'.trans h)

private theorem boundary (hw : w ∈ branch x y) (hs : w ⤳ z) (hz : z ∉ branch x y) :
    x ⤳ z ∧ y ⤳ z := by
  obtain ⟨a, ha, hx, hy⟩ := hw
  rcases SatQ.specializes_total ha hs with h | h
  · exact ⟨hx.trans h, by_contra fun hn ↦ hz ⟨z, specializes_rfl, hx.trans h, hn⟩⟩
  exact (hz ⟨a, h, hx, hy⟩).elim

variable [ArtinianSpace X]

section T0

variable [T0Space X]

private theorem fix_common (e : X ≃ₜ X) (he : e x = y) (hx : x ⤳ z) (hy : y ⤳ z) :
    e z = z := by
  have hm : y ⤳ e z := he ▸ hx.map e.continuous
  rcases SatQ.specializes_total hm hy with h | h
  · exact (h.antisymm (reverse_specializes e z h)).eq
  have hh := reverse_specializes e.symm (e z) (by
    simpa only [Homeomorph.symm_apply_apply] using h)
  rw [e.symm_apply_apply] at hh
  exact (hh.antisymm h).eq

private theorem maps_branch (e : X ≃ₜ X) (he : e x = y) :
    MapsTo e (branch x y) (branch y x) := by
  rintro w ⟨a, ha, hx, hy⟩
  have hm : y ⤳ e a := he ▸ hx.map e.continuous
  refine ⟨e a, ha.map e.continuous, hm, fun hn ↦ hy ?_⟩
  rwa [← e.injective (fix_common e he hn hm)]

/-- Any two points in the same orbit of a completely normal Artinian T₀ space
can be exchanged by a homeomorphism whose square is the identity. -/
theorem involution_through (e : X ≃ₜ X) (x : X) :
    ∃ f : X ≃ₜ X, f x = e x ∧ Involutive f := by
  classical
  by_cases he : e x = x
  · exact ⟨Homeomorph.refl X, he.symm, fun _ ↦ rfl⟩
  let y := e x
  have hy : e x = y := rfl
  have hi : e.symm y = x := e.symm_apply_apply x
  have hx : x ∈ branch x y :=
    ⟨x, specializes_rfl, specializes_rfl,
      fun h ↦ he (h.antisymm (reverse_specializes e x h)).eq⟩
  let f (w : X) := if w ∈ branch x y then e w else
    if w ∈ branch y x then e.symm w else w
  have hu (w : X) (hw : w ∈ branch x y) : f w = e w := ite_eq_left hw
  have hv (w : X) (hw : w ∈ branch y x) : f w = e.symm w :=
    (ite_eq_right (disjoint_branch hw)).trans (ite_eq_left hw)
  have hc (w : X) (hw : w ∉ branch x y) (hw' : w ∉ branch y x) : f w = w :=
    (ite_eq_right hw).trans (ite_eq_right hw')
  have hinv : Involutive f := by
    intro w
    by_cases hw : w ∈ branch x y
    · rw [hu w hw, hv _ (maps_branch e hy hw), e.symm_apply_apply]
    by_cases hw' : w ∈ branch y x
    · rw [hv w hw', hu _ (maps_branch e.symm hi hw'), e.apply_symm_apply]
    rw [hc w hw hw', hc w hw hw']
  have hcont : Continuous f := by
    have hs (w z : X) (h : w ⤳ z) : f w ⤳ f z := by
      by_cases hu' : z ∈ branch x y
      · rw [hu z hu', hu w (mem_branch hu' h)]
        exact h.map e.continuous
      by_cases hv' : z ∈ branch y x
      · rw [hv z hv', hv w (mem_branch hv' h)]
        exact h.map e.symm.continuous
      rw [hc z hu' hv']
      by_cases hw : w ∈ branch x y
      · obtain ⟨h1, h2⟩ := boundary hw h hu'
        rw [hu w hw, ← fix_common e hy h1 h2]
        exact h.map e.continuous
      by_cases hw' : w ∈ branch y x
      · obtain ⟨h1, h2⟩ := boundary hw' h hv'
        rw [hv w hw', ← fix_common e.symm hi h1 h2]
        exact h.map e.symm.continuous
      rwa [hc w hw hw']
    have : AlexandrovDiscrete X := alexandrov
    exact continuous_def.mpr fun _ hU ↦ isOpen_iff_forall_specializes.mpr
      fun w z h hz ↦ (hs w z h).mem_open hU hz
  exact ⟨⟨⟨f, f, hinv, hinv⟩, hcont, hcont⟩, hu x hx, hinv⟩

end T0

/-- In a completely normal Artinian space a trivial point stabilizer forces
the homeomorphism group to be abelian. -/
theorem abelian_of_trivial_stabilizer
    (h : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    AbelianHomeomorphismGroup X := by
  by_cases ht : T0Space X
  · obtain ⟨x, hx⟩ := PointStabilizers.exists_injective_eval h
    have inv (e : X ≃ₜ X) : e.symm = e := by
      obtain ⟨f, hf, hi⟩ := involution_through e x
      obtain rfl := hx hf
      exact Homeomorph.ext fun y ↦ f.symm_apply_eq.mpr (hi y).symm
    constructor
    intro e d
    calc
      e.trans d = (e.trans d).symm := (inv _).symm
      _ = d.symm.trans e.symm := rfl
      _ = d.trans e := by rw [inv, inv]
  exact PointStabilizers.abelian_of_not_t0_of_trivial h ht

end TopologyByExample.ArtinianSpace
