/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationContacts.Regular
import Mathlib.Tactic.Abel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# One choice of offset for all the crossings

Combine finitely many open dense conditions to handle every local model
near a compact set. The regularity condition survives translations in both charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.StationContacts

variable {X : Type*} {F G : V → X} {x y : V} {K : Set V}

/-- An affine germ where the three equal-station equations are independent. -/
def Regular (F G : V → X) (x : V) : Prop :=
  ∃ (A : V →ₗ[ℝ] V) (b : V), Injective (test A) ∧
    ∀ᶠ z in 𝓝 x, F z = G (A z + b)

private def works (F G : V → X) (U : Set V) (z : V) : Prop :=
  ∀ w, F z = G w → offset z w ∈ U → Regular F G z

private theorem local_choice (hg : Injective G) (hx : Modeled F G x) :
    ∃ U : Set V, IsOpen U ∧ Dense U ∧ ∀ᶠ z in 𝓝 x, works F G U z := by
  obtain ⟨H, hc, hr, he⟩ := hx
  obtain ⟨U, ho, hd, hu⟩ := generic_offset hc hr
  refine ⟨U, ho, hd, ?_⟩
  filter_upwards [he.eventually_nhds] with z hz
  intro w hw hm
  have eq := hg (hw.symm.trans hz.self_of_nhds)
  rw [eq] at hm
  obtain ⟨A, b, ha, hb⟩ := hu z hm
  exact ⟨A, b, ha, hz.mp (hb.mono fun p h h' ↦ h'.trans (congrArg G h))⟩

/-- A single open dense set of offsets gives regular germs throughout
a neighbourhood of a compact set admitting local affine rules. -/
theorem choose_offset (hg : Injective G) (hk : IsCompact K)
    (hs : ∀ p ∈ K, Modeled F G p) :
    ∃ U W : Set V, IsOpen U ∧ Dense U ∧ IsOpen W ∧ K ⊆ W ∧
      ∀ z ∈ W, ∀ w, F z = G w → offset z w ∈ U → Regular F G z := by
  refine hk.induction_on ?_ ?_ ?_ ?_
  · exact ⟨univ, ∅, isOpen_univ, dense_univ, isOpen_empty, subset_rfl, fun _ h ↦ h.elim⟩
  · rintro _ _ h ⟨U, W, ho, hd, hw, ha, hb⟩
    exact ⟨U, W, ho, hd, hw, h.trans ha, hb⟩
  · rintro _ _ ⟨U, W, ho, hd, hw, ha, hb⟩ ⟨U', W', ho', hd', hw', ha', hb'⟩
    refine ⟨U ∩ U', W ∪ W', ho.inter ho', hd.inter_of_isOpen_left hd' ho, hw.union hw',
      union_subset_union ha ha', fun z hz w h hm ↦ ?_⟩
    exact hz.elim (fun h' ↦ hb z h' w h hm.1) (fun h' ↦ hb' z h' w h hm.2)
  intro x hx
  obtain ⟨U, ho, hd, hu⟩ := local_choice hg (hs x hx)
  obtain ⟨W, hw, hw', hx'⟩ := _root_.mem_nhds_iff.mp hu
  exact ⟨W, mem_nhdsWithin_of_mem_nhds (hw'.mem_nhds hx'),
    U, W, ho, hd, hw', subset_rfl, fun _ h ↦ hw h⟩

/-- Translating both charts near a contact leaves the linear part unchanged. -/
theorem Regular.translate (hg : Injective G) {P Q : V ≃ₜ V} {u v : V}
    (hp : ∀ᶠ z in 𝓝 x, P z = z + u) (hq : ∀ᶠ z in 𝓝 y, Q z = z + v)
    (he : F (P x) = G (Q y)) (h : Regular F G (P x)) :
    Regular (F ∘ P) (G ∘ Q) x := by
  obtain ⟨A, b, ha, hb⟩ := h
  let c := A u + b - v
  have he' := hg (hb.self_of_nhds.symm.trans he)
  rw [hp.self_of_nhds, hq.self_of_nhds, map_add] at he'
  have ht : Tendsto (fun z ↦ A z + c) (𝓝 x) (𝓝 y) := by
    have h' : A x + c = y := by
      unfold c
      rw [← add_sub_assoc, ← add_assoc, he', add_sub_cancel_right]
    rw [← h']
    exact (A.continuous_of_finiteDimensional.add continuous_const).continuousAt
  refine ⟨A, c, ha, ?_⟩
  filter_upwards [P.continuous.continuousAt.eventually hb, hp, ht.eventually hq]
    with z hz hpz hqz
  rw [comp_apply, hz, comp_apply, hqz, hpz, map_add]
  congr 1
  unfold c
  abel

assert_standard_axioms choose_offset

end TopologyByExample.FixedPointIndex.StationContacts
