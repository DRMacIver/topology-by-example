/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalCurve.Basic

/-!
# The rational curve is a Baire space

Given countably many dense open sets, one chooses a decreasing sequence of boxes, the `n`-th of
which lies in the `n`-th open set and avoids the first `n` rational numbers in all coordinates
restricted so far. The restricted coordinates of a point in the intersection are irrational, and
the others can be taken to be `√2`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.RationalCurve

variable {κ : Type*}

/-- A finite set of restricted coordinates with a nondegenerate interval for each index. -/
private structure Stage (κ : Type*) where
  /-- The restricted coordinates. -/
  F : Finset κ
  /-- The left ends. -/
  r : κ → ℝ
  /-- The right ends. -/
  s : κ → ℝ
  lt : ∀ j, r j < s j

/-- Closed boxes. -/
private def Stage.closed (S : Stage κ) : Set (RationalCurve κ) :=
  {x | ∀ j ∈ S.F, x j ∈ Icc (S.r j) (S.s j)}

/-- One stage refines another inside an open set, avoiding finitely many rational numbers. -/
private def Stage.Refines (S T : Stage κ) (U : Set (RationalCurve κ)) (Q : Finset ℚ) : Prop :=
  S.F ⊆ T.F ∧ (∀ j ∈ S.F, Icc (T.r j) (T.s j) ⊆ Icc (S.r j) (S.s j)) ∧ T.closed ⊆ U ∧
    ∀ j ∈ T.F, ∀ q ∈ Q, (q : ℝ) ∉ Icc (T.r j) (T.s j)

private theorem exists_refines (S : Stage κ) {U : Set (RationalCurve κ)} (hU : IsOpen U)
    (hd : (box S.F S.r S.s ∩ U).Nonempty) (Q : Finset ℚ) : ∃ T, S.Refines T U Q := by
  classical
  obtain ⟨p, ⟨hpS, hpU⟩, hp⟩ := exists_irrational ((isOpen_box _ _ _).inter hU) hd
  obtain ⟨F, r, s, hrs, hF⟩ := exists_box hU hpU
  have key (j : κ) : ∃ a b, a < b ∧ (Icc a b ⊆ Ioo (r j : ℝ) (s j)) ∧
      (j ∈ S.F → Icc a b ⊆ Icc (S.r j) (S.s j)) ∧ ∀ q ∈ Q, (q : ℝ) ∉ Icc a b := by
    have h1 : ∀ᶠ t in 𝓝 (p j), t ∈ Ioo (r j : ℝ) (s j) := isOpen_Ioo.mem_nhds (hrs j)
    have h2 : ∀ᶠ t in 𝓝 (p j), j ∈ S.F → t ∈ Icc (S.r j) (S.s j) := by
      by_cases hj : j ∈ S.F
      · filter_upwards [isOpen_Ioo.mem_nhds (hpS j hj)] with t ht _ using Ioo_subset_Icc_self ht
      · exact .of_forall fun t h ↦ (hj h).elim
    have h3 : ∀ᶠ t in 𝓝 (p j), ∀ q ∈ Q, (q : ℝ) ≠ t := by
      refine (Filter.eventually_all_finset Q).2 fun q _ ↦ ?_
      filter_upwards [(isOpen_compl_singleton (x := (q : ℝ))).mem_nhds
        fun h : p j = q ↦ q.not_irrational (h ▸ hp j)] with t ht h using ht h.symm
    obtain ⟨ε, hε, h⟩ := Metric.nhds_basis_closedBall.eventually_iff.1 (h1.and (h2.and h3))
    rw [Real.closedBall_eq_Icc] at h
    exact ⟨p j - ε, p j + ε, by linarith, fun t ht ↦ (h ht).1, fun hj t ht ↦ (h ht).2.1 hj,
      fun q hq hqI ↦ (h hqI).2.2 q hq rfl⟩
  choose a b hab h1 h2 h3 using key
  exact ⟨⟨S.F ∪ F, a, b, hab⟩, Finset.subset_union_left, fun j hj ↦ h2 j hj,
    fun x hx ↦ hF fun j hj ↦ h1 j (hx j (Finset.mem_union_right _ hj)), fun j _ ↦ h3 j⟩

