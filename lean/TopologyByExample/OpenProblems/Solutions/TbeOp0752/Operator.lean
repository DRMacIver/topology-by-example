/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0752.Matrix
import all TopologyByExample.OpenProblems.Solutions.TbeOp1724

/-!
# From matrix estimates to a common scalar for an operator

We adapt the reduction in Koszmider and Laustsen, *A Banach space induced by an almost
disjoint family, admitting only few operators and decompositions*, Lemma 23, to the one-point
compactification. The row functionals are obtained by subtracting evaluation at infinity.
The clopen-indicator results for TBE-OP-1724 allow us to test equality on just the singleton
indicators, branch indicators and the constant function.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Filter Topology OnePoint TbeOp1724
open TopologyByExample.CardinalCharacteristics
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace Operator

/-! ### From uniform off-diagonal tails to row limits -/

lemma finite_bound {M : ℕ → ℕ → ℝ} {cols : Set ℕ} {k N : ℕ} {ε : ℝ}
    (ht : ∀ s : Finset ℕ, (∀ n ∈ s, n ∈ cols ∧ N ≤ n ∧ n ≠ k) →
      ∑ n ∈ s, |M k n| ≤ ε)
    {s : Finset ℕ} (hk : k ∈ s) :
    |(∑ n ∈ s, cols.indicator (M k) n) - cols.indicator (M k) k| ≤
      (∑ n ∈ Finset.range N, |M k n|) + ε := by
  classical
  rw [← Finset.sum_erase_eq_sub hk, Finset.sum_indicator_eq_sum_filter
    (s.erase k) (fun _ => M k) (fun _ => cols) (fun n => n)]
  let u := (s.erase k).filter (· ∈ cols)
  refine (Finset.abs_sum_le_sum_abs (M k) u).trans ?_
  rw [← Finset.sum_filter_add_sum_filter_not u (· < N)]
  refine add_le_add (Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun _ _ _ => abs_nonneg _)) (ht _ ?_)
  · exact fun _ hn => Finset.mem_range.mpr (Finset.mem_filter.mp hn).2
  · intro n hn
    obtain ⟨hu, hN⟩ := Finset.mem_filter.mp hn
    obtain ⟨hne, hc⟩ := Finset.mem_filter.mp hu
    exact ⟨hc, le_of_not_gt hN, (Finset.mem_erase.mp hne).1⟩

