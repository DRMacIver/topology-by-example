/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.Spaces.SorgenfreyLine

/-!
# TBE-OP-4413: The inverse of a bounded subset in a paratopological group need not be bounded

We disprove `ArhangelskiiTkachenkoGroups2.InverseOfBoundedSetParatopologicalGroupBounded`
(Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, 2008, Open Problem 6.10.2,
p. 406): if `B` is a functionally bounded subset of a Tychonoff paratopological group `G`, its
set of inverses `B⁻¹` need not be bounded in `G`.

## Counterexample

Take `G` to be the Sorgenfrey line `ℝₗ` under addition (which is a Tychonoff paratopological
group) and `B = {0} ∪ {1 / (n + 1) | n : ℕ}`. Because `1 / (n + 1) → 0` from the right in `ℝₗ`,
`B` is compact and hence functionally bounded. However, `-B = {0} ∪ {-1 / (n + 1) | n : ℕ}` is
unbounded: the partition of `ℝₗ` into the open sets `(-∞, -1)`, `[0, ∞)`, and
`[-1 / (n + 1), -1 / (n + 2))` (`n : ℕ`) supports a locally constant (hence continuous) function
`f : ℝₗ → ℝ` taking value `n` on `[-1 / (n + 1), -1 / (n + 2))`, so `f (-1 / (n + 1)) = n` is
unbounded on `-B`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4413

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.SorgenfreyLine
open Set Filter Topology

/-- The additive group of `ℝₗ` presented as a multiplicative `Group`. -/
@[instance_reducible]
def sorgAddGroup : Group ℝₗ :=
  (inferInstance : Group (Multiplicative ℝₗ))

lemma isParatopologicalGroup_sorg : @IsParatopologicalGroup ℝₗ sorgAddGroup _ := by
  change Continuous (fun p : ℝₗ × ℝₗ ↦ p.1 + p.2)
  exact continuous_add

/-- The convergent sequence `{0} ∪ {1 / (n + 1) | n : ℕ}` in `ℝₗ`. -/
def seqSet : Set ℝₗ :=
  {0} ∪ range (fun n : ℕ ↦ (1 : ℝₗ) / (n + 1))

lemma isCompact_seqSet : IsCompact seqSet := by
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_
  have h0cov : (0 : ℝₗ) ∈ ⋃ i, U i := hcov (Or.inl rfl)
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp h0cov
  obtain ⟨y, hy0, hyU⟩ := (nhds_basis_Ico (0 : ℝₗ)).mem_iff.mp ((hUo i₀).mem_nhds hi₀)
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hy0
  have hcover_idx : ∀ k : Fin N, ∃ i : ι, (1 : ℝₗ) / (k.val + 1) ∈ U i := fun k ↦
    mem_iUnion.mp (hcov (Or.inr ⟨k.val, rfl⟩))
  choose idx hidx using hcover_idx
  classical
  refine ⟨insert i₀ (Finset.univ.image idx), fun x hx ↦ ?_⟩
  rcases hx with rfl | ⟨n, rfl⟩
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  · by_cases hlt : n < N
    · refine mem_iUnion₂.mpr ⟨idx ⟨n, hlt⟩,
        Finset.mem_insert_of_mem (Finset.mem_image_of_mem idx (Finset.mem_univ _)), hidx ⟨n, hlt⟩⟩
    · refine mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hyU ⟨by positivity, ?_⟩⟩
      have hle : (N : ℝₗ) + 1 ≤ (n : ℝₗ) + 1 := by
        have : N + 1 ≤ n + 1 := by omega
        exact_mod_cast this
      exact lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) hle) hN

lemma isBounded_seqSet : IsBoundedSubset seqSet := by
  intro f
  have hc : IsCompact (f '' seqSet) := isCompact_seqSet.image f.continuous
  obtain ⟨M, hM⟩ := hc.isBounded.subset_closedBall (0 : ℝ)
  refine ⟨M, fun x hx ↦ ?_⟩
  have hmem : f x ∈ Metric.closedBall (0 : ℝ) M := hM ⟨x, hx, rfl⟩
  simpa [Metric.mem_closedBall, Real.dist_eq] using hmem

/-- The `n`-th half-open interval `[-1 / (n + 1), -1 / (n + 2))` in `ℝₗ`. -/
def stepInterval (n : ℕ) : Set ℝₗ :=
  Ico (-(1 : ℝₗ) / (n + 1)) (-(1 : ℝₗ) / (n + 2))

