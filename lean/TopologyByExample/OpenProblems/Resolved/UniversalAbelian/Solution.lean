/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniversalAbelian.NormExtension
public import TopologyByExample.OpenProblems.Resolved.UniversalAbelian.Length
public import TopologyByExample.OpenProblems.Resolved.UniversalAbelian.Seminorms
public import TopologyByExample.OpenProblems.Resolved.UniversalAbelian.Countable
public import TopologyByExample.Cardinals.Inequalities
import Mathlib.SetTheory.Cardinal.Finsupp
import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Universal abelian groups under cardinal arithmetic hypotheses

For an uncountable cardinal κ with 2^λ ≤ κ for all λ < κ, the group on
tagged generators has size at most κ. Its completion realizes each
continuous seminorm on an abelian group of weight at most κ. One
coordinate per basic neighbourhood now gives Shkarin's positive cases
of TBE-OP-0325 and TBE-OP-0455.

The cardinal estimates adapt MetricNodes by Claude Opus 5.6 (Anthropic's
AI model) under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.UniversalAbelian

open Cardinal hiding univ

variable {I : Type} [LinearOrder I] {κ : Cardinal.{0}}

private theorem small_words (i : I) : #(Words I i) ≤ max #(Iic i) ℵ₀ := by
  classical
  let f (x : Words I i) : Iic i →₀ ℤ := x.val.subtypeDomain (· ≤ i)
  have : Nonempty (Iic i) := ⟨⟨i, le_rfl⟩⟩
  rw [← mk_int, ← mk_finsupp_of_infinite']
  apply mk_le_of_injective (f := f)
  intro x y h
  apply Subtype.ext
  ext j
  by_cases hj : j ≤ i
  · exact DFunLike.congr_fun h ⟨j, hj⟩
  · have hz (v : Words I i) : v.val j = 0 := by
      by_contra hn
      exact hj (v.property j (Finsupp.mem_support_iff.mpr hn))
    exact (hz x).trans (hz y).symm

private theorem small_group (hk : ℵ₀ < κ) (hc : ∀ c, ℵ₀ ≤ c → c < κ → 2 ^ c ≤ κ)
    (hI : #I = κ) (hi : ∀ i : I, #(Iic i) < κ) : #(span I) ≤ κ := by
  have hb (i : I) : #(Words I i → ℝ) ≤ κ := by
    rw [mk_arrow, mk_real, lift_id, lift_id]
    refine (power_le_power_left continuum_pos.ne' (small_words i)).trans ?_
    rw [← two_power_aleph0, ← power_mul, aleph0_mul_eq (le_max_right _ _)]
    exact hc _ (le_max_right ..) (max_lt (hi i) hk)
  have ht : #(Tag I) ≤ κ := by
    rw [Tag, mk_sigma]
    exact (sum_le_mk_mul_iSup _).trans ((mul_le_mul' hI.le (ciSup_le' hb)).trans_eq
      (mul_eq_self hk.le))
  have : Nonempty I := mk_ne_zero_iff.mp (hI.trans_ne (aleph0_pos.trans hk).ne')
  have : Nonempty (Tag I) := ⟨⟨Classical.arbitrary I, 0⟩⟩
  apply le_trans (mk_subtype_le _)
  rw [mk_finsupp_of_infinite']
  exact max_le ht (mk_le_aleph0.trans hk.le)

/-- A universal abelian group at every uncountable weight κ with 2^λ ≤ κ for λ < κ. -/
theorem universal_large (hk : ℵ₀ < κ) (hc : ∀ c, ℵ₀ ≤ c → c < κ → 2 ^ c ≤ κ) :
    UniversalAt κ := by
  let I := κ.ord.ToType
  have hI : #I = κ := mk_ord_toType _
  have : NoMaxOrder I := Cardinal.noMaxOrder hk.le
  have hi (i : I) : #(Iic i) < κ := by
    obtain ⟨j, hj⟩ := exists_gt i
    exact (mk_le_mk_of_subset (Iic_subset_Iio.mpr hj)).trans_lt
      ((mk_Iio_lt j (by simp [I])).trans_eq hI)
  let : SeminormedAddCommGroup (span I) := (length I).toSeminormedAddCommGroup
  obtain ⟨B, _, hw, hu⟩ := extend hk.le hI (span I) (small_group hk hc hI hi)
    fun p ↦ ⟨branchMap p, length_branch p⟩
  exact universal hk B hw hu

/-- CH gives a universal Hausdorff abelian topological group of weight ℵ₁. -/
theorem op325 (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    TopologicalGroups.ArhangelskiiUniversalAbelianGroupWeightAlephOne := by
  apply universal_large aleph0_lt_aleph_one
  intro c h₁ h₂
  rw [le_antisymm (lt_aleph_one_iff.mp h₂) h₁, two_power_aleph0, hc]

/-- Under GCH every infinite weight admits a universal abelian topological group. -/
theorem op455 (h : Cardinals.GCH.{0}) :
    ArhangelskiiTkachenkoGroups1.At5210UniversalAbelianGroupEveryInfiniteWeight := by
  intro κ hκ
  rcases hκ.eq_or_lt with hκ | hκ
  · subst κ
    exact countable_case
  have hc (c : Cardinal.{0}) (h₁ : ℵ₀ ≤ c) (h₂ : c < κ) : 2 ^ c ≤ κ := by
    rw [h c h₁]
    exact Order.succ_le_of_lt h₂
  obtain ⟨G, _, _, hg, ht, hw, hu⟩ := universal_large hκ hc
  exact ⟨G, _, _, hg, ht, hw.le, hu⟩

assert_standard_axioms op325
assert_standard_axioms op455

end TopologyByExample.OpenProblems.Resolved.UniversalAbelian
