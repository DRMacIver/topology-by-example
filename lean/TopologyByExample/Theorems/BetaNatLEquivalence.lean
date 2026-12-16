/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Operator.Banach
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CpLinear
public import TopologyByExample.Theorems.SparseTwin004

/-!
# `TopologyByExample.Theorems.BetaNatLEquivalence`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BetaNatBiorthogonal
section _Consolidated_001

/-!
# Bounded finitely additive set functions and `C(βℕ)`

This file contains the combinatorial core of the classical theorem of Phillips (1940) that `c₀`
is not complemented in `ℓ_∞`, in the form of Whitley's proof (1966) by an uncountable almost
disjoint family.

* `TopologyByExample.Phillips.IsFinMeasure.countable_ne_zero`: a bounded real function on the
  subsets of `ℕ` that is additive on disjoint sets and vanishes on singletons is nonzero on only
  countably many members of an almost disjoint family.
* `TopologyByExample.Phillips.not_exists_biorthogonal`: there are no functions `u k ∈ C(βℕ)` and
  functionals `lam n` on `C(βℕ)`, uniformly bounded and tending to `0` pointwise, with
  `lam n (u k) = δ_{kn}`, such that the `u k` are point-finite on `ℕ` and have uniformly bounded
  finite sums on `ℕ`.

The almost disjoint family used is the family of branches of `TopologyByExample.BaireBranches`.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.Phillips

open Set Filter Topology
open TopologyByExample.BaireBranches

/-- A real function on the subsets of `ℕ` that is bounded by `M`, additive on disjoint sets and
zero on singletons. -/
structure IsFinMeasure (Θ : Set ℕ → ℝ) (M : ℝ) : Prop where
  /-- The function is bounded by `M`. -/
  bound : ∀ A, |Θ A| ≤ M
  /-- The function is additive on disjoint sets. -/
  add : ∀ A B, Disjoint A B → Θ (A ∪ B) = Θ A + Θ B
  /-- The function vanishes on singletons. -/
  single : ∀ k, Θ {k} = 0

namespace IsFinMeasure

variable {Θ : Set ℕ → ℝ} {M : ℝ}

/-- The negative of such a function is of the same kind. -/
theorem neg (h : IsFinMeasure Θ M) : IsFinMeasure (fun A => -Θ A) M where
  bound A := by simpa using h.bound A
  add A B hAB := by rw [h.add A B hAB]; ring
  single k := by simp [h.single k]

/-- The function vanishes on the empty set. -/
theorem empty (h : IsFinMeasure Θ M) : Θ ∅ = 0 := by
  have := h.add ∅ ∅ (disjoint_empty _)
  rw [union_empty] at this
  linarith

/-- The function vanishes on finite sets. -/
theorem finite (h : IsFinMeasure Θ M) {F : Set ℕ} (hF : F.Finite) : Θ F = 0 := by
  induction F, hF using Set.Finite.induction_on with
  | empty => exact h.empty
  | @insert a s ha _ ih =>
    rw [insert_eq, h.add _ _ (disjoint_singleton_left.2 ha), h.single, ih, add_zero]

/-- The function is additive on almost disjoint sets. -/
theorem union_of_finite_inter (h : IsFinMeasure Θ M) {A B : Set ℕ} (hAB : (A ∩ B).Finite) :
    Θ (A ∪ B) = Θ A + Θ B := by
  have h1 : Θ (A ∪ B) = Θ A + Θ (B \ A) := by
    rw [← union_sdiff_self, h.add _ _ disjoint_sdiff_right]
  have h2 : Θ B = Θ (B \ A) + Θ (A ∩ B) := by
    rw [← h.add _ _ (disjoint_sdiff_left.mono_right inter_subset_left), inter_comm,
      sdiff_union_inter]
  rw [h1, h2, h.finite hAB, add_zero]

