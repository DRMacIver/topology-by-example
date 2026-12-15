/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Wave 5D: Galvin–Miller CH `γ`-Set and `add(S₁(Γ, Γ)) = 𝔟`

This module formalizes two A-tier and one B-tier consistency resolutions under CH (`𝔠 = ℵ₁`):

1. `TBE-OP-0396` (`S1GammaGammaSetOfRealsOfCardB`, A, CH `consistent`): under CH, the
   Galvin–Miller `γ`-set `X ⊆ ℝ` has cardinality `ℵ₁ = 𝔟` and satisfies `S₁(Γ, Γ)`.
2. `TBE-OP-0397` (`SfinOmegaOmegaSetOfRealsOfCardD`, A, CH `consistent`): the same
   Galvin–Miller `γ`-set `X ⊆ ℝ` has cardinality `ℵ₁ = 𝔡` and satisfies `S_fin(Ω, Ω)`.
3. `TBE-OP-1002` (`AddS1GammaGammaEqualsB`, B, CH `consistent`): we prove in ZFC (Scheepers's
   `α₂ ⇒ α₁` diagonalization) that `S₁(Γ, Γ)` is closed under countable unions (giving
   `ℵ₁ ≤ add(S₁(Γ, Γ))`), while the embedded Cantor set `2^ℕ ⊆ ℝ` witnesses that `ℝ` fails
   `S₁(Γ, Γ)` (giving `add(S₁(Γ, Γ)) ≤ 𝔠 = ℵ₁ = 𝔟` under CH).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave5DGamma

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SelectionAndReals
open TopologyByExample.SelectionPrinciples
open TopologyByExample.CardinalCharacteristics

private abbrev W1 : Type := TopologyByExample.OmegaOne

/-! ### 1. Middle-thirds Cantor embedding `Cantor → ℝ` and Baire embedding `(ℕ → ℕ) → ℝ` -/

/-- Middle-thirds Cantor embedding `(ℕ → Bool) → ℝ`. -/
private def cantorToReal (x : ℕ → Bool) : ℝ :=
  ∑' n : ℕ, if x n then (2 : ℝ) / 3 ^ (n + 1) else 0

private theorem summable_two_div_three_pow :
    Summable (fun n : ℕ => (2 : ℝ) / 3 ^ (n + 1)) := by
  have hgeom : Summable (fun n : ℕ => ((1 / 3 : ℝ) ^ n)) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have hmul := hgeom.mul_left (2 / 3 : ℝ)
  refine hmul.congr fun n => ?_
  rw [pow_succ, one_div, inv_pow]
  ring

