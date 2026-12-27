/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerNegative
public import TopologyByExample.Theorems.HomologyIsoProperties
public import TopologyByExample.Theorems.CupOneDetection
import TopologyByExample.Spaces.CWPowerParity
import all TopologyByExample.Spaces.CWPowerTrace
import all TopologyByExample.Theorems.Consolidated.ComplexPlane

/-!
# Fixed points from the homology type of the suspended projective plane

The suspended cup-one square identifies the parity of the two integral
multipliers. A comparison to the suspension of the complex projective
plane suffices, as the detecting operation transfers. The Lefschetz
number is odd for every self-map of the source.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWPower

open ComplexPlane

attribute [local instance] plane_t2 plane_compact plane_path

variable {X : Type} [TopologicalSpace X] {p : C(X, Negative)}

private theorem tr_scalar (f : C(X, X)) (n : ℕ)
    (e : SingularHomology ℚ X n ≃ₗ[ℚ] ℚ) (a : ℤ)
    (h : (singularHomologyMap ℚ f n).hom = a • LinearMap.id) : tr f n = (a : ℚ) := by
  have : Module.Finite ℚ (SingularHomology ℚ X n) := Module.Finite.equiv e.symm
  rw [tr, h, map_zsmul, LinearMap.trace_id, e.finrank_eq, Module.finrank_self, Nat.cast_one,
    zsmul_eq_mul, mul_one]

variable (h : HomologyIso ℚ p) (b : HomologyIso ℤ p) (c : HomologyIso F p)

include h

/-- The nonconstant terms in the Lefschetz sum are in degrees three and five. -/
theorem number_of_negative [PathConnectedSpace X] (f : C(X, X)) :
    Lefschetz.number f = 1 - tr f 3 - tr f 5 := by
  have hv (n : ℕ) (hn : n ≠ 0) (h₃ : n ≠ 3) (h₅ : n ≠ 5) :
      Subsingleton (SingularHomology ℚ X n) := by
    have := vanish ℚ n hn h₃ h₅
    exact (h.equiv n).toEquiv.subsingleton
  rw [Lefschetz.number_eq_sum f 5 (fun n hn ↦ hv n (by omega) (by omega) (by omega))]
  change (∑ n ∈ Finset.range (5 + 1), (-1 : ℚ) ^ n * tr f n) = _
  rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_one, trace_zero_degree,
    trace_vanish f 1 (hv 1 (by decide) (by decide) (by decide)),
    trace_vanish f 2 (hv 2 (by decide) (by decide) (by decide)),
    trace_vanish f 4 (hv 4 (by decide) (by decide) (by decide))]
  ring

include b c

/-- The Lefschetz number is an odd integer, using the cup-one square on the source. -/
theorem odd_of_negative (f : C(X, X)) :
    ∃ k : ℤ, Lefschetz.number f = 1 - 2 * (k : ℚ) := by
  have := negative_simply
  have := b.pathConnected_iff.mpr inferInstance
  have fr := b.torsionFree_iff.mpr negative_free
  obtain ⟨r, hr⟩ := exists_scalar f 3 ((b.equiv 3).trans (negativeThird ℤ))
  obtain ⟨s, hs⟩ := exists_scalar f 5 ((b.equiv 5).trans (negativeFifth ℤ))
  obtain ⟨hr₂, hrℚ⟩ := parity_succ f 2 r hr fr
  obtain ⟨hs₂, hsℚ⟩ := parity_succ f 4 s hs fr
  have d := sq_detect_of_map p (c 3).1 (c 5).2 (suspension_iff plane_square)
  obtain ⟨a, ha, hn⟩ := exists_detected ((c.equiv 3).trans (negativeThird F))
  have e : (s : F) = 0 ↔ (r : F) = 0 := by
    rw [← exact_pull_iff f (sq a) (sq_closed a ha) (mt (d a ha).mp hn) s hs₂, pull_sq,
      d _ (by simp [ha]), exact_pull_iff f a ha hn r hr₂]
  have he : Even (r + s) := by
    rw [← ZMod.intCast_eq_zero_iff_even, Int.cast_add]
    exact (show ∀ x y : F, (y = 0 ↔ x = 0) → x + y = 0 by decide) _ _ e
  obtain ⟨k, hk⟩ := he
  refine ⟨k, ?_⟩
  rw [number_of_negative h, tr_scalar f 3 ((h.equiv 3).trans (negativeThird ℚ)) r hrℚ,
    tr_scalar f 5 ((h.equiv 5).trans (negativeFifth ℚ)) s hsℚ]
  have he' : (r : ℚ) + s = k + (k : ℚ) := by exact_mod_cast hk
  linarith

/-- A comparison to the suspended complex projective plane forces
every self-map of the source to have nonzero Lefschetz number. -/
theorem trace_of_negative (f : C(X, X)) : Lefschetz.number f ≠ 0 := by
  obtain ⟨k, hk⟩ := odd_of_negative h b c f
  rw [hk]
  intro hz
  have : 1 - 2 * k = 0 := by exact_mod_cast hz
  omega

/-- The compact CW source of such a comparison has the fixed-point property. -/
theorem fixed_of_negative [CompactSpace X] [CWComplexSpace X] : FixedPointProperty X :=
  ⟨fun f hf ↦ Lefschetz.lefschetz ⟨f, hf⟩ (trace_of_negative h b c _)⟩

end TopologyByExample.CWPower
