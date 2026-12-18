/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Sequences
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer003
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.Ring.Star

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer004`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: DowOne.lean
section _Consolidated_001

/-!
# Adaptive selection in Dow's space

Use the space of A. Dow, π-weight and the Fréchet–Urysohn property,
Topology Appl. 174 (2014), Theorem 3.5, as formalized by Lucas Wiman
and Claude for TBE-OP-1292. Choose responses uniformly over all possible finite histories.
Each row specifies a history and a target node. One cut in the scale controls all rows.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.DowGame

open TbeOp1292

variable {ι : Type} [LinearOrder ι] (D : DowScale ι)
variable {R : Type} [Countable R]

-- Every row beats its prescribed cost infinitely often at one common index.
private theorem beat (k : R → ℕ → ℕ) (hk : ∀ r, Function.Injective (k r))
    (H : R → ℕ → ℕ) :
    ∃ a, ∀ r, {j | H r j < D.g a (k r j)}.Infinite := by
  choose b hb using fun r ↦ D.exists_infinite_le univ infinite_univ (hk r) (fun j ↦ H r j + 1)
  obtain ⟨a, ha⟩ := D.exists_upper_bound (countable_range b)
  refine ⟨a, fun r ↦ ?_⟩
  obtain ⟨m, hm⟩ := eventually_atTop.mp (D.le _ _ (ha _ (mem_range_self r)))
  refine ((hb r).sdiff ((finite_Iio m).preimage (hk r).injOn)).mono ?_
  rintro j ⟨⟨_, h⟩, hj⟩
  exact Nat.lt_of_succ_le (h.trans (hm _ (not_lt.mp hj)))

variable [WellFoundedLT ι]

/-- Below μ the parameter l eventually exceeds each prescribed threshold, uniformly in
the row. At and above μ the cost of the choice is eventually below the scale value. -/
theorem diagonal (k : R → ℕ → ℕ) (hk : ∀ r, Function.Injective (k r))
    (cost : R → ℕ → ℕ → ℕ) (f : ι → R → ℕ → ℕ) :
    ∃ (μ : ι) (j l : ℕ → R → ℕ), (∀ n r, n ≤ j n r ∧ n ≤ k r (j n r)) ∧
      (∀ n r, cost r (j n r) (l n r) < D.g μ (k r (j n r))) ∧
      ∀ β < μ, ∀ᶠ n in atTop, ∀ r, f β r (j n r) ≤ l n r := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (R × ℕ)
  let T (β : ι) := Function.extend e (fun p ↦ f β p.1 p.2) (fun _ ↦ 0)
  choose F hF using fun α ↦ D.small α T
  choose a ha using fun b : ℕ → ℕ ↦
    beat D k hk (fun r j ↦ cost r j (b (e (r, j))))
  let b : ℕ → ℕ → ℕ := Nat.rec (fun _ ↦ 0) (fun _ u i ↦ max (u i) (F (a u) i))
  have mono : Monotone b :=
    monotone_nat_of_le_succ fun _ _ ↦ le_max_left _ _
  obtain ⟨μ, hμ, hcof⟩ := D.exists_lub (fun n ↦ a (b n))
  have pick (n : ℕ) (r : R) : ∃ j, (n ≤ j ∧ n ≤ k r j) ∧ n ≤ e (r, j) ∧
      cost r j (b n (e (r, j))) < D.g μ (k r j) := by
    have hi : Function.Injective (fun j ↦ e (r, j)) := fun _ _ h ↦ (Prod.mk.inj (he h)).2
    obtain ⟨m, hm⟩ := eventually_atTop.mp (D.le _ _ (hμ n))
    have bad := (finite_Iio n).union (((finite_Iio (max n m)).preimage (hk r).injOn).union
      ((finite_Iio n).preimage hi.injOn))
    obtain ⟨j, hj, h⟩ := ((ha (b n) r).sdiff bad).nonempty
    have h1 : n ≤ j := not_lt.mp (fun hl ↦ h (.inl hl))
    have h2 : max n m ≤ k r j := not_lt.mp (fun hl ↦ h (.inr (.inl hl)))
    have h3 : n ≤ e (r, j) := not_lt.mp (fun hl ↦ h (.inr (.inr hl)))
    exact ⟨j, ⟨h1, (le_max_left _ _).trans h2⟩, h3,
      lt_of_lt_of_le hj (hm _ ((le_max_right _ _).trans h2))⟩
  choose j hj hcode hcost using pick
  refine ⟨μ, j, fun n r ↦ b n (e (r, j n r)), hj, hcost, ?_⟩
  intro β hβ
  obtain ⟨m, hm⟩ := hcof β hβ
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hF _ _ hm)
  filter_upwards [eventually_ge_atTop (m + 1), eventually_ge_atTop N] with n hn hn'
  intro r
  let i := e (r, j n r)
  have ht : T β i = f β r (j n r) := he.extend_apply _ _ _
  rw [← ht]
  exact (hN i (hn'.trans (hcode n r))).trans
    (le_trans (show F (a (b m)) i ≤ b (m + 1) i from le_max_right _ _) (mono hn i))

-- The selected children escape every finite list of indices. The corresponding
-- points therefore miss each cone away from t all but finitely often.
private theorem hits [Nonempty ι] (t : List ℕ) (e : ℕ → List ℕ) (j : ℕ → ℕ)
    (hj : ∀ n, n ≤ j n) (hc : ∀ n, j n :: t <:+ e n)
    (hu : ∀ β, t ∈ U (D.g β) → ∀ᶠ n in atTop, e n ∈ U (D.g β))
    (V : Set (DowSpace D)) (hv : IsOpen V) (ht : (t : DowSpace D) ∈ V) :
    ∃ n, (e n : DowSpace D) ∈ V := by
  have ext (n : ℕ) : t <:+ e n := (List.suffix_cons _ t).trans (hc n)
  have conv : Conv0 D (range e) t := by
    constructor
    · intro s hs
      refine finite_empty.subset ?_
      rintro _ ⟨⟨n, rfl⟩, h⟩
      exact h (hs.trans (ext n))
    · intro s hs
      by_cases h : t <:+ s
      · obtain ⟨b, hb⟩ := exists_cons_suffix h (fun h ↦ hs (by rw [h]))
        refine ((finite_Iic b).image e).subset ?_
        rintro _ ⟨⟨n, rfl⟩, hn⟩
        exact ⟨n, (hj n).trans_eq (eq_of_cons_suffix (hc n) (hb.trans hn)), rfl⟩
      · refine finite_empty.subset ?_
        rintro _ ⟨⟨n, rfl⟩, hn⟩
        exact (List.suffix_or_suffix_of_suffix (mem_cone.mp hn) (ext n)).elim hs h
    · intro β hβ
      refine ((finite_of_eventually (hu β hβ)).image e).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      exact ⟨n, hn, rfl⟩
  obtain ⟨N, hN⟩ := ((finite_diff_of_conv0_of_mem_nhds conv (hv.mem_nhds ht)).image idx).bddAbove
  refine ⟨N, Classical.byContradiction fun hn ↦ ?_⟩
  exact (lt_of_le_of_lt (hj N) ((lt_idx_cons _ _).trans_le (idx_le_of_suffix (hc N)))).not_ge
    (hN (mem_image_of_mem _ ⟨mem_range_self N, hn⟩))

private def play {X : Type} (m : ∀ n : ℕ, (Fin n → X) → X) (n : ℕ) : X :=
  m n (fun i ↦ play m i.val)
termination_by n
decreasing_by exact i.isLt

variable [Nonempty ι]

/-- Every strategy of dense offers has a legal play with dense range. -/
theorem selection (A : ∀ n : ℕ, (Fin n → DowSpace D) → Set (DowSpace D))
    (hA : ∀ n h, Dense (A n h)) :
    ∃ x : ℕ → DowSpace D, (∀ n, x n ∈ A n (fun i ↦ x i.val)) ∧ Dense (range x) := by
  classical
  obtain ⟨v, hv⟩ := exists_surjective_nat (List ℕ)
  let t (n : ℕ) := v (Nat.unpair n).1
  let H := Σ n : ℕ, Fin n → DowSpace D
  let z (r : H) (j : ℕ) := j :: t r.1
  have seq (r : H) (j : ℕ) : ∃ y : ℕ → DowSpace D,
      (∀ l, y l ∈ A r.1 r.2 ∩ cone (z r j)) ∧ Tendsto y atTop (𝓝 (z r j : DowSpace D)) := by
    apply mem_closure_iff_seq_limit.mp
    refine mem_closure_iff.mpr fun W ho hw ↦ ?_
    obtain ⟨x, hx, ha⟩ := dense_iff_inter_open.mp (hA r.1 r.2) (W ∩ cone (z r j))
      (ho.inter (isOpen_cone D _)) ⟨z r j, hw, List.suffix_refl _⟩
    exact ⟨x, hx.1, ha, hx.2⟩
  choose y hy hyc using seq
  have threshold (β : ι) (r : H) (j : ℕ) : ∃ N, ∀ l ≥ N,
      z r j ∈ U (D.g β) → y r j l ∈ U (D.g β) := by
    by_cases h : z r j ∈ U (D.g β)
    · obtain ⟨N, hN⟩ := eventually_atTop.mp ((hyc r j).eventually ((isOpen_U D β).mem_nhds h))
      exact ⟨N, fun l hl _ ↦ hN l hl⟩
    exact ⟨0, fun _ _ hz ↦ (h hz).elim⟩
  choose f hf using threshold
  obtain ⟨μ, j, l, hj, low, high⟩ := diagonal D (fun r i ↦ idx (z r i))
    (fun _ _ _ h ↦ (List.cons.inj (idx_injective h)).1) (fun r i a ↦ idx (y r i a)) f
  let m (n : ℕ) (h : Fin n → DowSpace D) :=
    y ⟨n, h⟩ (j n ⟨n, h⟩) (l n ⟨n, h⟩)
  let x := play m
  let row (n : ℕ) : H := ⟨n, fun i ↦ x i.val⟩
  have eq (n : ℕ) : x n = y (row n) (j n (row n)) (l n (row n)) := by
    change play m n = _
    rw [play]
  refine ⟨x, fun n ↦ ?_, dense_iff_inter_open.mpr ?_⟩
  · rw [eq n]
    exact (hy (row n) _ _).1
  intro V ho hne
  obtain ⟨q, hq⟩ := hne
  obtain ⟨a, ha⟩ := hv q
  let p := Nat.pair a
  have visit (n : ℕ) : t (p n) = q := by simpa only [t, p, Nat.unpair_pair] using ha
  have hn (n : ℕ) : n ≤ p n := Nat.right_le_pair _ _
  let J (n : ℕ) := j (p n) (row (p n))
  have hJ (n : ℕ) : n ≤ J n := (hn n).trans (hj _ _).1
  have hz (n : ℕ) : z (row (p n)) (J n) = J n :: q := by
    change J n :: t (p n) = _
    rw [visit]
  have hc (n : ℕ) : J n :: (q : List ℕ) <:+ x (p n) := by
    rw [← hz n, eq (p n)]
    exact (hy _ _ _).2
  have hu (β : ι) (hβ : (q : List ℕ) ∈ U (D.g β)) :
      ∀ᶠ n in atTop, x (p n) ∈ U (D.g β) := by
    have ne : ∀ᶠ n in atTop, J n ≠ D.g β (idx q) + 1 := by
      filter_upwards [eventually_gt_atTop (D.g β (idx q) + 1)] with n h
      exact (h.trans_le (hJ n)).ne'
    rcases lt_or_ge β μ with h | h
    · obtain ⟨N, hN⟩ := eventually_atTop.mp (high β h)
      filter_upwards [ne, eventually_ge_atTop N] with n hne hn'
      rw [eq (p n)]
      apply hf β _ _ _ (hN _ (hn'.trans (hn n)) _)
      rw [show j (p n) (row (p n)) = J n from rfl, hz]
      rintro ⟨u, hu⟩
      rcases List.suffix_cons_iff.mp hu with h | h
      · obtain ⟨h1, rfl⟩ := List.cons.inj h
        exact hne h1.symm
      · exact hβ ⟨u, h⟩
    · obtain ⟨N, hN⟩ := eventually_atTop.mp (D.le _ _ h)
      filter_upwards [ne, eventually_ge_atTop N] with n hne hn'
      apply mem_U_of_idx_lt (D.mono β) hβ hne (hc n)
      rw [← hz n, eq (p n)]
      exact (low _ _).trans_le (hN _ ((hn'.trans (hn n)).trans (hj _ _).2))
  obtain ⟨n, h⟩ := hits D q (fun n ↦ x (p n)) J hJ hc hu V ho hq
  exact ⟨x (p n), h, mem_range_self _⟩

end TopologyByExample.OpenProblems.Solutions.DowGame

end

end _Consolidated_001
