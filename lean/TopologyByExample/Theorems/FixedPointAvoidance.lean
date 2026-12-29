/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopy
import Mathlib.Topology.Order.Compact

/-!
# Avoiding a prescribed map by a small isotopy

To add one compact set to the region of avoidance, correct the target by the
inverse of the existing homeomorphism and compose the next isotopy on the right.
The displacement of the correction can be chosen smaller than the old gap.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {E : Type*} [MetricSpace E] {K L : Set E}

/-- A map with no fixed points on a compact set has a positive minimum displacement
there, or the set is empty and any positive lower bound will do. -/
theorem displacement_gap (hK : IsCompact K) {f : E → E} (hf : Continuous f)
    (hm : ∀ x ∈ K, f x ≠ x) : ∃ a > 0, ∀ x ∈ K, a ≤ dist (f x) x := by
  rcases K.eq_empty_or_nonempty with rfl | hn
  · exact ⟨1, zero_lt_one, fun _ hx ↦ hx.elim⟩
  obtain ⟨x, hx, h⟩ := hK.exists_isMinOn hn (hf.dist continuous_id).continuousOn
  exact ⟨_, dist_pos.mpr (hm x hx), fun _ hy ↦ h hy⟩

/-- On `K`, an arbitrarily small isotopy supported in any given open neighbourhood
can end everywhere distinct from any prescribed continuous map. -/
@[expose] def IsotopyAvoidable (K : Set E) : Prop :=
  ∀ ⦃U : Set E⦄, IsOpen U → K ⊆ U → ∀ ⦃f : E → E⦄, Continuous f →
    ∀ ⦃ε : ℝ⦄, 0 < ε → ∃ H : Isotopy E, (∀ t x, x ∉ U → H.map t x = x) ∧
      (∀ t x, dist (H.map t x) x < ε) ∧ ∀ x ∈ K, H.map 1 x ≠ f x

theorem IsotopyAvoidable.empty : IsotopyAvoidable (∅ : Set E) := by
  intro U _ _ f _ ε hε
  refine ⟨.refl E, fun _ _ _ ↦ rfl, fun _ x ↦ ?_, fun _ hx ↦ hx.elim⟩
  exact (dist_self x).trans_lt hε

theorem IsotopyAvoidable.union (h : IsotopyAvoidable K) (h' : IsotopyAvoidable L)
    (hK : IsCompact K) : IsotopyAvoidable (K ∪ L) := by
  intro U hU hs f hf ε hε
  obtain ⟨H, hsH, hdH, hmH⟩ := h hU (subset_union_left.trans hs) hf (half_pos hε)
  let g := (H.map 1).symm ∘ f
  have hg : Continuous g := (H.map 1).symm.continuous.comp hf
  have hm (x) (hx : x ∈ K) : g x ≠ x := fun he ↦
    hmH x hx ((H.map 1).symm_apply_eq.mp he).symm
  obtain ⟨a, ha, hgap⟩ := displacement_gap hK hg hm
  obtain ⟨G, hsG, hdG, hmG⟩ := h' hU (subset_union_right.trans hs) hg
    (lt_min ha (half_pos hε))
  refine ⟨G.trans H, fun t x hx ↦ ?_, fun t x ↦ ?_, fun x hx he ↦ ?_⟩
  · change H.map t (G.map t x) = x
    rw [hsG t x hx, hsH t x hx]
  · exact (dist_triangle _ (G.map t x) _).trans_lt
      ((add_lt_add (hdH t _) (lt_min_iff.mp (hdG t x)).2).trans_eq (add_halves ε))
  · have hge : G.map 1 x = g x := (H.map 1).eq_symm_apply.mpr he
    rcases hx with hx | hx
    · have hd := (lt_min_iff.mp (hdG 1 x)).1
      rw [hge] at hd
      exact hd.not_ge (hgap x hx)
    · exact hmG x hx hge

theorem IsotopyAvoidable.biUnion {ι : Type*} (s : Finset ι) {K : ι → Set E}
    (hc : ∀ i ∈ s, IsCompact (K i)) (h : ∀ i ∈ s, IsotopyAvoidable (K i)) :
    IsotopyAvoidable (⋃ i ∈ s, K i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty]
    exact .empty
  | @insert i s _ ih =>
    rw [Finset.set_biUnion_insert]
    exact (h i (Finset.mem_insert_self ..)).union
      (ih (fun j hj ↦ hc j (Finset.mem_insert_of_mem hj))
        (fun j hj ↦ h j (Finset.mem_insert_of_mem hj))) (hc i (Finset.mem_insert_self ..))

end TopologyByExample.FixedPointIndex