lemma stepInterval_disjoint {m n : ℕ} (hmn : m ≠ n) :
    Disjoint (stepInterval m) (stepInterval n) := by
  wlog hlt : m < n generalizing m n
  · exact (this hmn.symm (lt_of_le_of_ne (Nat.le_of_not_lt hlt) hmn.symm)).symm
  rw [Set.disjoint_left]
  intro x hxm hxn
  have hnat : m + 2 ≤ n + 1 := by omega
  have hle : (m : ℝₗ) + 2 ≤ (n : ℝₗ) + 1 := by exact_mod_cast hnat
  have hinv : (1 : ℝₗ) / ((n : ℝₗ) + 1) ≤ (1 : ℝₗ) / ((m : ℝₗ) + 2) :=
    one_div_le_one_div_of_le (by positivity) hle
  have hneg : -(1 : ℝₗ) / ((m : ℝₗ) + 2) ≤ -(1 : ℝₗ) / ((n : ℝₗ) + 1) := by
    simpa [neg_div] using neg_le_neg hinv
  exact not_lt_of_ge (hneg.trans hxn.1) hxm.2

/-- A locally constant function on `ℝₗ` taking value `n` on `[-1 / (n + 1), -1 / (n + 2))`. -/
def witnessFun (x : ℝₗ) : ℝ := by
  classical
  exact if h : ∃ n : ℕ, x ∈ stepInterval n then (Nat.find h : ℝ) else 0

lemma witnessFun_eq_of_mem {n : ℕ} {x : ℝₗ} (hx : x ∈ stepInterval n) :
    witnessFun x = (n : ℝ) := by
  classical
  have hex : ∃ k : ℕ, x ∈ stepInterval k := ⟨n, hx⟩
  simp only [witnessFun, dite_eq_left hex]
  congr 1
  by_contra hne
  exact Set.disjoint_left.mp (stepInterval_disjoint hne) (Nat.find_spec hex) hx

lemma witnessFun_eq_zero_of_lt_neg_one {x : ℝₗ} (hx : x < (-1 : ℝₗ)) : witnessFun x = 0 := by
  classical
  have hnot : ¬ ∃ n : ℕ, x ∈ stepInterval n := by
    rintro ⟨n, hn⟩
    have h1 : (1 : ℝₗ) / ((n : ℝₗ) + 1) ≤ 1 := by
      rw [div_le_one (by positivity)]
      have : (1 : ℝₗ) ≤ (n : ℝₗ) + 1 := by
        have : 1 ≤ n + 1 := Nat.le_add_left 1 n
        exact_mod_cast this
      exact this
    have hle : (-1 : ℝₗ) ≤ -(1 : ℝₗ) / ((n : ℝₗ) + 1) := by
      simpa [neg_div] using neg_le_neg h1
    exact not_lt_of_ge (hle.trans hn.1) hx
  simp only [witnessFun, dite_eq_right hnot]

lemma witnessFun_eq_zero_of_nonneg {x : ℝₗ} (hx : (0 : ℝₗ) ≤ x) : witnessFun x = 0 := by
  classical
  have hnot : ¬ ∃ n : ℕ, x ∈ stepInterval n := by
    rintro ⟨n, hn⟩
    have hneg : -(1 : ℝₗ) / ((n : ℝₗ) + 2) < 0 := by
      have hpos : (0 : ℝₗ) < (1 : ℝₗ) / ((n : ℝₗ) + 2) := by positivity
      simpa [neg_div] using neg_lt_zero.mpr hpos
    exact not_lt_of_ge hx (lt_trans hn.2 hneg)
  simp only [witnessFun, dite_eq_right hnot]

