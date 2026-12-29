/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointArcSquare
import TopologyByExample.Theorems.FixedPointArcTracks
import Mathlib.Topology.UrysohnsLemma

/-!
# Shortening the tracks of a homotopy near stationary parameters

Consider a straight interpolation between two maps agreeing wherever
the first meets a protected segment. Outside the parameters where
the two maps are already close, keep the whole time interval. Ramp
the duration down to zero near the protected segment. A perturbation
of the square puts all nonconstant tracks off the segment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Metric Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "V" => (Fin m → ℝ)

/-- Approximate the desired endpoint by a homotopy keeping all
nonconstant tracks in a compact subset of the allowed region W
disjoint from the protected subset L of a line. -/
theorem relative_arc_tracks (hm : 4 ≤ m) {v : V} {i : Fin m} (hv : v i = 0)
    {L : Set V} (hl : IsCompact L) (hsub : ∀ y ∈ L, ∃ s : ℝ, y = s • v)
    {W : Set V} (ho : IsOpen W) {a c : I → V} (ha : Continuous a) (hc : Continuous c)
    (hfix : ∀ s, a s ∈ L → c s = a s)
    {τ : ℝ} (hτ : 0 < τ)
    (hgood : ∀ s, τ ≤ dist (a s) (c s) → ∀ t, arcBlend t (a s) (c s) ∈ W) :
    ∃ (J : I → I → V) (K : Set V), IsCompact K ∧ K ⊆ W ∩ Lᶜ ∧
      (Continuous fun p : I × I ↦ J p.1 p.2) ∧ (∀ s, J 0 s = a s) ∧
      (∀ s, (∀ t, J t s = a s) ∨ ∀ t, J t s ∈ K) ∧
      ∀ s, dist (J 1 s) (c s) < 2 * τ := by
  let f (p : I × I) := arcBlend p.1 (a p.2) (c p.2)
  have hf : Continuous f := by unfold f; fun_prop
  let S := {s | τ ≤ dist (a s) (c s)}
  let U := a ⁻¹' Lᶜ ∩ {s | ∀ t, f (t, s) ∈ W}
  have hs : IsClosed S := isClosed_le continuous_const (ha.dist hc)
  have hu : IsOpen U := (hl.isClosed.isOpen_compl.preimage ha).inter (isOpen_tracks hf ho)
  have hsu : S ⊆ U := by
    intro s h
    refine ⟨fun h' ↦ ?_, hgood s h⟩
    have hlt := hτ.trans_le h
    rw [hfix _ h', dist_self] at hlt
    exact hlt.false
  obtain ⟨D, hd, hsd, hdu⟩ := normal_exists_closure_subset hs hu hsu
  let A := (univ : Set I) ×ˢ closure D
  let B := ({0} : Set I) ×ˢ (univ : Set I)
  have hA : IsClosed A := isClosed_univ.prod isClosed_closure
  have hB : IsClosed B := isClosed_singleton.prod isClosed_univ
  have hAB : ∀ x ∈ A ∩ B, f x ∉ L := by
    rintro ⟨t, s⟩ ⟨h₁, h₂⟩
    obtain rfl : t = 0 := h₂.1
    rw [show f (0, s) = a s from arcBlend_zero _ _]
    exact (hdu h₁.2).1
  have hW : f '' A ⊆ W := by
    rintro _ ⟨p, h, rfl⟩
    exact (hdu h.2).2 _
  obtain ⟨r, hr, hnear⟩ := (hA.isCompact.image hf).exists_cthickening_subset_open ho hW
  obtain ⟨g, hg, heq, hmiss, hdist⟩ := relative_square_near hm hv hl hsub hA hB hf hAB
    (lt_min hτ hr)
  obtain ⟨β, h₀, h₁, hβ⟩ := exists_continuous_zero_one_of_isClosed hd.isClosed_compl hs
    (disjoint_left.mpr fun _ h h' ↦ h (hsd h'))
  let α (s : I) : I := ⟨β s, hβ s⟩
  let J (t s : I) := g (α s * t, s)
  have ht : Continuous fun p : I × I ↦ α p.2 * p.1 :=
    ((β.continuous.comp continuous_snd).mul
      (continuous_subtypeVal.comp continuous_fst)).subtype_mk _
  have hstart (s) : g (0, s) = a s :=
    (heq (show (0, s) ∈ B from ⟨rfl, mem_univ _⟩)).trans (arcBlend_zero _ _)
  refine ⟨J, g '' A, hA.isCompact.image hg, ?_, hg.comp (ht.prodMk continuous_snd),
    fun s ↦ ?_, fun s ↦ ?_, fun s ↦ ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨hnear (mem_cthickening_of_dist_le _ _ _ _
      (mem_image_of_mem _ hx) (lt_min_iff.mp (hdist x)).2.le), hmiss _ hx⟩
  · unfold J
    rw [mul_zero, hstart]
  · by_cases h : s ∈ D
    · exact Or.inr fun t ↦ mem_image_of_mem g
        (show (α s * t, s) ∈ A from ⟨mem_univ _, subset_closure h⟩)
    exact Or.inl fun t ↦ by unfold J; rw [show α s = 0 from Subtype.ext (h₀ h), zero_mul, hstart]
  · have h : dist (f (α s * 1, s)) (c s) < τ := by
      by_cases hs' : s ∈ S
      · simp only [f, show α s = 1 from Subtype.ext (h₁ hs'), mul_one,
          arcBlend_one, dist_self, hτ]
      exact (arcBlend_right _ _ _).trans_lt (lt_of_not_ge hs')
    exact (dist_triangle _ (f (α s * 1, s)) _).trans_lt
      ((add_lt_add (lt_min_iff.mp (hdist _)).1 h).trans_eq (two_mul τ).symm)

end TopologyByExample.FixedPointIndex