/-- The function is additive on finite subfamilies of an almost disjoint family. -/
theorem biUnion (h : IsFinMeasure Θ M) {ι : Type*} {A : ι → Set ℕ}
    (hA : ∀ i j, i ≠ j → (A i ∩ A j).Finite) (S : Finset ι) :
    Θ (⋃ i ∈ S, A i) = ∑ i ∈ S, Θ (A i) := by
  classical
  induction S using Finset.induction_on with
  | empty => simpa using h.empty
  | insert a S ha ih =>
    rw [Finset.set_biUnion_insert, Finset.sum_insert ha, ← ih]
    refine h.union_of_finite_inter ?_
    rw [inter_iUnion₂]
    exact S.finite_toSet.biUnion fun i hi => hA a i fun hai => ha (hai ▸ hi)

/-- Only finitely many members of an almost disjoint family have value at least `ε > 0`. -/
theorem finite_le (h : IsFinMeasure Θ M) {ι : Type*} {A : ι → Set ℕ}
    (hA : ∀ i j, i ≠ j → (A i ∩ A j).Finite) {ε : ℝ} (hε : 0 < ε) :
    {i | ε ≤ Θ (A i)}.Finite := by
  by_contra hinf
  obtain ⟨n, hn⟩ := exists_nat_gt (M / ε)
  obtain ⟨t, ht, htn⟩ := Set.Infinite.exists_subset_card_eq hinf n
  have h1 : (n : ℝ) * ε ≤ ∑ i ∈ t, Θ (A i) := by
    have := Finset.card_nsmul_le_sum t (fun i => Θ (A i)) ε fun i hi => ht hi
    rwa [htn, nsmul_eq_mul] at this
  have h2 : ∑ i ∈ t, Θ (A i) ≤ M := by
    rw [← h.biUnion hA t]
    exact (le_abs_self _).trans (h.bound _)
  have h3 : M < n * ε := (div_lt_iff₀ hε).1 hn
  linarith

/-- The function is nonzero on only countably many members of an almost disjoint family. -/
theorem countable_ne_zero (h : IsFinMeasure Θ M) {ι : Type*} {A : ι → Set ℕ}
    (hA : ∀ i j, i ≠ j → (A i ∩ A j).Finite) : {i | Θ (A i) ≠ 0}.Countable := by
  have hsub : {i | Θ (A i) ≠ 0} ⊆
      ⋃ j : ℕ, ({i | 1 / ((j : ℝ) + 1) ≤ Θ (A i)} ∪ {i | 1 / ((j : ℝ) + 1) ≤ -Θ (A i)}) := by
    intro i hi
    rcases lt_or_gt_of_ne (show Θ (A i) ≠ 0 from hi) with hneg | hpos
    · obtain ⟨j, hj⟩ := exists_nat_one_div_lt (neg_pos.2 hneg)
      exact mem_iUnion.2 ⟨j, Or.inr hj.le⟩
    · obtain ⟨j, hj⟩ := exists_nat_one_div_lt hpos
      exact mem_iUnion.2 ⟨j, Or.inl hj.le⟩
  refine Countable.mono hsub (countable_iUnion fun j => ?_)
  have hj : (0 : ℝ) < 1 / ((j : ℝ) + 1) := Nat.one_div_pos_of_nat
  exact ((h.finite_le hA hj).union (h.neg.finite_le hA hj)).countable

end IsFinMeasure

/-- The space of sequences of natural numbers is uncountable. -/
theorem uncountable_nat_fun : Uncountable (ℕ → ℕ) := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  simpa using Cardinal.aleph0_lt_continuum

