/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSquareAvoidance
public import TopologyByExample.Theorems.FixedPointArcBlend
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Relative approximation of a parameter square in coordinates

Avoid a segment on one closed set and preserve a map on another.
The original map must already avoid the segment on the intersection.
The new map can be required to be uniformly close in the maximum norm.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "V" => (Fin m → ℝ)

/-- Approximating a square off a compact subset of a line relative
to a closed set. -/
theorem relative_square_near (hm : 4 ≤ m) {v : V} {i : Fin m} (hv : v i = 0)
    {L : Set V} (hl : IsCompact L) (hsub : ∀ y ∈ L, ∃ s : ℝ, y = s • v)
    {A B : Set (I × I)} (ha : IsClosed A) (hb : IsClosed B)
    {f : I × I → V} (hf : Continuous f) (h : ∀ x ∈ A ∩ B, f x ∉ L)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ g : I × I → V, Continuous g ∧ EqOn g f B ∧ (∀ x ∈ A, g x ∉ L) ∧
      ∀ x, dist (g x) (f x) < ε := by
  have hc : A ∩ f ⁻¹' L ⊆ Bᶜ := fun x hx hx' ↦ h x ⟨hx.1, hx'⟩ hx.2
  obtain ⟨T, ht, hT, hcl⟩ := normal_exists_closure_subset
    (ha.inter (hl.isClosed.preimage hf)) hb.isOpen_compl hc
  have hk := (ha.inter ht.isClosed_compl).isCompact.image hf
  have hmiss : f '' (A ∩ Tᶜ) ⊆ Lᶜ := by
    rintro _ ⟨x, hx, rfl⟩ h'
    exact hx.2 (hT ⟨hx.1, h'⟩)
  obtain ⟨r, hr, hnear⟩ := hk.exists_cthickening_subset_open hl.isClosed.isOpen_compl hmiss
  obtain ⟨p, hp, hp', hline⟩ := approximate_square_off_line hm hv hf (lt_min hε hr)
  obtain ⟨β, h₀, h₁, hβ⟩ := exists_continuous_zero_one_of_isClosed hb isClosed_closure
    (disjoint_left.mpr fun _ h₁ h₂ ↦ hcl h₂ h₁)
  let α (x) : I := ⟨β x, hβ x⟩
  have hα : Continuous α := β.continuous.subtype_mk _
  let g (x) := arcBlend (α x) (f x) (p x)
  have hd (x) : dist (g x) (f x) < min ε r :=
    (arcBlend_left _ _ _).trans_lt ((dist_comm _ _).trans_lt (hp' x))
  refine ⟨g, continuous_arcBlend hα hf hp, fun x hx ↦ ?_, fun x hx ↦ ?_,
    fun x ↦ (lt_min_iff.mp (hd x)).1⟩
  · simp only [g, show α x = 0 from Subtype.ext (h₀ hx), arcBlend_zero]
  · by_cases h' : x ∈ T
    · simp only [g, show α x = 1 from Subtype.ext (h₁ (subset_closure h')), arcBlend_one]
      intro hpx
      obtain ⟨s, he⟩ := hsub _ hpx
      exact hline x s he
    exact hnear (mem_cthickening_of_dist_le _ _ _ _
      (mem_image_of_mem _ (show x ∈ A ∩ Tᶜ from ⟨hx, h'⟩)) (lt_min_iff.mp (hd x)).2.le)

end TopologyByExample.FixedPointIndex
