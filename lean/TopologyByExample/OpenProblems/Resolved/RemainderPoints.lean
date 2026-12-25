/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import Mathlib.Data.Int.CardIntervalMod
import TopologyByExample.Cardinals.SpacesGchFrontier
import TopologyByExample.Theorems.AlmostDisjointnessPrinciples
import TopologyByExample.OpenProblems.Resolved.RemainderStars

/-!
# Accumulation points and P-points in `ℕ*`

Every infinite closed subset of `ℕ*` has `2^𝔠` points, and `ℕ*` itself has only `2^𝔠` points. So for
`κ = 𝔠` the space `ℕ*` satisfies the hypothesis of TBE-OP-3774 but not its conclusion.

A P-point of `ℕ*` contains a set of density zero, since it contains one residue class for each
modulus and an almost intersection of these classes. Being a P-point is a topological property. So
no homeomorphism of `ℕ*` maps an ultrafilter which contains all sets of density one to a P-point,
which is the negative half of TBE-OP-4073 and of TBE-OP-2602 (the argument is due to W. Rudin; see
Hart and van Mill, *Problems on `βℕ`*, arXiv:2205.11204).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RemainderPoints

open RemainderStars

/-- Infinite closed subsets of `ℕ*` have more than `𝔠` points. -/
theorem continuum_lt_of_isClosed {K : Set BetaNatRemainder} (hK : IsClosed K) (hinf : K.Infinite) :
    𝔠 < #K := by
  have hcl : IsClosed (Subtype.val '' K : Set (Ultrafilter ℕ)) :=
    (hK.isCompact.image continuous_subtypeVal).isClosed
  have h1 := Cardinals.mk_eq_two_pow_continuum_of_infinite_betaNatClosed
    (K := Subtype.val '' K) (fun u hu => by
      obtain ⟨_, ⟨A, rfl⟩, hA, hs⟩ :=
        ultrafilterBasis_is_basis.exists_subset_of_mem_open hu hcl.isOpen_compl
      exact ⟨A, hA, fun v hv => hs hv⟩)
    (hinf.image Subtype.val_injective.injOn)
  rw [mk_image_eq Subtype.val_injective] at h1
  rw [h1]
  exact cantor _

/-- `ℕ*` contains a discrete set of size `𝔠`. -/
theorem exists_discrete : ∃ D : Set BetaNatRemainder, IsDiscrete D ∧ #D = 𝔠 := by
  let e : List Bool → ℕ := Encodable.encode
  have he : Function.Injective e := Encodable.encode_injective
  let A : (ℕ → Bool) → Set ℕ := fun x => e '' AlmostDisjointnessPrinciples.branchSet x
  have hA : ∀ x, (A x).Infinite := fun x =>
    (AlmostDisjointnessPrinciples.branchSet_infinite x).image he.injOn
  have hAD : ∀ x y, x ≠ y → Disjoint (star (A x)) (star (A y)) := fun x y hxy =>
    disjoint_star_iff.2 (by
      rw [← image_inter he]
      exact (AlmostDisjointnessPrinciples.branchSet_almostDisjoint hxy).image e)
  choose u hu using fun x => star_nonempty (hA x)
  have hinj : Function.Injective u := fun x y hxy => by
    by_contra hne
    exact disjoint_left.1 (hAD x y hne) (hu x) (hxy ▸ hu y)
  refine ⟨range u, isDiscrete_iff_forall_mem_exists_isOpen.2 ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    refine ⟨star (A x), (isClopen_star _).isOpen, subset_antisymm ?_ ?_⟩
    · rintro _ ⟨hy, y, rfl⟩
      by_contra hne
      exact disjoint_left.1 (hAD y x fun h => hne (by rw [h]; rfl)) (hu y) hy
    · rintro _ rfl
      exact ⟨hu x, mem_range_self x⟩
  · rw [mk_range_eq u hinj]
    simp

/-- **TBE-OP-3774**, refuted by `κ = 𝔠` and `X = ℕ*`. -/
theorem op3774 : ¬ Opit2Ch18To37.HartHigherCardinalDiscreteAccumulationPoints := by
  intro h
  obtain ⟨D, -, -, hD⟩ := h 𝔠 aleph0_le_continuum BetaNatRemainder inferInstance inferInstance
    exists_discrete fun D _ hDc => by
      by_contra hle
      have hinf : (closure D).Infinite := by
        refine Infinite.mono subset_closure ?_
        rw [← infinite_coe_iff, infinite_iff, hDc]
        exact aleph0_le_continuum
      refine (continuum_lt_of_isClosed isClosed_closure hinf).not_ge ?_
      have hsub : closure D ⊆ D ∪ {x | AccPt x (𝓟 D)} := by
        rw [closure_eq_self_union_derivedSet]
        exact Subset.rfl
      calc #(closure D) ≤ #(D ∪ {x | AccPt x (𝓟 D)} : Set BetaNatRemainder) :=
            mk_le_mk_of_subset hsub
        _ ≤ #D + #{x | AccPt x (𝓟 D)} := mk_union_le _ _
        _ ≤ 𝔠 + 𝔠 := add_le_add hDc.le (not_lt.1 hle)
        _ = 𝔠 := add_eq_self aleph0_le_continuum
  have hcard : #BetaNatRemainder ≤ 2 ^ 𝔠 := by
    refine (mk_subtype_le _).trans ?_
    rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
  exact (hD.trans ((mk_set_le _).trans hcard)).not_gt (cantor _)

