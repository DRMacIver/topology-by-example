/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
import TopologyByExample.OpenProblems.Solutions.TbeOp1756.Basic

/-!
# TBE-OP-0203: `cf(cov(ℳ))` cannot be countable (Miller 1982; Bartoszyński–Judah 1995)

This module proves in ZFC that `cov(ℳ)` does not have countable cofinality, refuting
`TopologyByExample.OpenProblems.SelectionAndReals.CofCovMeagreCanBeCountable`.

The proof follows A. W. Miller, *A characterization of the least cardinal for which the Baire
category theorem fails*, Proc. Amer. Math. Soc. 86 (1982), 498–502 (Theorem 1; see also
T. Bartoszyński and H. Judah, Proc. Amer. Math. Soc. 123 (1995), 1879–1885):

1. Transfer `cov(ℳ)` on `ℝ` to `covNdC`, the least cardinality of a cover of the Cantor space
   `2^ℕ` by closed nowhere dense sets, via the binary value map `val : (ℕ → Bool) → ℝ`.
2. Establish Martin's Axiom for countable posets below `covNdC` directly on `2^ℕ`: every
   family of fewer than `covNdC` dense subsets of a countable preorder is met by an antitone
   sequence.
3. Call a nonempty closed subset `Q ⊆ 2^ℕ` *good* if it has no isolated points and every member
   of a fixed minimal cover `{C_i | i ∈ I}` of `2^ℕ` by closed nowhere dense sets is nowhere
   dense in `Q`. Using `MA_{<covNdC}(countable)`, show that no subfamily of size `< covNdC`
   covers any nonempty cylinder trace in a good set `Q`.
4. Assuming `I = ⋃ n, I_n` with `I_0 ⊆ I_1 ⊆ …` and `#(I_n) < covNdC`, use
   `MA_{<covNdC}(countable)` again to refine any good `Q` to a good `P ⊆ Q` disjoint from
   `⋃ i ∈ I_n, C_i`.
5. Iterating this step yields a decreasing sequence of nonempty closed subsets of compact `2^ℕ`
   whose intersection misses every `C_i`, contradicting `⋃ i, C_i = univ`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0203

open Set Filter Topology TopologicalSpace Function PiNat
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.SelectionAndReals
open TopologyByExample.OpenProblems.Solutions.TbeOp1756
open scoped Cardinal

/-- The Cantor space `2^ℕ`. -/
private abbrev Cantor : Type := ℕ → Bool

/-! ### Cylinders and basic topology on Cantor space -/

/-- The cylinder determined by a finite binary word `s : List Bool`. -/
private def cyl (s : List Bool) : Set Cantor :=
  {x | ∀ i (h : i < s.length), x i = s[i]}

/-- The prefix of length `n` of a sequence `x : Cantor`. -/
private def takeSeq (x : Cantor) (n : ℕ) : List Bool :=
  List.ofFn (fun i : Fin n => x i)

private lemma takeSeq_length (x : Cantor) (n : ℕ) : (takeSeq x n).length = n := by
  simp [takeSeq]

private lemma takeSeq_getElem (x : Cantor) (n i : ℕ) (h : i < (takeSeq x n).length) :
    (takeSeq x n)[i] = x i := by
  simp [takeSeq]

private lemma cyl_takeSeq (x : Cantor) (n : ℕ) : cyl (takeSeq x n) = PiNat.cylinder x n := by
  ext y
  simp only [cyl, takeSeq, PiNat.mem_cylinder_iff, mem_ofPred_eq, List.length_ofFn,
    List.getElem_ofFn]

private lemma mem_cyl_takeSeq_iff {x y : Cantor} {n : ℕ} :
    y ∈ cyl (takeSeq x n) ↔ ∀ i < n, y i = x i := by
  rw [cyl_takeSeq, PiNat.mem_cylinder_iff]

private lemma self_mem_cyl_takeSeq (x : Cantor) (n : ℕ) : x ∈ cyl (takeSeq x n) := by
  rw [mem_cyl_takeSeq_iff]
  intro _ _
  rfl

private lemma isOpen_cyl (s : List Bool) : IsOpen (cyl s) := by
  have heq : cyl s = ⋂ i : Fin s.length, (fun x : Cantor => x i.val) ⁻¹' {s[i.val]} := by
    ext x
    simp [cyl, Fin.forall_iff]
  rw [heq]
  exact isOpen_iInter_of_finite fun i => (isOpen_discrete _).preimage (continuous_apply i.val)

private lemma isClosed_cyl (s : List Bool) : IsClosed (cyl s) := by
  have heq : cyl s = ⋂ i : Fin s.length, (fun x : Cantor => x i.val) ⁻¹' {s[i.val]} := by
    ext x
    simp [cyl, Fin.forall_iff]
  rw [heq]
  exact isClosed_iInter fun i => (isClosed_discrete _).preimage (continuous_apply i.val)

private lemma cyl_nil : cyl [] = univ := by
  ext x
  simp [cyl]

private lemma cyl_antitone_prefix {s t : List Bool} (h : s <+: t) : cyl t ⊆ cyl s := by
  obtain ⟨u, rfl⟩ := h
  intro x hx i hi
  have hi' : i < (s ++ u).length := by simp; omega
  simpa [List.getElem_append_left hi] using hx i hi'

private lemma prefix_takeSeq_of_mem_cyl {s : List Bool} {x : Cantor} {n : ℕ}
    (hx : x ∈ cyl s) (hn : s.length ≤ n) : s <+: takeSeq x n := by
  rw [List.prefix_iff_getElem]
  refine ⟨by simpa [takeSeq_length] using hn, fun i hi => ?_⟩
  rw [takeSeq_getElem]
  exact (hx i hi).symm

private lemma mem_closure_iff_cyl {A : Set Cantor} {x : Cantor} :
    x ∈ closure A ↔ ∀ n : ℕ, (cyl (takeSeq x n) ∩ A).Nonempty := by
  rw [mem_closure_iff]
  constructor
  · intro h n
    exact h (cyl (takeSeq x n)) (isOpen_cyl _) (self_mem_cyl_takeSeq x n)
  · intro h U hU hxU
    obtain ⟨_, ⟨y, n, rfl⟩, hxy, hsub⟩ :=
      (isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).exists_subset_of_mem_open hxU hU
    have heq : cyl (takeSeq x n) = PiNat.cylinder y n := by
      ext z
      rw [mem_cyl_takeSeq_iff, PiNat.mem_cylinder_iff]
      rw [PiNat.mem_cylinder_iff] at hxy
      exact forall₂_congr fun i hi => by rw [hxy i hi]
    obtain ⟨z, hz1, hz2⟩ := h n
    exact ⟨z, hsub (heq ▸ hz1), hz2⟩

private lemma isNowhereDense_singleton_cantor (x : Cantor) :
    IsNowhereDense ({x} : Set Cantor) := by
  refine isNowhereDense_of_cylinder isClosed_singleton fun y L => ?_
  refine ⟨fun i => if i < L then y i else !x i, ?_, ?_⟩
  · rw [PiNat.mem_cylinder_iff]
    intro i hi
    simp [hi]
  · intro hmem
    have hL := congr_fun hmem L
    simp at hL

private lemma not_isMeagre_of_open_nonempty {X : Type*} [TopologicalSpace X] [BaireSpace X]
    {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) : ¬ IsMeagre U := by
  intro hm
  have hd : Dense Uᶜ := dense_of_mem_residual hm
  obtain ⟨x, hxU, hxc⟩ := hd.inter_open_nonempty U hU hne
  exact hxc hxU

/-! ### Covering number `covNdC` of Cantor space by closed nowhere dense sets -/

/-- The minimum cardinality of a cover of `2^ℕ` by closed nowhere dense sets. -/
private noncomputable def covNdC : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set Cantor),
    (∀ F ∈ ℱ, IsClosed F ∧ IsNowhereDense F) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}

private lemma covNdC_set_nonempty :
    ({κ : Cardinal.{0} | ∃ ℱ : Set (Set Cantor),
      (∀ F ∈ ℱ, IsClosed F ∧ IsNowhereDense F) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}).Nonempty := by
  refine ⟨#(range fun x : Cantor => ({x} : Set Cantor)),
    range fun x : Cantor => ({x} : Set Cantor), ?_, ?_, rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨isClosed_singleton, isNowhereDense_singleton_cantor x⟩
  · ext x
    simp

