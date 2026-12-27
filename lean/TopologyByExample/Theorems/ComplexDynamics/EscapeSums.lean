/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.EscapeParabolas
public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphs
public import TopologyByExample.Theorems.ComplexDynamics.RightBranch
import TopologyByExample.Theorems.ComplexDynamics.QuadraticPeriodicParameters

/-!
# Split maps from the escaping pairs to the twice-punctured plane

Each sum of two successive iterates has a continuous section. Every earlier sum
takes values in the right half-plane on the image of this section. This allows
us to prescribe finitely many images of a loop independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function Set

namespace TopologyByExample

/-- Reading two consecutive terms gives a point of the twice-punctured plane. -/
def escapeSum (n : ℕ) : C(↥(quadraticFilledJuliaGraphᶜ), TwoPunctures.Space) where
  toFun x := ⟨(quadraticMap x.val.1)^[n] x.val.2 + (quadraticMap x.val.1)^[n+1] x.val.2, by
    rw [iterate_succ_apply']
    exact sum_mem_twoPunctures (fun h ↦ x.property ((iterate_mem_boundedOrbitSet_iff n).mp h))⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    have hc : Continuous (fun x : ↥(quadraticFilledJuliaGraphᶜ) ↦ x.val.1) :=
      continuous_subtypeVal.fst
    have hz : Continuous (fun x : ↥(quadraticFilledJuliaGraphᶜ) ↦ x.val.2) :=
      continuous_subtypeVal.snd
    exact (continuous_iterate_quadraticMap hc hz n).add
      (continuous_iterate_quadraticMap hc hz (n + 1))

open EscapeParabola

/-- To realise a prescribed sum at time `n`, first realise the sum at a large
positive real point, then take `n` successive preimages. -/
def escapeSumSection (n : ℕ) : C(TwoPunctures.Space, ↥(quadraticFilledJuliaGraphᶜ)) where
  toFun p :=
    let c := parameter p.val (radius p.val)
    ⟨(c, (quadraticRightBranch c)^[n] (radius p.val)), by
      intro h
      have ht := (iterate_mem_boundedOrbitSet_iff (f := quadraticMap c) n).mpr
        (show (quadraticRightBranch c)^[n] (radius p.val) ∈ filledJuliaSet c from h)
      rw [iterate_quadraticMap_rightBranch c _ le_rfl, Nat.sub_self, iterate_zero_apply] at ht
      refine escapes p.property ?_ ht
      rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos (radius_pos _)]⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    have hr := Complex.continuous_ofReal.comp continuous_radius
    exact continuous_parameter_radius.prodMk (continuous_iterate_quadraticRightBranch
      continuous_parameter_radius hr (fun p ↦ (parameter_re_neg p.val).le)
      (fun p ↦ radius_pos p.val) n)

/-- These are strict sections, giving actual retracts. -/
theorem leftInverse_escapeSum (n : ℕ) : LeftInverse (escapeSum n) (escapeSumSection n) := by
  intro p
  let c := parameter p.val (radius p.val)
  let z := (quadraticRightBranch c)^[n] (radius p.val)
  apply Subtype.ext
  change (quadraticMap c)^[n] z + (quadraticMap c)^[n+1] z = p.val
  rw [iterate_succ_apply', show (quadraticMap c)^[n] z = radius p.val from
    (rightInverse_quadraticRightBranch c).iterate n _]
  exact sum_eq p.val _

/-- Each of the earlier sums takes values in a contractible half-plane. -/
theorem escapeSumSection_re_pos {i n : ℕ} (hin : i < n) (p : TwoPunctures.Space) :
    0 < (escapeSum i (escapeSumSection n p)).val.re := by
  let c := parameter p.val (radius p.val)
  let z := (quadraticRightBranch c)^[n] (radius p.val)
  have hp (k : ℕ) (hk : k ≤ n) : 0 < ((quadraticMap c)^[k] z).re := by
    unfold z
    rw [iterate_quadraticMap_rightBranch c _ hk]
    exact re_pos_iterate_quadraticRightBranch (parameter_re_neg p.val).le (radius_pos _) _
  exact add_pos (hp i hin.le) (hp (i + 1) hin)

/-- Section followed by an earlier projection is nullhomotopic. -/
theorem escapeSum_homotopic_const {i n : ℕ} (hin : i < n) :
    ((escapeSum i).comp (escapeSumSection n)).Homotopic
      (ContinuousMap.const _ TwoPunctures.base) :=
  TwoPunctures.homotopic_const_of_re_pos _ (escapeSumSection_re_pos hin)

end TopologyByExample
