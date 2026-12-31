/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Numbering

/-!
# Charts from a cyclic fan

Compact sectors with common centre are glued along consecutive rays.
The angular parameter lies in a half-open interval for purposes of
uniqueness. A second factor keeps track of arbitrary transverse coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

variable {L Y X : Type} [TopologicalSpace Y] [TopologicalSpace X]

/-- The cones on the edges of a polygon, parametrized by a transverse factor. -/
structure Fan (N : Numbering L) (f : L → I → I → Y → X) : Prop where
  /-- Each sector is continuous. -/
  cont : ∀ i, Continuous fun a : I × I × Y ↦ f i a.1 a.2.1 a.2.2
  /-- The sectors meet at their common centre. -/
  tip : ∀ i j s t y, f i 0 s y = f j 0 t y
  /-- The final ray of every sector agrees with the first ray of the next. -/
  seam : ∀ i r y, f i r 1 y = f (N.next i) r 0 y
  /-- These identifications account for all coincidences. -/
  separate : ∀ i j r u s t y z, s < 1 → t < 1 → f i r s y = f j u t z →
    r = u ∧ y = z ∧ (r ≠ 0 → i = j ∧ s = t)

namespace Fan

variable {N : Numbering L} {f : L → I → I → Y → X}

/-- The whole image of the finite family of sectors. -/
def region (f : L → I → I → Y → X) : Set X := {x | ∃ i r s y, f i r s y = x}

theorem regular (h : Fan N f) (i : L) (r s : I) (y : Y) :
    ∃ j t, t < 1 ∧ N.polar i r s = N.polar j r t ∧ f i r s y = f j r t y := by
  rcases lt_or_eq_of_le (show s ≤ 1 from s.property.2) with hs | rfl
  · exact ⟨i, s, hs, rfl, rfl⟩
  exact ⟨N.next i, 0, zero_lt_one, N.polar_step i r, h.seam i r y⟩

theorem fibres (h : Fan N f) (i j : L) (r u s t : I) (y z : Y) :
    (N.polar i r s, y) = (N.polar j u t, z) ↔ f i r s y = f j u t z := by
  obtain ⟨k, a, ha, hp, hf⟩ := h.regular i r s y
  obtain ⟨l, b, hb, hq, hg⟩ := h.regular j u t z
  rw [hp, hq, hf, hg, Prod.mk.injEq]
  constructor
  · rintro ⟨he, rfl⟩
    obtain ⟨rfl, hw⟩ := N.polar_inj ha hb he
    by_cases hr : r = 0
    · subst r; exact h.tip _ _ _ _ _
    obtain ⟨rfl, rfl⟩ := hw hr
    rfl
  intro he
  obtain ⟨rfl, rfl, hw⟩ := h.separate _ _ _ _ _ _ _ _ ha hb he
  refine ⟨?_, rfl⟩
  by_cases hr : r = 0
  · subst r; rw [N.polar_zero, N.polar_zero]
  obtain ⟨rfl, rfl⟩ := hw hr
  rfl

variable [TopologicalSpace L] [DiscreteTopology L] [Finite L] [CompactSpace Y]
  [T2Space Y] [T2Space X]

theorem chart (h : Fan N f) {k : ℕ} (i : L) (r s : I) (y : Y) (hr : r < 1)
    (hy : Chart k y) (hx : region f ∈ 𝓝 (f i r s y)) : Chart (2 + k) (f i r s y) := by
  let K := L × I × I × Y
  let u : C(K, ℂ × Y) := ⟨fun a ↦ (N.polar a.1 a.2.1 a.2.2.1, a.2.2.2),
    continuous_prod_of_discrete_left.mpr fun l ↦ by
      simp only [Numbering.polar, Numbering.coord]
      fun_prop⟩
  let v : C(K, X) := ⟨fun a ↦ f a.1 a.2.1 a.2.2.1 a.2.2.2,
    continuous_prod_of_discrete_left.mpr h.cont⟩
  have hu : range u ∈ 𝓝 (u (i, r, s, y)) := by
    have hopen : IsOpen {p : ℂ × Y | ‖p.1‖ < 1} := isOpen_lt continuous_fst.norm continuous_const
    refine mem_of_superset (hopen.mem_nhds ?_) ?_
    · change ‖N.polar i r s‖ < 1
      rw [N.norm_polar]
      exact hr
    rintro ⟨z, b⟩ hz
    obtain ⟨l, p, q, he⟩ := N.polar_surj (z := z) hz
    exact ⟨(l, p, q, b), Prod.ext he rfl⟩
  have hv : range v ∈ 𝓝 (v (i, r, s, y)) := by
    apply mem_of_superset hx
    rintro _ ⟨l, p, q, b, rfl⟩
    exact ⟨(l, p, q, b), rfl⟩
  exact Chart.transport u v (fun a b ↦ h.fibres _ _ _ _ _ _ _ _) (i, r, s, y) hu hv
    (Chart.product (Chart.complex _) hy)

end Fan

end TopologyByExample.CWOctagon
