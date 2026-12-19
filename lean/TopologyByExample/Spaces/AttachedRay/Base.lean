/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionHomologyComb
import all TopologyByExample.Theorems.ProjectionHomologyComb

/-!
# A ray with a pointed space attached at every natural number

Realize the union inside the product of the line with the pointed space. Clipping
the unused negative half of the line gives a retraction from the line construction.
Collapsing the spine and then projecting onto one branch gives a retraction onto
an arbitrary copy, constant everywhere else.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.AttachedRay

open IndependentProjection

variable {K : Type} [TopologicalSpace K] (b : K)

/-- The ray at height `b` together with the copies over the natural numbers. -/
abbrev Space (b : K) := {p : ℝ × K // 0 ≤ p.1 ∧ (p.2 = b ∨ ∃ n : ℕ, p.1 = n)}

/-- Include the copy over `n`. -/
def includeAt (n : ℕ) : C(K, Space b) where
  toFun x := ⟨(n, x), Nat.cast_nonneg _, Or.inr ⟨n, rfl⟩⟩
  continuous_toFun := by fun_prop

/-- Include the ray construction in the line construction. -/
def toLine : C(Space b, LineWedge b) where
  toFun p := ⟨p.val, p.property.2.imp_right fun ⟨n, hn⟩ ↦ ⟨n, hn.symm⟩⟩
  continuous_toFun := by fun_prop

/-- Clip the negative half of the spine to its origin. -/
def toRay : C(LineWedge b, Space b) where
  toFun p := ⟨(max 0 p.val.1, p.val.2), le_max_left _ _,
    p.property.imp_right fun ⟨n, hn⟩ ↦ ⟨n, by
      change max 0 p.val.1 = (n : ℝ)
      rw [← hn, max_eq_right (Nat.cast_nonneg _)]⟩⟩
  continuous_toFun := by fun_prop

theorem leftInverse : Function.LeftInverse (toRay b) (toLine b) :=
  fun p ↦ Subtype.ext (Prod.ext (max_eq_right p.property.1) rfl)

instance [PathConnectedSpace K] : PathConnectedSpace (Space b) := by
  have h (p : LineWedge b) : Joined (LineWedge.spine b 0) p := by
    have hs (s : ℝ) := (PathConnectedSpace.joined 0 s).map (LineWedge.continuous_spine b)
    rcases LineWedge.cases b p with ⟨s, rfl⟩ | ⟨n, x, rfl⟩
    · exact hs s
    · exact (hs n).trans ((PathConnectedSpace.joined b x).map (LineWedge.continuous_tooth b n))
  refine ⟨⟨includeAt b 0 b⟩, fun x y ↦ ?_⟩
  have hj := ((h (toLine b x)).symm.trans (h (toLine b y))).map (toRay b).continuous
  rwa [leftInverse b x, leftInverse b y] at hj

variable [T1Space K]

/-- Project onto a single copy, sending the rest to the attachment point. -/
def retractAt (n : ℕ) : C(Space b, K) :=
  (CountableWedge.retractC n).comp
    ((⟨LineWedge.collapse b, LineWedge.continuous_collapse b⟩ :
      C(LineWedge b, CountableWedge K b)).comp (toLine b))

theorem retractAt_includeAt (n : ℕ) : Function.LeftInverse (retractAt b n) (includeAt b n) := by
  intro x
  change CountableWedge.retract n (LineWedge.collapse b (LineWedge.tooth b n x)) = x
  rw [LineWedge.collapse_tooth, CountableWedge.retract_inc_same]

theorem retractAt_other (n : ℕ) (z : Space b) (hz : z.val.1 ≠ n) : retractAt b n z = b := by
  change CountableWedge.retract n (LineWedge.collapse b (toLine b z)) = b
  change (toLine b z).val.1 ≠ n at hz
  rcases LineWedge.cases b (toLine b z) with ⟨s, hs⟩ | ⟨m, x, hm⟩
  · rw [hs, LineWedge.collapse_spine, CountableWedge.retract_glue]
  · rw [hm] at hz ⊢
    rw [LineWedge.collapse_tooth, CountableWedge.retract_inc_ne (by
      rintro rfl
      exact hz rfl)]

end TopologyByExample.AttachedRay
