/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Detection
import all TopologyByExample.Spaces.PsiBranches
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# The λ property as cofinite first-difference selection

A threshold in each row of first differences is the cofinite version
of the internal selection test. It characterizes λ-sets, by repeating
each centre infinitely often and taking a limsup of cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149

variable {T : Set Bits}

open PiNat

/-- The internal test with tails of levels is equivalent to the
λ property of the labels. -/
theorem lambda_iff_thresholds :
    LambdaSet T ↔ ∀ y : ℕ → T, ∃ b : ℕ → ℕ,
      ∀ x : T, {n | x.val ≠ (y n).val ∧ b n ≤ firstDiff x.val (y n).val}.Finite := by
  constructor
  · intro hl y
    obtain ⟨U, ho, he⟩ := (hl _ (countable_range y)).eq_iInter_nat
    let V (n : ℕ) := (⋂ i ∈ Iic n, U i) \ (y '' Iic n \ {y n})
    have hv (n) : IsOpen (V n) :=
      ((finite_Iic n).isOpen_biInter fun i _ ↦ ho i).sdiff
        (((finite_Iic n).image y).sdiff.isClosed)
    have hy (n) : y n ∈ V n :=
      ⟨mem_iInter₂.mpr fun i _ ↦ mem_iInter.mp (he.subset (mem_range_self n)) i,
        fun h ↦ h.2 (mem_singleton _)⟩
    choose b hb using fun n ↦ (branches.eventually_codes (hv n) (hy n)).exists
    refine ⟨b, fun x ↦ ?_⟩
    have hmem (n) (hn : x.val ≠ (y n).val) (hk : b n ≤ firstDiff x.val (y n).val) :
        x ∈ V n := hb n x (branches.code_eq ((mem_cylinder_iff_le_firstDiff hn _).mpr hk))
    by_cases hx : x ∈ range y
    · obtain ⟨i, hi⟩ := hx
      refine (finite_Iio i).subset ?_
      rintro n ⟨hn, hk⟩
      exact show n < i from lt_of_not_ge fun h ↦ (hmem n hn hk).2
        ⟨⟨i, h, hi⟩, fun h' ↦ hn (congrArg Subtype.val (mem_singleton_iff.mp h'))⟩
    have hx' : x ∉ ⋂ i, U i := fun h ↦ hx (he.symm.subset h)
    obtain ⟨i, hi⟩ := not_forall.mp (mt mem_iInter.mpr hx')
    refine (finite_Iio i).subset ?_
    rintro n ⟨hn, hk⟩
    exact show n < i from lt_of_not_ge fun h ↦ hi (mem_iInter₂.mp (hmem n hn hk).1 i h)
  intro h S hc
  rcases S.eq_empty_or_nonempty with rfl | hs
  · exact isOpen_empty.isGδ
  obtain ⟨z, rfl⟩ := hc.exists_eq_range hs
  let y (n : ℕ) := z n.unpair.1
  obtain ⟨b, hb⟩ := h y
  let V (n : ℕ) := (Subtype.val : T → Bits) ⁻¹' cylinder (y n).val (b n)
  have hv (n) : IsOpen (V n) :=
    (isOpen_cylinder (fun _ ↦ Bool) _ _).preimage continuous_subtypeVal
  have he : range z = ⋂ j, ⋃ n ≥ j, V n := by
    ext x
    constructor
    · rintro ⟨i, rfl⟩
      refine mem_iInter.mpr fun j ↦ mem_iUnion₂.mpr ⟨Nat.pair i j, Nat.right_le_pair _ _, ?_⟩
      simpa only [V, y, mem_preimage, Nat.unpair_pair] using
        self_mem_cylinder (z i).val (b (Nat.pair i j))
    intro hx
    by_contra hn
    obtain ⟨N, hN⟩ := (hb x).bddAbove
    obtain ⟨n, hlt, hm⟩ := mem_iUnion₂.mp (mem_iInter.mp hx (N + 1))
    have hne : x.val ≠ (y n).val := fun h ↦ hn ⟨_, Subtype.ext h.symm⟩
    exact (Nat.not_succ_le_self N) (hlt.trans (hN (a := n)
      ⟨hne, (mem_cylinder_iff_le_firstDiff hne _).mp hm⟩))
  rw [he]
  exact IsGδ.iInter_of_isOpen fun _ ↦ isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ hv n

/-- On a λ-set every sequence of prescribed levels can be thinned
just by taking sufficiently late tails. -/
theorem selectsDepartures_of_lambda (hl : LambdaSet T) : SelectsDepartures T := by
  intro y L hi
  obtain ⟨b, hb⟩ := lambda_iff_thresholds.mp hl y
  refine ⟨fun n ↦ L n \ Iio (b n), fun n ↦ ⟨sdiff_subset, (hi n).sdiff (finite_Iio _)⟩,
    fun x ↦ (hb x).subset ?_⟩
  exact fun _ h ↦ ⟨h.1, le_of_not_gt h.2.2⟩

end TopologyByExample.Alpha.Branch