/-- A P-point contains a pseudo-intersection of any sequence of its members. -/
theorem exists_almost_subset {U : Ultrafilter ℕ} (hU : SetTheory.IsPPointUltrafilter U)
    (A : ℕ → Set ℕ) (hA : ∀ n, A n ∈ U) : ∃ B ∈ U, ∀ n, (B \ A n).Finite := by
  let P : ℕ → Set ℕ := fun n =>
    Nat.casesOn n (⋂ m, A m) fun n => {x | x ∉ A n ∧ ∀ m < n, x ∈ A m}
  have hcov : ∀ x n, x ∉ A n → ∃ m ≤ n, x ∈ P (m + 1) := by
    classical
    intro x n hn
    have hex : ∃ n, x ∉ A n := ⟨n, hn⟩
    exact ⟨Nat.find hex, Nat.find_min' hex hn, Nat.find_spec hex,
      fun m hm => not_not.1 (Nat.find_min hex hm)⟩
  have hdisj : ∀ m n, m < n → ∀ x, x ∈ P m → x ∈ P n → False := by
    intro m n hmn x hm hn
    cases n with
    | zero => exact absurd hmn (Nat.not_lt_zero _)
    | succ n =>
      cases m with
      | zero => exact hn.1 (mem_iInter.1 hm n)
      | succ m => exact hm.1 (hn.2 m (by omega))
  have hpart : SetTheory.IsIndexedPartition P := by
    refine ⟨eq_univ_of_forall fun x => ?_, fun m n hmn => ?_⟩
    · by_cases hx : ∀ n, x ∈ A n
      · exact mem_iUnion.2 ⟨0, mem_iInter.2 hx⟩
      · push Not at hx
        obtain ⟨n, hn⟩ := hx
        obtain ⟨m, -, hm⟩ := hcov x n hn
        exact mem_iUnion.2 ⟨m + 1, hm⟩
    · refine eq_empty_of_forall_notMem fun x hx => ?_
      rcases lt_or_gt_of_ne hmn with h | h
      · exact hdisj m n h x hx.1 hx.2
      · exact hdisj n m h x hx.2 hx.1
  rcases hU.2 P hpart with ⟨n, hn, -⟩ | ⟨B, hB, hfin⟩
  · cases n with
    | zero =>
      refine ⟨_, hn, fun m => ?_⟩
      have : (P 0 \ A m) = ∅ := sdiff_eq_empty.2 (iInter_subset _ m)
      rw [this]
      exact finite_empty
    | succ n =>
      exfalso
      obtain ⟨x, hx, hx'⟩ := U.nonempty_of_mem (inter_mem hn (hA n))
      exact hx.1 hx'
  · refine ⟨B, hB, fun n => ?_⟩
    refine ((finite_le_nat n).biUnion fun m _ => hfin (m + 1)).subset ?_
    rintro x ⟨hx, hn⟩
    obtain ⟨m, hm, hxm⟩ := hcov x n hn
    exact mem_biUnion hm ⟨hx, hxm⟩

/-- An ultrafilter contains a residue class for every modulus. -/
theorem exists_residue (U : Ultrafilter ℕ) (m : ℕ) (hm : 0 < m) :
    ∃ r, {k : ℕ | k ≡ r [MOD m]} ∈ U := by
  have hcov : (⋃ r ∈ Iio m, {k : ℕ | k ≡ r [MOD m]}) ∈ U := by
    refine mem_of_superset univ_mem fun k _ => ?_
    exact mem_biUnion (x := k % m) (Nat.mod_lt k hm) (Nat.mod_modEq k m).symm
  obtain ⟨r, -, hr⟩ := (Ultrafilter.finite_biUnion_mem_iff (finite_Iio m)).1 hcov
  exact ⟨r, hr⟩