lemma continuous_witnessFun : Continuous witnessFun := by
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hlt : x < (-1 : ℝₗ)
  · have hopen : IsOpen (Iio (-1 : ℝₗ)) :=
      SorgenfreyLine.isOpen_iff.mpr fun y hy ↦ ⟨-1, hy, fun _ hz ↦ hz.2⟩
    have heq : witnessFun =ᶠ[𝓝 x] fun _ ↦ (0 : ℝ) :=
      Filter.eventually_of_mem (hopen.mem_nhds hlt) fun y hy ↦ witnessFun_eq_zero_of_lt_neg_one hy
    exact continuousAt_const.congr heq.symm
  · by_cases hnn : (0 : ℝₗ) ≤ x
    · have heq : witnessFun =ᶠ[𝓝 x] fun _ ↦ (0 : ℝ) :=
        Filter.eventually_of_mem ((isOpen_Ici (0 : ℝₗ)).mem_nhds hnn) fun y hy ↦
          witnessFun_eq_zero_of_nonneg hy
      exact continuousAt_const.congr heq.symm
    · have hge : (-1 : ℝₗ) ≤ x := le_of_not_gt hlt
      have hneg : x < (0 : ℝₗ) := lt_of_not_ge hnn
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt (neg_pos.mpr hneg)
      have hex : ∃ n : ℕ, x < -(1 : ℝₗ) / ((n : ℝₗ) + 2) := by
        refine ⟨k, ?_⟩
        have hstep : (1 : ℝₗ) / ((k : ℝₗ) + 2) ≤ (1 : ℝₗ) / ((k : ℝₗ) + 1) := by
          refine one_div_le_one_div_of_le (by positivity) ?_
          have : k + 1 ≤ k + 2 := by omega
          exact_mod_cast this
        have hlt' : (1 : ℝₗ) / ((k : ℝₗ) + 2) < -x := lt_of_le_of_lt hstep hk
        have hlt'' : x < -((1 : ℝₗ) / ((k : ℝₗ) + 2)) := lt_neg.mp hlt'
        rwa [← neg_div] at hlt''
      classical
      let n : ℕ := Nat.find hex
      have hupper : x < -(1 : ℝₗ) / ((n : ℝₗ) + 2) := Nat.find_spec hex
      have hlower : -(1 : ℝₗ) / ((n : ℝₗ) + 1) ≤ x := by
        cases hn : n with
        | zero => simpa using hge
        | succ m =>
          have hmin := Nat.find_min hex (show m < n by omega)
          push Not at hmin
          have hcast : (m : ℝₗ) + 2 = ((m + 1 : ℕ) : ℝₗ) + 1 := by
            push_cast
            ring
          rwa [← hcast]
      have hxI : x ∈ stepInterval n := ⟨hlower, hupper⟩
      have heq : witnessFun =ᶠ[𝓝 x] fun _ ↦ (n : ℝ) :=
        Filter.eventually_of_mem ((isOpen_Ico _ _).mem_nhds hxI) fun y hy ↦
          witnessFun_eq_of_mem hy
      exact continuousAt_const.congr heq.symm

lemma not_isBounded_inv_seqSet :
    ¬ IsBoundedSubset {g : ℝₗ | @Inv.inv ℝₗ sorgAddGroup.toInv g ∈ seqSet} := by
  intro hbnd
  let f : C(ℝₗ, ℝ) := ⟨witnessFun, continuous_witnessFun⟩
  obtain ⟨M, hM⟩ := hbnd f
  obtain ⟨n, hn⟩ := exists_nat_gt M
  let x : ℝₗ := -(1 : ℝₗ) / (n + 1)
  have hxinv : @Inv.inv ℝₗ sorgAddGroup.toInv x ∈ seqSet := by
    right
    refine ⟨n, ?_⟩
    change (1 : ℝₗ) / (n + 1) = -(-(1 : ℝₗ) / (n + 1))
    simp [neg_div]
  have hxI : x ∈ stepInterval n := by
    refine ⟨le_rfl, ?_⟩
    have hlt : (1 : ℝₗ) / ((n : ℝₗ) + 2) < (1 : ℝₗ) / ((n : ℝₗ) + 1) := by
      refine one_div_lt_one_div_of_lt (by positivity) ?_
      have : n + 1 < n + 2 := by omega
      exact_mod_cast this
    simpa [x, neg_div] using neg_lt_neg hlt
  have hval : f x = (n : ℝ) := witnessFun_eq_of_mem hxI
  have hle : |(n : ℝ)| ≤ M := by
    have h := hM x hxinv
    rwa [hval] at h
  rw [abs_of_nonneg (Nat.cast_nonneg n)] at hle
  linarith

/-- **TBE-OP-4413** fails: the inverse of a compact (hence bounded) subset of a Tychonoff
paratopological group need not be bounded. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups2.InverseOfBoundedSetParatopologicalGroupBounded := by
  intro h
  exact not_isBounded_inv_seqSet
    (@h ℝₗ sorgAddGroup _ seqSet isParatopologicalGroup_sorg inferInstance isBounded_seqSet)

end TopologyByExample.OpenProblems.Solutions.TbeOp4413
