/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IrrationalSlope
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Fixed-point-free translations

Rational translations along the axis preserve both projections of the irrational-slope
space up to the same translation. Integer translations preserve the three classes
defining Tangora's topology. In each case translation by one has no fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample

namespace IrrationalSlope

private def shift (r : ℚ) (p : IrrationalSlope) : IrrationalSlope :=
  mk (p.x + r) p.y p.y_nonneg

private theorem continuous_shift (r : ℚ) : Continuous (shift r) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff.mpr fun p hp ↦ ?_
  obtain ⟨ε, hε, h⟩ := isOpen_iff.mp hU (shift r p) hp
  refine ⟨ε, hε, fun q hq ↦ h ?_⟩
  rcases hq with rfl | ⟨hy, i, hi⟩
  · exact mem_nhd_self _ _
  refine Or.inr ⟨hy, i, ?_⟩
  have he : ((shift r q).x : ℝ) - (shift r p).proj i = (q.x : ℝ) - p.proj i := by
    cases i <;> simp [proj, shift] <;> ring
  rwa [he]

/-- Translate the first coordinate by a rational number. -/
def translation (r : ℚ) : IrrationalSlope ≃ₜ IrrationalSlope where
  toFun := shift r
  invFun := shift (-r)
  left_inv p := ext (by simp [shift]) rfl
  right_inv p := ext (by simp [shift]) rfl
  continuous_toFun := continuous_shift r
  continuous_invFun := continuous_shift (-r)

/-- Translation by one moves every point of the irrational-slope space. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty IrrationalSlope := by
  intro h
  obtain ⟨p, hp⟩ := h.out (translation 1)
  have he : p.x + 1 = p.x := congrArg x hp
  linarith

end IrrationalSlope

namespace Tangora

private theorem add_int_dyadic {x : ℝ} (hx : x ∈ dyadic) (k : ℤ) : x + k ∈ dyadic := by
  obtain ⟨m, n, rfl⟩ := hx
  refine ⟨m + k * 2 ^ n, n, ?_⟩
  push_cast
  field_simp

private theorem add_int_rational {x : ℝ} (hx : x ∈ rational) (k : ℤ) : x + k ∈ rational := by
  obtain ⟨q, rfl⟩ := hx
  exact ⟨q + k, by push_cast; rfl⟩

private theorem add_int_other {x : ℝ} (hx : x ∈ other) (k : ℤ) : x + k ∈ other := by
  refine ⟨add_int_rational hx.1 k, fun h ↦ hx.2 ?_⟩
  simpa using add_int_dyadic h (-k)

private theorem add_int_core {x y : ℝ} (hy : y ∈ core x) (k : ℤ) :
    y + k ∈ core (x + k) := by
  rcases core_cases x with h | h | h
  · rw [core_of_dyadic h] at hy
    rw [core_of_dyadic (add_int_dyadic h k)]
    exact add_int_dyadic hy k
  · rw [core_of_other h] at hy
    rw [core_of_other (add_int_other h k)]
    exact add_int_other hy k
  · rw [core_of_irrational h] at hy
    have h' : x + k ∉ rational := fun ht ↦ h (by simpa using add_int_rational ht (-k))
    rw [core_of_irrational h']
    rcases hy with rfl | hy
    · exact mem_insert _ _
    exact Or.inr (add_int_rational hy k)

private def shift (k : ℤ) (p : Tangora) : Tangora := toReal.symm (toReal p + k)

private theorem continuous_shift (k : ℤ) : Continuous (shift k) := by
  refine continuous_iff_continuousAt.mpr fun p ↦ ?_
  refine ((nhds_basis p).tendsto_iff (nhds_basis (shift k p))).mpr ?_
  rintro U ⟨hp, hU⟩
  refine ⟨(fun x : ℝ ↦ x + k) ⁻¹' U, ⟨hp, hU.preimage (continuous_id.add continuous_const)⟩, ?_⟩
  exact fun _ h ↦ ⟨h.1, add_int_core h.2 k⟩

/-- Integer translation on Tangora's space. -/
def translation (k : ℤ) : Tangora ≃ₜ Tangora where
  toFun := shift k
  invFun := shift (-k)
  left_inv p := toReal.injective (by simp [shift])
  right_inv p := toReal.injective (by simp [shift])
  continuous_toFun := continuous_shift k
  continuous_invFun := continuous_shift (-k)

/-- Translation by one moves every point of Tangora's space. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty Tangora := by
  intro h
  obtain ⟨p, hp⟩ := h.out (translation 1)
  have he : toReal p + (↑(1 : ℤ) : ℝ) = toReal p := congrArg toReal hp
  simp at he

end Tangora

end TopologyByExample
