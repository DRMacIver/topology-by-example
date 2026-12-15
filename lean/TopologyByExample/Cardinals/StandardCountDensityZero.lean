/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCountArens
public import TopologyByExample.Spaces.AppertSpace
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The density-zero ideal dominates Baire space

Use the rate of convergence to zero on a cofinal family of density-zero
sets. An interval of relative length about one over the square of n
forces a lower bound on the corresponding threshold. Moving such intervals
to the right allows the threshold functions to dominate any given sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter CardinalCharacteristics

/-- The cofinality of the ideal of asymptotic density zero, ordered by inclusion. -/
def densityZeroCof : Cardinal.{0} := Order.cof {A : Set ℕ // IsDensityZero A}

theorem densityZeroCof_le_continuum : densityZeroCof ≤ 𝔠 := by
  refine (Order.cof_le_cardinalMk _).trans ((mk_subtype_le _).trans_eq ?_)
  simp [two_power_aleph0]

namespace Blocks

variable (m : ℕ → ℕ)

private def start (n : ℕ) : ℕ := (n + 1) ^ 2 * m n

private def blocks : Set ℕ := ⋃ n, Ico (start m n) (start m n + m n)

private theorem count_le (hm : Monotone m) {M n : ℕ}
    (h : ∀ i, start m i ≤ M → i ≤ n) :
    countBelow (blocks m) M ≤ (n + 1) * m n := by
  let e (p : ℕ × ℕ) := start m p.1 + p.2
  have hf := (finite_Iio (n + 1)).prod (finite_Iio (m n))
  have hs : blocks m ∩ Iio M ⊆ e '' (Iio (n + 1) ×ˢ Iio (m n)) := by
    rintro x ⟨hx, hM⟩
    obtain ⟨i, hi, hj⟩ := mem_iUnion.mp hx
    have hn := h i (hi.trans (le_of_lt hM))
    refine ⟨(i, x - start m i), ⟨Nat.lt_succ_of_le hn, ?_⟩, Nat.add_sub_of_le hi⟩
    exact lt_of_lt_of_le (by omega) (hm hn)
  apply (ncard_le_ncard hs (hf.image e)).trans
  exact (ncard_image_le hf).trans_eq (by rw [ncard_prod, ncard_Iio_nat, ncard_Iio_nat])

private theorem zero (hm : Monotone m) (hp : ∀ n, 0 < m n) :
    IsDensityZero (blocks m) := by
  apply tendsto_order.mpr
  constructor
  · intro b hb
    exact Eventually.of_forall fun _ ↦ hb.trans_le (by positivity)
  intro b hb
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hb
  filter_upwards [eventually_ge_atTop (start m N)] with M hM
  have hf : {n | start m n ≤ M}.Finite := by
    refine (finite_Iic M).subset fun n hn ↦ ?_
    have h : n ≤ (n + 1) ^ 2 := by nlinarith
    exact (h.trans (Nat.le_mul_of_pos_right _ (hp n))).trans hn
  obtain ⟨n, hn, h⟩ := hf.isCompact.exists_isGreatest ⟨N, hM⟩
  have hNn : N ≤ n := h hM
  have hcount := count_le m hm (M := M) (n := n) (fun i hi ↦ h hi)
  have hprod : countBelow (blocks m) M * (N + 1) ≤ M := by
    refine (Nat.mul_le_mul hcount (Nat.add_le_add_right hNn 1)).trans (le_trans ?_ hn)
    unfold start
    exact le_of_eq (by ring)
  have hpN := hp N
  have hpos : 0 < M := lt_of_lt_of_le (by unfold start; positivity) hM
  refine lt_of_le_of_lt ?_ hN
  rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  exact_mod_cast hprod

private theorem count_ge (n : ℕ) :
    m n ≤ countBelow (blocks m) (start m n + m n) := by
  have hs : Ico (start m n) (start m n + m n) ⊆ blocks m ∩ Iio (start m n + m n) :=
    fun _ h ↦ ⟨mem_iUnion.mpr ⟨n, h⟩, h.2⟩
  simpa [countBelow] using ncard_le_ncard hs ((finite_Iio _).inter_of_right _)

end Blocks

open Blocks

theorem dominating_le_densityZeroCof : dominatingNumber ≤ densityZeroCof := by
  rw [densityZeroCof, Order.le_cof_iff]
  intro F hF
  have h (A : F) (n : ℕ) := A.val.property.eventually_lt_const
    (show (0 : ℝ) < 1 / (((n : ℝ) + 1) ^ 2 + 1) by positivity)
  choose f hf using fun A n ↦ eventually_atTop.mp (h A n)
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) mk_range_le
  intro g
  let m (n : ℕ) := (Finset.range (n + 1)).sup g + 1
  have hm : Monotone m := fun _ _ h ↦ Nat.succ_le_succ
    (Finset.sup_mono (Finset.range_mono (Nat.succ_le_succ h)))
  have hp (n : ℕ) : 0 < m n := Nat.succ_pos _
  obtain ⟨A, ha, hsub⟩ := hF ⟨blocks m, Blocks.zero m hm hp⟩
  let a : F := ⟨A, ha⟩
  refine ⟨_, mem_range_self a, Eventually.of_forall fun n ↦ ?_⟩
  have hgn : g n ≤ m n :=
    (Finset.le_sup (f := g) (Finset.mem_range.mpr (Nat.lt_succ_self n))).trans
      (Nat.le_succ _)
  by_contra hn
  let M := start m n + m n
  have hl := (count_ge m n).trans (countBelow_mono hsub M)
  have hm' : m n ≤ M := Nat.le_add_left _ _
  have hM : 0 < M := (hp n).trans_le hm'
  have hh := hf a n M (le_trans (le_of_not_ge hn) (hgn.trans hm'))
  rw [div_lt_div_iff₀ (by positivity) (by positivity), one_mul] at hh
  have hh' : countBelow A.val M * ((n + 1) ^ 2 + 1) < M := by exact_mod_cast hh
  apply hh'.not_ge
  refine le_trans ?_ (Nat.mul_le_mul_right _ hl)
  unfold M start
  exact le_of_eq (by ring)

theorem aleph_one_le_densityZeroCof : ℵ₁ ≤ densityZeroCof :=
  aleph_one_le_iff.mpr (aleph0_lt_boundingNumber.trans_le
    (boundingNumber_le_dominatingNumber.trans dominating_le_densityZeroCof))

assert_standard_axioms dominating_le_densityZeroCof
assert_standard_axioms densityZeroCof_le_continuum

end TopologyByExample.Cardinals.Standard