instance baireSpace : BaireSpace (RationalCurve κ) := by
  classical
  refine ⟨fun f ho hd ↦ dense_iff_inter_open.2 fun U hU hne ↦ ?_⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ℚ
  let Q (n : ℕ) : Finset ℚ := (Finset.range (n + 1)).image e
  have box_ne (S : Stage κ) : (box S.F S.r S.s).Nonempty := by
    choose t ht h using fun j ↦ exists_irrational_btwn (S.lt j)
    refine ⟨⟨fun j ↦ if j ∈ S.F then t j else √2, ?_, ?_⟩, fun j hj ↦ ?_⟩
    · exact S.F.countable_toSet.mono fun j hj ↦ by
        by_contra h
        exact hj (ite_eq_right h)
    · intro i hi
      refine (hi ?_).elim
      change Irrational (if i ∈ S.F then t i else √2)
      split_ifs
      exacts [ht i, irrational_sqrt_two]
    · simpa [hj] using h j
  obtain ⟨S₀, hS₀⟩ : ∃ S₀ : Stage κ, S₀.closed ⊆ U := by
    let S : Stage κ := ⟨∅, fun _ ↦ 0, fun _ ↦ 1, fun _ ↦ zero_lt_one⟩
    obtain ⟨T, hT⟩ := exists_refines S hU (by simpa [S, box] using hne) ∅
    exact ⟨T, hT.2.2.1⟩
  choose next hnext using fun (n : ℕ) (S : Stage κ) ↦ exists_refines S (ho n)
    ((hd n).inter_open_nonempty _ (isOpen_box _ _ _) (box_ne S)) (Q n)
  let S (n : ℕ) : Stage κ := n.rec S₀ next
  have hS (n : ℕ) : (S n).Refines (S (n + 1)) (f n) (Q n) := hnext n (S n)
  have hmono : Monotone fun n ↦ (S n).F := monotone_nat_of_le_succ fun n ↦ (hS n).1
  have hIcc {j : κ} {m n : ℕ} (hj : j ∈ (S m).F) (h : m ≤ n) :
      Icc ((S n).r j) ((S n).s j) ⊆ Icc ((S m).r j) ((S m).s j) := by
    induction n, h using Nat.le_induction with
    | base => exact Subset.rfl
    | succ n h ih => exact ((hS n).2.1 j (hmono h hj)).trans ih
  have key (j : κ) (h : ∃ n, j ∈ (S n).F) :
      ∃ t, ∀ n, j ∈ (S n).F → t ∈ Icc ((S n).r j) ((S n).s j) := by
    obtain ⟨m, hm⟩ := h
    obtain ⟨t, ht⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ Icc ((S (m + n)).r j) ((S (m + n)).s j))
      (fun n ↦ (hS (m + n)).2.1 j (hmono (Nat.le_add_right m n) hm))
      (fun n ↦ nonempty_Icc.2 ((S _).lt j).le) isCompact_Icc fun n ↦ isClosed_Icc
    refine ⟨t, fun n hn ↦ ?_⟩
    exact hIcc hn (Nat.le_add_left n m) (mem_iInter.1 ht n)
  choose! t ht using key
  let x : κ → ℝ := fun j ↦ if ∃ n, j ∈ (S n).F then t j else √2
  have hx (j : κ) : Irrational (x j) := by
    by_cases h : ∃ n, j ∈ (S n).F
    · have hxj : x j = t j := ite_eq_left h
      rw [hxj]
      rintro ⟨q, hq⟩
      obtain ⟨m, hm⟩ := h
      obtain ⟨n, rfl⟩ := he q
      have hj : j ∈ (S (max m n + 1)).F := hmono ((le_max_left m n).trans (Nat.le_succ _)) hm
      refine (hS (max m n)).2.2.2 j hj (e n) (Finset.mem_image_of_mem _ (Finset.mem_range.2 ?_)) ?_
      · exact Nat.lt_succ_of_le (le_max_right m n)
      · rw [hq]
        exact ht j ⟨m, hm⟩ (max m n + 1) hj
    · have hxj : x j = √2 := ite_eq_right h
      exact hxj ▸ irrational_sqrt_two
  let y : RationalCurve κ := ⟨x, (countable_iUnion fun n ↦ (S n).F.countable_toSet).mono
    fun j hj ↦ by
      by_contra h
      exact hj (ite_eq_right fun ⟨n, hn⟩ ↦ h (mem_iUnion.2 ⟨n, hn⟩)),
    fun j hj ↦ (hj (hx j)).elim⟩
  have hy (n : ℕ) : y ∈ (S n).closed := fun j hj ↦ by
    have hxj : y j = t j := ite_eq_left ⟨n, hj⟩
    rw [hxj]
    exact ht j ⟨n, hj⟩ n hj
  exact ⟨y, hS₀ (hy 0), mem_iInter.2 fun n ↦ (hS n).2.2.1 (hy (n + 1))⟩

end TopologyByExample.RationalCurve