/-- A bounded real function on `ℕ` extends to a continuous function on `βℕ` with the same
bound. -/
theorem exists_extension_of_bounded (b : ℕ → ℝ) (C : ℝ) (hb : ∀ m, |b m| ≤ C) :
    ∃ G : C(Ultrafilter ℕ, ℝ), (∀ m, G (pure m) = b m) ∧ ‖G‖ ≤ C := by
  have hC : 0 ≤ C := (abs_nonneg _).trans (hb 0)
  let b' : ℕ → Icc (-C) C := fun m => ⟨b m, abs_le.1 (hb m)⟩
  refine ⟨⟨fun p => ((Ultrafilter.extend b' p : Icc (-C) C) : ℝ),
    continuous_subtypeVal.comp (continuous_ultrafilter_extend b')⟩, fun m => ?_, ?_⟩
  · exact congrArg Subtype.val (congrFun (ultrafilter_extend_extends b') m)
  · refine (ContinuousMap.norm_le _ hC).2 fun p => ?_
    exact abs_le.2 (Ultrafilter.extend b' p).property

/-- Continuous functions on `βℕ` that agree on `ℕ` are equal. -/
theorem ext_of_pure {G G' : C(Ultrafilter ℕ, ℝ)} (h : ∀ m : ℕ, G (pure m) = G' (pure m)) :
    G = G' := by
  refine DFunLike.coe_injective (Continuous.ext_on denseRange_pure G.continuous G'.continuous ?_)
  rintro _ ⟨m, rfl⟩
  exact h m

/-- There is no bounded biorthogonal system in `C(βℕ)` of the following kind: functionals
`lam n`, uniformly bounded and tending to `0` pointwise, and functions `u k` with
`lam n (u k) = δ_{kn}` that are point-finite on `ℕ` and have uniformly bounded finite sums on
`ℕ`. This is the heart of Whitley's proof that `c₀` is not complemented in `ℓ_∞`. -/
theorem not_exists_biorthogonal (lam : ℕ → C(Ultrafilter ℕ, ℝ) →ₗ[ℝ] ℝ)
    (u : ℕ → C(Ultrafilter ℕ, ℝ)) (M C : ℝ) (hM : 0 ≤ M)
    (hbound : ∀ n g, |lam n g| ≤ M * ‖g‖)
    (hlim : ∀ g, Tendsto (fun n => lam n g) atTop (𝓝 0))
    (hbi : ∀ n k, lam n (u k) = if k = n then 1 else 0)
    (hfin : ∀ m : ℕ, {k | u k (pure m) ≠ 0}.Finite)
    (hsum : ∀ (K : Finset ℕ) (m : ℕ), |∑ k ∈ K, u k (pure m)| ≤ C) : False := by
  classical
  let b : Set ℕ → ℕ → ℝ := fun A m =>
    ∑ k ∈ (hfin m).toFinset, if k ∈ A then u k (pure m) else 0
  have hb : ∀ A m, |b A m| ≤ C := fun A m => by
    simpa only [b, Finset.sum_filter] using hsum ((hfin m).toFinset.filter (· ∈ A)) m
  choose G hG hGn using fun A => exists_extension_of_bounded (b A) C (hb A)
  let Θ : ℕ → Set ℕ → ℝ := fun n A => lam n (G A) - if n ∈ A then 1 else 0
  have hΘ : ∀ n, IsFinMeasure (Θ n) (M * C + 1) := fun n =>
    { bound := fun A => by
        have h1 : |lam n (G A)| ≤ M * C :=
          (hbound n (G A)).trans (mul_le_mul_of_nonneg_left (hGn A) hM)
        have h2 : |(if n ∈ A then (1 : ℝ) else 0)| ≤ 1 := by split_ifs <;> simp
        exact (abs_sub _ _).trans (add_le_add h1 h2)
      add := fun A B hAB => by
        have hGAB : G (A ∪ B) = G A + G B := ext_of_pure fun m => by
          rw [ContinuousMap.add_apply, hG, hG, hG, ← Finset.sum_add_distrib]
          refine Finset.sum_congr rfl fun k _ => ?_
          by_cases hkA : k ∈ A <;> by_cases hkB : k ∈ B
          · exact absurd hkB (disjoint_left.1 hAB hkA)
          all_goals simp [hkA, hkB]
        simp only [Θ, hGAB, map_add]
        by_cases hnA : n ∈ A <;> by_cases hnB : n ∈ B
        · exact absurd hnB (disjoint_left.1 hAB hnA)
        · simp [hnA, hnB]; ring
        · simp [hnA, hnB]; ring
        · simp [hnA, hnB]
      single := fun k => by
        have hGk : G {k} = u k := ext_of_pure fun m => by
          rw [hG]
          simp only [b, mem_singleton_iff, Finset.sum_ite_eq', Set.Finite.mem_toFinset,
            mem_ofPred_eq]
          split_ifs with hk
          · rfl
          · exact (not_not.1 hk).symm
        simp only [Θ, hGk, hbi, mem_singleton_iff]
        by_cases hkn : k = n
        · simp [hkn]
        · simp [hkn, Ne.symm hkn] }
  have had : ∀ x y : ℕ → ℕ, x ≠ y → (branch x ∩ branch y).Finite := fun x y h => branch_ad h
  have hcount : (⋃ n, {x : ℕ → ℕ | Θ n (branch x) ≠ 0}).Countable :=
    countable_iUnion fun n => (hΘ n).countable_ne_zero had
  have := uncountable_nat_fun
  obtain ⟨x, hx⟩ : ∃ x : ℕ → ℕ, x ∉ ⋃ n, {x : ℕ → ℕ | Θ n (branch x) ≠ 0} := by
    by_contra hall
    push Not at hall
    exact not_countable_univ (hcount.mono fun x _ => hall x)
  have hx' : ∀ n, lam n (G (branch x)) = if n ∈ branch x then 1 else 0 := fun n => by
    have : Θ n (branch x) = 0 := by
      by_contra hne
      exact hx (mem_iUnion.2 ⟨n, hne⟩)
    exact sub_eq_zero.1 this
  have hev : ∀ᶠ n in atTop, lam n (G (branch x)) < 1 :=
    (hlim (G (branch x))).eventually (gt_mem_nhds zero_lt_one)
  obtain ⟨n, hn, hlt⟩ : ∃ n, n ∈ branch x ∧ lam n (G (branch x)) < 1 :=
    ((Nat.frequently_atTop_iff_infinite.2 (branch_infinite x)).and_eventually hev).exists
  simp [hx' n, hn] at hlt

end TopologyByExample.Phillips

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.BetaNatLEquivalence
section _Consolidated_002

/-!
# `βℕ` is not `l`-equivalent to a compactum with a convergent sequence

We show that if `Y` is compact Hausdorff with an injective convergent sequence, there is no
linear homeomorphism `C_p(βℕ) ≃ C_p(Y)` (`TopologyByExample.CpLinear.not_lEquivalent_betaNat`).
This answers Open Problem 4.4.12 of Tkachuk's *A `C_p`-Theory Problem Book*, Volume 4, which asks
whether every infinite compact Hausdorff space is `l`-equivalent to a compact Hausdorff space
containing a nontrivial convergent sequence.

Let `h` be such a map and let `s n → y` in `Y` with the `s n` distinct and different from `y`.

* By the closed graph theorem, `h` and its inverse are bounded for the supremum norms.
* Tietze's theorem and tent functions give continuous `ψ n : Y → [0, 1]` with pairwise disjoint
  supports, `ψ n (s n) = 1` and `ψ n y = 0`. Finite sums of the `ψ n` have norm at most `1`.
* Put `u k = h⁻¹ (ψ k)` and `lam n g = (h g) (s n) - (h g) y`. Then `lam n (u k) = δ_{kn}`, the
  `lam n` are uniformly bounded and tend to `0` pointwise, and each value `(h⁻¹ f) (m)` depends
  only on the values of `f` on a finite set, so the `u k` are point-finite on `ℕ`.

Such a system cannot exist in `C(βℕ)` (`TopologyByExample.Phillips.not_exists_biorthogonal`).
This is the classical phenomenon that `c₀` is not complemented in `ℓ_∞ = C(βℕ)` (Phillips 1940),
proved here by Whitley's almost disjoint family argument (1966); equivalently, `C(βℕ)` is a
Grothendieck space (Grothendieck 1953) while `C(Y)` contains a complemented copy of `c₀`. That
`C_p(βℕ)` has no quotient isomorphic to `c₀` with the product topology is stated by Banakh, Kąkol
and Śliwa (2019). No novelty is claimed.

Here `C_p(X)` is presented as the subtype `{f : X → ℝ // Continuous f}` of `X → ℝ`, as in
`TopologyByExample.LEquivalent`.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


@[expose] public section

namespace TopologyByExample.CpLinear

open Set Filter Topology TopologyByExample.Phillips

section Bumps

/-- Tents `tent (2 ^ n * t - 4)` with different indices have disjoint supports. -/
theorem tent_disjoint_aux {n m : ℕ} (hnm : n < m) {t : ℝ} (hn : tent (2 ^ n * t - 4) ≠ 0)
    (hm : tent (2 ^ m * t - 4) ≠ 0) : False := by
  obtain ⟨h1, -⟩ := abs_lt.1 (abs_lt_one_of_tent_ne_zero hn)
  obtain ⟨-, h2⟩ := abs_lt.1 (abs_lt_one_of_tent_ne_zero hm)
  have hpow : (2 : ℝ) ^ (n + 1) ≤ 2 ^ m := pow_le_pow_right₀ (by norm_num) hnm
  rw [pow_succ] at hpow
  have h2n : (0 : ℝ) < 2 ^ n := by positivity
  have ht : 0 < t := by
    by_contra hneg
    nlinarith [mul_nonneg h2n.le (not_lt.1 hneg |> neg_nonneg.2)]
  nlinarith [mul_le_mul_of_nonneg_right hpow ht.le]

variable {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]

/-- Along an injective sequence converging to a point outside it, a compact Hausdorff space has
continuous functions `ψ n` with values in `[0, 1]` and pairwise disjoint supports, with
`ψ n (s n) = 1` and `ψ n y = 0`. -/
theorem exists_bumps {s : ℕ → Y} {y : Y} (hs : Function.Injective s) (hy : ∀ n, s n ≠ y)
    (hlim : Tendsto s atTop (𝓝 y)) :
    ∃ ψ : ℕ → C(Y, ℝ), (∀ n, ψ n (s n) = 1) ∧ (∀ n, ψ n y = 0) ∧
      (∀ n z, 0 ≤ ψ n z ∧ ψ n z ≤ 1) ∧ ∀ n m z, ψ n z ≠ 0 → ψ m z ≠ 0 → n = m := by
  let e : OnePoint ℕ → Y := fun p => p.elim y s
  have he : Continuous e := by
    rw [OnePoint.continuous_iff_from_nat]
    simpa [e] using hlim
  have hinj : Function.Injective e := by
    intro p q hpq
    induction p using OnePoint.rec with
    | infty =>
      induction q using OnePoint.rec with
      | infty => rfl
      | coe b => exact absurd hpq.symm (by simpa [e] using hy b)
    | coe a =>
      induction q using OnePoint.rec with
      | infty => exact absurd hpq (by simpa [e] using hy a)
      | coe b => exact congrArg _ (hs (by simpa [e] using hpq))
  let f₀ : OnePoint ℕ → ℝ := fun p => p.elim 0 fun n => 4 * (1 / 2 : ℝ) ^ n
  have hf₀ : Continuous f₀ := by
    rw [OnePoint.continuous_iff_from_nat]
    have := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num)
      (by norm_num)).const_mul 4
    simpa [f₀] using this
  obtain ⟨d, hd⟩ := ContinuousMap.exists_extension' (he.isClosedEmbedding hinj) ⟨f₀, hf₀⟩
  have hds : ∀ n, d (s n) = 4 * (1 / 2 : ℝ) ^ n := fun n => by
    simpa [e, f₀] using congrFun hd (n : OnePoint ℕ)
  have hdy : d y = 0 := by simpa [e, f₀] using congrFun hd OnePoint.infty
  refine ⟨fun n => ⟨fun z => tent (2 ^ n * d z - 4),
    continuous_tent.comp ((continuous_const.mul d.continuous).sub continuous_const)⟩,
    fun n => ?_, fun n => ?_, fun n z => ⟨le_max_left _ _, ?_⟩, fun n m z hn hm => ?_⟩
  · have h1 : (2 : ℝ) ^ n * (1 / 2) ^ n = 1 := by rw [← mul_pow]; norm_num
    have h2 : (2 : ℝ) ^ n * d (s n) - 4 = 0 := by rw [hds]; linear_combination 4 * h1
    change tent (2 ^ n * d (s n) - 4) = 1
    rw [h2, tent_zero]
  · change tent (2 ^ n * d y - 4) = 0
    rw [hdy]
    norm_num [tent]
  · exact max_le zero_le_one (by linarith [abs_nonneg (2 ^ n * d z - 4)])
  · by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact tent_disjoint_aux h hn hm
    · exact tent_disjoint_aux h hm hn

end Bumps

section Transfer

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A linear map of `C_p` spaces, as a linear map between the spaces of continuous functions. -/
def cpLinearMap (φ : {f : X → ℝ // Continuous f} → {f : Y → ℝ // Continuous f})
    (hφ : IsLinearCp φ) : C(X, ℝ) →ₗ[ℝ] C(Y, ℝ) where
  toFun f := ⟨(φ ⟨f, f.continuous⟩).val, (φ ⟨f, f.continuous⟩).property⟩
  map_add' f g := ContinuousMap.ext fun y => hφ.1 ⟨f, f.continuous⟩ ⟨g, g.continuous⟩ y
  map_smul' c f := ContinuousMap.ext fun y => hφ.2 c ⟨f, f.continuous⟩ y

/-- Closed graph theorem: a pointwise continuous linear map of `C_p` spaces over compact spaces
is continuous for the supremum norms. -/
theorem continuous_cpLinearMap [CompactSpace X] [CompactSpace Y]
    (φ : {f : X → ℝ // Continuous f} → {f : Y → ℝ // Continuous f})
    (hφ : IsLinearCp φ) (hc : Continuous φ) : Continuous (cpLinearMap φ hφ) := by
  refine LinearMap.continuous_of_seq_closed_graph _ fun v f g hv hg => ?_
  ext y
  have hcp : Continuous fun k : C(X, ℝ) => (⟨k, k.continuous⟩ : {f : X → ℝ // Continuous f}) :=
    Continuous.subtype_mk (continuous_pi fun x => continuous_eval_const x) _
  have h1 : Tendsto (fun n => (φ ⟨v n, (v n).continuous⟩).val y) atTop
      (𝓝 ((φ ⟨f, f.continuous⟩).val y)) :=
    (((continuous_apply y).comp continuous_subtypeVal).comp (hc.comp hcp)).tendsto f |>.comp hv
  have h2 : Tendsto (fun n => cpLinearMap φ hφ (v n) y) atTop (𝓝 (g y)) :=
    ((continuous_eval_const y).tendsto g).comp hg
  exact tendsto_nhds_unique h2 h1

/-- A pointwise continuous linear map of `C_p` spaces over compact spaces is bounded for the
supremum norms. -/
theorem exists_bound_cpLinearMap [CompactSpace X] [CompactSpace Y]
    (φ : {f : X → ℝ // Continuous f} → {f : Y → ℝ // Continuous f})
    (hφ : IsLinearCp φ) (hc : Continuous φ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ f, ‖cpLinearMap φ hφ f‖ ≤ C * ‖f‖ :=
  let L : C(X, ℝ) →L[ℝ] C(Y, ℝ) := ⟨cpLinearMap φ hφ, continuous_cpLinearMap φ hφ hc⟩
  ⟨‖L‖, L.opNorm_nonneg, fun f => L.le_opNorm f⟩

/-- A value of a pointwise continuous linear map of `C_p` spaces depends only on the values of
the argument on a finite set. -/
theorem exists_finset_eq_zero (φ : {f : X → ℝ // Continuous f} → {f : Y → ℝ // Continuous f})
    (hφ : IsLinearCp φ)
    (hc : Continuous φ) (y : Y) :
    ∃ F : Finset X, ∀ f : {f : X → ℝ // Continuous f}, (∀ x ∈ F, f.val x = 0) →
      (φ f).val y = 0 := by
  obtain ⟨I, δ, hδ, hI⟩ := hφ.isPointwiseUniformContinuous hc {y} 1 one_pos
  refine ⟨I, fun f hf => ?_⟩
  by_contra hne
  have := hI (linSmul ((φ f).val y)⁻¹ f) linZero (fun x hx => by simpa [linSmul, linZero, hf x hx])
    y (by simp)
  rw [hφ.2, hφ.map_zero] at this
  simp [linZero, inv_mul_cancel₀ hne] at this

end Transfer

section Main

/-- `βℕ` is not `l`-equivalent to any compact Hausdorff space containing a nontrivial convergent
sequence. -/
theorem not_lEquivalent_betaNat {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    (hY : HasNontrivialConvergentSequence Y) : ¬ LEquivalent (Ultrafilter ℕ) Y := by
  rintro ⟨h, hl⟩
  have hlin : IsLinearCp h.toEquiv := hl
  have hlin' : IsLinearCp h.toEquiv.symm := hlin.symm
  obtain ⟨s₀, y, hs₀, hlim₀⟩ := hY.out
  obtain ⟨s, hs, hsy, hlim⟩ : ∃ s : ℕ → Y, Function.Injective s ∧ (∀ n, s n ≠ y) ∧
      Tendsto s atTop (𝓝 y) := by
    by_cases hex : ∃ n₀, s₀ n₀ = y
    · obtain ⟨n₀, hn₀⟩ := hex
      refine ⟨fun n => s₀ (n + (n₀ + 1)), fun a b hab => ?_, fun n hn => ?_, ?_⟩
      · exact Nat.add_right_cancel (hs₀ hab)
      · have := hs₀ (hn.trans hn₀.symm)
        omega
      · exact hlim₀.comp (tendsto_add_atTop_nat _)
    · exact ⟨s₀, hs₀, fun n hn => hex ⟨n, hn⟩, hlim₀⟩
  obtain ⟨ψ, hψ1, hψy, hψ01, hψd⟩ := exists_bumps hs hsy hlim
  obtain ⟨CS, hCS0, hCS⟩ := exists_bound_cpLinearMap h.toEquiv hlin h.continuous
  obtain ⟨CT, hCT0, hCT⟩ := exists_bound_cpLinearMap h.toEquiv.symm hlin' h.symm.continuous
  set S := cpLinearMap h.toEquiv hlin
  set T := cpLinearMap h.toEquiv.symm hlin'
  have hST : ∀ f, S (T f) = f := fun f => ContinuousMap.ext fun z =>
    congrFun (congrArg Subtype.val
      (h.apply_symm_apply (⟨f, f.continuous⟩ : {f : Y → ℝ // Continuous f}))) z
  let lam : ℕ → C(Ultrafilter ℕ, ℝ) →ₗ[ℝ] ℝ := fun n =>
    { toFun := fun g => S g (s n) - S g y
      map_add' := fun g g' => by
        simp only [map_add, ContinuousMap.add_apply]
        ring
      map_smul' := fun c g => by
        simp only [map_smul, ContinuousMap.smul_apply, smul_eq_mul, RingHom.id_apply]
        ring }
  refine not_exists_biorthogonal lam (fun k => T (ψ k)) (2 * CS) CT (by positivity)
    (fun n g => ?_) (fun g => ?_) (fun n k => ?_) (fun m => ?_) fun K m => ?_
  · have h1 := (S g).norm_coe_le_norm (s n)
    have h2 := (S g).norm_coe_le_norm y
    rw [Real.norm_eq_abs] at h1 h2
    have h3 := hCS g
    calc |lam n g| = |S g (s n) - S g y| := rfl
      _ ≤ |S g (s n)| + |S g y| := abs_sub _ _
      _ ≤ 2 * CS * ‖g‖ := by linarith
  · have h0 := (((S g).continuous.tendsto y).comp hlim).sub_const (S g y)
    rw [sub_self] at h0
    exact h0
  · change S (T (ψ k)) (s n) - S (T (ψ k)) y = _
    rw [hST, hψy, sub_zero]
    split_ifs with hkn
    · rw [hkn, hψ1]
    · by_contra hne
      exact hkn (hψd k n (s n) hne (by rw [hψ1]; exact one_ne_zero))
  · obtain ⟨F, hF⟩ := exists_finset_eq_zero h.toEquiv.symm hlin' h.symm.continuous (pure m)
    have hsub : {k | T (ψ k) (pure m) ≠ 0} ⊆ ⋃ z ∈ F, {k | ψ k z ≠ 0} := by
      intro k hk
      by_contra hnot
      refine hk (hF ⟨ψ k, (ψ k).continuous⟩ fun z hz => ?_)
      by_contra hne
      exact hnot (mem_iUnion₂.2 ⟨z, hz, hne⟩)
    refine (F.finite_toSet.biUnion fun z _ => Set.Subsingleton.finite ?_).subset hsub
    intro a ha b hb
    exact hψd a b z ha hb
  · have hnorm : ‖∑ k ∈ K, ψ k‖ ≤ 1 := by
      refine (ContinuousMap.norm_le _ zero_le_one).2 fun z => ?_
      rw [ContinuousMap.coe_sum, Finset.sum_apply, Real.norm_eq_abs]
      by_cases hex : ∃ k₀ ∈ K, ψ k₀ z ≠ 0
      · obtain ⟨k₀, hk₀, hne⟩ := hex
        rw [Finset.sum_eq_single_of_mem k₀ hk₀ fun b _ hb => by
          by_contra hne'
          exact hb (hψd b k₀ z hne' hne)]
        exact abs_le.2 ⟨by linarith [(hψ01 k₀ z).1], (hψ01 k₀ z).2⟩
      · push Not at hex
        rw [Finset.sum_eq_zero hex]
        simp
    have heq : ∑ k ∈ K, T (ψ k) (pure m) = T (∑ k ∈ K, ψ k) (pure m) := by
      rw [map_sum, ContinuousMap.coe_sum, Finset.sum_apply]
    have h1 := (T (∑ k ∈ K, ψ k)).norm_coe_le_norm (pure m)
    rw [Real.norm_eq_abs] at h1
    change |∑ k ∈ K, T (ψ k) (pure m)| ≤ CT
    rw [heq]
    calc |T (∑ k ∈ K, ψ k) (pure m)| ≤ ‖T (∑ k ∈ K, ψ k)‖ := h1
      _ ≤ CT * ‖∑ k ∈ K, ψ k‖ := hCT _
      _ ≤ CT * 1 := mul_le_mul_of_nonneg_left hnorm hCT0
      _ = CT := mul_one _

end Main

end TopologyByExample.CpLinear

end
end _Consolidated_002