private lemma exists_cover_covNdC :
    ∃ ℱ : Set (Set Cantor),
      (∀ F ∈ ℱ, IsClosed F ∧ IsNowhereDense F) ∧ ⋃₀ ℱ = univ ∧ #ℱ = covNdC :=
  csInf_mem covNdC_set_nonempty

private lemma covNdC_le_of_cover {ℱ : Set (Set Cantor)}
    (hℱ : ∀ F ∈ ℱ, IsClosed F ∧ IsNowhereDense F) (hcov : ⋃₀ ℱ = univ) :
    covNdC ≤ #ℱ :=
  csInf_le (OrderBot.bddBelow _) ⟨ℱ, hℱ, hcov, rfl⟩

private lemma exists_notMem_of_lt_covNdC {ι : Type} (F : ι → Set Cantor)
    (hF : ∀ i, IsClosed (F i) ∧ IsNowhereDense (F i)) (hcard : #ι < covNdC) :
    ∃ x : Cantor, ∀ i, x ∉ F i := by
  by_contra h
  push Not at h
  have hcov : ⋃₀ range F = univ := by
    ext x
    simp only [mem_sUnion, mem_range, exists_exists_eq_and, mem_univ, iff_true]
    exact h x
  have hle : covNdC ≤ #(range F) :=
    covNdC_le_of_cover (by rintro _ ⟨i, rfl⟩; exact hF i) hcov
  have hle' : #(range F) ≤ #ι := Cardinal.mk_range_le
  exact not_lt_of_ge (hle.trans hle') hcard

private lemma aleph0_lt_covNdC : ℵ₀ < covNdC := by
  obtain ⟨ℱ, hℱ, hcov, hcard⟩ := exists_cover_covNdC
  rw [← hcard]
  by_contra hle
  rw [not_lt, Cardinal.le_aleph0_iff_set_countable] at hle
  have hm : IsMeagre (univ : Set Cantor) := by
    rw [← hcov, sUnion_eq_biUnion]
    exact isMeagre_biUnion hle fun F hF => (hℱ F hF).2.isMeagre
  exact not_isMeagre_of_open_nonempty isOpen_univ univ_nonempty hm

private lemma covMeagre_set_nonempty :
    ({κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}).Nonempty := by
  refine ⟨#(range fun r : ℝ => ({r} : Set ℝ)),
    range fun r : ℝ => ({r} : Set ℝ), ?_, ?_, rfl⟩
  · rintro _ ⟨r, rfl⟩
    refine (isClosed_singleton.isNowhereDense_iff.mpr ?_).isMeagre
    rw [eq_empty_iff_forall_notMem]
    intro x hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior x hx
    have hmem : x + ε / 2 ∈ Metric.ball x ε := by
      rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (half_pos hε)]
      linarith
    have h1 : x = r := interior_subset hx
    have h2 : x + ε / 2 = r := interior_subset (hball hmem)
    linarith
  · ext r
    simp

private lemma exists_cover_covMeagre :
    ∃ ℱ : Set (Set ℝ), (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = univ ∧ #ℱ = covMeagre :=
  csInf_mem covMeagre_set_nonempty

private lemma aleph0_lt_covMeagre : ℵ₀ < covMeagre := by
  obtain ⟨ℱ, hℱ, hcov, hcard⟩ := exists_cover_covMeagre
  rw [← hcard]
  by_contra hle
  rw [not_lt, Cardinal.le_aleph0_iff_set_countable] at hle
  have hm : IsMeagre (univ : Set ℝ) := by
    rw [← hcov, sUnion_eq_biUnion]
    exact isMeagre_biUnion hle fun M hM => hℱ M hM
  exact not_isMeagre_of_open_nonempty isOpen_univ univ_nonempty hm

/-! ### Step 5: Equality `covMeagre = covNdC` -/

/-- Sequences in Cantor space that are eventually constant. -/
private def eventuallyConst : Set Cantor :=
  {x | (∃ N, ∀ n ≥ N, x n = false) ∨ (∃ N, ∀ n ≥ N, x n = true)}

private lemma countable_eventuallyConst : eventuallyConst.Countable := by
  have hconst : ∀ b : Bool, (⋃ N : ℕ, {x : Cantor | ∀ n ≥ N, x n = b}).Countable := by
    intro b
    refine countable_iUnion fun N => ?_
    have hinj : InjOn (fun x : Cantor => fun i : Fin N => x i.val)
        {x : Cantor | ∀ n ≥ N, x n = b} := by
      intro x hx y hy hxy
      funext n
      by_cases hn : n < N
      · exact congr_fun hxy ⟨n, hn⟩
      · rw [hx n (Nat.le_of_not_lt hn), hy n (Nat.le_of_not_lt hn)]
    exact (mapsTo_univ _ _).countable_of_injOn hinj (to_countable _)
  have heq : eventuallyConst =
      (⋃ N : ℕ, {x : Cantor | ∀ n ≥ N, x n = false}) ∪
      (⋃ N : ℕ, {x : Cantor | ∀ n ≥ N, x n = true}) := by
    ext x
    simp [eventuallyConst]
  rw [heq]
  exact (hconst false).union (hconst true)

private lemma tsum_geom_shift (n : ℕ) :
    ∑' i : ℕ, ((1 : ℝ) / 2) ^ (i + n + 1) = ((1 : ℝ) / 2) ^ n := by
  have hfun : (fun i : ℕ => ((1 : ℝ) / 2) ^ (i + n + 1)) =
      fun i => ((1 : ℝ) / 2) ^ i * ((1 / 2) ^ n * (1 / 2)) := by
    funext i
    ring
  rw [hfun, tsum_mul_right, tsum_geometric_two]
  ring

private lemma eq_of_val_eq_of_notMem_eventuallyConst {x y : Cantor}
    (hx : x ∉ eventuallyConst) (hval : val x = val y) : x = y := by
  by_contra hne
  have hex : ∃ k, x k ≠ y k := by
    by_contra hall
    push Not at hall
    exact hne (funext hall)
  classical
  let n := Nat.find hex
  have hn : x n ≠ y n := Nat.find_spec hex
  have hlt : ∀ i < n, x i = y i := fun i hi =>
    by_contra fun h => Nat.find_min hex hi h
  have hblk : blk x 0 n = blk y 0 n := blk_eq_iff.2 (by simpa using hlt)
  have hsplit := (summable_term x).sum_add_tsum_nat_add (n + 1)
  have hsum : ∑ i ∈ Finset.range (n + 1), term i (x i) =
      (blk x 0 (n + 1) : ℝ) / 2 ^ (n + 1) := partialSum_eq x (n + 1)
  have h2pos : (0 : ℝ) < 2 ^ (n + 1) := by positivity
  cases hxn : x n <;> cases hyn : y n
  · exact hn (hxn.trans hyn.symm)
  · -- x n = false, y n = true: forces x k = true for all k ≥ n + 1
    apply hx
    right
    refine ⟨n + 1, fun k hk => ?_⟩
    by_contra hxk
    have hxk' : x k = false := by cases h : x k <;> simp_all
    have hbx : blk x 0 (n + 1) = 2 * blk x 0 n := by
      rw [blk_succ, zero_add, hxn]; simp [bit]
    have hby : blk y 0 (n + 1) = 2 * blk x 0 n + 1 := by
      rw [blk_succ, zero_add, hyn, ← hblk]; simp [bit]
    have hylb : ((blk x 0 (n + 1) : ℝ) + 1) / 2 ^ (n + 1) ≤ val y := by
      have h1 := (isExp_val y (n + 1)).1
      rw [hby] at h1
      rw [div_le_iff₀ h2pos, mul_comm, hbx]
      push_cast at h1 ⊢
      linarith
    have htail_lt : ∑' i, term (i + (n + 1)) (x (i + (n + 1))) < ((1 : ℝ) / 2) ^ (n + 1) := by
      rw [← tsum_geom_shift (n + 1)]
      refine Summable.tsum_lt_tsum (i := k - (n + 1))
        (fun i => term_le _ _) ?_
        ((summable_nat_add_iff (n + 1)).2 (summable_term x))
        ((summable_nat_add_iff (n + 1)).2 summable_geom_succ)
      have hidx : k - (n + 1) + (n + 1) = k := Nat.sub_add_cancel hk
      rw [hidx, hxk']
      simp only [term, Bool.false_eq_true, ↓reduceIte]
      positivity
    have hvalx : val x = (blk x 0 (n + 1) : ℝ) / 2 ^ (n + 1) +
        ∑' i, term (i + (n + 1)) (x (i + (n + 1))) := by
      rw [← hsum, val, hsplit]
    have hpow : ((1 : ℝ) / 2) ^ (n + 1) = 1 / 2 ^ (n + 1) := by rw [div_pow, one_pow]
    linarith [add_div (blk x 0 (n + 1) : ℝ) 1 (2 ^ (n + 1))]
  · -- x n = true, y n = false: forces x k = false for all k ≥ n + 1
    apply hx
    left
    refine ⟨n + 1, fun k hk => ?_⟩
    by_contra hxk
    have hxk' : x k = true := by cases h : x k <;> simp_all
    have hbx : blk x 0 (n + 1) = 2 * blk x 0 n + 1 := by
      rw [blk_succ, zero_add, hxn]; simp [bit]
    have hby : blk y 0 (n + 1) = 2 * blk x 0 n := by
      rw [blk_succ, zero_add, hyn, ← hblk]; simp [bit]
    have hyub : val y ≤ (blk x 0 (n + 1) : ℝ) / 2 ^ (n + 1) := by
      have h1 := (isExp_val y (n + 1)).2
      rw [hby] at h1
      rw [le_div_iff₀ h2pos, mul_comm, hbx]
      push_cast at h1 ⊢
      linarith
    have htail_pos : 0 < ∑' i, term (i + (n + 1)) (x (i + (n + 1))) := by
      have hle := Summable.le_tsum ((summable_nat_add_iff (n + 1)).2 (summable_term x))
        (k - (n + 1)) (fun i _ => term_nonneg _ _)
      have hidx : k - (n + 1) + (n + 1) = k := Nat.sub_add_cancel hk
      have hterm : term (k - (n + 1) + (n + 1)) (x (k - (n + 1) + (n + 1))) =
          ((1 : ℝ) / 2) ^ (k + 1) := by
        rw [hidx, hxk']; simp [term]
      rw [hterm] at hle
      have hpos : (0 : ℝ) < ((1 : ℝ) / 2) ^ (k + 1) := by positivity
      linarith
    have hvalx : val x = (blk x 0 (n + 1) : ℝ) / 2 ^ (n + 1) +
        ∑' i, term (i + (n + 1)) (x (i + (n + 1))) := by
      rw [← hsum, val, hsplit]
    linarith
  · exact hn (hxn.trans hyn.symm)

private lemma isNowhereDense_val_image {F : Set Cantor} (hFc : IsClosed F)
    (hFn : IsNowhereDense F) : IsNowhereDense (val '' F) := by
  have himg_closed : IsClosed (val '' F) := (hFc.isCompact.image continuous_val).isClosed
  rw [himg_closed.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro r hr
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior r hr
  have hsub : Icc (r - ε / 2) (r + ε / 2) ⊆ val '' F := by
    intro t ht
    refine interior_subset (hball ?_)
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [ht.1, ht.2]
  have ha0 : 0 ≤ r - ε / 2 := by
    obtain ⟨x, -, hx⟩ := hsub ⟨le_rfl, by linarith⟩
    have := (isExp_val x 0).1
    simp [blk] at this
    linarith
  have hb1 : r + ε / 2 ≤ 1 := by
    obtain ⟨x, -, hx⟩ := hsub ⟨by linarith, le_rfl⟩
    have := (isExp_val x 0).2
    simp [blk] at this
    linarith
  have hlen : 0 < (r + ε / 2) - (r - ε / 2) := by linarith
  obtain ⟨L, hL⟩ := pow_unbounded_of_one_lt (2 / ((r + ε / 2) - (r - ε / 2)))
    (by norm_num : (1 : ℝ) < 2)
  have h2pos : (0 : ℝ) < 2 ^ L := by positivity
  have h2L : 2 < (2 : ℝ) ^ L * ((r + ε / 2) - (r - ε / 2)) := by
    rwa [div_lt_iff₀ hlen] at hL
  let k : ℕ := ⌊(2 : ℝ) ^ L * (r - ε / 2)⌋₊ + 1
  have hk_low : (2 : ℝ) ^ L * (r - ε / 2) < k := by
    simp only [k, Nat.cast_add, Nat.cast_one]
    exact Nat.lt_floor_add_one _
  have hk_high : (k : ℝ) + 1 < (2 : ℝ) ^ L * (r + ε / 2) := by
    have hfl : (⌊(2 : ℝ) ^ L * (r - ε / 2)⌋₊ : ℝ) ≤ (2 : ℝ) ^ L * (r - ε / 2) :=
      Nat.floor_le (by positivity)
    simp only [k, Nat.cast_add, Nat.cast_one]
    linarith
  have hk_lt : (k : ℝ) < 2 ^ L := by nlinarith
  let r₀ : ℝ := (k : ℝ) / 2 ^ L
  have hr₀_nonneg : 0 ≤ r₀ := by positivity
  have hr₀_lt : r₀ < 1 := (div_lt_one h2pos).2 hk_lt
  have hblk_r₀ : blk (greedy r₀) 0 L = k := by
    have h1 := blk_greedy hr₀_nonneg hr₀_lt L
    have h2 : (2 : ℝ) ^ L * r₀ = (k : ℝ) := by
      simp only [r₀]; field_simp
    rw [h2, Int.floor_natCast] at h1
    exact_mod_cast h1
  have hcyl_sub : PiNat.cylinder (greedy r₀) L ⊆ F ∪ eventuallyConst := by
    intro x hx
    by_cases hxD : x ∈ eventuallyConst
    · exact Or.inr hxD
    · left
      have hbx : blk x 0 L = k := by
        rw [← hblk_r₀, blk_eq_iff]
        intro i hi
        simpa using (PiNat.mem_cylinder_iff.1 hx) i hi
      have hexp := isExp_val x L
      rw [hbx] at hexp
      have hval_mem : val x ∈ Icc (r - ε / 2) (r + ε / 2) := by
        constructor <;> nlinarith [hexp.1, hexp.2]
      obtain ⟨y, hyF, hyval⟩ := hsub hval_mem
      have hxy : x = y := eq_of_val_eq_of_notMem_eventuallyConst hxD hyval.symm
      rwa [hxy]
  have hm_union : IsMeagre (F ∪ eventuallyConst) := by
    have hD : IsMeagre eventuallyConst := by
      have : eventuallyConst = ⋃ x ∈ eventuallyConst, ({x} : Set Cantor) := by
        ext x; simp
      rw [this]
      exact isMeagre_biUnion countable_eventuallyConst fun x _ =>
        (isNowhereDense_singleton_cantor x).isMeagre
    unfold IsMeagre
    rw [compl_union]
    exact inter_mem hFn.isMeagre hD
  exact not_isMeagre_of_open_nonempty (PiNat.isOpen_cylinder _ _ _)
    ⟨greedy r₀, PiNat.self_mem_cylinder _ _⟩ (hm_union.mono hcyl_sub)

private lemma covNdC_le_covMeagre : covNdC ≤ covMeagre := by
  obtain ⟨ℱ, hℱ, hcov, hcard⟩ := exists_cover_covMeagre
  have hdec : ∀ M : ℱ, ∃ f : ℕ → Set Cantor,
      (∀ n, IsClosed (f n) ∧ IsNowhereDense (f n)) ∧ val ⁻¹' M.val ⊆ ⋃ n, f n := by
    intro M
    have hm : IsMeagre (val ⁻¹' M.val) := isMeagre_preimage_val (hℱ M.val M.property)
    obtain ⟨S, hSn, hSc, hsub⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hm
    rcases S.eq_empty_or_nonempty with rfl | hSne
    · refine ⟨fun _ => ∅, fun _ => ⟨isClosed_empty, isNowhereDense_empty⟩, ?_⟩
      simpa using hsub
    · obtain ⟨g, hg⟩ := hSc.exists_eq_range hSne
      refine ⟨fun n => closure (g n), fun n => ?_, ?_⟩
      · have hgn : g n ∈ S := hg ▸ mem_range_self n
        exact ⟨isClosed_closure, (hSn _ hgn).closure⟩
      · intro x hx
        obtain ⟨t, htS, hxt⟩ := mem_sUnion.1 (hsub hx)
        rw [hg] at htS
        obtain ⟨n, rfl⟩ := htS
        exact mem_iUnion.2 ⟨n, subset_closure hxt⟩
  choose f hf_prop hf_cov using hdec
  let 𝒢 : Set (Set Cantor) := range fun p : ℱ × ℕ => f p.1 p.2
  have h𝒢_prop : ∀ F ∈ 𝒢, IsClosed F ∧ IsNowhereDense F := by
    rintro _ ⟨⟨M, n⟩, rfl⟩
    exact hf_prop M n
  have h𝒢_cov : ⋃₀ 𝒢 = univ := by
    ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    have hx : val x ∈ ⋃₀ ℱ := hcov ▸ mem_univ (val x)
    obtain ⟨M, hM, hxM⟩ := mem_sUnion.1 hx
    obtain ⟨n, hxn⟩ := mem_iUnion.1 (hf_cov ⟨M, hM⟩ hxM)
    exact ⟨f ⟨M, hM⟩ n, ⟨⟨⟨M, hM⟩, n⟩, rfl⟩, hxn⟩
  have hle1 : covNdC ≤ #𝒢 := covNdC_le_of_cover h𝒢_prop h𝒢_cov
  have hle2 : #𝒢 ≤ #(ℱ × ℕ) := Cardinal.mk_range_le
  have hmul : #(ℱ × ℕ) = covMeagre := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hcard, Cardinal.mk_nat,
      Cardinal.mul_eq_left (le_of_lt aleph0_lt_covMeagre) (le_of_lt aleph0_lt_covMeagre)
        Cardinal.aleph0_ne_zero]
  exact hle1.trans (hle2.trans hmul.le)

private lemma covMeagre_le_covNdC : covMeagre ≤ covNdC := by
  obtain ⟨𝒢, h𝒢, hcov, hcard⟩ := exists_cover_covNdC
  let shift : 𝒢 × ℤ → Set ℝ := fun p => (fun r => r + (p.2 : ℝ)) '' (val '' p.1.val)
  let ℱ : Set (Set ℝ) := range shift
  have hℱ_meagre : ∀ M ∈ ℱ, IsMeagre M := by
    rintro _ ⟨⟨⟨F, hF⟩, z⟩, rfl⟩
    have hnd : IsNowhereDense (val '' F) := isNowhereDense_val_image (h𝒢 F hF).1 (h𝒢 F hF).2
    let h := Homeomorph.addRight (z : ℝ)
    have hnd' : IsNowhereDense (h '' (val '' F)) := by
      rw [IsNowhereDense, ← h.image_closure, ← h.image_interior, hnd, image_empty]
    exact hnd'.isMeagre
  have hℱ_cov : ⋃₀ ℱ = univ := by
    ext r
    simp only [mem_sUnion, mem_univ, iff_true]
    let z : ℤ := ⌊r⌋
    let r' : ℝ := r - z
    have hr'0 : 0 ≤ r' := sub_nonneg.2 (Int.floor_le r)
    have hr'1 : r' < 1 := by
      simp only [r', z]
      linarith [Int.lt_floor_add_one r]
    have hx : greedy r' ∈ ⋃₀ 𝒢 := hcov ▸ mem_univ _
    obtain ⟨F, hF, hmem⟩ := mem_sUnion.1 hx
    refine ⟨shift ⟨⟨F, hF⟩, z⟩, ⟨⟨⟨F, hF⟩, z⟩, rfl⟩, r', ⟨greedy r', hmem, ?_⟩, by ring⟩
    exact (isExp_greedy hr'0 hr'1).eq_val.symm
  have hle1 : covMeagre ≤ #ℱ := csInf_le (OrderBot.bddBelow _) ⟨ℱ, hℱ_meagre, hℱ_cov, rfl⟩
  have hle2 : #ℱ ≤ #(𝒢 × ℤ) := Cardinal.mk_range_le
  have hmul : #(𝒢 × ℤ) = covNdC := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hcard, Cardinal.mk_int,
      Cardinal.mul_eq_left (le_of_lt aleph0_lt_covNdC) (le_of_lt aleph0_lt_covNdC)
        Cardinal.aleph0_ne_zero]
  exact hle1.trans (hle2.trans hmul.le)

private lemma covMeagre_eq_covNdC : covMeagre = covNdC :=
  le_antisymm covMeagre_le_covNdC covNdC_le_covMeagre

/-! ### Step 2: Martin's Axiom for countable preorders below `covNdC` (Miller Lemma 2) -/

/-- State machine reading runs of `false` separated by `true` from `x : Cantor`, descending in
`P`. -/
private noncomputable def walk {P : Type} [Preorder P] (e : ℕ → P) (p₀ : P) (x : Cantor) :
    ℕ → P × ℕ
  | 0 => (p₀, 0)
  | n + 1 =>
    let (p, z) := walk e p₀ x n
    if x n then (if Classical.propDecidable (e z ≤ p) |>.decide then e z else p, 0) else (p, z + 1)

private lemma walk_succ_true {P : Type} [Preorder P] (e : ℕ → P) (p₀ : P) (x : Cantor) (n : ℕ)
    (hx : x n = true) :
    walk e p₀ x (n + 1) =
      (if Classical.propDecidable (e (walk e p₀ x n).2 ≤ (walk e p₀ x n).1) |>.decide
        then e (walk e p₀ x n).2 else (walk e p₀ x n).1, 0) := by
  simp [walk, hx]

private lemma walk_succ_false {P : Type} [Preorder P] (e : ℕ → P) (p₀ : P) (x : Cantor) (n : ℕ)
    (hx : x n = false) :
    walk e p₀ x (n + 1) = ((walk e p₀ x n).1, (walk e p₀ x n).2 + 1) := by
  simp [walk, hx]

private lemma walk_congr {P : Type} [Preorder P] (e : ℕ → P) (p₀ : P) {x y : Cantor} :
    ∀ n, (∀ i < n, x i = y i) → walk e p₀ x n = walk e p₀ y n
  | 0, _ => rfl
  | n + 1, h => by
    simp only [walk]
    rw [walk_congr e p₀ n (fun i hi => h i (Nat.lt_succ_of_lt hi)), h n (Nat.lt_succ_self n)]

private lemma walk_fst_antitone {P : Type} [Preorder P] (e : ℕ → P) (p₀ : P) (x : Cantor) :
    Antitone (fun n => (walk e p₀ x n).1) := by
  refine antitone_nat_of_succ_le fun n => ?_
  cases hx : x n
  · rw [walk_succ_false e p₀ x n hx]
  · rw [walk_succ_true e p₀ x n hx]
    dsimp only
    by_cases hle : e (walk e p₀ x n).2 ≤ (walk e p₀ x n).1
    · rw [@decide_eq_true _ (Classical.propDecidable _) hle]
      simpa using hle
    · rw [@decide_eq_false _ (Classical.propDecidable _) hle]
      simp

/-- Miller's Lemma 2: for any countable nonempty preorder `P` and `< covNdC` dense subsets of `P`,
there is an antitone sequence in `P` meeting every dense subset. -/
private lemma exists_antitone_meets_dense {P : Type} [Preorder P] [Nonempty P] [Countable P]
    {ι : Type} (D : ι → Set P) (hD : ∀ j p, ∃ q ≤ p, q ∈ D j) (hcard : #ι < covNdC) :
    ∃ q : ℕ → P, Antitone q ∧ ∀ j : ι, ∃ n : ℕ, q n ∈ D j := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat P
  let p₀ : P := Classical.arbitrary P
  let E : ι → Set Cantor := fun j => {x | ∃ n, (walk e p₀ x n).1 ∈ D j}
  have hE_open : ∀ j, IsOpen (E j) := by
    intro j
    rw [isOpen_iff_forall_mem_open]
    rintro x ⟨n, hn⟩
    refine ⟨PiNat.cylinder x n, fun y hy => ⟨n, ?_⟩, PiNat.isOpen_cylinder _ x n,
      PiNat.self_mem_cylinder x n⟩
    rwa [walk_congr e p₀ n (fun i hi => (PiNat.mem_cylinder_iff.1 hy) i hi)]
  have hE_dense : ∀ j, Dense (E j) := by
    intro j
    rw [dense_iff_inter_open]
    intro U hU hUne
    obtain ⟨x, hxU⟩ := hUne
    obtain ⟨_, ⟨y, L, rfl⟩, hxy, hsub⟩ :=
      (isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).exists_subset_of_mem_open hxU hU
    have hcyl_sub : PiNat.cylinder x L ⊆ U := by
      intro z hz
      refine hsub ?_
      rw [PiNat.mem_cylinder_iff] at hxy hz ⊢
      intro i hi
      rw [hz i hi, hxy i hi]
    let p' : P :=
      if (Classical.propDecidable (e (walk e p₀ x L).2 ≤ (walk e p₀ x L).1)).decide
      then e (walk e p₀ x L).2 else (walk e p₀ x L).1
    obtain ⟨q, hqp', hqD⟩ := hD j p'
    obtain ⟨m, rfl⟩ := he q
    let w : Cantor := fun i =>
      if i < L then x i
      else if i = L then true
      else if i < L + 1 + m then false
      else true
    have hw_cyl : w ∈ PiNat.cylinder x L := by
      rw [PiNat.mem_cylinder_iff]
      intro i hi
      simp [w, hi]
    have hwL : walk e p₀ w L = walk e p₀ x L :=
      walk_congr e p₀ L (fun i hi => by simp [w, hi])
    have hwL_true : w L = true := by simp [w]
    have hwL1 : walk e p₀ w (L + 1) = (p', 0) := by
      rw [walk_succ_true e p₀ w L hwL_true, hwL]
    have hw_run : ∀ k ≤ m, walk e p₀ w (L + 1 + k) = (p', k) := by
      intro k hk
      induction k with
      | zero => simpa using hwL1
      | succ k ih =>
        have hstep : L + 1 + (k + 1) = (L + 1 + k) + 1 := by omega
        have hw_false : w (L + 1 + k) = false := by
          simp only [w]
          rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_left (by omega)]
        rw [hstep, walk_succ_false e p₀ w (L + 1 + k) hw_false, ih (by omega)]
    have hw_hit : (walk e p₀ w (L + 1 + m + 1)).1 ∈ D j := by
      have hw_true : w (L + 1 + m) = true := by
        simp only [w]
        rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]
      rw [walk_succ_true e p₀ w (L + 1 + m) hw_true, hw_run m le_rfl]
      dsimp only
      rw [@decide_eq_true _ (Classical.propDecidable _) hqp']
      simpa using hqD
    exact ⟨w, hcyl_sub hw_cyl, ⟨L + 1 + m + 1, hw_hit⟩⟩
  have hF_prop : ∀ j, IsClosed (E j)ᶜ ∧ IsNowhereDense (E j)ᶜ := by
    intro j
    refine ⟨(hE_open j).isClosed_compl, ?_⟩
    rw [(hE_open j).isClosed_compl.isNowhereDense_iff, interior_compl, (hE_dense j).closure_eq,
      compl_univ]
  obtain ⟨x, hx⟩ := exists_notMem_of_lt_covNdC (fun j => (E j)ᶜ) hF_prop hcard
  refine ⟨fun n => (walk e p₀ x n).1, walk_fst_antitone e p₀ x, fun j => ?_⟩
  have hxE : x ∈ E j := by
    have := hx j
    simpa using this
  exact hxE

/-! ### Step 1 & Step 3: Good closed subsets of Cantor space (Miller Lemma 3) -/

/-- A subset `Q ⊆ 2^ℕ` is *good* for a family `C` if it is closed, nonempty, has no isolated
points, and no cylinder meeting `Q` is contained in any `C i`. -/
private structure IsGood {I : Type} (C : I → Set Cantor) (Q : Set Cantor) : Prop where
  isClosed : IsClosed Q
  nonempty : Q.Nonempty
  noIsolated : ∀ s : List Bool, (cyl s ∩ Q).Nonempty →
    ∃ x ∈ cyl s ∩ Q, ∃ y ∈ cyl s ∩ Q, x ≠ y
  nwd : ∀ i : I, ∀ s : List Bool, (cyl s ∩ Q).Nonempty →
    ∃ x ∈ cyl s ∩ Q, x ∉ C i

/-- Wrapper for the reverse-prefix poset of cylinders meeting `Q` inside `cyl s`. -/
private structure CylPos (Q : Set Cantor) (s : List Bool) : Type where
  word : List Bool
  prefix_le : s <+: word
  nonempty : (cyl word ∩ Q).Nonempty

private instance instPreorderCylPos (Q : Set Cantor) (s : List Bool) :
    Preorder (CylPos Q s) where
  le t₁ t₂ := t₂.word <+: t₁.word
  le_refl t := List.prefix_refl t.word
  le_trans _ _ _ h12 h23 := h23.trans h12

private instance instCountableCylPos (Q : Set Cantor) (s : List Bool) :
    Countable (CylPos Q s) :=
  Function.Injective.countable (f := CylPos.word) fun a b h => by
    cases a; cases b; simp_all

/-- Step 1: fewer than `covNdC` members of `C` cannot cover any nonempty cylinder trace in a
good set `Q`. -/
private lemma exists_mem_cyl_inter_good_notMem {I : Type} {C : I → Set Cantor}
    (hC : ∀ i, IsClosed (C i)) {Q : Set Cantor} (hQ : IsGood C Q)
    {s : List Bool} (hs : (cyl s ∩ Q).Nonempty)
    {J : Set I} (hJ : #J < covNdC) :
    ∃ x ∈ cyl s ∩ Q, ∀ i ∈ J, x ∉ C i := by
  classical
  have : Nonempty (CylPos Q s) := ⟨⟨s, List.prefix_refl s, hs⟩⟩
  let D : J ⊕ ℕ → Set (CylPos Q s) := Sum.elim
    (fun i => {t : CylPos Q s | Disjoint (cyl t.word) (C i.val)})
    (fun n => {t : CylPos Q s | n ≤ t.word.length})
  have hD : ∀ j (t : CylPos Q s), ∃ t' ≤ t, t' ∈ D j := by
    rintro (i | n) t
    · obtain ⟨x, ⟨hxt, hxQ⟩, hxC⟩ := hQ.nwd i.val t.word t.nonempty
      obtain ⟨L, hL⟩ := exists_cylinder_disjoint (hC i.val) hxC
      let N := max t.word.length L
      let t' : List Bool := takeSeq x N
      have hpre : t.word <+: t' := prefix_takeSeq_of_mem_cyl hxt (le_max_left _ _)
      have hxt' : x ∈ cyl t' := self_mem_cyl_takeSeq x N
      refine ⟨⟨t', t.prefix_le.trans hpre, ⟨x, hxt', hxQ⟩⟩, hpre, ?_⟩
      change Disjoint (cyl t') (C i.val)
      rw [Set.disjoint_left]
      intro z hzt'
      refine hL z ?_
      rw [PiNat.mem_cylinder_iff]
      intro k hk
      exact (mem_cyl_takeSeq_iff.1 hzt') k (lt_of_lt_of_le hk (le_max_right _ _))
    · obtain ⟨x, hxt, hxQ⟩ := t.nonempty
      let N := max t.word.length n
      let t' : List Bool := takeSeq x N
      have hpre : t.word <+: t' := prefix_takeSeq_of_mem_cyl hxt (le_max_left _ _)
      refine ⟨⟨t', t.prefix_le.trans hpre, ⟨x, self_mem_cyl_takeSeq x N, hxQ⟩⟩, hpre, ?_⟩
      simp only [D, Sum.elim_inr, mem_ofPred_eq, t', takeSeq_length]
      exact le_max_right _ _
  have hcard : #(J ⊕ ℕ) < covNdC := by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
    exact Cardinal.add_lt_of_lt (le_of_lt aleph0_lt_covNdC) hJ aleph0_lt_covNdC
  obtain ⟨q, hq_anti, hq_meets⟩ := exists_antitone_meets_dense D hD hcard
  have hlen : ∀ k : ℕ, ∃ r : ℕ, k + 1 ≤ (q r).word.length := fun k => hq_meets (Sum.inr (k + 1))
  choose r_of hr_of using hlen
  let x : Cantor := fun k => (q (r_of k)).word[k]'(by have := hr_of k; omega)
  have hx_cyl : ∀ r : ℕ, x ∈ cyl (q r).word := by
    intro r k hk
    let M := max r (r_of k)
    have h1 : (q r).word <+: (q M).word := hq_anti (le_max_left r (r_of k))
    have h2 : (q (r_of k)).word <+: (q M).word := hq_anti (le_max_right r (r_of k))
    have hM1 := List.IsPrefix.getElem h1 hk
    have hk2 : k < (q (r_of k)).word.length := by have := hr_of k; omega
    have hM2 := List.IsPrefix.getElem h2 hk2
    exact hM2.trans hM1.symm
  refine ⟨x, ⟨cyl_antitone_prefix (q 0).prefix_le (hx_cyl 0), ?_⟩, fun i hi => ?_⟩
  · rw [← hQ.isClosed.closure_eq, mem_closure_iff_cyl]
    intro n
    obtain ⟨r, hr⟩ := hq_meets (Sum.inr n)
    have hr' : n ≤ (q r).word.length := hr
    have hpre : takeSeq x n <+: (q r).word := by
      rw [List.prefix_iff_getElem]
      refine ⟨by simpa [takeSeq_length] using hr', fun k hk => ?_⟩
      rw [takeSeq_getElem]
      exact hx_cyl r k (by rw [takeSeq_length] at hk; exact lt_of_lt_of_le hk hr')
    obtain ⟨y, hy1, hy2⟩ := (q r).nonempty
    exact ⟨y, cyl_antitone_prefix hpre hy1, hy2⟩
  · obtain ⟨r, hr⟩ := hq_meets (Sum.inl ⟨i, hi⟩)
    exact Set.disjoint_left.1 hr (hx_cyl r)

/-- Wrapper for the finite-approximation poset in Miller's Lemma 3. -/
private structure FinPos (x : ℕ → Cantor) : Type where
  elems : Finset ℕ
  depth : ℕ
  nonempty : elems.Nonempty

private instance instPreorderFinPos (x : ℕ → Cantor) : Preorder (FinPos x) where
  le p₁ p₂ :=
    p₂.depth ≤ p₁.depth ∧ p₂.elems ⊆ p₁.elems ∧
    ∀ a ∈ p₁.elems, ∃ b ∈ p₂.elems, ∀ k < p₂.depth, x a k = x b k
  le_refl p := ⟨le_rfl, Subset.rfl, fun a ha => ⟨a, ha, fun _ _ => rfl⟩⟩
  le_trans _ _ _ h12 h23 := by
    refine ⟨h23.1.trans h12.1, h23.2.1.trans h12.2.1, fun a ha => ?_⟩
    obtain ⟨b, hb, hab⟩ := h12.2.2 a ha
    obtain ⟨c, hc, hbc⟩ := h23.2.2 b hb
    exact ⟨c, hc, fun k hk => (hab k (lt_of_lt_of_le hk h23.1)).trans (hbc k hk)⟩

private instance instNonemptyFinPos (x : ℕ → Cantor) : Nonempty (FinPos x) :=
  ⟨⟨{0}, 0, Finset.singleton_nonempty 0⟩⟩

private instance instCountableFinPos (x : ℕ → Cantor) : Countable (FinPos x) :=
  Function.Injective.countable (f := fun p : FinPos x => (p.elems, p.depth)) fun a b h => by
    cases a; cases b; simp_all

/-- Step 3 (Miller Lemma 3): given a monotone countable exhaustion `I = ⋃ n, I n` with each
`#(I n) < covNdC`, any good `Q` contains a good `P ⊆ Q` disjoint from `⋃ i ∈ J, C i` for any
`J` of size `< covNdC`. -/
private lemma exists_good_subset_disjoint {I : Type} {C : I → Set Cantor}
    (hC : ∀ i, IsClosed (C i))
    {I_n : ℕ → Set I} (hI_mono : Monotone I_n) (hI_cov : ∀ i : I, ∃ n, i ∈ I_n n)
    (hI_card : ∀ n, #(I_n n) < covNdC)
    {Q : Set Cantor} (hQ : IsGood C Q)
    {J : Set I} (hJ : #J < covNdC) :
    ∃ P ⊆ Q, IsGood C P ∧ ∀ i ∈ J, Disjoint P (C i) := by
  classical
  -- Substep 3a: build a countable dense subset `H = range x` of `Q`
  let S := {s : List Bool // (cyl s ∩ Q).Nonempty}
  have : Nonempty S := ⟨⟨[], by simpa [cyl_nil] using hQ.nonempty⟩⟩
  obtain ⟨enumS, henumS⟩ := exists_surjective_nat S
  have hpick : ∀ m : ℕ, ∃ y ∈ cyl (enumS m).val ∩ Q, ∀ i ∈ I_n m ∪ J, y ∉ C i := by
    intro m
    have hcard_m : #((I_n m ∪ J : Set I)) < covNdC := by
      refine lt_of_le_of_lt (Cardinal.mk_union_le _ _) ?_
      exact Cardinal.add_lt_of_lt (le_of_lt aleph0_lt_covNdC) (hI_card m) hJ
    exact exists_mem_cyl_inter_good_notMem hC hQ (enumS m).property hcard_m
  choose x hx_mem hx_notC using hpick
  have hxQ : ∀ m, x m ∈ Q := fun m => (hx_mem m).2
  have hx_dense : ∀ s : List Bool, (cyl s ∩ Q).Nonempty → ∃ m : ℕ, x m ∈ cyl s := by
    intro s hs
    obtain ⟨m, hm⟩ := henumS ⟨s, hs⟩
    refine ⟨m, ?_⟩
    have := (hx_mem m).1
    rwa [hm] at this
  have hx_disjJ : ∀ i ∈ J, ∀ m : ℕ, x m ∉ C i := fun i hi m => hx_notC m i (Or.inr hi)
  have hx_fin : ∀ i : I, (range x ∩ C i).Finite := by
    intro i
    obtain ⟨n, hn⟩ := hI_cov i
    refine ((Finset.range n).finite_toSet.image x).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hmC⟩
    refine ⟨m, ?_, rfl⟩
    rw [Finset.mem_coe, Finset.mem_range]
    by_contra hge
    exact hx_notC m i (Or.inl (hI_mono (Nat.le_of_not_lt hge) hn)) hmC
  -- Substep 3b: countable poset of finite approximations `(A, n)`
  let D : J ⊕ ℕ → Set (FinPos x) := Sum.elim
    (fun i => {p : FinPos x | ∀ a ∈ p.elems, Disjoint (cyl (takeSeq (x a) p.depth)) (C i.val)})
    (fun n => {p : FinPos x | n ≤ p.depth ∧
      ∀ a ∈ p.elems, ∃ a' ∈ p.elems, x a' ≠ x a ∧ ∀ k < n, x a' k = x a k})
  have hD : ∀ j (p : FinPos x), ∃ p' ≤ p, p' ∈ D j := by
    rintro (i | n) ⟨A, m, hAne⟩
    · have hL : ∀ a : ℕ, ∃ L : ℕ, ∀ z ∈ PiNat.cylinder (x a) L, z ∉ C i.val :=
        fun a => exists_cylinder_disjoint (hC i.val) (hx_disjJ i.val i.property a)
      choose L hL using hL
      let N := max m (A.sup L)
      refine ⟨⟨A, N, hAne⟩, ⟨le_max_left _ _, Subset.rfl, fun a ha => ⟨a, ha, fun _ _ => rfl⟩⟩,
        fun a ha => ?_⟩
      rw [Set.disjoint_left]
      intro z hz
      refine hL a z ?_
      rw [PiNat.mem_cylinder_iff]
      intro k hk
      exact (mem_cyl_takeSeq_iff.1 hz) k
        (lt_of_lt_of_le hk ((Finset.le_sup ha).trans (le_max_right _ _)))
    · let M := max m n
      have hpart : ∀ a : ℕ, ∃ b : ℕ, x b ≠ x a ∧ ∀ k < M, x b k = x a k := by
        intro a
        have hne : (cyl (takeSeq (x a) M) ∩ Q).Nonempty :=
          ⟨x a, self_mem_cyl_takeSeq (x a) M, hxQ a⟩
        obtain ⟨u, hu, v, hv, huv⟩ := hQ.noIsolated (takeSeq (x a) M) hne
        have ⟨w, hw, hwa⟩ : ∃ w ∈ cyl (takeSeq (x a) M) ∩ Q, w ≠ x a := by
          by_cases hux : u = x a
          · exact ⟨v, hv, fun hvx => huv (hux.trans hvx.symm)⟩
          · exact ⟨u, hu, hux⟩
        have hexk : ∃ k₀, w k₀ ≠ x a k₀ := by
          by_contra hall
          push Not at hall
          exact hwa (funext hall)
        obtain ⟨k₀, hk₀⟩ := hexk
        let L := max M (k₀ + 1)
        obtain ⟨b, hb⟩ := hx_dense (takeSeq w L) ⟨w, self_mem_cyl_takeSeq w L, hw.2⟩
        have hbw := mem_cyl_takeSeq_iff.1 hb
        have hwaM := mem_cyl_takeSeq_iff.1 hw.1
        refine ⟨b, ?_, fun k hk => (hbw k (lt_of_lt_of_le hk (le_max_left _ _))).trans (hwaM k hk)⟩
        intro heq
        have h1 := hbw k₀ (lt_of_lt_of_le (Nat.lt_succ_self k₀) (le_max_right _ _))
        exact hk₀ (h1.symm.trans (congr_fun heq k₀))
      choose b hb_ne hb_eq using hpart
      let B : Finset ℕ := A ∪ A.image b
      have hBne : B.Nonempty := hAne.mono Finset.subset_union_left
      refine ⟨⟨B, M, hBne⟩, ⟨le_max_left _ _, Finset.subset_union_left, ?_⟩,
        le_max_right _ _, ?_⟩
      · intro c hc
        rcases Finset.mem_union.1 hc with hcA | hcI
        · exact ⟨c, hcA, fun _ _ => rfl⟩
        · obtain ⟨a, haA, rfl⟩ := Finset.mem_image.1 hcI
          exact ⟨a, haA, fun k hk => hb_eq a k (lt_of_lt_of_le hk (le_max_left _ _))⟩
      · intro c hc
        rcases Finset.mem_union.1 hc with hcA | hcI
        · exact ⟨b c, Finset.mem_union_right _ (Finset.mem_image_of_mem _ hcA),
            hb_ne c, fun k hk => hb_eq c k (lt_of_lt_of_le hk (le_max_right _ _))⟩
        · obtain ⟨a, haA, rfl⟩ := Finset.mem_image.1 hcI
          exact ⟨a, Finset.mem_union_left _ haA, (hb_ne a).symm,
            fun k hk => (hb_eq a k (lt_of_lt_of_le hk (le_max_right _ _))).symm⟩
  have hcard : #(J ⊕ ℕ) < covNdC := by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
    exact Cardinal.add_lt_of_lt (le_of_lt aleph0_lt_covNdC) hJ aleph0_lt_covNdC
  obtain ⟨q, hq_anti, hq_meets⟩ := exists_antitone_meets_dense D hD hcard
  -- Substep 3c: take closure of `K = ⋃ r, x '' A r`
  let K : Set Cantor := ⋃ r : ℕ, x '' ((q r).elems : Set ℕ)
  let P : Set Cantor := closure K
  have hK_sub_range : K ⊆ range x := by
    rintro _ ⟨_, ⟨r, rfl⟩, a, -, rfl⟩
    exact ⟨a, rfl⟩
  have hK_sub_Q : K ⊆ Q := by
    rintro _ ⟨_, ⟨r, rfl⟩, a, -, rfl⟩
    exact hxQ a
  have hP_sub_Q : P ⊆ Q := closure_minimal hK_sub_Q hQ.isClosed
  have hP_ne : P.Nonempty := by
    obtain ⟨a, ha⟩ := (q 0).nonempty
    exact ⟨x a, subset_closure (mem_iUnion.2 ⟨0, ⟨a, ha, rfl⟩⟩)⟩
  have hP_sub_union : ∀ r : ℕ, P ⊆ ⋃ b ∈ (q r).elems, cyl (takeSeq (x b) (q r).depth) := by
    intro r
    have hcl : IsClosed (⋃ b ∈ (q r).elems, cyl (takeSeq (x b) (q r).depth)) :=
      (q r).elems.finite_toSet.isClosed_biUnion fun b _ => isClosed_cyl _
    refine closure_minimal ?_ hcl
    intro y hy
    obtain ⟨s, a, ha, rfl⟩ := mem_iUnion.1 hy
    let t := max r s
    have hat : a ∈ (q t).elems := (hq_anti (le_max_right r s)).2.1 ha
    obtain ⟨b, hb, hab⟩ := (hq_anti (le_max_left r s)).2.2 a hat
    exact mem_iUnion₂.2 ⟨b, hb, mem_cyl_takeSeq_iff.2 hab⟩
  have hP_disj : ∀ i ∈ J, Disjoint P (C i) := by
    intro i hi
    obtain ⟨r, hr⟩ := hq_meets (Sum.inl ⟨i, hi⟩)
    rw [Set.disjoint_left]
    intro y hyP
    obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.1 (hP_sub_union r hyP)
    exact Set.disjoint_left.1 (hr b hb) hyb
  have hP_noIso : ∀ s : List Bool, (cyl s ∩ P).Nonempty →
      ∃ u ∈ cyl s ∩ P, ∃ v ∈ cyl s ∩ P, u ≠ v := by
    intro s ⟨p, hps, hpP⟩
    obtain ⟨y, hycyl, hyK⟩ := mem_closure_iff.1 hpP (cyl s) (isOpen_cyl s) hps
    obtain ⟨r₁, a, ha₁, rfl⟩ := mem_iUnion.1 hyK
    obtain ⟨r₂, hlen, hpair⟩ := hq_meets (Sum.inr s.length)
    let r := max r₁ r₂
    have har : a ∈ (q r).elems := (hq_anti (le_max_left r₁ r₂)).2.1 ha₁
    obtain ⟨b, hb, hab⟩ := (hq_anti (le_max_right r₁ r₂)).2.2 a har
    obtain ⟨b', hb', hne, hbb'⟩ := hpair b hb
    have hxb_cyl : x b ∈ cyl s := by
      intro k hk
      rw [← hab k (lt_of_lt_of_le hk hlen)]
      exact hycyl k hk
    have hxb'_cyl : x b' ∈ cyl s := by
      intro k hk
      rw [hbb' k hk]
      exact hxb_cyl k hk
    exact ⟨x b, ⟨hxb_cyl, subset_closure (mem_iUnion.2 ⟨r₂, ⟨b, hb, rfl⟩⟩)⟩,
      x b', ⟨hxb'_cyl, subset_closure (mem_iUnion.2 ⟨r₂, ⟨b', hb', rfl⟩⟩)⟩, hne.symm⟩
  have hP_nwd : ∀ i : I, ∀ s : List Bool, (cyl s ∩ P).Nonempty →
      ∃ z ∈ cyl s ∩ P, z ∉ C i := by
    intro i s hs
    by_contra hall
    push Not at hall
    have hKfin : (cyl s ∩ K).Finite := by
      refine (hx_fin i).subset ?_
      rintro z ⟨hzs, hzK⟩
      exact ⟨hK_sub_range hzK, hall z ⟨hzs, subset_closure hzK⟩⟩
    have hPsub : cyl s ∩ P ⊆ cyl s ∩ K := by
      have h1 : cyl s ∩ closure K ⊆ closure (cyl s ∩ K) := (isOpen_cyl s).inter_closure
      rwa [hKfin.isClosed.closure_eq] at h1
    have hPfin : (cyl s ∩ P).Finite := hKfin.subset hPsub
    obtain ⟨u, hu⟩ := hs
    let F : Finset Cantor := hPfin.toFinset
    have hdiff : ∀ v : Cantor, ∃ k : ℕ, v ≠ u → v k ≠ u k := by
      intro v
      by_cases hvu : v = u
      · exact ⟨0, fun h => (h hvu).elim⟩
      · have hex : ∃ k, v k ≠ u k := by
          by_contra h
          push Not at h
          exact hvu (funext h)
        obtain ⟨k, hk⟩ := hex
        exact ⟨k, fun _ => hk⟩
    choose k hk using hdiff
    let N := max s.length (F.sup fun v => k v + 1)
    let t := takeSeq u N
    have hts : cyl t ⊆ cyl s :=
      cyl_antitone_prefix (prefix_takeSeq_of_mem_cyl hu.1 (le_max_left _ _))
    have htne : (cyl t ∩ P).Nonempty := ⟨u, self_mem_cyl_takeSeq u N, hu.2⟩
    obtain ⟨y₁, hy₁, y₂, hy₂, hne⟩ := hP_noIso t htne
    have ⟨v, hv, hvu⟩ : ∃ v ∈ cyl t ∩ P, v ≠ u := by
      by_cases h1 : y₁ = u
      · exact ⟨y₂, hy₂, fun h2 => hne (h1.trans h2.symm)⟩
      · exact ⟨y₁, hy₁, h1⟩
    have hvF : v ∈ F := hPfin.mem_toFinset.2 ⟨hts hv.1, hv.2⟩
    have hkvN : k v < N := lt_of_lt_of_le (Nat.lt_succ_self (k v))
      ((Finset.le_sup (f := fun v => k v + 1) hvF).trans (le_max_right _ _))
    exact hk v hvu ((mem_cyl_takeSeq_iff.1 hv.1) (k v) hkvN)
  exact ⟨P, hP_sub_Q, ⟨isClosed_closure, hP_ne, hP_noIso, hP_nwd⟩, hP_disj⟩

/-! ### Step 4: Main theorem (`cf(cov(ℳ))` cannot be countable) -/

/-- Verified resolution of TBE-OP-0203: `cov(ℳ)` cannot have countable cofinality (Miller 1982,
Theorem 1). -/
public theorem disproved : ¬ CofCovMeagreCanBeCountable := by
  rintro ⟨μ, hμ_lt, hμ_sup⟩
  rw [covMeagre_eq_covNdC] at hμ_lt hμ_sup
  obtain ⟨ℱ, hℱ, hcov, hcard⟩ := exists_cover_covNdC
  let I : Type := ℱ
  let C : I → Set Cantor := Subtype.val
  have hC_closed : ∀ i : I, IsClosed (C i) := fun i => (hℱ i.val i.property).1
  have hC_nwd : ∀ i : I, IsNowhereDense (C i) := fun i => (hℱ i.val i.property).2
  -- Decompose `I` as an increasing countable union of sets of cardinality `< covNdC`
  have hle_sigma : covNdC ≤ #(Σ n : ℕ, (μ n).out) := by
    rw [← hμ_sup]
    refine ciSup_le fun n => ?_
    calc μ n = #(μ n).out := (Cardinal.mk_out (μ n)).symm
      _ ≤ #(Σ k : ℕ, (μ k).out) := by
        have hinj : Function.Injective
            (fun y : (μ n).out => (⟨n, y⟩ : Σ k : ℕ, (μ k).out)) := by
          intro a b h
          simpa using h
        exact Cardinal.mk_le_of_injective hinj
  have hI_le : #I ≤ #(Σ n : ℕ, (μ n).out) := by
    change #ℱ ≤ _
    rwa [hcard]
  obtain ⟨f⟩ := (Cardinal.le_def _ _).1 hI_le
  let I_n : ℕ → Set I := fun n => {i : I | (f i).1 ≤ n}
  have hI_mono : Monotone I_n := fun m n hmn i hi => le_trans hi hmn
  have hI_cov : ∀ i : I, ∃ n, i ∈ I_n n := fun i => ⟨(f i).1, show (f i).1 ≤ (f i).1 from le_rfl⟩
  have hlayer_le : ∀ k : ℕ, #({i : I | (f i).1 = k} : Set I) ≤ μ k := by
    intro k
    have hinj : Function.Injective (fun i : {i : I | (f i).1 = k} =>
        cast (congrArg (fun m => (μ m).out) i.property) (f i.val).2) := by
      intro a b hab
      apply Subtype.ext
      apply f.injective
      exact Sigma.ext (a.property.trans b.property.symm) (by
        have h1 : HEq (cast (congrArg (fun m => (μ m).out) a.property) (f a.val).2) (f a.val).2 :=
          cast_heq _ _
        have h2 : HEq (cast (congrArg (fun m => (μ m).out) b.property) (f b.val).2) (f b.val).2 :=
          cast_heq _ _
        exact h1.symm.trans ((heq_of_eq hab).trans h2))
    calc #({i : I | (f i).1 = k} : Set I) ≤ #(μ k).out := Cardinal.mk_le_of_injective hinj
      _ = μ k := Cardinal.mk_out (μ k)
  have hI_card : ∀ n : ℕ, #(I_n n) < covNdC := by
    intro n
    induction n with
    | zero =>
      have heq : I_n 0 = {i : I | (f i).1 = 0} := by
        ext i; simp [I_n]
      rw [heq]
      exact lt_of_le_of_lt (hlayer_le 0) (hμ_lt 0)
    | succ n ih =>
      have heq : I_n (n + 1) = I_n n ∪ {i : I | (f i).1 = n + 1} := by
        ext i
        simp only [I_n, mem_ofPred_eq, mem_union]
        omega
      rw [heq]
      exact lt_of_le_of_lt (Cardinal.mk_union_le _ _)
        (Cardinal.add_lt_of_lt (le_of_lt aleph0_lt_covNdC) ih
          (lt_of_le_of_lt (hlayer_le (n + 1)) (hμ_lt (n + 1))))
  -- Base case: `univ` is good
  have hgood_univ : IsGood C univ := by
    refine ⟨isClosed_univ, univ_nonempty, ?_, ?_⟩
    · intro s _
      let x₀ : Cantor := fun i => if h : i < s.length then s[i] else false
      let x₁ : Cantor := fun i => if h : i < s.length then s[i] else true
      refine ⟨x₀, ⟨fun i hi => by simp [x₀, hi], trivial⟩,
        x₁, ⟨fun i hi => by simp [x₁, hi], trivial⟩, ?_⟩
      intro heq
      have h := congr_fun heq s.length
      simp [x₀, x₁] at h
    · intro i s _
      by_contra hall
      push Not at hall
      have hsub : cyl s ⊆ interior (C i) :=
        interior_maximal (fun x hx => hall x ⟨hx, trivial⟩) (isOpen_cyl s)
      rw [← (hC_closed i).closure_eq, hC_nwd i] at hsub
      let x₀ : Cantor := fun k => if h : k < s.length then s[k] else false
      exact hsub (show x₀ ∈ cyl s from fun k hk => by simp [x₀, hk])
  -- Inductively shrink good sets to avoid `I_n n`
  have hstep : ∀ (n : ℕ) (Q : {Q : Set Cantor // IsGood C Q}),
      ∃ P : {P : Set Cantor // IsGood C P},
        P.val ⊆ Q.val ∧ ∀ i ∈ I_n n, Disjoint P.val (C i) := by
    intro n Q
    obtain ⟨P, hPQ, hPgood, hPdisj⟩ :=
      exists_good_subset_disjoint hC_closed hI_mono hI_cov hI_card Q.property (hI_card n)
    exact ⟨⟨P, hPgood⟩, hPQ, hPdisj⟩
  choose next hnext_sub hnext_disj using hstep
  let P : ℕ → {Q : Set Cantor // IsGood C Q} :=
    Nat.rec ⟨univ, hgood_univ⟩ (fun n Q => next n Q)
  have hP_anti : Antitone (fun n => (P n).val) :=
    antitone_nat_of_succ_le fun n => hnext_sub n (P n)
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n => (P n).val)
    (fun n => hP_anti (Nat.le_succ n))
    (fun n => (P n).property.nonempty)
    (P 0).property.isClosed.isCompact
    (fun n => (P n).property.isClosed)
  have hz_cov : z ∈ ⋃₀ ℱ := hcov ▸ mem_univ z
  obtain ⟨F, hF, hzF⟩ := mem_sUnion.1 hz_cov
  let i : I := ⟨F, hF⟩
  obtain ⟨n, hn⟩ := hI_cov i
  have hzP : z ∈ (P (n + 1)).val := mem_iInter.1 hz (n + 1)
  exact Set.disjoint_left.1 (hnext_disj n (P n) i hn) hzP hzF

end TopologyByExample.OpenProblems.Solutions.TbeOp0203
