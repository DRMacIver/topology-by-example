/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSquareBoxes

/-!
# Tracks between arcs outside the endpoint boxes

Interpolate directly between the two maps in coordinates. Modify
the square on the middle interval while preserving the initial and
final maps and all stationary tracks on the two end intervals.
The entire moving part then lies in a compact subset of the patch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {F : Set (Space n)} {r : ℝ}

/-- Join two maps of the interval by a homotopy keeping the
end intervals fixed and all middle tracks in the open patch. -/
theorem box_tracks (hn : 2 ≤ n) (hf : F.Finite) (hr : 0 < r) (hr' : r < 1 / 4)
    (hF : ∀ x ∈ F, r < dist x (0, 0, 0) ∧ r < dist x (1, 0, 0))
    {a b : I → Space n} (ha : Continuous a) (hb : Continuous b) {s t : I} (hst : s < t)
    (hfix : EqOn a b (Iic s ∪ Ici t))
    (hO : ∀ u ∈ Icc s t, a u ∈ boxPatch F r ∧ b u ∈ boxPatch F r) :
    ∃ J : I → I → Space n, (Continuous fun p : I × I ↦ J p.1 p.2) ∧
      (∀ u, J 0 u = a u) ∧ (∀ u, J 1 u = b u) ∧
      (∀ u ∈ Iic s ∪ Ici t, ∀ τ, J τ u = a u) ∧
      ∀ u ∈ Icc s t, ∀ τ, J τ u ∈ boxPatch F r := by
  let A : Set (I × I) := univ ×ˢ Icc s t
  let Q : Set (I × I) := Prod.fst ⁻¹' {0, 1} ∪ Prod.snd ⁻¹' (Iic s ∪ Ici t)
  have hA : IsClosed A := isClosed_univ.prod isClosed_Icc
  have h₀ : IsClosed ({0, 1} : Set I) := ((finite_singleton (1 : I)).insert 0).isClosed
  have hQ : IsClosed Q := (h₀.preimage continuous_fst).union
    ((isClosed_Iic.union isClosed_Ici).preimage continuous_snd)
  have hcover : A ∪ Q = univ := by
    have h : Iic s ∪ (Icc s t ∪ Ici t) = univ := by
      rw [Icc_union_Ici_eq_Ici hst.le, Iic_union_Ici]
    apply eq_univ_of_forall
    intro p
    have h' : p.2 ∈ Iic s ∪ (Icc s t ∪ Ici t) := h.symm ▸ mem_univ _
    rcases h' with hl | hm | hr
    · exact Or.inr (Or.inr (Or.inl hl))
    · exact Or.inl ⟨mem_univ _, hm⟩
    exact Or.inr (Or.inr (Or.inr hr))
  let u (p : I × I) := arcBlend p.1 (a p.2) (b p.2)
  have hu : Continuous u := by unfold u; fun_prop
  have h : MapsTo u (A ∩ Q) (boxPatch F r) := by
    rintro ⟨τ, v⟩ ⟨h₁, h₂⟩
    obtain ⟨hl, hr⟩ := hO v h₁.2
    rcases h₂ with h₂ | h₂
    · change τ ∈ ({0, 1} : Set I) at h₂
      rcases h₂ with h₂ | h₂
      · simpa [u, show τ = 0 from h₂] using hl
      simpa [u, show τ = 1 from h₂] using hr
    have heq := hfix (show v ∈ Iic s ∪ Ici t from h₂)
    simpa [u, ← heq] using hl
  obtain ⟨g, hg, heq, hmove⟩ := square_boxes hn hf hr hr' hF hA hQ hcover hu h
  refine ⟨fun τ v ↦ g (τ, v), hg, fun v ↦ ?_, fun v ↦ ?_, fun v hv τ ↦ ?_,
    fun v hv τ ↦ hmove (show (τ, v) ∈ A from ⟨mem_univ _, hv⟩)⟩
  · exact (heq (show (0, v) ∈ Q from Or.inl (Or.inl rfl))).trans (arcBlend_zero _ _)
  · exact (heq (show (1, v) ∈ Q from Or.inl (Or.inr rfl))).trans (arcBlend_one _ _)
  change g (τ, v) = a v
  rw [heq (show (τ, v) ∈ Q from Or.inr hv)]
  simp [u, ← hfix hv]

end TopologyByExample.FixedPointIndex.ChartStrip