/-- A set almost contained in a residue class of every modulus has density zero. -/
theorem density_compl {B : Set ℕ} (hB : ∀ m, ∃ r, (B \ {k : ℕ | k ≡ r [MOD (m + 1)]}).Finite)
    (ε : ℝ) (hε : 0 < ε) : ∃ N : ℕ, 1 ≤ N ∧ ∀ n ≥ N,
      (1 - ε) * (n : ℝ) < ({k : ℕ | k < n ∧ k ∈ Bᶜ}.ncard : ℝ) := by
  classical
  obtain ⟨m, hm⟩ := exists_nat_gt (2 / ε)
  obtain ⟨r, hr⟩ := hB m
  set E := B \ {k : ℕ | k ≡ r [MOD (m + 1)]} with hE
  obtain ⟨N, hN⟩ := exists_nat_gt (2 * (E.ncard + 1) / ε)
  refine ⟨max N 1, le_max_right _ _, fun n hn => ?_⟩
  have hnN : (N : ℝ) ≤ n := by exact_mod_cast (le_max_left N 1).trans hn
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast (le_max_right N 1).trans hn
  have hsplit : {k : ℕ | k < n ∧ k ∈ B}.ncard + {k : ℕ | k < n ∧ k ∈ Bᶜ}.ncard = n := by
    have hd : Disjoint {k : ℕ | k < n ∧ k ∈ B} {k : ℕ | k < n ∧ k ∈ Bᶜ} :=
      disjoint_left.2 fun k h1 h2 => h2.2 h1.2
    have hf1 : {k : ℕ | k < n ∧ k ∈ B}.Finite := (finite_lt_nat n).subset fun k h => h.1
    have hf2 : {k : ℕ | k < n ∧ k ∈ Bᶜ}.Finite := (finite_lt_nat n).subset fun k h => h.1
    rw [← ncard_union_eq hd hf1 hf2]
    have : {k : ℕ | k < n ∧ k ∈ B} ∪ {k : ℕ | k < n ∧ k ∈ Bᶜ} = (Finset.range n : Set ℕ) := by
      ext k
      simp only [mem_union, mem_ofPred_eq, mem_compl_iff, Finset.coe_range, mem_Iio]
      tauto
    rw [this, ncard_coe_finset, Finset.card_range]
  have hres : {k : ℕ | k < n ∧ k ≡ r [MOD (m + 1)]}.ncard ≤ n / (m + 1) + 1 := by
    have h1 : {k : ℕ | k < n ∧ k ≡ r [MOD (m + 1)]} =
        ((Finset.range n).filter fun k => k ≡ r [MOD (m + 1)] : Finset ℕ) := by
      ext k
      simp
    rw [h1, ncard_coe_finset, ← Nat.count_eq_card_filter_range,
      Nat.count_modEq_card n (show 0 < m + 1 by omega)]
    split_ifs <;> omega
  have hle : {k : ℕ | k < n ∧ k ∈ B}.ncard ≤ E.ncard + (n / (m + 1) + 1) := by
    refine (ncard_le_ncard (t := E ∪ {k : ℕ | k < n ∧ k ≡ r [MOD (m + 1)]}) ?_
      (hr.union ((finite_lt_nat n).subset fun k h => h.1))).trans
      ((ncard_union_le _ _).trans (by omega))
    rintro k ⟨h1, h2⟩
    by_cases h3 : k ≡ r [MOD (m + 1)]
    · exact Or.inr ⟨h1, h3⟩
    · exact Or.inl ⟨h2, h3⟩
  have hdiv : ((n / (m + 1) : ℕ) : ℝ) ≤ n / (m + 1) := by
    have := Nat.cast_div_le (α := ℝ) (m := n) (n := m + 1)
    simpa using this
  have hm' : (n : ℝ) / (m + 1) < ε / 2 * n := by
    rw [div_lt_iff₀ (by positivity)]
    have : 2 < ε * m := by
      rw [div_lt_iff₀ hε] at hm
      linarith
    nlinarith
  have hN' : (E.ncard : ℝ) + 1 < ε / 2 * n := by
    rw [div_lt_iff₀ hε] at hN
    nlinarith
  have h1 : (({k : ℕ | k < n ∧ k ∈ B}.ncard : ℕ) : ℝ) ≤
      E.ncard + (((n / (m + 1) : ℕ) : ℝ) + 1) := by exact_mod_cast hle
  have h2 : (({k : ℕ | k < n ∧ k ∈ B}.ncard : ℕ) : ℝ) +
      ({k : ℕ | k < n ∧ k ∈ Bᶜ}.ncard : ℕ) = n := by
    exact_mod_cast hsplit
  linarith