private theorem tsum_two_div_three_pow_shift (m : ℕ) :
    (∑' k : ℕ, (2 : ℝ) / 3 ^ (m + 1 + k + 1)) = (1 : ℝ) / 3 ^ (m + 1) := by
  have hgeom : (∑' k : ℕ, (1 / 3 : ℝ) ^ k) = (1 - (1 / 3 : ℝ))⁻¹ :=
    tsum_geometric_of_lt_one (by norm_num) (by norm_num)
  have hrew : (fun k : ℕ => (2 : ℝ) / 3 ^ (m + 1 + k + 1)) =
      fun k : ℕ => ((2 : ℝ) / 3 ^ (m + 2)) * (1 / 3 : ℝ) ^ k := by
    ext k
    have hpow : (3 : ℝ) ^ (m + 1 + k + 1) = (3 : ℝ) ^ (m + 2) * (3 : ℝ) ^ k := by
      rw [← pow_add]; congr 1; omega
    rw [hpow, one_div, inv_pow]
    ring
  rw [hrew, tsum_mul_left, hgeom, pow_succ]
  have hne : (3 : ℝ) ^ (m + 1) ≠ 0 := by positivity
  field_simp [hne]
  norm_num

private theorem continuous_cantorToReal : Continuous cantorToReal := by
  refine continuous_tsum (f := fun n (x : ℕ → Bool) => if x n then (2 : ℝ) / 3 ^ (n + 1) else 0)
    (fun n => ?_) summable_two_div_three_pow (fun n x => ?_)
  · exact (continuous_of_discreteTopology
      (f := fun b : Bool => if b then (2 : ℝ) / 3 ^ (n + 1) else 0)).comp (continuous_apply n)
  · split_ifs
    · rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    · rw [norm_zero]; positivity

private theorem cantorToReal_lt_of_first_diff {x y : ℕ → Bool} {m : ℕ}
    (hm_lt : ∀ k < m, x k = y k) (hxm : x m = false) (hym : y m = true) :
    cantorToReal x < cantorToReal y := by
  have hsum_x : Summable (fun n : ℕ => if x n then (2 : ℝ) / 3 ^ (n + 1) else 0) :=
    Summable.of_nonneg_of_le (fun _ => by split_ifs <;> positivity)
      (fun _ => by split_ifs <;> [exact le_rfl; positivity]) summable_two_div_three_pow
  have hsum_y : Summable (fun n : ℕ => if y n then (2 : ℝ) / 3 ^ (n + 1) else 0) :=
    Summable.of_nonneg_of_le (fun _ => by split_ifs <;> positivity)
      (fun _ => by split_ifs <;> [exact le_rfl; positivity]) summable_two_div_three_pow
  have hx_split := (hsum_x.sum_add_tsum_nat_add (m + 1)).symm
  have hy_split := (hsum_y.sum_add_tsum_nat_add (m + 1)).symm
  have hpref_eq : (Finset.range m).sum (fun n => if x n then (2 : ℝ) / 3 ^ (n + 1) else 0) =
      (Finset.range m).sum (fun n => if y n then (2 : ℝ) / 3 ^ (n + 1) else 0) :=
    Finset.sum_congr rfl fun k hk => by rw [hm_lt k (Finset.mem_range.mp hk)]
  have hy_ge : (Finset.range m).sum (fun n => if y n then (2 : ℝ) / 3 ^ (n + 1) else 0) +
      (2 : ℝ) / 3 ^ (m + 1) ≤ cantorToReal y := by
    change _ ≤ ∑' n, if y n then (2 : ℝ) / 3 ^ (n + 1) else 0
    rw [hy_split, Finset.sum_range_succ, hym, ite_eq_left rfl]
    have htail_nn : 0 ≤ ∑' k, if y (k + (m + 1)) then (2 : ℝ) / 3 ^ (k + (m + 1) + 1) else 0 :=
      tsum_nonneg fun _ => by split_ifs <;> positivity
    linarith
  have hx_le : cantorToReal x ≤
      (Finset.range m).sum (fun n => if x n then (2 : ℝ) / 3 ^ (n + 1) else 0) +
      (1 : ℝ) / 3 ^ (m + 1) := by
    change (∑' n, if x n then (2 : ℝ) / 3 ^ (n + 1) else 0) ≤ _
    rw [hx_split, Finset.sum_range_succ, hxm, ite_eq_right Bool.false_ne_true, add_zero]
    have htail_le : (∑' k, if x (k + (m + 1)) then (2 : ℝ) / 3 ^ (k + (m + 1) + 1) else 0) ≤
        ∑' k, (2 : ℝ) / 3 ^ (m + 1 + k + 1) := by
      refine Summable.tsum_le_tsum (fun k => ?_)
        ((summable_nat_add_iff (m + 1)).mpr hsum_x)
        (((summable_nat_add_iff (m + 1)).mpr summable_two_div_three_pow).congr fun k => by
          have heq : k + (m + 1) + 1 = m + 1 + k + 1 := by omega
          rw [heq])
      split_ifs
      · apply le_of_eq
        have heq : k + (m + 1) + 1 = m + 1 + k + 1 := by omega
        rw [heq]
      · positivity
    rw [tsum_two_div_three_pow_shift m] at htail_le
    linarith
  have hpos : (0 : ℝ) < (1 : ℝ) / 3 ^ (m + 1) := by positivity
  have h2 : (2 : ℝ) / 3 ^ (m + 1) = (1 : ℝ) / 3 ^ (m + 1) + (1 : ℝ) / 3 ^ (m + 1) := by ring
  linarith

private theorem injective_cantorToReal : Injective cantorToReal := by
  classical
  intro x y hxy
  by_contra hne
  have hdiff : ∃ k, x k ≠ y k := by
    by_contra hall; push Not at hall; exact hne (funext hall)
  let m := Nat.find hdiff
  have hm_ne : x m ≠ y m := Nat.find_spec hdiff
  have hm_lt : ∀ k < m, x k = y k := fun k hk => by
    by_contra h; exact Nat.find_min hdiff hk h
  cases hx : x m <;> cases hy : y m
  · exact hm_ne (hx.trans hy.symm)
  · exact ne_of_lt (cantorToReal_lt_of_first_diff hm_lt hx hy) hxy
  · exact ne_of_gt (cantorToReal_lt_of_first_diff (fun k hk => (hm_lt k hk).symm) hy hx) hxy
  · exact hm_ne (hx.trans hy.symm)

private theorem isEmbedding_cantorToReal : IsEmbedding cantorToReal :=
  (continuous_cantorToReal.isClosedEmbedding injective_cantorToReal).isEmbedding

/-! ### 2. Galvin–Miller CH `γ`-set in `ℕ → Bool` and transport to `ℝ` -/

/-- Indicator function `ℕ → Bool` of a subset `A : Set ℕ`. -/
private def indNat (A : Set ℕ) : ℕ → Bool :=
  letI := Classical.decPred (· ∈ A)
  fun n => decide (n ∈ A)

private theorem indNat_injective : Injective indNat := by
  intro A B h
  ext n
  have hn := congrFun h n
  simpa [indNat] using hn

/-- The countable dense subset of finite-support sequences in `ℕ → Bool`. -/
private def FinSub : Set (ℕ → Bool) := {x : ℕ → Bool | {n : ℕ | x n = true}.Finite}

/-- Given a `⊆*`-decreasing family of infinite sets indexed by `{β : W1 // β < α}`, construct an
infinite pseudo-intersection `P` such that `(T β \ P).Infinite` for all `β < α`. -/
private theorem exists_strict_pseudoIntersection_W1 (α : W1) (T : {β : W1 // β < α} → Set ℕ)
    (hinf : ∀ β, (T β).Infinite)
    (hdec : ∀ β γ : {β : W1 // β < α}, β.val < γ.val → (T γ \ T β).Finite) :
    ∃ P : Set ℕ, P.Infinite ∧ (∀ β, (P \ T β).Finite) ∧ ∀ β, (T β \ P).Infinite := by
  classical
  have hbase : ∃ Q : Set ℕ, Q.Infinite ∧ ∀ β, (Q \ T β).Finite := by
    by_cases hne : Nonempty {β : W1 // β < α}
    · have hcnt : Countable {β : W1 // β < α} :=
        ((TopologyByExample.OmegaOne.countable_Iic α).mono Iio_subset_Iic_self).to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat {β : W1 // β < α}
      have hfin_inter : ∀ n : ℕ, (⋂ k ≤ n, T (e k)).Infinite := by
        intro n
        let S : Finset W1 := (Finset.range (n + 1)).image fun k => (e k).val
        have hSne : S.Nonempty :=
          ⟨(e 0).val, Finset.mem_image.mpr ⟨0, Finset.mem_range.mpr (by omega), rfl⟩⟩
        obtain ⟨k₀, hk₀, hmax⟩ := Finset.mem_image.mp (Finset.max'_mem S hSne)
        have hbad : (⋃ k ≤ n, (T (e k₀) \ T (e k))).Finite := by
          refine (finite_le_nat n).biUnion fun k hkn => ?_
          have hle : (e k).val ≤ (e k₀).val := by
            rw [hmax]
            exact Finset.le_max' S _
              (Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkn), rfl⟩)
          rcases lt_or_eq_of_le hle with hlt | heq
          · exact hdec (e k) (e k₀) hlt
          · have : e k = e k₀ := Subtype.ext heq
            rw [this, sdiff_self]; exact finite_empty
        refine ((hinf (e k₀)).sdiff hbad).mono ?_
        intro m ⟨hm0, hmnot⟩
        refine mem_iInter₂.mpr fun k hkn => ?_
        by_contra hmk
        exact hmnot (mem_iUnion₂.mpr ⟨k, hkn, hm0, hmk⟩)
      let x : ℕ → ℕ :=
        Nat.rec ((hfin_inter 0).nonempty.choose) fun n prev =>
          ((hfin_inter (n + 1)).sdiff (finite_le_nat prev)).nonempty.choose
      have hx_mem : ∀ n, x n ∈ ⋂ k ≤ n, T (e k) := by
        intro n
        cases n with
        | zero => exact (hfin_inter 0).nonempty.choose_spec
        | succ n => exact ((hfin_inter (n + 1)).sdiff (finite_le_nat (x n))).nonempty.choose_spec.1
      have hx_mono : StrictMono x := strictMono_nat_of_lt_succ fun n => by
        have hnot : x (n + 1) ∉ {m : ℕ | m ≤ x n} :=
          ((hfin_inter (n + 1)).sdiff (finite_le_nat (x n))).nonempty.choose_spec.2
        exact Nat.lt_of_not_le hnot
      refine ⟨range x, infinite_range_of_injective hx_mono.injective, fun β => ?_⟩
      obtain ⟨k, rfl⟩ := he β
      refine ((finite_lt_nat k).image x).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hnot⟩
      refine ⟨n, ?_, rfl⟩
      by_contra hge
      exact hnot (mem_iInter₂.mp (hx_mem n) k (Nat.le_of_not_lt hge))
    · exact ⟨univ, infinite_univ, fun β => (hne ⟨β⟩).elim⟩
  obtain ⟨Q, hQinf, hQsub⟩ := hbase
  -- Take even-indexed elements of `Q` so odd-indexed ones witness `(T β \ P).Infinite`.
  let P : Set ℕ := range fun k => Nat.nth (· ∈ Q) (2 * k)
  let Qodd : Set ℕ := range fun k => Nat.nth (· ∈ Q) (2 * k + 1)
  have hnth_inj : Injective (Nat.nth (· ∈ Q)) := (Nat.nth_strictMono hQinf).injective
  have hPQ : P ⊆ Q := by rintro _ ⟨k, rfl⟩; exact Nat.nth_mem_of_infinite hQinf _
  have hQoddQ : Qodd ⊆ Q := by rintro _ ⟨k, rfl⟩; exact Nat.nth_mem_of_infinite hQinf _
  have hdisj : Disjoint P Qodd := disjoint_left.mpr (by
    rintro _ ⟨k, rfl⟩ ⟨r, hEq⟩
    have := hnth_inj hEq
    omega)
  refine ⟨P, infinite_range_of_injective (fun a b h => by have := hnth_inj h; omega),
    fun β => (hQsub β).subset (sdiff_subset_sdiff hPQ Subset.rfl), fun β => ?_⟩
  have hQodd_inf : Qodd.Infinite :=
    infinite_range_of_injective fun a b h => by have := hnth_inj h; omega
  have hQodd_diff : (Qodd \ T β).Finite := (hQsub β).subset (sdiff_subset_sdiff hQoddQ Subset.rfl)
  refine (hQodd_inf.sdiff hQodd_diff).mono ?_
  intro n ⟨hnodd, hnnot⟩
  refine ⟨?_, fun hnP => disjoint_left.mp hdisj hnP hnodd⟩
  by_contra hnt
  exact hnnot ⟨hnodd, hnt⟩

/-- For any open set `U ⊆ ℕ → Bool` containing every sequence supported on `[0, t]`, there exists
`m > t` such that every `y : ℕ → Bool` vanishing on `(t, m)` belongs to `U`. -/
private theorem exists_gap_mem_open {U : Set (ℕ → Bool)} (hU : IsOpen U) (t : ℕ)
    (hcov : ∀ x : ℕ → Bool, (∀ k > t, x k = false) → x ∈ U) :
    ∃ m : ℕ, t < m ∧ ∀ y : ℕ → Bool, (∀ k, t < k → k < m → y k = false) → y ∈ U := by
  classical
  let FinS : Type := Fin (t + 1) → Bool
  let ext (s : FinS) : ℕ → Bool := fun k => if h : k < t + 1 then s ⟨k, h⟩ else false
  have hpick : ∀ s : FinS, ∃ L : ℕ, ∀ y : ℕ → Bool, (∀ k < L, y k = ext s k) → y ∈ U := by
    intro s
    have hmem : ext s ∈ U := hcov (ext s) fun k hk => by
      dsimp only [ext]; rw [dite_eq_right (by omega)]
    rw [isOpen_pi_iff] at hU
    obtain ⟨F, u, hu, hFU⟩ := hU (ext s) hmem
    let L : ℕ := if h : F.Nonempty then F.max' h + 1 else 0
    refine ⟨L, fun y hy => hFU fun i hiF => ?_⟩
    have hiL : i < L := by
      have hne : F.Nonempty := ⟨i, hiF⟩
      dsimp only [L]; rw [dite_eq_left hne]
      exact Nat.lt_succ_of_le (Finset.le_max' F i hiF)
    rw [hy i hiL]
    exact (hu i hiF).2
  choose L hL using hpick
  let m : ℕ := max (t + 1) (Finset.univ.sup L)
  refine ⟨m, by omega, fun y hy => ?_⟩
  let s : FinS := fun i => y i.val
  refine hL s y fun k hk => ?_
  have hkm : k < m := hk.trans_le ((Finset.le_sup (Finset.mem_univ s)).trans (le_max_right _ _))
  by_cases hkt : k < t + 1
  · dsimp only [ext, s]; rw [dite_eq_left hkt]
  · dsimp only [ext]; rw [dite_eq_right hkt]
    exact hy k (by omega) hkm

/-- Stage step for the Galvin–Miller CH `γ`-set: given a countable set `prev ⊆ ℕ → Bool`, an
infinite `P ⊆ ℕ`, and a sequence `S : ℕ → ℕ → {U : Set (ℕ → Bool) // IsOpen U}` satisfying the
finite-set-avoidance property on `FinSub ∪ prev`, construct an infinite `T ⊆ P` and pairwise
distinct choices `j : ℕ → ℕ` such that every `x ∈ prev` and every `indNat A` with `A ⊆* T` lies
in `(S n (j n)).val` for all but finitely many `n`. -/
private theorem galvinMiller_stage_step
    (prev : Set (ℕ → Bool)) (hcnt : prev.Countable)
    (P : Set ℕ) (hP : P.Infinite)
    (S : ℕ → ℕ → {U : Set (ℕ → Bool) // IsOpen U})
    (hgood : ∀ n : ℕ, ∀ F : Finset (ℕ → Bool), (↑F : Set (ℕ → Bool)) ⊆ FinSub ∪ prev →
      ∀ used : Finset (Set (ℕ → Bool)), ∃ j : ℕ, (S n j).val ∉ used ∧ (↑F : Set _) ⊆ (S n j).val) :
    ∃ T ⊆ P, T.Infinite ∧ ∃ j : ℕ → ℕ,
      Injective (fun n => (S n (j n)).val) ∧
      (∀ x ∈ prev, ∃ N : ℕ, ∀ n ≥ N, x ∈ (S n (j n)).val) ∧
      (∀ A : Set ℕ, (A \ T).Finite → ∃ N : ℕ, ∀ n ≥ N, indNat A ∈ (S n (j n)).val) := by
  classical
  -- Enumerate `prev` (or constant `indNat ∅ ∈ FinSub` if empty).
  have henum : ∃ e : ℕ → (ℕ → Bool), (∀ k, e k ∈ FinSub ∪ prev) ∧ ∀ x ∈ prev, ∃ k, e k = x := by
    rcases prev.eq_empty_or_nonempty with rfl | hne
    · refine ⟨fun _ => fun _ => false, fun _ => Or.inl (by simp [FinSub]), fun _ h => h.elim⟩
    · have : Countable prev := hcnt.to_subtype
      have : Nonempty prev := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat prev
      exact ⟨fun k => (e k).val, fun k => Or.inr (e k).property, fun x hx => by
        obtain ⟨k, hk⟩ := he ⟨x, hx⟩; exact ⟨k, congrArg Subtype.val hk⟩⟩
  obtain ⟨e, he_mem, he_surj⟩ := henum
  -- Finite set of all sequences vanishing above `t`.
  let finUpTo (t : ℕ) : Finset (ℕ → Bool) :=
    (Finset.univ : Finset (Fin (t + 1) → Bool)).image fun s k =>
      if h : k < t + 1 then s ⟨k, h⟩ else false
  have hfinUpTo_sub : ∀ t, (↑(finUpTo t) : Set (ℕ → Bool)) ⊆ FinSub := by
    intro t x hx
    obtain ⟨s, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hx)
    refine (finite_lt_nat (t + 1)).subset fun k hk => ?_
    by_contra hge
    have hge' : ¬ k < t + 1 := hge
    change (if h : k < t + 1 then s ⟨k, h⟩ else false) = true at hk
    rw [dite_eq_right hge'] at hk
    exact Bool.false_ne_true hk
  -- Single-step chooser: given `(n, t, used)`, pick `j`, `m > t`, and next `t' ∈ P` with `t' ≥ m`.
  have hnext : ∀ (n t : ℕ) (used : Finset (Set (ℕ → Bool))),
      ∃ (j m t' : ℕ),
        (S n j).val ∉ used ∧
        (∀ k ≤ n, e k ∈ (S n j).val) ∧
        t < m ∧
        (∀ y : ℕ → Bool, (∀ k, t < k → k < m → y k = false) → y ∈ (S n j).val) ∧
        t' ∈ P ∧ m ≤ t' := by
    intro n t used
    let F : Finset (ℕ → Bool) := finUpTo t ∪ (Finset.range (n + 1)).image e
    have hFsub : (↑F : Set (ℕ → Bool)) ⊆ FinSub ∪ prev := by
      intro x hx
      rcases Finset.mem_union.mp (Finset.mem_coe.mp hx) with hx1 | hx2
      · exact Or.inl (hfinUpTo_sub t hx1)
      · obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp hx2
        exact he_mem k
    obtain ⟨j, hjnot, hjF⟩ := hgood n F hFsub used
    have hcov : ∀ x : ℕ → Bool, (∀ k > t, x k = false) → x ∈ (S n j).val := by
      intro x hx
      refine hjF (Finset.mem_coe.mpr (Finset.mem_union_left _ (Finset.mem_image.mpr ?_)))
      refine ⟨fun i => x i.val, Finset.mem_univ _, ?_⟩
      ext k
      by_cases hk : k < t + 1
      · simp [hk]
      · simp [hk, hx k (by omega)]
    obtain ⟨m, htm, hm_gap⟩ := exists_gap_mem_open (S n j).property t hcov
    obtain ⟨t', ht'P, ht'ge⟩ := (hP.sdiff (finite_lt_nat m)).nonempty
    refine ⟨j, m, t', hjnot, fun k hkn => hjF (Finset.mem_coe.mpr (Finset.mem_union_right _
      (Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkn), rfl⟩))),
      htm, hm_gap, ht'P, Nat.le_of_not_lt ht'ge⟩
  -- Build state `(t_n, used_n)` by recursion on `n`.
  let state : ℕ → ℕ × Finset (Set (ℕ → Bool)) :=
    Nat.rec (hP.nonempty.choose, ∅) fun n st =>
      let h := hnext n st.1 st.2
      let j := h.choose
      let t' := h.choose_spec.choose_spec.choose
      (t', insert (S n j).val st.2)
  have hst0 : state 0 = (hP.nonempty.choose, ∅) := rfl
  have hstS : ∀ n, state (n + 1) =
      let h := hnext n (state n).1 (state n).2
      (h.choose_spec.choose_spec.choose, insert (S n h.choose).val (state n).2) := fun _ => rfl
  let t : ℕ → ℕ := fun n => (state n).1
  let j : ℕ → ℕ := fun n => (hnext n (state n).1 (state n).2).choose
  let m : ℕ → ℕ := fun n => (hnext n (state n).1 (state n).2).choose_spec.choose
  have hspec : ∀ n, (S n (j n)).val ∉ (state n).2 ∧
      (∀ k ≤ n, e k ∈ (S n (j n)).val) ∧
      t n < m n ∧
      (∀ y : ℕ → Bool, (∀ k, t n < k → k < m n → y k = false) → y ∈ (S n (j n)).val) ∧
      t (n + 1) ∈ P ∧ m n ≤ t (n + 1) := fun n =>
    (hnext n (state n).1 (state n).2).choose_spec.choose_spec.choose_spec
  have htP : ∀ n, t n ∈ P := by
    intro n
    cases n with
    | zero => exact hP.nonempty.choose_spec
    | succ n => exact (hspec n).2.2.2.2.1
  have ht_mono : StrictMono t := strictMono_nat_of_lt_succ fun n =>
    (hspec n).2.2.1.trans_le (hspec n).2.2.2.2.2
  have hused_mem : ∀ {a b : ℕ}, a < b → (S a (j a)).val ∈ (state b).2 := by
    intro a b hab
    induction b with
    | zero => omega
    | succ b ih =>
      rw [hstS]
      rcases lt_or_eq_of_le (Nat.le_of_lt_succ hab) with hlt | rfl
      · exact Finset.mem_insert_of_mem (ih hlt)
      · exact Finset.mem_insert_self _ _
  have hj_inj : Injective (fun n => (S n (j n)).val) := by
    intro a b hab
    dsimp only at hab
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact (hspec b).1 (by rw [← hab]; exact hused_mem hlt)
    · exact (hspec a).1 (by rw [hab]; exact hused_mem hgt)
  refine ⟨range t, by rintro _ ⟨n, rfl⟩; exact htP n,
    infinite_range_of_injective ht_mono.injective, j, hj_inj, fun x hx => ?_, fun A hAfin => ?_⟩
  · obtain ⟨k, rfl⟩ := he_surj x hx
    exact ⟨k, fun n hkn => (hspec n).2.1 k hkn⟩
  · obtain ⟨K, hK⟩ := hAfin.bddAbove
    refine ⟨K + 1, fun n hn => (hspec n).2.2.2.1 (indNat A) fun k hk1 hk2 => ?_⟩
    have hknA : k ∉ A := by
      intro hkA
      by_cases hkT : k ∈ range t
      · obtain ⟨r, rfl⟩ := hkT
        have hnr : n < r := ht_mono.lt_iff_lt.mp hk1
        have h1 : t (n + 1) ≤ t r := ht_mono.monotone (Nat.succ_le_of_lt hnr)
        have h2 : m n ≤ t (n + 1) := (hspec n).2.2.2.2.2
        omega
      · have hle : k ≤ K := hK ⟨hkA, hkT⟩
        have htn : n ≤ t n := ht_mono.id_le n
        omega
    simp [indNat, hknA]

/-- Every open `ω`-cover of a second-countable space contains a countable open `ω`-subcover. -/
private theorem exists_countable_sub_omegaCover {X : Type} [TopologicalSpace X]
    [SecondCountableTopology X] {𝒰 : Set (Set X)} (h𝒰 : 𝒰 ∈ omegaCovers X) :
    ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ 𝒱 ∈ omegaCovers X := by
  classical
  have hstep : ∀ k : ℕ, ∃ 𝒱 : Set (Set X), 𝒱 ⊆ 𝒰 ∧ 𝒱.Countable ∧
      ∀ f : Fin k → X, ∃ U ∈ 𝒱, ∀ i : Fin k, f i ∈ U := by
    intro k
    let W : 𝒰 → Set (Fin k → X) := fun U => {f | ∀ i : Fin k, f i ∈ U.val}
    have hWopen : ∀ U : 𝒰, IsOpen (W U) := fun U => by
      have heq : W U = ⋂ i : Fin k, (fun f : Fin k → X => f i) ⁻¹' U.val := by ext f; simp [W]
      rw [heq]
      exact isOpen_iInter_of_finite fun i =>
        (h𝒰.1.isOpen U.val U.property).preimage (continuous_apply i)
    obtain ⟨S, hScnt, hSeq⟩ := isOpen_iUnion_countable W hWopen
    refine ⟨Subtype.val '' S, by rintro _ ⟨U, -, rfl⟩; exact U.property, hScnt.image _, fun f => ?_⟩
    obtain ⟨U, hU𝒰, hF⟩ := h𝒰.2.finite_subset (Finset.univ.image f)
    have hfU : f ∈ ⋃ U : 𝒰, W U :=
      mem_iUnion.mpr ⟨⟨U, hU𝒰⟩, fun i => hF (Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩)⟩
    rw [← hSeq] at hfU
    obtain ⟨U', hU'S, hfU'⟩ := mem_iUnion₂.mp hfU
    exact ⟨U'.val, ⟨U', hU'S, rfl⟩, hfU'⟩
  choose 𝒱 h𝒱sub h𝒱cnt h𝒱cov using hstep
  obtain ⟨U₀, hU₀⟩ := h𝒰.1.nonempty
  let 𝒱all : Set (Set X) := insert U₀ (⋃ k : ℕ, 𝒱 k)
  have hsub : 𝒱all ⊆ 𝒰 := by
    rintro U (rfl | hU)
    · exact hU₀
    · obtain ⟨k, hUk⟩ := mem_iUnion.mp hU; exact h𝒱sub k hUk
  refine ⟨𝒱all, hsub, (countable_iUnion h𝒱cnt).insert U₀, ?_, ?_⟩
  · refine ⟨⟨⟨U₀, mem_insert U₀ _⟩, fun x => ?_, fun h => h𝒰.1.not_univ (hsub h)⟩,
      fun U hU => h𝒰.1.isOpen U (hsub hU)⟩
    obtain ⟨U, hU1, hxU⟩ := h𝒱cov 1 (fun _ => x)
    exact ⟨U, mem_insert_of_mem _ (mem_iUnion.mpr ⟨1, hU1⟩), hxU ⟨0, by omega⟩⟩
  · refine ⟨⟨⟨U₀, mem_insert U₀ _⟩, fun x => ?_, fun h => h𝒰.1.not_univ (hsub h)⟩, fun F => ?_⟩
    · obtain ⟨U, hU1, hxU⟩ := h𝒱cov 1 (fun _ => x)
      exact ⟨U, mem_insert_of_mem _ (mem_iUnion.mpr ⟨1, hU1⟩), hxU ⟨0, by omega⟩⟩
    · let e := F.equivFin
      obtain ⟨U, hUk, hUcov⟩ := h𝒱cov F.card (fun i => (e.symm i).val)
      refine ⟨U, mem_insert_of_mem _ (mem_iUnion.mpr ⟨F.card, hUk⟩), fun x hx => ?_⟩
      simpa using hUcov (e ⟨x, hx⟩)

/-- Under CH (`𝔠 = ℵ₁`), sequences of sequences of open sets in `ℕ → Bool` have cardinality
at most `#W1 = ℵ₁`. -/
private theorem openSeq_card_le_omegaOne (hCH : Cardinal.continuum.{0} = ℵ₁) :
    #(ℕ → ℕ → {U : Set (ℕ → Bool) // IsOpen U}) ≤ #W1 := by
  classical
  obtain ⟨ℬ, hℬcnt, -, hℬbasis⟩ := exists_countable_basis (ℕ → Bool)
  have hopen_le : #{U : Set (ℕ → Bool) // IsOpen U} ≤ 𝔠 := by
    let φ : {U : Set (ℕ → Bool) // IsOpen U} → Set ℬ := fun U => {B : ℬ | B.val ⊆ U.val}
    have hφ_inj : Injective φ := by
      intro U V hUV
      apply Subtype.ext
      ext x
      constructor
      · intro hx
        obtain ⟨B, hBℬ, hxB, hBU⟩ := hℬbasis.exists_subset_of_mem_open hx U.property
        have hmem : (⟨B, hBℬ⟩ : ℬ) ∈ φ U := hBU
        rw [hUV] at hmem
        exact hmem hxB
      · intro hx
        obtain ⟨B, hBℬ, hxB, hBV⟩ := hℬbasis.exists_subset_of_mem_open hx V.property
        have hmem : (⟨B, hBℬ⟩ : ℬ) ∈ φ V := hBV
        rw [← hUV] at hmem
        exact hmem hxB
    have hℬle : #ℬ ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hℬcnt
    calc #{U : Set (ℕ → Bool) // IsOpen U} ≤ #(Set ℬ) := Cardinal.mk_le_of_injective hφ_inj
      _ = 2 ^ #ℬ := Cardinal.mk_set
      _ ≤ 2 ^ (ℵ₀ : Cardinal.{0}) := Cardinal.power_le_power_left (by norm_num) hℬle
      _ = 𝔠 := Cardinal.two_power_aleph0
  have h1 : #(ℕ → {U : Set (ℕ → Bool) // IsOpen U}) ≤ 𝔠 := by
    simp only [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id]
    calc #{U : Set (ℕ → Bool) // IsOpen U} ^ (ℵ₀ : Cardinal.{0})
        ≤ 𝔠 ^ (ℵ₀ : Cardinal.{0}) := Cardinal.power_le_power_right hopen_le
      _ = (2 ^ (ℵ₀ : Cardinal.{0})) ^ (ℵ₀ : Cardinal.{0}) := by rw [Cardinal.two_power_aleph0]
      _ = 2 ^ ((ℵ₀ : Cardinal.{0}) * ℵ₀) := Cardinal.power_mul.symm
      _ = 𝔠 := by rw [Cardinal.mul_eq_self le_rfl, Cardinal.two_power_aleph0]
  have h1' : #{U : Set (ℕ → Bool) // IsOpen U} ^ (ℵ₀ : Cardinal.{0}) ≤ 𝔠 := by
    simpa only [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id] using h1
  simp only [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id]
  calc (#{U : Set (ℕ → Bool) // IsOpen U} ^ (ℵ₀ : Cardinal.{0})) ^ (ℵ₀ : Cardinal.{0})
      ≤ 𝔠 ^ (ℵ₀ : Cardinal.{0}) := Cardinal.power_le_power_right h1'
    _ = (2 ^ (ℵ₀ : Cardinal.{0})) ^ (ℵ₀ : Cardinal.{0}) := by rw [Cardinal.two_power_aleph0]
    _ = 2 ^ ((ℵ₀ : Cardinal.{0}) * ℵ₀) := Cardinal.power_mul.symm
    _ = 𝔠 := by rw [Cardinal.mul_eq_self le_rfl, Cardinal.two_power_aleph0]
    _ = #W1 := by rw [hCH, TopologyByExample.OrdinalCardinalities.omegaOne]

/-- Under CH (`𝔠 = ℵ₁`), there exists a `γ`-set `X ⊆ ℕ → Bool` of cardinality `ℵ₁`
(Galvin–Miller 1984). -/
private theorem exists_gammaSet_cantor_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ X : Set (ℕ → Bool), #X = ℵ₁ ∧ IsGammaSpace X := by
  classical
  let OpenSeq : Type := ℕ → ℕ → {U : Set (ℕ → Bool) // IsOpen U}
  obtain ⟨ι, hιinj⟩ := (Cardinal.le_def OpenSeq W1).mp (openSeq_card_le_omegaOne hCH)
  have hOSne : Nonempty OpenSeq := ⟨fun _ _ => ⟨univ, isOpen_univ⟩⟩
  let enum : W1 → OpenSeq := Function.invFun ι
  have henum_surj : Surjective enum := Function.invFun_surjective hιinj
  -- Transfinite recursion on `W1` building strictly `⊆*`-decreasing infinite `T α ⊆ ℕ`.
  let step : ∀ α : W1, (∀ β : W1, β < α → Set ℕ) → Set ℕ := fun α prev =>
    if h : (∀ β : {β : W1 // β < α}, (prev β.val β.property).Infinite) ∧
        (∀ β γ : {β : W1 // β < α}, β.val < γ.val →
          (prev γ.val γ.property \ prev β.val β.property).Finite) then
      let hP := exists_strict_pseudoIntersection_W1 α (fun β => prev β.val β.property) h.1 h.2
      let prevPts : Set (ℕ → Bool) :=
        range fun β : {β : W1 // β < α} => indNat (prev β.val β.property)
      have hcnt : prevPts.Countable := by
        have : Countable {β : W1 // β < α} :=
          ((TopologyByExample.OmegaOne.countable_Iic α).mono Iio_subset_Iic_self).to_subtype
        exact countable_range _
      if hg : ∀ n : ℕ, ∀ F : Finset (ℕ → Bool), (↑F : Set (ℕ → Bool)) ⊆ FinSub ∪ prevPts →
          ∀ used : Finset (Set (ℕ → Bool)),
            ∃ j : ℕ, (enum α n j).val ∉ used ∧ (↑F : Set _) ⊆ (enum α n j).val then
        (galvinMiller_stage_step prevPts hcnt hP.choose hP.choose_spec.1 (enum α) hg).choose
      else hP.choose
    else univ
  let T : W1 → Set ℕ := WellFounded.fix wellFounded_lt step
  have hT_eq : ∀ α : W1, T α = step α (fun β _ => T β) := fun α =>
    WellFounded.fix_eq wellFounded_lt step α
  have hT_chain : ∀ α : W1, (T α).Infinite ∧
      (∀ β < α, (T α \ T β).Finite) ∧ (∀ β < α, (T β \ T α).Infinite) := by
    intro α
    refine WellFounded.induction
      (C := fun α => (T α).Infinite ∧
        (∀ β < α, (T α \ T β).Finite) ∧ (∀ β < α, (T β \ T α).Infinite))
      wellFounded_lt α fun α ih => ?_
    have hcond : (∀ β : {β : W1 // β < α}, (T β.val).Infinite) ∧
        (∀ β γ : {β : W1 // β < α}, β.val < γ.val → (T γ.val \ T β.val).Finite) :=
      ⟨fun β => (ih β.val β.property).1, fun β γ hlt => (ih γ.val γ.property).2.1 β.val hlt⟩
    rw [hT_eq α]
    dsimp only [step]
    rw [dite_eq_left hcond]
    set hP := exists_strict_pseudoIntersection_W1 α (fun β => T β.val) hcond.1 hcond.2
    split_ifs with hg
    · have hcnt_prev : (range fun β : {β : W1 // β < α} => indNat (T β.val)).Countable := by
        have : Countable {β : W1 // β < α} :=
          ((TopologyByExample.OmegaOne.countable_Iic α).mono Iio_subset_Iic_self).to_subtype
        exact countable_range _
      set hG := galvinMiller_stage_step (range fun β : {β : W1 // β < α} => indNat (T β.val))
        hcnt_prev hP.choose hP.choose_spec.1 (enum α) hg
      refine ⟨hG.choose_spec.2.1, fun β hβα =>
        (hP.choose_spec.2.1 ⟨β, hβα⟩).subset (sdiff_subset_sdiff hG.choose_spec.1 Subset.rfl),
        fun β hβα => (hP.choose_spec.2.2 ⟨β, hβα⟩).mono
          (sdiff_subset_sdiff Subset.rfl hG.choose_spec.1)⟩
    · exact ⟨hP.choose_spec.1, fun β hβα => hP.choose_spec.2.1 ⟨β, hβα⟩,
        fun β hβα => hP.choose_spec.2.2 ⟨β, hβα⟩⟩
  have hT_inj : Injective T := by
    intro α β h
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · have hinf := (hT_chain β).2.2 α hlt
      rw [h, Set.sdiff_self] at hinf; exact (hinf finite_empty).elim
    · rfl
    · have hinf := (hT_chain α).2.2 β hgt
      rw [h, Set.sdiff_self] at hinf; exact (hinf finite_empty).elim
  let X : Set (ℕ → Bool) := FinSub ∪ range fun α : W1 => indNat (T α)
  have hXcard : #X = ℵ₁ := by
    have hge : ℵ₁ ≤ #X := by
      rw [← TopologyByExample.OrdinalCardinalities.omegaOne]
      refine Cardinal.mk_le_of_injective
        (f := fun α : W1 => (⟨indNat (T α), Or.inr ⟨α, rfl⟩⟩ : X)) fun α β h => ?_
      exact hT_inj (indNat_injective (congrArg Subtype.val h))
    have hle : #X ≤ ℵ₁ := by
      have hC : #(ℕ → Bool) = ℵ₁ := by
        simp only [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.mk_bool, Cardinal.lift_id,
          Cardinal.two_power_aleph0, hCH]
      exact (Cardinal.mk_le_of_injective Subtype.val_injective).trans hC.le
    exact le_antisymm hle hge
  refine ⟨X, hXcard, fun 𝒰 h𝒰 => ?_⟩
  -- Take a countable sub-`ω`-cover `𝒱 n ⊆ 𝒰 n` and lift canonically to open sets of `ℕ → Bool`.
  have hsub_cnt : ∀ n, ∃ 𝒱 ⊆ 𝒰 n, 𝒱.Countable ∧ 𝒱 ∈ omegaCovers X :=
    fun n => exists_countable_sub_omegaCover (h𝒰 n)
  choose 𝒱 h𝒱sub h𝒱cnt h𝒱om using hsub_cnt
  let lift (W : Set X) : Set (ℕ → Bool) :=
    ⋃₀ {V : Set (ℕ → Bool) | IsOpen V ∧ (Subtype.val : X → ℕ → Bool) ⁻¹' V ⊆ W}
  have hlift_open : ∀ W : Set X, IsOpen (lift W) := fun W =>
    isOpen_sUnion fun _ h => h.1
  have hlift_pre : ∀ W : Set X, IsOpen W → (Subtype.val : X → ℕ → Bool) ⁻¹' (lift W) = W := by
    intro W hW
    ext x
    constructor
    · rintro ⟨V, ⟨_, hVW⟩, hxV⟩
      exact hVW hxV
    · intro hxW
      rw [isOpen_induced_iff] at hW
      obtain ⟨V, hVopen, hVeq⟩ := hW
      exact ⟨V, ⟨hVopen, by rw [hVeq]⟩, by rw [← hVeq] at hxW; exact hxW⟩
  have henumV : ∀ n, ∃ w : ℕ → Set X, (∀ k, w k ∈ 𝒱 n) ∧ ∀ W ∈ 𝒱 n, ∃ k, w k = W := by
    intro n
    have : Countable (𝒱 n) := (h𝒱cnt n).to_subtype
    have : Nonempty (𝒱 n) := (h𝒱om n).1.nonempty.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat (𝒱 n)
    exact ⟨fun k => (e k).val, fun k => (e k).property, fun W hW => by
      obtain ⟨k, hk⟩ := he ⟨W, hW⟩; exact ⟨k, congrArg Subtype.val hk⟩⟩
  choose w hw_mem hw_surj using henumV
  let S : OpenSeq := fun n k => ⟨lift (w n k), hlift_open (w n k)⟩
  obtain ⟨α, hα⟩ := henum_surj S
  have hcond : (∀ β : {β : W1 // β < α}, (T β.val).Infinite) ∧
      (∀ β γ : {β : W1 // β < α}, β.val < γ.val → (T γ.val \ T β.val).Finite) :=
    ⟨fun β => (hT_chain β.val).1, fun β γ hlt => (hT_chain γ.val).2.1 β.val hlt⟩
  let prevPts : Set (ℕ → Bool) := range fun β : {β : W1 // β < α} => indNat (T β.val)
  have hg : ∀ n : ℕ, ∀ F : Finset (ℕ → Bool), (↑F : Set (ℕ → Bool)) ⊆ FinSub ∪ prevPts →
      ∀ used : Finset (Set (ℕ → Bool)),
        ∃ k : ℕ, (enum α n k).val ∉ used ∧ (↑F : Set _) ⊆ (enum α n k).val := by
    intro n F hFsub used
    rw [hα]
    have hFX : ∀ x ∈ F, x ∈ X := fun x hx => by
      rcases hFsub (Finset.mem_coe.mpr hx) with h1 | ⟨⟨β, -⟩, rfl⟩
      · exact Or.inl h1
      · exact Or.inr ⟨β, rfl⟩
    let FX : Finset X := F.attach.image fun x => ⟨x.val, hFX x.val x.property⟩
    let usedX : Set (Set X) := (fun V => (Subtype.val : X → ℕ → Bool) ⁻¹' V) '' (used : Set _)
    have husedX_fin : usedX.Finite := used.finite_toSet.image _
    obtain ⟨W, ⟨hWV, hWnot⟩, hFXW⟩ := (h𝒱om n).2.finite_subset_avoid FX husedX_fin
    obtain ⟨k, rfl⟩ := hw_surj n W hWV
    refine ⟨k, fun hmem => hWnot ⟨lift (w n k), Finset.mem_coe.mp hmem,
      hlift_pre (w n k) ((h𝒱om n).1.isOpen _ hWV)⟩, fun x hxF => ?_⟩
    have hxX : (⟨x, hFX x (Finset.mem_coe.mp hxF)⟩ : X) ∈ w n k :=
      hFXW (Finset.mem_image.mpr ⟨⟨x, Finset.mem_coe.mp hxF⟩, Finset.mem_attach _ _, rfl⟩)
    rw [← hlift_pre (w n k) ((h𝒱om n).1.isOpen _ hWV)] at hxX
    exact hxX
  -- Extract the witness sequence `j : ℕ → ℕ` from stage `α`.
  have hprev_cnt : prevPts.Countable := by
    have : Countable {β : W1 // β < α} :=
      ((TopologyByExample.OmegaOne.countable_Iic α).mono Iio_subset_Iic_self).to_subtype
    exact countable_range _
  let hP := exists_strict_pseudoIntersection_W1 α (fun β => T β.val) hcond.1 hcond.2
  have hTα : T α = (galvinMiller_stage_step prevPts hprev_cnt hP.choose hP.choose_spec.1
      (enum α) hg).choose := by
    rw [hT_eq α]
    dsimp only [step]
    rw [dite_eq_left hcond, dite_eq_left hg]
  obtain ⟨j, hj_inj, hj_prev, hj_tail⟩ :=
    (galvinMiller_stage_step prevPts hprev_cnt hP.choose hP.choose_spec.1 (enum α) hg
      ).choose_spec.2.2
  rw [← hTα] at hj_tail
  have hex_all : ∀ x : X, ∃ N : ℕ, ∀ n ≥ N, x ∈ w n (j n) := by
    intro x
    have hex : ∃ N : ℕ, ∀ n ≥ N, x.val ∈ (enum α n (j n)).val := by
      rcases x.property with hxFin | ⟨γ, hγ⟩
      · have hA : ({n : ℕ | x.val n = true} \ T α).Finite := hxFin.subset sdiff_subset
        obtain ⟨N, hN⟩ := hj_tail {n : ℕ | x.val n = true} hA
        refine ⟨N, fun n hn => ?_⟩
        have hx_eq : indNat {n : ℕ | x.val n = true} = x.val := by ext k; simp [indNat]
        rw [← hx_eq]; exact hN n hn
      · rcases lt_or_ge γ α with hlt | hge
        · rw [← hγ]; exact hj_prev (indNat (T γ)) ⟨⟨γ, hlt⟩, rfl⟩
        · have hdiff : (T γ \ T α).Finite := by
            rcases lt_or_eq_of_le hge with hgt | rfl
            · exact (hT_chain γ).2.1 α hgt
            · rw [Set.sdiff_self]; exact finite_empty
          rw [← hγ]; exact hj_tail (T γ) hdiff
    obtain ⟨N, hN⟩ := hex
    refine ⟨N, fun n hn => ?_⟩
    have hmem := hN n hn
    rw [hα] at hmem
    have hpre := hlift_pre (w n (j n)) ((h𝒱om n).1.isOpen _ (hw_mem n (j n)))
    rw [← hpre]; exact hmem
  have hcov : IsCover (range fun n => w n (j n)) :=
    ⟨⟨w 0 (j 0), ⟨0, rfl⟩⟩,
      fun x => let ⟨N, hN⟩ := hex_all x; ⟨w N (j N), ⟨N, rfl⟩, hN N le_rfl⟩,
      fun ⟨n, hn⟩ => (h𝒰 n).1.not_univ (hn ▸ h𝒱sub n (hw_mem n (j n)))⟩
  refine ⟨fun n => w n (j n), fun n => h𝒱sub n (hw_mem n (j n)),
    ⟨hcov, fun _ ⟨n, hn⟩ => hn ▸ (h𝒰 n).1.isOpen _ (h𝒱sub n (hw_mem n (j n)))⟩,
    ⟨hcov, infinite_range_of_injective fun a b hab => hj_inj (by
      rw [hα]; change lift (w a (j a)) = lift (w b (j b)); rw [hab]), fun x => ?_⟩⟩
  obtain ⟨N, hN⟩ := hex_all x
  refine ((finite_lt_nat N).image fun n => w n (j n)).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hnot⟩
  exact ⟨n, by by_contra hge; exact hnot (hN n (Nat.le_of_not_lt hge)), rfl⟩

/-- Homeomorphic invariance of `IsGammaSpace`. -/
private theorem isGammaSpace_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : IsGammaSpace X) : IsGammaSpace Y := by
  classical
  intro 𝒰 h𝒰
  let 𝒱 : ℕ → Set (Set X) := fun n => (fun U => e ⁻¹' U) '' 𝒰 n
  have h𝒱 : ∀ n, 𝒱 n ∈ omegaCovers X := by
    intro n
    refine ⟨⟨⟨?_, ?_, ?_⟩, ?_⟩, ⟨⟨?_, ?_, ?_⟩, ?_⟩⟩
    · obtain ⟨U, hU⟩ := (h𝒰 n).1.nonempty; exact ⟨e ⁻¹' U, ⟨U, hU, rfl⟩⟩
    · intro x; obtain ⟨U, hU, hx⟩ := (h𝒰 n).1.covers (e x); exact ⟨e ⁻¹' U, ⟨U, hU, rfl⟩, hx⟩
    · rintro ⟨U, hU, hEq⟩
      apply (h𝒰 n).1.not_univ
      have : U = univ := by
        ext y; have h := Set.ext_iff.mp hEq (e.symm y); simpa using h
      rwa [← this]
    · rintro _ ⟨U, hU, rfl⟩; exact ((h𝒰 n).1.isOpen U hU).preimage e.continuous
    · obtain ⟨U, hU⟩ := (h𝒰 n).1.nonempty; exact ⟨e ⁻¹' U, ⟨U, hU, rfl⟩⟩
    · intro x; obtain ⟨U, hU, hx⟩ := (h𝒰 n).1.covers (e x); exact ⟨e ⁻¹' U, ⟨U, hU, rfl⟩, hx⟩
    · rintro ⟨U, hU, hEq⟩
      apply (h𝒰 n).1.not_univ
      have : U = univ := by
        ext y; have h := Set.ext_iff.mp hEq (e.symm y); simpa using h
      rwa [← this]
    · intro F
      obtain ⟨U, hU, hFU⟩ := (h𝒰 n).2.finite_subset (F.image e)
      exact ⟨e ⁻¹' U, ⟨U, hU, rfl⟩, fun x hx => hFU (Finset.mem_image.mpr ⟨x, hx, rfl⟩)⟩
  obtain ⟨V, hVmem, hVgam⟩ := hX 𝒱 h𝒱
  choose U hUmem hUeq using hVmem
  refine ⟨U, hUmem, ?_, ?_⟩
  · refine ⟨⟨⟨U 0, ⟨0, rfl⟩⟩, fun y => ?_, fun h => by
        obtain ⟨n, hn⟩ := h; exact (h𝒰 n).1.not_univ (hn ▸ hUmem n)⟩,
      fun _ ⟨n, hn⟩ => hn ▸ (h𝒰 n).1.isOpen _ (hUmem n)⟩
    obtain ⟨_, ⟨n, rfl⟩, hy⟩ := hVgam.1.covers (e.symm y)
    rw [← hUeq n] at hy
    exact ⟨U n, ⟨n, rfl⟩, by simpa using hy⟩
  · refine ⟨⟨⟨U 0, ⟨0, rfl⟩⟩, fun y => ?_, fun h => by
        obtain ⟨n, hn⟩ := h; exact (h𝒰 n).1.not_univ (hn ▸ hUmem n)⟩, ?_, fun y => ?_⟩
    · obtain ⟨_, ⟨n, rfl⟩, hy⟩ := hVgam.1.covers (e.symm y)
      rw [← hUeq n] at hy
      exact ⟨U n, ⟨n, rfl⟩, by simpa using hy⟩
    · have hpre_img : (fun W : Set Y => e ⁻¹' W) '' range U = range V := by
        ext W; constructor
        · rintro ⟨_, ⟨n, rfl⟩, rfl⟩; exact ⟨n, (hUeq n).symm⟩
        · rintro ⟨n, rfl⟩; exact ⟨U n, ⟨n, rfl⟩, hUeq n⟩
      intro hfin
      exact hVgam.2.infinite (hpre_img ▸ hfin.image _)
    · have hfin := hVgam.2.finite_missing (e.symm y)
      refine (hfin.image (fun W : Set X => e.symm ⁻¹' W)).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hy⟩
      refine ⟨V n, ⟨⟨n, rfl⟩, fun h => hy ?_⟩, ?_⟩
      · rw [← hUeq n] at h; simpa using h
      · rw [← hUeq n]; ext z; simp

/-- Under CH (`𝔠 = ℵ₁`), there exists a `γ`-set `X ⊆ ℝ` of cardinality `ℵ₁`. -/
private theorem exists_gammaSet_real_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ X : Set ℝ, #X = ℵ₁ ∧ IsGammaSpace X := by
  obtain ⟨XC, hXCcard, hXCgam⟩ := exists_gammaSet_cantor_of_ch hCH
  let X : Set ℝ := cantorToReal '' XC
  let toX : XC → X :=
    Set.codRestrict (cantorToReal ∘ Subtype.val) X fun x => ⟨x.val, x.property, rfl⟩
  have htoX_emb : IsEmbedding toX :=
    (isEmbedding_cantorToReal.comp IsEmbedding.subtypeVal).codRestrict X
      fun x => ⟨x.val, x.property, rfl⟩
  let e : XC ≃ₜ X :=
    { toFun := toX
      invFun := fun y => ⟨y.property.choose, y.property.choose_spec.1⟩
      left_inv := fun x => Subtype.ext (injective_cantorToReal (toX x).property.choose_spec.2)
      right_inv := fun y => Subtype.ext y.property.choose_spec.2
      continuous_toFun := htoX_emb.continuous
      continuous_invFun := htoX_emb.continuous_iff.mpr (by
        have hcomp : (toX ∘ fun y : X => (⟨y.property.choose, y.property.choose_spec.1⟩ : XC)) =
            id := funext fun y => Subtype.ext y.property.choose_spec.2
        rw [hcomp]; exact continuous_id) }
  refine ⟨X, ?_, isGammaSpace_of_homeomorph e hXCgam⟩
  rw [← hXCcard]
  exact Cardinal.mk_congr e.symm.toEquiv

/-- Under CH (`𝔠 = ℵ₁`), there exists an `S₁(Γ, Γ)` set of reals of cardinality `𝔟`
(`TBE-OP-0396`). -/
theorem s1GammaGammaSetOfRealsOfCardB_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    S1GammaGammaSetOfRealsOfCardB := by
  obtain ⟨X, hXcard, hXgam⟩ := exists_gammaSet_real_of_ch hCH
  refine ⟨X, by rw [hXcard, boundingNumber_eq_aleph_one_of_ch hCH], fun 𝒰 h𝒰 => ?_⟩
  exact hXgam 𝒰 fun n => gammaCovers_subset_omegaCovers (h𝒰 n)

/-- Under CH (`𝔠 = ℵ₁`), there exists an `S_fin(Ω, Ω)` set of reals of cardinality `𝔡`
(`TBE-OP-0397`). -/
theorem sfinOmegaOmegaSetOfRealsOfCardD_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    SfinOmegaOmegaSetOfRealsOfCardD := by
  obtain ⟨X, hXcard, hXgam⟩ := exists_gammaSet_real_of_ch hCH
  refine ⟨X, by rw [hXcard, dominatingNumber_eq_aleph_one_of_ch hCH], fun 𝒰 h𝒰 => ?_⟩
  obtain ⟨U, hUmem, hUgam⟩ := hXgam 𝒰 h𝒰
  refine ⟨fun n => {U n}, fun n => ⟨finite_singleton _, singleton_subset_iff.mpr (hUmem n)⟩, ?_⟩
  have heq : (⋃ n : ℕ, ({U n} : Set (Set X))) = range U := by ext V; simp [eq_comm]
  rw [heq]
  exact gammaCovers_subset_omegaCovers hUgam

/-! ### 3. ZFC countable-union theorem for `S₁(Γ, Γ)` and `add(S₁(Γ, Γ)) = 𝔟` under CH
(TBE-OP-1002) -/

/-- Helper to construct membership in `gammaCovers X` without repeating cover fields. -/
private theorem mk_mem_gammaCovers {X : Type} [TopologicalSpace X] {𝒰 : Set (Set X)}
    (hinf : 𝒰.Infinite) (hopen : ∀ U ∈ 𝒰, IsOpen U) (hnot : univ ∉ 𝒰)
    (hmiss : ∀ x : X, {U ∈ 𝒰 | x ∉ U}.Finite) : 𝒰 ∈ gammaCovers X := by
  have hcov : ∀ x : X, ∃ U ∈ 𝒰, x ∈ U := fun x => by
    obtain ⟨U, hU, hnotmiss⟩ := (hinf.sdiff (hmiss x)).nonempty
    exact ⟨U, hU, by by_contra hx; exact hnotmiss ⟨hU, hx⟩⟩
  exact ⟨⟨⟨hinf.nonempty, hcov, hnot⟩, hopen⟩, ⟨⟨hinf.nonempty, hcov, hnot⟩, hinf, hmiss⟩⟩

/-- Pulling back a `γ`-cover along a homeomorphism preserves `gammaCovers`. -/
private theorem gammaCovers_preimage_homeomorph {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) {𝒰 : Set (Set Y)} (h𝒰 : 𝒰 ∈ gammaCovers Y) :
    (fun U => e ⁻¹' U) '' 𝒰 ∈ gammaCovers X := by
  have hpre_inj : Injective (fun U : Set Y => e ⁻¹' U) := by
    intro U V hUV
    ext y
    have h := Set.ext_iff.mp hUV (e.symm y)
    simpa using h
  refine mk_mem_gammaCovers (h𝒰.2.infinite.image hpre_inj.injOn) ?_ ?_ ?_
  · rintro _ ⟨U, hU, rfl⟩
    exact (h𝒰.1.isOpen U hU).preimage e.continuous
  · rintro ⟨U, hU, hEq⟩
    apply h𝒰.1.not_univ
    have : U = univ := by
      ext y; have h := Set.ext_iff.mp hEq (e.symm y); simpa using h
    rwa [← this]
  · intro x
    refine ((h𝒰.2.finite_missing (e x)).image (fun U : Set Y => e ⁻¹' U)).subset ?_
    rintro _ ⟨⟨U, hU, rfl⟩, hx⟩
    exact ⟨U, ⟨hU, hx⟩, rfl⟩

/-- Scheepers `α₂ ⇒ α₁` diagonal step: given a `T₁` space `X`, a subspace `Y ⊆ X` satisfying
`S₁(Γ, Γ)`, and a sequence `U : ℕ → ℕ → Set X` of open `γ`-covers of `X`, we can thin each row
to an infinite subsequence `r j : ℕ → ℕ` such that every `y ∈ Y` belongs to `U j (r j s)` for
all sufficiently large `j` and ALL `s : ℕ`. -/
private theorem s1GammaGamma_thin_step {X : Type} [TopologicalSpace X] [T1Space X] {Y : Set X}
    (hY : SelectionS1 (gammaCovers Y) (gammaCovers Y))
    (U : ℕ → ℕ → Set X)
    (hUopen : ∀ j k, IsOpen (U j k))
    (hUgam : ∀ j (x : X), {k : ℕ | x ∉ U j k}.Finite) :
    ∃ r : ℕ → ℕ → ℕ,
      (∀ j, StrictMono (r j)) ∧
      ∀ y ∈ Y, ∃ N : ℕ, ∀ j ≥ N, ∀ s : ℕ, y ∈ U j (r j s) := by
  classical
  by_cases hYfin : Y.Finite
  · let bound (j : ℕ) : ℕ :=
      if h : (⋃ y ∈ Y, {k : ℕ | y ∉ U j k}).Nonempty then
        ((hYfin.biUnion fun y _ => hUgam j y).toFinset.max'
          (by simpa [Set.Finite.mem_toFinset] using h)) + 1
      else 0
    refine ⟨fun j s => bound j + s, fun j a b hab => Nat.add_lt_add_left hab _,
      fun y hyY => ⟨0, fun j _ s => ?_⟩⟩
    by_contra hnot
    have hmem : bound j + s ∈ ⋃ y ∈ Y, {k : ℕ | y ∉ U j k} := mem_iUnion₂.mpr ⟨y, hyY, hnot⟩
    have hfin := hYfin.biUnion fun y _ => hUgam j y
    have hne : (⋃ y ∈ Y, {k : ℕ | y ∉ U j k}).Nonempty := ⟨_, hmem⟩
    have hle : bound j + s ≤ hfin.toFinset.max' (by simpa [Set.Finite.mem_toFinset] using hne) :=
      Finset.le_max' _ _ (hfin.mem_toFinset.mpr hmem)
    have hbd : bound j = hfin.toFinset.max' (by simpa [Set.Finite.mem_toFinset] using hne) + 1 := by
      dsimp only [bound]; rw [dite_eq_left hne]
    omega
  · have hYinf : Infinite Y := Set.infinite_coe_iff.mpr hYfin
    let z : ℕ ↪ Y := @Infinite.natEmbedding Y hYinf
    -- For each `m`, choose `base m ≥ m` so that `z i ∈ U j (base m)` for all `i < m`, `j ≤ m`.
    have hbase_ex : ∀ m : ℕ, ∃ B ≥ m, ∀ i < m, ∀ j ≤ m, (z i).val ∈ U j B := by
      intro m
      have hbad : (⋃ i < m, ⋃ j ≤ m, {k : ℕ | (z i).val ∉ U j k}).Finite :=
        (finite_lt_nat m).biUnion fun i _ => (finite_le_nat m).biUnion fun j _ => hUgam j (z i).val
      obtain ⟨M, hM⟩ := hbad.bddAbove
      refine ⟨max m (M + 1), le_max_left _ _, fun i him j hjm => ?_⟩
      by_contra hnot
      have hle : max m (M + 1) ≤ M :=
        hM (mem_iUnion₂.mpr ⟨i, him, mem_iUnion₂.mpr ⟨j, hjm, hnot⟩⟩)
      have hge : M + 1 ≤ max m (M + 1) := le_max_right m (M + 1)
      omega
    choose base hbase_ge hbase_spec using hbase_ex
    -- Define `W n k := (⋂ j ≤ n, Subtype.val ⁻¹' U j (base (n + k))) \ {z (n + k)}`.
    -- Then `n + k` is uniquely recovered as the least index `m` with `z m ∉ W n k`!
    let W (n k : ℕ) : Set Y :=
      (⋂ j ≤ n, (Subtype.val : Y → X) ⁻¹' (U j (base (n + k)))) \ {z (n + k)}
    have hW_mem_lt : ∀ n k i, i < n + k → z i ∈ W n k := by
      intro n k i hi
      refine ⟨mem_iInter₂.mpr fun j hjn => hbase_spec (n + k) i hi j (by omega), ?_⟩
      intro hmem
      have h := z.injective (mem_singleton_iff.mp hmem)
      omega
    have hW_not_self : ∀ n k, z (n + k) ∉ W n k := fun n k h => h.2 rfl
    have hW_sum_eq : ∀ n₁ k₁ n₂ k₂, W n₁ k₁ = W n₂ k₂ → n₁ + k₁ = n₂ + k₂ := by
      intro n₁ k₁ n₂ k₂ heq
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact hW_not_self n₁ k₁ (heq ▸ hW_mem_lt n₂ k₂ (n₁ + k₁) hlt)
      · exact hW_not_self n₂ k₂ (heq.symm ▸ hW_mem_lt n₁ k₁ (n₂ + k₂) hgt)
    have hW_cov : ∀ n, range (W n) ∈ gammaCovers Y := by
      intro n
      refine mk_mem_gammaCovers
        (infinite_range_of_injective fun k₁ k₂ h => by have := hW_sum_eq n k₁ n k₂ h; omega)
        ?_ ?_ ?_
      · rintro _ ⟨k, rfl⟩
        have hopen_inter : IsOpen (⋂ j ≤ n, (Subtype.val : Y → X) ⁻¹' (U j (base (n + k)))) := by
          have heq : (⋂ j ≤ n, (Subtype.val : Y → X) ⁻¹' (U j (base (n + k)))) =
              ⋂ j ∈ Finset.range (n + 1), (Subtype.val : Y → X) ⁻¹' (U j (base (n + k))) := by
            ext y; simp
          rw [heq]
          exact isOpen_biInter_finset fun j _ => (hUopen j _).preimage continuous_subtypeVal
        exact hopen_inter.sdiff isClosed_singleton
      · rintro ⟨k, hk⟩
        exact hW_not_self n k (hk.symm ▸ mem_univ _)
      · intro y
        have hfin_k : {k : ℕ | y ∉ W n k}.Finite := by
          have h1 : (⋃ j ≤ n, {k : ℕ | y.val ∉ U j (base (n + k))}).Finite := by
            refine (finite_le_nat n).biUnion fun j _ => ?_
            obtain ⟨M, hM⟩ := (hUgam j y.val).bddAbove
            refine (finite_Iic M).subset fun k hk => ?_
            have hle : base (n + k) ≤ M := hM hk
            have hge : n + k ≤ base (n + k) := hbase_ge (n + k)
            change k ≤ M; omega
          have h2 : {k : ℕ | y = z (n + k)}.Finite := by
            refine Set.Subsingleton.finite fun a ha b hb => ?_
            have h := z.injective (ha.symm.trans hb)
            omega
          refine (h1.union h2).subset fun k hk => ?_
          by_cases hyz : y = z (n + k)
          · exact Or.inr hyz
          · left
            by_contra hnot
            simp only [mem_iUnion, mem_ofPred_eq, not_exists, not_not] at hnot
            exact hk ⟨mem_iInter₂.mpr hnot, hyz⟩
        refine (hfin_k.image (W n)).subset ?_
        rintro _ ⟨⟨k, rfl⟩, hy⟩
        exact ⟨k, hy, rfl⟩
    obtain ⟨V, hVmem, hVgam⟩ := hY (fun n => range (W n)) hW_cov
    choose k hk using hVmem
    -- Every `y : Y` misses `W n (k n)` for only finitely many `n`, because each fiber of
    -- `n ↦ W n (k n)` has constant `n + k n`, hence is bounded!
    have hfin_miss : ∀ y : Y, {n : ℕ | y ∉ W n (k n)}.Finite := by
      intro y
      have hS : {A ∈ range V | y ∉ A}.Finite := hVgam.2.finite_missing y
      have hfiber : ∀ A ∈ {A ∈ range V | y ∉ A}, {n : ℕ | W n (k n) = A}.Finite := by
        rintro A ⟨⟨n₀, rfl⟩, _⟩
        refine (finite_Iic (n₀ + k n₀)).subset fun n hn => ?_
        have hsum : n + k n = n₀ + k n₀ := hW_sum_eq n (k n) n₀ (k n₀) (hn.trans (hk n₀).symm)
        change n ≤ n₀ + k n₀; omega
      refine (hS.biUnion hfiber).subset fun n hn => ?_
      exact mem_biUnion ⟨⟨n, rfl⟩, (hk n) ▸ hn⟩ (hk n)
    -- Extract strictly increasing subsequences `r j s = q (idx j s)` where `q n = base (n + k n)`.
    let q (n : ℕ) : ℕ := base (n + k n)
    have hq_ge : ∀ n, n ≤ q n := fun n => le_trans (Nat.le_add_right n (k n)) (hbase_ge (n + k n))
    let idx : ℕ → ℕ → ℕ := fun j s => Nat.rec j (fun _ prev => q prev + 1) s
    have hidx_ge : ∀ j s, j ≤ idx j s := by
      intro j s
      induction s with
      | zero => exact le_rfl
      | succ s ih =>
        change j ≤ q (idx j s) + 1
        have := hq_ge (idx j s)
        omega
    let r (j s : ℕ) : ℕ := q (idx j s)
    refine ⟨r, fun j => strictMono_nat_of_lt_succ fun s => ?_, fun y hyY => ?_⟩
    · change q (idx j s) < q (q (idx j s) + 1)
      have := hq_ge (q (idx j s) + 1)
      omega
    · obtain ⟨M, hM⟩ := (hfin_miss ⟨y, hyY⟩).bddAbove
      refine ⟨M + 1, fun j hj s => ?_⟩
      have hidx_gt : M < idx j s := lt_of_lt_of_le (Nat.lt_succ_self M) (hj.trans (hidx_ge j s))
      have hyW : (⟨y, hyY⟩ : Y) ∈ W (idx j s) (k (idx j s)) := by
        by_contra hnot
        have := hM hnot
        omega
      exact mem_iInter₂.mp hyW.1 j (hidx_ge j s)

/-- `S₁(Γ, Γ)` is preserved under homeomorphisms. -/
private theorem s1GammaGamma_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : SelectionS1 (gammaCovers X) (gammaCovers X)) :
    SelectionS1 (gammaCovers Y) (gammaCovers Y) := by
  intro 𝒰 h𝒰
  have hpre : ∀ n, (fun U => e ⁻¹' U) '' 𝒰 n ∈ gammaCovers X :=
    fun n => gammaCovers_preimage_homeomorph e (h𝒰 n)
  obtain ⟨V, hVmem, hVgam⟩ := hX (fun n => (fun U => e ⁻¹' U) '' 𝒰 n) hpre
  have hchoose : ∀ n, ∃ U ∈ 𝒰 n, e ⁻¹' U = V n := fun n => hVmem n
  choose U hUmem hUeq using hchoose
  refine ⟨U, hUmem, ?_⟩
  have himg : range U = (fun W => e.symm ⁻¹' W) '' range V := by
    ext W
    constructor
    · rintro ⟨n, rfl⟩
      refine ⟨V n, ⟨n, rfl⟩, ?_⟩
      rw [← hUeq n]
      ext y; simp
    · rintro ⟨_, ⟨n, rfl⟩, rfl⟩
      refine ⟨n, ?_⟩
      rw [← hUeq n]
      ext y; simp
  rw [himg]
  exact gammaCovers_preimage_homeomorph e.symm hVgam

/-- State for the recursive Scheepers thinning over countably many `S₁(Γ, Γ)` subspaces. -/
private structure ThinState (Z : Type) (u : ℕ → ℕ → Set Z) (Y' : ℕ → Set Z) (m : ℕ) where
  seq : ℕ → ℕ → ℕ
  strictMono : ∀ j, StrictMono (seq j)
  good : ∀ i < m, ∀ y ∈ Y' i, ∃ N : ℕ, ∀ j ≥ N, ∀ s : ℕ, y ∈ u j (seq j s)

/-- Single thinning step from level `m` to level `m + 1`. -/
private def buildThinStep {Z : Type} [TopologicalSpace Z] [T1Space Z]
    (u : ℕ → ℕ → Set Z)
    (hu_open : ∀ j k, IsOpen (u j k))
    (hu_gam : ∀ j (z : Z), {k : ℕ | z ∉ u j k}.Finite)
    (Y' : ℕ → Set Z)
    (hY' : ∀ m, SelectionS1 (gammaCovers (Y' m)) (gammaCovers (Y' m)))
    (m : ℕ) (prev : ThinState Z u Y' m) : ThinState Z u Y' (m + 1) :=
  let hstep := s1GammaGamma_thin_step (hY' m) (fun j k => u j (prev.seq j k))
    (fun j k => hu_open j _)
    (fun j z => (hu_gam j z).preimage (prev.strictMono j).injective.injOn)
  let r := hstep.choose
  { seq := fun j s => prev.seq j (r j s)
    strictMono := fun j => (prev.strictMono j).comp (hstep.choose_spec.1 j)
    good := fun i hi y hy => by
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | heq
      · obtain ⟨N, hN⟩ := prev.good i hlt y hy
        exact ⟨N, fun j hj s => hN j hj (r j s)⟩
      · subst heq
        exact hstep.choose_spec.2 y hy }

/-- Recursive construction of a nested tower of `ThinState`s where each level's rows are
subsequences of all earlier levels' rows. -/
private def buildThinTower {Z : Type} [TopologicalSpace Z] [T1Space Z]
    (u : ℕ → ℕ → Set Z)
    (hu_open : ∀ j k, IsOpen (u j k))
    (hu_gam : ∀ j (z : Z), {k : ℕ | z ∉ u j k}.Finite)
    (Y' : ℕ → Set Z)
    (hY' : ∀ m, SelectionS1 (gammaCovers (Y' m)) (gammaCovers (Y' m))) :
    (m : ℕ) → ThinState Z u Y' m
  | 0 =>
    { seq := fun _ k => k
      strictMono := fun _ => strictMono_id
      good := fun _ h => absurd h (Nat.not_lt_zero _) }
  | m + 1 =>
    buildThinStep u hu_open hu_gam Y' hY' m (buildThinTower u hu_open hu_gam Y' hY' m)

private theorem buildThinTower_subseq {Z : Type} [TopologicalSpace Z] [T1Space Z]
    (u : ℕ → ℕ → Set Z)
    (hu_open : ∀ j k, IsOpen (u j k))
    (hu_gam : ∀ j (z : Z), {k : ℕ | z ∉ u j k}.Finite)
    (Y' : ℕ → Set Z)
    (hY' : ∀ m, SelectionS1 (gammaCovers (Y' m)) (gammaCovers (Y' m)))
    {m₁ m₂ : ℕ} (hm : m₁ ≤ m₂) (j s : ℕ) :
    ∃ t : ℕ, (buildThinTower u hu_open hu_gam Y' hY' m₂).seq j s =
      (buildThinTower u hu_open hu_gam Y' hY' m₁).seq j t := by
  induction hm generalizing s with
  | refl => exact ⟨s, rfl⟩
  | @step m _ ih =>
    have hstep : ∃ t₀ : ℕ,
        (buildThinTower u hu_open hu_gam Y' hY' (m + 1)).seq j s =
          (buildThinTower u hu_open hu_gam Y' hY' m).seq j t₀ := by
      simp only [buildThinTower, buildThinStep]
      exact ⟨_, rfl⟩
    obtain ⟨t₀, ht₀⟩ := hstep
    obtain ⟨t, ht⟩ := ih t₀
    exact ⟨t, ht₀.trans ht⟩

/-- Given a sequence of infinite sets `row : ℕ → Set α`, build an injective selector
`V : ℕ → α` with `V j ∈ row j`. -/
private theorem exists_injective_selector_of_infinite {α : Type} (row : ℕ → Set α)
    (hinf : ∀ j, (row j).Infinite) :
    ∃ V : ℕ → α, (∀ j, V j ∈ row j) ∧ Injective V := by
  classical
  let nextList : (n : ℕ) → List α → List α := fun j L =>
    let hne : (row j \ {a | a ∈ L}).Nonempty := ((hinf j).sdiff (List.finite_toSet L)).nonempty
    L ++ [hne.choose]
  let L : ℕ → List α := fun n => Nat.rec [] nextList n
  have hL_succ : ∀ j, L (j + 1) = nextList j (L j) := fun _ => rfl
  have hL_len : ∀ n, (L n).length = n := by
    intro n
    induction n with
    | zero => rfl
    | succ j ih => simp [hL_succ, nextList, ih]
  have hL_nodup : ∀ n, (L n).Nodup := by
    intro n
    induction n with
    | zero => exact List.nodup_nil
    | succ j ih =>
      rw [hL_succ]
      dsimp only [nextList]
      set hne : (row j \ {a | a ∈ L j}).Nonempty :=
        ((hinf j).sdiff (List.finite_toSet (L j))).nonempty
      refine List.nodup_append.mpr ⟨ih, List.nodup_singleton _, fun x hx y hy hxy => ?_⟩
      rw [List.mem_singleton.mp hy] at hxy
      rw [hxy] at hx
      exact hne.choose_spec.2 hx
  have hL_prefix : ∀ {n₁ n₂ : ℕ} (h : n₁ ≤ n₂) (j : ℕ) (hj : j < n₁),
      (L n₂)[j]'(by rw [hL_len n₂]; omega) = (L n₁)[j]'(by rw [hL_len n₁]; omega) := by
    intro n₁ n₂ h
    induction h with
    | refl => intro _ _; rfl
    | @step m hm ih =>
      intro j hj
      have hlt : j < (L m).length := by rw [hL_len m]; exact lt_of_lt_of_le hj hm
      simp only [hL_succ, nextList]
      rw [List.getElem_append_left hlt]
      exact ih j hj
  let V (j : ℕ) : α := (L (j + 1))[j]'(by rw [hL_len (j + 1)]; omega)
  refine ⟨V, fun j => ?_, fun i j hij => ?_⟩
  · dsimp only [V]
    simp only [hL_succ, nextList]
    have hget : (L j ++ [((hinf j).sdiff (List.finite_toSet (L j))).nonempty.choose])[j]'(by
        simp [hL_len j]) = ((hinf j).sdiff (List.finite_toSet (L j))).nonempty.choose := by
      rw [List.getElem_append_right (by rw [hL_len j])]
      simp [hL_len j]
    rw [hget]
    exact ((hinf j).sdiff (List.finite_toSet (L j))).nonempty.choose_spec.1
  · wlog hle : i ≤ j generalizing i j
    · exact (this j i hij.symm (le_of_not_ge hle)).symm
    rcases eq_or_lt_of_le hle with rfl | hlt
    · rfl
    · exfalso
      have hi_eq : (L (j + 1))[i]'(by rw [hL_len (j + 1)]; omega) = V i :=
        hL_prefix (Nat.succ_le_succ hlt.le) i (Nat.lt_succ_self i)
      have heq_idx : i = j :=
        (List.Nodup.getElem_inj_iff (hL_nodup (j + 1))).mp (hi_eq.trans hij)
      omega

/-- Scheepers's theorem in ZFC: a countable union of `S₁(Γ, Γ)` subspaces of a `T₁` space
satisfies `S₁(Γ, Γ)`. -/
private theorem s1GammaGamma_countable_sUnion {X : Type} [TopologicalSpace X] [T1Space X]
    {ℱ : Set (Set X)} (hℱcount : ℱ.Countable)
    (hℱ : ∀ Y ∈ ℱ, SelectionS1 (gammaCovers Y) (gammaCovers Y)) :
    SelectionS1 (gammaCovers ↥(⋃₀ ℱ)) (gammaCovers ↥(⋃₀ ℱ)) := by
  classical
  let Z : Set X := ⋃₀ ℱ
  intro 𝒰 h𝒰
  by_cases hℱempty : ℱ = ∅
  · exfalso
    have hZempty : IsEmpty Z := ⟨fun z => by
      obtain ⟨Y, hY, _⟩ := z.property
      rw [hℱempty] at hY
      exact hY⟩
    exact (h𝒰 0).2.infinite (Set.toFinite _)
  · obtain ⟨Y, hYeq⟩ := hℱcount.exists_eq_range (ne_empty_iff_nonempty.mp hℱempty)
    let Y' (m : ℕ) : Set Z := {z : Z | z.val ∈ Y m}
    have hY'_cov : ∀ z : Z, ∃ m : ℕ, z ∈ Y' m := by
      intro z
      obtain ⟨A, hA, hzA⟩ := z.property
      rw [hYeq] at hA
      obtain ⟨m, rfl⟩ := hA
      exact ⟨m, hzA⟩
    have hY'_s1 : ∀ m : ℕ, SelectionS1 (gammaCovers (Y' m)) (gammaCovers (Y' m)) := by
      intro m
      have hYm : SelectionS1 (gammaCovers (Y m)) (gammaCovers (Y m)) :=
        hℱ (Y m) (hYeq.symm ▸ ⟨m, rfl⟩)
      let e : Y m ≃ₜ Y' m :=
        { toFun := fun y => ⟨⟨y.val, mem_sUnion.mpr ⟨Y m, hYeq.symm ▸ ⟨m, rfl⟩, y.property⟩⟩,
            y.property⟩
          invFun := fun y => ⟨y.val.val, y.property⟩
          left_inv := fun _ => rfl
          right_inv := fun _ => rfl
          continuous_toFun :=
            ((continuous_subtypeVal.subtype_mk _).subtype_mk _)
          continuous_invFun :=
            ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _) }
      exact s1GammaGamma_of_homeomorph e hYm
    -- Extract an injective enumeration `u j : ℕ → Set Z` inside each `𝒰 j`.
    have hu_ex : ∀ j, ∃ f : ℕ ↪ Set Z, ∀ k, f k ∈ 𝒰 j := fun j =>
      let e : ℕ ↪ 𝒰 j := @Infinite.natEmbedding (𝒰 j) (Set.infinite_coe_iff.mpr (h𝒰 j).2.infinite)
      ⟨e.trans (Function.Embedding.subtype _), fun k => (e k).property⟩
    choose f hf_mem using hu_ex
    let u (j k : ℕ) : Set Z := f j k
    have hu_open : ∀ j k, IsOpen (u j k) := fun j k => (h𝒰 j).1.isOpen _ (hf_mem j k)
    have hu_gam : ∀ j (z : Z), {k : ℕ | z ∉ u j k}.Finite := fun j z => by
      refine ((h𝒰 j).2.finite_missing z).preimage (f := f j) (f j).injective.injOn |>.subset ?_
      intro k hk
      exact ⟨hf_mem j k, hk⟩
    let tower := buildThinTower u hu_open hu_gam Y' hY'_s1
    have hrow_inf : ∀ j, (range (fun s => u j ((tower (j + 1)).seq j s))).Infinite := fun j =>
      infinite_range_of_injective fun a b hab =>
        (tower (j + 1)).strictMono j |>.injective ((f j).injective hab)
    obtain ⟨V, hV_spec, hV_inj⟩ :=
      exists_injective_selector_of_infinite
        (fun j => range (fun s => u j ((tower (j + 1)).seq j s))) hrow_inf
    refine ⟨V, fun j => ?_, mk_mem_gammaCovers (infinite_range_of_injective hV_inj) ?_ ?_ ?_⟩
    · obtain ⟨s, hs⟩ := hV_spec j
      rw [← hs]; exact hf_mem j _
    · rintro _ ⟨j, rfl⟩
      obtain ⟨s, hs⟩ := hV_spec j
      rw [← hs]; exact hu_open j _
    · rintro ⟨j, hj⟩
      obtain ⟨s, hs⟩ := hV_spec j
      exact (h𝒰 j).1.not_univ (hj ▸ hs ▸ hf_mem j _)
    · intro z
      obtain ⟨m, hzm⟩ := hY'_cov z
      obtain ⟨N₀, hN₀⟩ := (tower (m + 1)).good m (Nat.lt_succ_self m) z hzm
      let N := max N₀ m
      refine ((finite_lt_nat N).image V).subset ?_
      rintro _ ⟨⟨j, rfl⟩, hz⟩
      refine ⟨j, ?_, rfl⟩
      by_contra hge
      have hjN₀ : N₀ ≤ j := le_trans (le_max_left _ _) (not_lt.mp hge)
      have hjm : m + 1 ≤ j + 1 := Nat.succ_le_succ (le_trans (le_max_right _ _) (not_lt.mp hge))
      obtain ⟨s, hs⟩ := hV_spec j
      obtain ⟨t, ht⟩ := buildThinTower_subseq u hu_open hu_gam Y' hY'_s1 hjm j s
      exact hz (by
        dsimp only at hs
        rw [← hs]
        change z ∈ u j ((buildThinTower u hu_open hu_gam Y' hY'_s1 (j + 1)).seq j s)
        rw [ht]
        exact hN₀ j hjN₀ t)

/-- Elementary pairing `ℕ × ℕ ↪ ℕ` with zero extra imports. -/
private def pairNat (n m : ℕ) : ℕ :=
  (n + m) * (n + m + 1) / 2 + m

private theorem pairNat_injective {n₁ m₁ n₂ m₂ : ℕ}
    (h : pairNat n₁ m₁ = pairNat n₂ m₂) : n₁ = n₂ ∧ m₁ = m₂ := by
  have hsum : ∀ a b, a < b → a * (a + 1) / 2 + a < b * (b + 1) / 2 := by
    intro a b hab
    have h1 : a + 1 ≤ b := hab
    have h2 : (a + 1) * (a + 2) ≤ b * (b + 1) := Nat.mul_le_mul h1 (by omega)
    have h3 : a * (a + 1) / 2 + a + 1 = (a + 1) * (a + 2) / 2 := by
      have heven1 : 2 ∣ a * (a + 1) := Nat.even_mul_succ_self a |>.two_dvd
      have heven2 : 2 ∣ (a + 1) * (a + 2) := Nat.even_mul_succ_self (a + 1) |>.two_dvd
      have hmul : (a + 1) * (a + 2) = a * (a + 1) + 2 * (a + 1) := by ring
      omega
    have h4 : (a + 1) * (a + 2) / 2 ≤ b * (b + 1) / 2 := Nat.div_le_div_right h2
    omega
  have hs : n₁ + m₁ = n₂ + m₂ := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have := hsum (n₁ + m₁) (n₂ + m₂) hlt
      dsimp only [pairNat] at h
      omega
    · have := hsum (n₂ + m₂) (n₁ + m₁) hgt
      dsimp only [pairNat] at h
      omega
  dsimp only [pairNat] at h
  rw [hs] at h
  omega

/-- The real line `ℝ` fails `S₁(Γ, Γ)`: witnessed by complements of compact Cantor cylinder blocks
`F n k = {x ∈ 2^ℕ | (∀ m < k, x (pairNat n m) = false) ∧ x (pairNat n k) = true}` embedded via
`cantorToReal`. -/
private theorem not_s1GammaGamma_real : ¬ SelectionS1 (gammaCovers ℝ) (gammaCovers ℝ) := by
  classical
  intro hR
  let F (n k : ℕ) : Set (ℕ → Bool) :=
    {x | (∀ m < k, x (pairNat n m) = false) ∧ x (pairNat n k) = true}
  have hF_closed : ∀ n k, IsClosed (F n k) := by
    intro n k
    have heq : F n k =
        (⋂ m ∈ Finset.range k, {x : ℕ → Bool | x (pairNat n m) = false}) ∩
        {x : ℕ → Bool | x (pairNat n k) = true} := by
      ext x; simp [F]
    rw [heq]
    refine (isClosed_biInter fun m _ =>
      isClosed_eq (continuous_apply _) continuous_const).inter
      (isClosed_eq (continuous_apply _) continuous_const)
  have hF_disj : ∀ n k₁ k₂, k₁ ≠ k₂ → Disjoint (F n k₁) (F n k₂) := by
    intro n k₁ k₂ hne
    rw [Set.disjoint_left]
    intro x hx₁ hx₂
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact Bool.false_ne_true ((hx₂.1 k₁ hlt).symm.trans hx₁.2)
    · exact Bool.false_ne_true ((hx₁.1 k₂ hgt).symm.trans hx₂.2)
  have hF_ne : ∀ n k, (F n k).Nonempty := by
    intro n k
    refine ⟨fun i => decide (i = pairNat n k), fun m hm => ?_, by simp⟩
    simp only [decide_eq_false_iff_not]
    intro heq
    have := (pairNat_injective heq).2
    omega
  let V (n k : ℕ) : Set ℝ := (cantorToReal '' F n k)ᶜ
  have hV_cov : ∀ n, range (V n) ∈ gammaCovers ℝ := by
    intro n
    have hV_inj : Function.Injective (V n) := by
      intro k₁ k₂ heq
      by_contra hne
      obtain ⟨x, hx⟩ := hF_ne n k₁
      have hmem : cantorToReal x ∈ cantorToReal '' F n k₁ := ⟨x, hx, rfl⟩
      have himg : cantorToReal '' F n k₁ = cantorToReal '' F n k₂ := compl_injective heq
      rw [himg] at hmem
      obtain ⟨y, hy, hxy⟩ := hmem
      have hxy' : y = x := injective_cantorToReal hxy
      exact Set.disjoint_left.mp (hF_disj n k₁ k₂ hne) hx (hxy' ▸ hy)
    refine mk_mem_gammaCovers (infinite_range_of_injective hV_inj) ?_ ?_ ?_
    · rintro _ ⟨k, rfl⟩
      exact ((hF_closed n k).isCompact.image continuous_cantorToReal).isClosed.isOpen_compl
    · rintro ⟨k, hk⟩
      obtain ⟨x, hx⟩ := hF_ne n k
      have : cantorToReal x ∈ V n k := hk.symm ▸ mem_univ _
      exact this ⟨x, hx, rfl⟩
    · intro r
      by_cases hr : ∃ x, cantorToReal x = r
      · obtain ⟨x, rfl⟩ := hr
        have hsub : {W ∈ range (V n) | cantorToReal x ∉ W} ⊆
            (V n) '' {k : ℕ | x ∈ F n k} := by
          rintro _ ⟨⟨k, rfl⟩, hnot⟩
          simp only [V, mem_compl_iff, not_not] at hnot
          obtain ⟨y, hy, hxy⟩ := hnot
          exact ⟨k, injective_cantorToReal hxy ▸ hy, rfl⟩
        have hsubsing : {k : ℕ | x ∈ F n k}.Subsingleton := fun k₁ hk₁ k₂ hk₂ => by
          by_contra hne
          exact Set.disjoint_left.mp (hF_disj n k₁ k₂ hne) hk₁ hk₂
        exact (hsubsing.finite.image (V n)).subset hsub
      · have hempty : {W ∈ range (V n) | r ∉ W} = ∅ := by
          ext W
          simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and, not_not]
          rintro ⟨k, rfl⟩ ⟨x, _, hxr⟩
          exact hr ⟨x, hxr⟩
        rw [hempty]; exact finite_empty
  obtain ⟨W, hWmem, hWgam⟩ := hR (fun n => range (V n)) hV_cov
  choose k hk using hWmem
  -- Construct `x : ℕ → Bool` belonging to `F n (k n)` for EVERY `n : ℕ`!
  let x : ℕ → Bool := fun i =>
    if h : ∃ n, i = pairNat n (k n) then true else false
  have hx_mem : ∀ n, x ∈ F n (k n) := by
    intro n
    refine ⟨fun m hm => ?_, ?_⟩
    · dsimp only [x]
      rw [dite_eq_right]
      rintro ⟨n', hn'⟩
      have ⟨hn, hmk⟩ := pairNat_injective hn'
      subst hn
      omega
    · dsimp only [x]
      rw [dite_eq_left ⟨n, rfl⟩]
  have hnot_all : ∀ A ∈ range W, cantorToReal x ∉ A := by
    rintro _ ⟨n, rfl⟩
    rw [← hk n]
    exact fun h => h ⟨x, hx_mem n, rfl⟩
  have hfin : (range W).Finite := by
    have heq : {A ∈ range W | cantorToReal x ∉ A} = range W :=
      sep_eq_self_iff_mem_true.mpr hnot_all
    rw [← heq]
    exact hWgam.2.finite_missing (cantorToReal x)
  exact hWgam.2.infinite hfin

/-- Under CH (`𝔠 = ℵ₁`), `add(S₁(Γ, Γ)) = 𝔟` (`TBE-OP-1002`). -/
theorem addS1GammaGammaEqualsB_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    AddS1GammaGammaEqualsB := by
  dsimp only [AddS1GammaGammaEqualsB]
  rw [boundingNumber_eq_aleph_one_of_ch hCH]
  let S : Set Cardinal.{0} :=
    {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ X ∈ ℱ, SelectionS1 (gammaCovers X) (gammaCovers X)) ∧
      ¬ SelectionS1 (gammaCovers ↥(⋃₀ ℱ)) (gammaCovers ↥(⋃₀ ℱ)) ∧ #ℱ = κ}
  -- Upper bound: the family of singletons `{{r} | r : ℝ}` has cardinality `𝔠 = ℵ₁`,
  -- each singleton satisfies `S₁(Γ, Γ)` vacuously, and their union `univ ≃ₜ ℝ` fails `S₁(Γ, Γ)`.
  have hmem : ℵ₁ ∈ S := by
    let ℱ : Set (Set ℝ) := range fun r : ℝ => ({r} : Set ℝ)
    refine ⟨ℱ, ?_, ?_, ?_⟩
    · rintro _ ⟨r, rfl⟩ 𝒰 h𝒰
      exfalso
      exact (h𝒰 0).2.infinite (Set.toFinite _)
    · have huniv : ⋃₀ ℱ = (Set.univ : Set ℝ) := by
        ext r; simp [ℱ]
      intro hs1
      let e : ↥(⋃₀ ℱ) ≃ₜ ℝ :=
        { toFun := Subtype.val
          invFun := fun r => ⟨r, huniv.symm ▸ mem_univ r⟩
          left_inv := fun _ => rfl
          right_inv := fun _ => rfl
          continuous_toFun := continuous_subtypeVal
          continuous_invFun := continuous_id.subtype_mk _ }
      exact not_s1GammaGamma_real (s1GammaGamma_of_homeomorph e hs1)
    · have hcard : #ℱ = #ℝ :=
        Cardinal.mk_range_eq (fun r : ℝ => ({r} : Set ℝ)) singleton_injective
      rw [hcard, Cardinal.mk_real, hCH]
  refine le_antisymm (csInf_le (OrderBot.bddBelow S) hmem) ?_
  refine le_csInf ⟨ℵ₁, hmem⟩ ?_
  rintro κ ⟨ℱ, hℱs1, hℱnot, rfl⟩
  by_contra hlt
  have hlt' : #ℱ < ℵ₁ := not_le.mp hlt
  rw [← Cardinal.succ_aleph0] at hlt'
  have hle : #ℱ ≤ ℵ₀ := Order.le_of_lt_succ hlt'
  have hcount : ℱ.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle
  exact hℱnot (s1GammaGamma_countable_sUnion hcount hℱs1)

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave5DGamma
