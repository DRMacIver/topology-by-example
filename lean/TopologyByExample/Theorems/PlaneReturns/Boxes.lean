/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Grid
public import TopologyByExample.Theorems.FixedPointBoxCompression
public import TopologyByExample.Theorems.FixedPointAlexander
import TopologyByExample.Theorems.FixedPointDense
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A small isotopy on a disjoint family of open cubes

Compress the designated compact parts of the cubes into a dense
open set. Extend the small homeomorphism by an Alexander isotopy
inside the ambient ball.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
variable {K U : Set Space} {p : Space} {R δ r : ℝ}

/-- An open set on which arbitrarily prescribed dense open targets can
be reached from each compact subset within the displacement allowance. -/
def Movable (p : Space) (R δ : ℝ) (U : Set Space) : Prop :=
  ∀ ⦃K T : Set Space⦄, IsCompact K → K ⊆ U → IsOpen T → Dense T →
    ∃ H ∈ Isotopy.supportedIn (ball p R), (∀ t x, dist (H.map t x) x < δ) ∧
      MapsTo (H.map 1) K T

private theorem box {T : Set Space} (hr : 0 < r) (hk : IsCompact K) (hs : K ⊆ ball p r)
    (ho : IsOpen T) (hd : Dense T) :
    ∃ g : Space ≃ₜ Space, (∀ x ∉ ball p r, g x = x) ∧ MapsTo g K T := by
  obtain ⟨e, he, -, h⟩ := unit_chart_box IsOpenEmbedding.id p hr
  rw [image_id] at h
  rw [← h] at hs ⊢
  exact move_chart_to_dense he hk hs ho hd

private theorem boxes (s : Finset Space) (hr : 0 < r) (hR : 0 < R) (hr' : r < δ / 2)
    (hu : ∀ z ∈ s, ball z r ⊆ ball p R)
    (hs : (s : Set Space).PairwiseDisjoint (fun z ↦ ball z r)) :
    Movable p R δ (⋃ z ∈ s, ball z r) := by
  intro K T hk h ht hd
  let W (z : s) := ball z.val r
  have hw : K ⊆ ⋃ z, W z := by
    intro x hx
    obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (h hx)
    exact mem_iUnion.mpr ⟨⟨z, hz⟩, hx⟩
  have hdis (z w : s) (hne : z ≠ w) : Disjoint (W z) (W w) :=
    hs z.property w.property (fun e ↦ hne (Subtype.ext e))
  have hc := compact_piece_of_disjoint_cover hk (W := W) (fun _ ↦ isOpen_ball) hdis hw
  choose g hg hg' using fun z ↦ box hr (hc z) inter_subset_right ht hd
  obtain ⟨G, hG, he⟩ := combine_supported hdis hg Finset.univ
  obtain ⟨H, hH, h₁, hh⟩ := Isotopy.alexander_controlled (p := p) (φ := G) hR
    (fun x hx ↦ hG x fun z _ hz ↦ hx (hu _ z.property hz))
  refine ⟨H, hH, hh _ (fun x ↦ ?_), ?_⟩
  · by_cases hx : ∃ z, x ∈ W z
    · obtain ⟨z, hz⟩ := hx
      have hz' : G x ∈ W z := by
        rw [he z (Finset.mem_univ _) x hz]
        exact (image_of_supported (g z) (hg z)).le (mem_image_of_mem _ hz)
      have hb := dist_triangle_right (G x) x z.val
      exact hb.trans_lt (by linarith [mem_ball.mp hz, mem_ball.mp hz'])
    rw [hG x (fun z _ h ↦ hx ⟨z, h⟩), dist_self]
    linarith
  rw [h₁]
  intro x hx
  obtain ⟨z, hz⟩ := mem_iUnion.mp (hw hx)
  rw [he z (Finset.mem_univ _) x hz]
  exact hg' z ⟨hx, hz⟩

theorem movable_grid (hk : IsCompact K) (hR : 0 < R) (hs : K ⊆ ball p R)
    (hd : 0 < δ) {B : Set ℝ} (hb : B.Finite) :
    ∃ (A : Set ℝ) (U : Set Space), A.Finite ∧ Disjoint A B ∧ IsOpen U ∧
      Movable p R δ U ∧ ∀ x ∈ K, x ∉ U → ∃ i, x i ∈ A := by
  obtain ⟨A, s, r, hA, hd, hr, hr', hu, h, hx⟩ :=
    fresh_grid hk isOpen_ball hs hb (half_pos hd)
  exact ⟨_, _, hA, hd, isOpen_biUnion fun _ _ ↦ isOpen_ball, boxes s hr hR hr' hu h, hx⟩

end TopologyByExample.FixedPointIndex.PlaneReturns