/-- The image of a P-point under a homeomorphism of `ℕ*` contains a set which is almost contained
in a residue class of every modulus. -/
theorem exists_mem_image {W : Ultrafilter ℕ} (hW : SetTheory.IsPPointUltrafilter W)
    (φ : BetaNatRemainder ≃ₜ BetaNatRemainder) :
    ∃ B ∈ (φ ⟨W, hW.1⟩).val, ∀ m, ∃ r, (B \ {k : ℕ | k ≡ r [MOD (m + 1)]}).Finite := by
  let V : BetaNatRemainder := ⟨W, hW.1⟩
  choose r hr using fun m : ℕ => exists_residue (φ V).val (m + 1) (Nat.succ_pos m)
  -- neighbourhoods of `V` corresponding to the residue classes
  have hopen : ∀ m, IsOpen (φ ⁻¹' star {k : ℕ | k ≡ r m [MOD (m + 1)]}) := fun m =>
    (isClopen_star _).isOpen.preimage φ.continuous
  choose A hAV hA using fun m => exists_star_subset (hopen m) (u := V) (hr m)
  obtain ⟨C, hCV, hC⟩ := exists_almost_subset hW A hAV
  have hpre : IsOpen (φ.symm ⁻¹' star C) := (isClopen_star C).isOpen.preimage φ.symm.continuous
  obtain ⟨B, hBU, hB⟩ := exists_star_subset hpre (u := φ V) (by
    rw [mem_preimage, φ.symm_apply_apply]
    exact hCV)
  refine ⟨B, hBU, fun m => ⟨r m, star_subset_iff.1 fun x hx => ?_⟩⟩
  have h1 : φ.symm x ∈ star C := hB hx
  have h2 : φ.symm x ∈ star (A m) := star_subset_iff.2 (hC m) h1
  have h3 := hA m h2
  rwa [mem_preimage, φ.apply_symm_apply] at h3

/-- **TBE-OP-4073**, the negative half: if there is a P-point, then the images of the density-one
P-set do not cover `ℕ*`. -/
theorem not_op4073 (hP : SetTheory.ExistsPPointUltrafilter) :
    ¬ Opit1SetTheoretic.HartVanMillDensityOnePsetAutohomeoCover := by
  intro h
  obtain ⟨W, hW⟩ := hP
  obtain ⟨φ, U, hUV, hU⟩ := h ⟨W, hW.1⟩
  obtain ⟨B, hB, hBm⟩ := exists_mem_image hW φ.symm
  rw [← hUV, φ.symm_apply_apply] at hB
  obtain ⟨x, hx, hx'⟩ := U.val.nonempty_of_mem (inter_mem hB (hU _ (density_compl hBm)))
  exact hx' hx

/-- **TBE-OP-2602**, the negative half: if there is a P-point, then some free ultrafilter has a
member of density zero in each of its images under homeomorphisms of `ℕ*`. -/
theorem not_op2602 (hP : SetTheory.ExistsPPointUltrafilter) :
    ¬ SpmAndArxivSurveys.HartVanMillCoveringRemainderByAutImagesFd := by
  classical
  intro h
  obtain ⟨W, hW⟩ := hP
  obtain ⟨φ, hφ⟩ := h ⟨W, hW.1⟩
  obtain ⟨B, hB, hBm⟩ := exists_mem_image hW φ
  refine hφ B ?_ hB
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨N, hN1, hN⟩ := density_compl hBm ε hε
  refine ⟨N, fun n hn => ?_⟩
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  have hsplit : (B ∩ (Finset.range n : Set ℕ)).ncard + {k : ℕ | k < n ∧ k ∈ Bᶜ}.ncard = n := by
    have h1 : {k : ℕ | k < n ∧ k ∈ Bᶜ} = (Finset.range n : Set ℕ) \ B := by
      ext k
      simp
    rw [h1, inter_comm, ncard_inter_add_ncard_sdiff_eq_ncard _ _ (Finset.finite_toSet _),
      ncard_coe_finset, Finset.card_range]
  have h2 : ((B ∩ (Finset.range n : Set ℕ)).ncard : ℝ) +
      ({k : ℕ | k < n ∧ k ∈ Bᶜ}.ncard : ℝ) = n := by
    exact_mod_cast hsplit
  have h3 := hN n hn
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity), div_lt_iff₀ hn0]
  linarith

/-- **TBE-OP-4073**, the negative half, under CH. -/
theorem not_op4073_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ Opit1SetTheoretic.HartVanMillDensityOnePsetAutohomeoCover :=
  not_op4073 (SetTheory.existsPPointUltrafilter_of_ch hCH)

/-- **TBE-OP-2602**, the negative half, under CH. -/
theorem not_op2602_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ SpmAndArxivSurveys.HartVanMillCoveringRemainderByAutImagesFd :=
  not_op2602 (SetTheory.existsPPointUltrafilter_of_ch hCH)

end TopologyByExample.OpenProblems.Resolved.RemainderPoints