/-- With uniform off-diagonal tails and pointwise vanishing columns, the sum over the selected
columns differs from its diagonal contribution by a quantity tending to zero. -/
public lemma off_diagonal_limit {M : ℕ → ℕ → ℝ} {rows cols : Set ℕ} (ht : Tails M rows cols)
    (hs : ∀ k, Summable (cols.indicator (M k)))
    (hc : ∀ n, Tendsto (fun k => M k n) (atTop ⊓ 𝓟 rows) (𝓝 0)) :
    Tendsto (fun k => (∑' n, cols.indicator (M k) n) - cols.indicator (M k) k)
      (atTop ⊓ 𝓟 rows) (𝓝 0) := by
  refine Metric.tendsto_nhds.mpr fun ε hε => ?_
  obtain ⟨N, hN⟩ := ht (ε / 2) (half_pos hε)
  have hsmall : Tendsto (fun k => ∑ n ∈ Finset.range N, |M k n|)
      (atTop ⊓ 𝓟 rows) (𝓝 0) := by
    simpa using tendsto_finsetSum (f := fun n k => |M k n|) (Finset.range N)
      (fun n _ => (hc n).abs)
  filter_upwards [(eventually_mem_principal rows).filter_mono inf_le_right,
    hsmall.eventually_lt_const (half_pos hε)] with k hk hsum
  rw [Real.dist_eq, sub_zero]
  refine lt_of_le_of_lt ?_ (show (∑ n ∈ Finset.range N, |M k n|) + ε / 2 < ε by linarith)
  refine le_of_tendsto ((hs k).hasSum.sub_const (cols.indicator (M k) k)).abs ?_
  filter_upwards [eventually_ge_atTop ({k} : Finset ℕ)] with s hs'
  exact finite_bound (hN k hk) (hs' (Finset.mem_singleton_self k))

/-! ### Branch limits and exceptional sets in the one-point compactification -/

variable {A : Set (Set ℕ)}

lemma branch_neBot (hA : IsAlmostDisjointFamily A) (a : A) : (atTop ⊓ 𝓟 a.val).NeBot := by
  refine frequently_mem_iff_neBot.mp (frequently_atTop.mpr fun n => ?_)
  obtain ⟨k, hk, hnk⟩ := (hA.1 a.val a.property).exists_gt n
  exact ⟨k, hnk.le, hk⟩

lemma branch_limit (a : A) :
    Tendsto (natPt A) (atTop ⊓ 𝓟 a.val) (𝓝 ↑(Psi.inr a)) := by
  refine tendsto_nhds.mpr fun U hU ha => ?_
  obtain ⟨F, hF⟩ := isOpen_psi_iff.mp (hU.preimage OnePoint.continuous_coe) a ha
  rw [mem_inf_principal]
  refine eventually_atTop.mpr ⟨F.sup id + 1, fun k hk hka => ?_⟩
  exact hF ⟨k, ⟨hka, fun h => (Nat.not_lt_of_le (Finset.le_sup (f := id) h)) hk⟩, rfl⟩

lemma countable_exception (f : C(OnePoint (Psi A), ℝ)) :
    {a : A | f ↑(Psi.inr a) ≠ f ∞}.Countable := by
  let bad (m : ℕ) := {a : A | 1 / ((m : ℝ) + 1) ≤ |f ↑(Psi.inr a) - f ∞|}
  have hbad (m : ℕ) : (bad m).Finite := by
    let V := {x | |f x - f ∞| < 1 / ((m : ℝ) + 1)}
    have hV : IsOpen V :=
      isOpen_lt (f.continuous.sub continuous_const).abs continuous_const
    have hinf : ∞ ∈ V := by
      simp only [V, mem_ofPred_eq, sub_self, abs_zero]
      positivity
    refine (finite_inr_of_isCompact ((OnePoint.isOpen_iff_of_mem hinf).mp hV).2).subset ?_
    intro a ha
    change ¬|f ↑(Psi.inr a) - f ∞| < 1 / ((m : ℝ) + 1)
    exact not_lt.mpr ha
  refine (countable_iUnion fun m => (hbad m).countable).mono ?_
  intro a ha
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr ha))
  exact mem_iUnion.mpr ⟨m, hm.le⟩

def patch (hA : IsAlmostDisjointFamily A) (b : A) : C(OnePoint (Psi A), ℝ) :=
  clopenInd (clopenAd b ∅) (isClopen_clopenAd hA b ∅)

lemma patch_nat (hA : IsAlmostDisjointFamily A) (b : A) (n : ℕ) :
    patch hA b (natPt A n) = b.val.indicator (fun _ => (1 : ℝ)) n := by
  have hmem : natPt A n ∈ clopenAd b ∅ ↔ n ∈ b.val := by
    constructor
    · rintro ⟨z, hz, hz'⟩
      obtain rfl : z = Psi.inl n := OnePoint.coe_injective hz'
      rcases hz with h | ⟨m, ⟨hm, _⟩, he⟩
      · exact (Psi.inl_ne_inr n b h).elim
      · exact Psi.inl_injective he ▸ hm
    · exact fun hn => ⟨Psi.inl n, Or.inr ⟨n, ⟨hn, by simp⟩, rfl⟩, rfl⟩
  classical
  simp [patch, Set.indicator_apply, hmem]

lemma patch_infty (hA : IsAlmostDisjointFamily A) (b : A) : patch hA b ∞ = 0 := by
  have h : ∞ ∉ clopenAd b ∅ := by
    rintro ⟨x, _, hx⟩
    exact OnePoint.coe_ne_infty x hx
  simp [patch, h]

def spike (A : Set (Set ℕ)) (n : ℕ) : C(OnePoint (Psi A), ℝ) :=
  clopenInd {natPt A n} (isClopen_singleton_natPt n)

lemma spike_branch (a : A) (n : ℕ) : spike A n ↑(Psi.inr a) = spike A n ∞ := by
  have h : (↑(Psi.inr a) : OnePoint (Psi A)) ≠ natPt A n :=
    fun he => Psi.inr_ne_inl a n (OnePoint.coe_injective he)
  have h' : (∞ : OnePoint (Psi A)) ≠ natPt A n := (OnePoint.coe_ne_infty _).symm
  simp [spike, h, h']

/-! ### The operator matrix, centered at infinity -/

variable {T : C(OnePoint (Psi A), ℝ) → C(OnePoint (Psi A), ℝ)}

lemma centered_bound (hT : IsBoundedLinearCK T) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (f : C(OnePoint (Psi A), ℝ)) (r : ℝ), 0 ≤ r →
      (∀ y, |f y| ≤ r) → ∀ x, |T f x - T f ∞| ≤ C * r := by
  obtain ⟨D, hD, hbound⟩ := hT.2.2
  refine ⟨D + D, add_nonneg hD hD, fun f r hr hf x => ?_⟩
  rw [add_mul]
  exact (abs_sub _ _).trans (add_le_add (hbound f r hr hf x) (hbound f r hr hf ∞))

def row (hT : IsBoundedLinearCK T) (x : OnePoint (Psi A)) :
    BoundedFunctional (OnePoint (Psi A)) where
  toFun f := T f x - T f ∞
  map_add f g := by rw [hT.1, hT.1]; ring
  map_smul c f := by rw [hT.2.1, hT.2.1, mul_sub]
  bound := by
    obtain ⟨D, hD, h⟩ := centered_bound hT
    exact ⟨D, hD, fun f r hr hf => h f r hr hf x⟩

def scalar (c : ℝ) (x : OnePoint (Psi A)) : BoundedFunctional (OnePoint (Psi A)) where
  toFun f := c * (f x - f ∞)
  map_add f g := by simp only [ContinuousMap.coe_mk]; ring
  map_smul d f := by simp only [ContinuousMap.coe_mk]; ring
  bound := by
    refine ⟨|c| * 2, by positivity, fun f r _ hf => ?_⟩
    rw [abs_mul, mul_assoc, two_mul]
    exact mul_le_mul_of_nonneg_left ((abs_sub _ _).trans (add_le_add (hf x) (hf ∞))) (abs_nonneg _)

def matrix (hT : IsBoundedLinearCK T) (k : ℕ) : ℕ → ℝ := (row hT (natPt A k)).atom

lemma matrix_bounded (hT : IsBoundedLinearCK T) : BoundedRows (matrix hT) := by
  obtain ⟨D, _, h⟩ := centered_bound hT
  refine ⟨D, fun k s => (row hT (natPt A k)).sum_abs_mu_le
    (fun f r hr hf => h f r hr hf _) s (fun n => isClopen_singleton_natPt n) ?_⟩
  intro n _ m _ hnm
  change Disjoint ({natPt A n} : Set (OnePoint (Psi A))) {natPt A m}
  rw [disjoint_singleton]
  exact fun he => hnm (Psi.inl_injective (OnePoint.coe_injective he))

def exceptional (hA : IsAlmostDisjointFamily A) (hT : IsBoundedLinearCK T) : Set A :=
  ⋃ k : ℕ, {b : A | (row hT (natPt A k)).weight hA b ≠ 0}

lemma countable_exceptional (hA : IsAlmostDisjointFamily A) (hT : IsBoundedLinearCK T) :
    (exceptional hA hT).Countable :=
  countable_iUnion fun k => (row hT (natPt A k)).countable_support_weight hA

lemma row_identity (hA : IsAlmostDisjointFamily A) (hT : IsBoundedLinearCK T)
    {b : A} (hb : b ∉ exceptional hA hT) (k : ℕ) :
    (row hT (natPt A k)).toFun (patch hA b) = ∑' n, b.val.indicator (matrix hT k) n := by
  apply sub_eq_zero.mp
  by_contra h
  exact hb (mem_iUnion.mpr ⟨k, h⟩)

lemma row_limit (hT : IsBoundedLinearCK T) (a : A) (f : C(OnePoint (Psi A), ℝ)) :
    Tendsto (fun k => (row hT (natPt A k)).toFun f) (atTop ⊓ 𝓟 a.val)
      (𝓝 ((row hT ↑(Psi.inr a)).toFun f)) :=
  ((T f).continuous.continuousAt.tendsto.comp (branch_limit a)).sub_const (T f ∞)

lemma matrix_controls (hA : IsAlmostDisjointFamily A) (hF : Few A)
    (hT : IsBoundedLinearCK T) : Controls A (matrix hT) := by
  refine hF _ (matrix_bounded hT) ((countable_exceptional hA hT).mono ?_)
  intro b hb
  by_contra h
  apply hb
  refine ⟨_, (row_limit hT b (patch hA b)).congr' ?_⟩
  exact Eventually.of_forall (row_identity hA hT h)

/-! ### Identification on all generators -/

lemma row_on_patch (hA : IsAlmostDisjointFamily A) (hT : IsBoundedLinearCK T)
    {a b : A} {c : ℝ} (hb : b ∉ exceptional hA hT)
    (hd : Tendsto (fun k => matrix hT k k) (atTop ⊓ 𝓟 a.val) (𝓝 c))
    (ht : Tails (matrix hT) a.val b.val)
    (hc : ∀ n, T (spike A n) ↑(Psi.inr a) = T (spike A n) ∞) :
    (row hT ↑(Psi.inr a)).toFun (patch hA b) =
      (scalar (A := A) c ↑(Psi.inr a)).toFun (patch hA b) := by
  have hcol (n : ℕ) : Tendsto (fun k => matrix hT k n) (atTop ⊓ 𝓟 a.val) (𝓝 0) := by
    have he : (row hT ↑(Psi.inr a)).toFun (spike A n) = 0 := sub_eq_zero.mpr (hc n)
    rw [← he]
    exact row_limit hT a _
  have htail := off_diagonal_limit ht
    (fun k => (row hT (natPt A k)).summable_indicator_atom b.val) hcol
  have hdiag : Tendsto (fun k => b.val.indicator (matrix hT k) k)
      (atTop ⊓ 𝓟 a.val) (𝓝 ((scalar (A := A) c ↑(Psi.inr a)).toFun (patch hA b))) := by
    change Tendsto _ _ (𝓝 (c * (patch hA b ↑(Psi.inr a) - patch hA b ∞)))
    rw [patch_infty, sub_zero]
    refine (hd.mul ((patch hA b).continuous.continuousAt.tendsto.comp (branch_limit a))).congr'
      (Eventually.of_forall fun k => ?_)
    simp only [Function.comp_apply, patch_nat]
    by_cases h : k ∈ b.val <;> simp [h]
  have := branch_neBot hA a
  rw [← zero_add ((scalar (A := A) c ↑(Psi.inr a)).toFun (patch hA b))]
  refine tendsto_nhds_unique_of_eventuallyEq (row_limit hT a (patch hA b)) (htail.add hdiag) ?_
  exact Eventually.of_forall fun k => (row_identity hA hT hb k).trans (sub_add_cancel _ _).symm

lemma row_eq_scalar (hA : IsAlmostDisjointFamily A) (hT : IsBoundedLinearCK T)
    {a : A} {c : ℝ} (hc : ∀ n, T (spike A n) ↑(Psi.inr a) = T (spike A n) ∞)
    (hu : T (clopenInd univ isClopen_univ) ↑(Psi.inr a) = T (clopenInd univ isClopen_univ) ∞)
    (hb : ∀ b : A, (row hT ↑(Psi.inr a)).toFun (patch hA b) =
      (scalar (A := A) c ↑(Psi.inr a)).toFun (patch hA b)) :
    row hT ↑(Psi.inr a) = scalar (A := A) c ↑(Psi.inr a) := by
  have hatom : (row hT ↑(Psi.inr a)).atom = (scalar (A := A) c ↑(Psi.inr a)).atom := by
    funext n
    change T (spike A n) ↑(Psi.inr a) - T (spike A n) ∞ =
      c * (spike A n ↑(Psi.inr a) - spike A n ∞)
    rw [hc, spike_branch, sub_self, sub_self, mul_zero]
  apply BoundedFunctional.eq_of_mu_eq hA
  refine BoundedFunctional.mu_eq_of_data_eq hA hatom ?_ ?_
  · funext b
    unfold BoundedFunctional.weight
    rw [hatom]
    exact congrArg (fun r => r - _) (hb b)
  · change T (clopenInd univ isClopen_univ) ↑(Psi.inr a) - T (clopenInd univ isClopen_univ) ∞ =
      c * (clopenInd univ isClopen_univ ↑(Psi.inr a) -
        clopenInd (univ : Set (OnePoint (Psi A))) isClopen_univ ∞)
    simp only [hu, clopenInd_apply, Set.indicator_of_mem (mem_univ _), sub_self, mul_zero]

end Operator

open Operator

/-- The scalar part of an operator is detected by every branch outside one countable set,
simultaneously for all inputs. -/
theorem operator (A : Set (Set ℕ)) (hA : IsAlmostDisjointFamily A) (hF : Few A)
    (T : C(OnePoint (Psi A), ℝ) → C(OnePoint (Psi A), ℝ)) (hT : IsBoundedLinearCK T) :
    ∃ (c : ℝ) (s : Set A), s.Countable ∧ ∀ f : C(OnePoint (Psi A), ℝ), ∀ a : A, a ∉ s →
      T f ↑(Psi.inr a) - c * f ↑(Psi.inr a) = T f ∞ - c * f ∞ := by
  obtain ⟨c, s, hs, hcontrols⟩ := matrix_controls hA hF hT
  -- The bad input branches include *all* exceptions to the row identities.
  let e := s ∪ exceptional hA hT
  have he : e.Countable := hs.union (countable_exceptional hA hT)
  let bad (f : C(OnePoint (Psi A), ℝ)) := {a : A | f ↑(Psi.inr a) ≠ f ∞}
  let u := clopenInd (univ : Set (OnePoint (Psi A))) isClopen_univ
  let out (b : A) := bad (T (patch hA b)) ∪ bad (patch hA b)
  refine ⟨c, s ∪ (⋃ n, bad (T (spike A n))) ∪ bad (T u) ∪ (⋃ b ∈ e, out b),
    (((hs.union (countable_iUnion fun n => countable_exception (T (spike A n)))).union
      (countable_exception (T u))).union (he.biUnion fun b _ =>
        (countable_exception (T (patch hA b))).union (countable_exception (patch hA b)))), ?_⟩
  intro f a ha
  obtain ⟨⟨⟨has, hspike⟩, hu⟩, hout⟩ :=
    show ((a ∉ s ∧ a ∉ ⋃ n, bad (T (spike A n))) ∧ a ∉ bad (T u)) ∧
        a ∉ ⋃ b ∈ e, out b by simpa only [mem_union, not_or] using ha
  have hc (n : ℕ) : T (spike A n) ↑(Psi.inr a) = T (spike A n) ∞ :=
    by_contra fun h => hspike (mem_iUnion.mpr ⟨n, h⟩)
  have hrow : row hT ↑(Psi.inr a) = scalar (A := A) c ↑(Psi.inr a) := by
    refine row_eq_scalar hA hT hc (not_ne_iff.mp hu) fun b => ?_
    by_cases hb : b ∈ e
    · have hn : a ∉ out b := fun h => hout (mem_iUnion₂.mpr ⟨b, hb, h⟩)
      have h₁ : T (patch hA b) ↑(Psi.inr a) = T (patch hA b) ∞ :=
        by_contra fun h => hn (Or.inl h)
      have h₂ : patch hA b ↑(Psi.inr a) = patch hA b ∞ := by_contra fun h => hn (Or.inr h)
      simp only [row, scalar, h₁, h₂, sub_self, mul_zero]
    · obtain ⟨hd, ht⟩ := hcontrols a has
      exact row_on_patch hA hT (fun h => hb (Or.inr h)) hd (ht b (fun h => hb (Or.inl h))) hc
  have h : T f ↑(Psi.inr a) - T f ∞ = c * (f ↑(Psi.inr a) - f ∞) :=
    congrArg (fun φ => φ.toFun f) hrow
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0752
