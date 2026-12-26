/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PseudoIntersectionTower.Freedom
public import TopologyByExample.Axioms.PseudoIntersectionTower.Gap

/-!
# Pair constraints along the decreasing side of a gap

At stage i the named vertex is the upper endpoint bᵢ. Give the vertices values that
eventually lie below every upper endpoint, subject to a lower bound on the maximum
of the values for each pair. The proof keeps a decreasing set of allowed tables and
uses freedom on finite sets of vertices to continue at limit stages.

This is an assignment version of the colouring argument in D. Ulrich, *A streamlined
proof of `𝔭 = 𝔱`*, §3. The tables store bounds on the last levels where vertices must
occur, so no separate tree of labelled graphs is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Cardinal
open scoped TopologyByExample

namespace TopologyByExample.CardinalCharacteristics.TowerArgument.Assignments

variable {I : Set ℕ} {a b : Stage → ℕ → ℕ} {q : Stage → Stage → ℕ → ℕ}

private abbrev Family := Stage → ∀ n, Set (Table n)

private def Fits (b : Stage → ℕ → ℕ) (q : Stage → Stage → ℕ → ℕ)
    (K : Family) (i : Stage) (s : Set Stage) (_ n : ℕ) (T : Set (Table n)) : Prop :=
  Free (fun j ↦ b j n) (fun j k ↦ q j k n) (b i n) T (insert i s) ∧
    ∀ j ∈ s, T ⊆ K j n

private def Valid (b : Stage → ℕ → ℕ) (q : Stage → Stage → ℕ → ℕ)
    (i : Stage) (K : Family) (J : Set ℕ) : Prop :=
  ∀ s : Set Stage, s.Finite → s ⊆ Iio i → ∀ᶠ n in along J, Fits b q K i s 0 n (K i n)

/-- Every finite system of vertex names is eventually injective. -/
private theorem distinct (h : Gap I a b) {s : Set Stage} (hs : s.Finite) :
    ∀ᶠ n in along I, InjOn (fun i ↦ b i n) s := by
  have H : ∀ᶠ n in along I, ∀ i ∈ s, ∀ j ∈ s, i < j → b j n < b i n := by
    refine hs.eventually_all.2 fun i _ ↦ hs.eventually_all.2 fun j _ ↦ ?_
    by_cases hij : i < j
    · exact (h.decreasing i j hij).mono fun _ h _ ↦ h
    exact Eventually.of_forall fun _ h ↦ (hij h).elim
  filter_upwards [H] with n hn
  intro i hi j hj he
  exact le_antisymm (le_of_not_gt fun h ↦ (hn _ hj _ hi h).ne he)
    (le_of_not_gt fun h ↦ (hn _ hi _ hj h).ne he.symm)

private theorem next_set (h : Gap I a b)
    (hq : ∀ i j k, ∀ᶠ n in along I, q i j n ≤ b k n)
    {i : Stage} {K : Family} {J : Set ℕ} (hJ : J ⊆* I)
    (hw : ∀ j, j < i → Valid b q j K J) (s : Set Stage) (hs : s.Finite)
    (hi : s ⊆ Iio i) (k : ℕ) :
    ∀ᶠ n in along J, ∃ T, ∀ t ⊆ s, ∀ l ≤ k, Fits b q K i t l n T := by
  have hb : ∀ᶠ n in along J, ∀ j ∈ s, b i n < b j n :=
    (hs.eventually_all.2 fun j hj ↦ h.decreasing j i (hi hj)).filter_mono (along_mono hJ)
  have hex : ∀ᶠ n in along J, ∃ T, Fits b q K i s 0 n T := by
    rcases s.eq_empty_or_nonempty with rfl | hne
    · exact Eventually.of_forall fun n ↦
        ⟨_, free_all _ _ _ _, fun _ h ↦ h.elim⟩
    obtain ⟨d, hd, hmax⟩ := hs.exists_maximalFor id s hne
    have hd' (j) (hj : j ∈ s) : j ≤ d := le_of_not_gt fun hg ↦ hg.not_ge (hmax hj hg.le)
    have eq : insert d (s ∩ Iio d) = s := by
      refine Subset.antisymm (insert_subset hd inter_subset_left) fun j hj ↦ ?_
      rcases (hd' j hj).eq_or_lt with rfl | hlt
      · exact mem_insert _ _
      exact mem_insert_of_mem _ ⟨hj, hlt⟩
    filter_upwards [hb, hw d (hi hd) _ (hs.inter_of_left _) inter_subset_right] with n hbn hn
    have hfree := hn.1
    rw [eq] at hfree
    refine ⟨_, hfree.extend i (hbn d hd), fun j hj ↦ ?_⟩
    rcases (hd' j hj).eq_or_lt with rfl | hlt
    · exact inter_subset_left
    exact inter_subset_left.trans (hn.2 j ⟨hj, hlt⟩)
  have hq' : ∀ᶠ n in along I, ∀ j ∈ insert i s, ∀ l ∈ insert i s, q j l n ≤ b i n :=
    (hs.insert i).eventually_all.2 fun j _ ↦ (hs.insert i).eventually_all.2 fun l _ ↦ hq j l i
  filter_upwards [hb, hex, (distinct h (hs.insert i)).filter_mono (along_mono hJ),
    hq'.filter_mono (along_mono hJ)] with n hbn hn he hqn
  obtain ⟨T, ht, hsT⟩ := hn
  refine ⟨T, fun t hts _ _ ↦ ⟨ht.restrict (insert_subset_insert hts) he ?_ hqn,
    fun j hj ↦ hsT j (hts hj)⟩⟩
  exact forall_mem_insert.2 ⟨⟨le_rfl, h.bound _ _⟩,
    fun j hj ↦ ⟨(hbn j hj).le, h.bound _ _⟩⟩

private theorem chain (h : Gap I a b) (hp : pseudoIntersectionNumber < 𝔱)
    (hq : ∀ i j k, ∀ᶠ n in along I, q i j n ≤ b k n) :
    ∃ (K : Family) (J : Set ℕ), J.Infinite ∧ J ⊆* I ∧ ∀ i, Valid b q i K J := by
  refine fusion h.infinite (mk_stage.trans_lt hp) (Valid b q) ?_ ?_ ?_
  · intro i K L A he hK s hs hi
    rw [← he i le_rfl]
    filter_upwards [hK s hs hi] with n hn
    refine ⟨hn.1, fun j hj ↦ ?_⟩
    rw [← he j (mem_Iio.1 (hi hj)).le]
    exact hn.2 j hj
  · exact fun _ _ _ _ h p s hs hi ↦ (p s hs hi).filter_mono (along_mono h)
  · intro i K J hJ hJI hw
    obtain ⟨T, C, hC, hCJ, hx⟩ :=
      select_initial hJ i (Fits b q K i) (next_set h hq hJI hw)
    refine ⟨T, C, hC, hCJ, fun s hs hi ↦ ?_⟩
    rw [Function.update_self]
    filter_upwards [hx s hs hi 0] with n hn
    refine ⟨hn.1, fun j hj ↦ ?_⟩
    rw [Function.update_of_ne (mem_Iio.1 (hi hj)).ne]
    exact hn.2 j hj

/-- If all pair bounds lie below all upper endpoints, simultaneously select one value
for every vertex. Each selected value is eventually below every upper endpoint, and
the larger value on a pair eventually reaches the prescribed bound. -/
theorem select (h : Gap I a b) (hp : pseudoIntersectionNumber < 𝔱)
    (hq : ∀ i j k, ∀ᶠ n in along I, q i j n ≤ b k n) :
    ∃ (J : Set ℕ) (t : Stage → ℕ → ℕ), J.Infinite ∧ J ⊆* I ∧
      (∀ i j, ∀ᶠ n in along J, t i n ≤ b j n) ∧
      ∀ i j, ∀ᶠ n in along J, q i j n ≤ max (t i n) (t j n) := by
  obtain ⟨K, A, hA, hAI, hw⟩ := chain h hp hq
  let P (i : Stage) (n : ℕ) (t : Table n) := t ∈ K i n
  have hi (i) : ∀ᶠ n in along A, ∃ t, P i n t := by
    filter_upwards [hw i ∅ finite_empty (empty_subset _),
      (hq i i i).filter_mono (along_mono hAI)] with n hn hqn
    have hs : Free (fun j ↦ b j n) (fun j k ↦ q j k n) (b i n) (K i n) {i} := by
      simpa only [insert_empty_eq] using hn.1
    exact hs.singleton_nonempty (h.bound i n) hqn
  have hd (i j : Stage) (hij : i < j) : ∀ᶠ n in along A, ∀ t, P j n t → P i n t := by
    filter_upwards [hw j {i} (finite_singleton _) (singleton_subset_iff.2 hij)] with n hn
    exact fun _ ht ↦ hn.2 _ (mem_singleton _) ht
  obtain ⟨f, J, hJ, hJA, ht⟩ := select_chain hA (mk_stage.trans_lt hp) P hi hd
  have H (i j) : ∀ᶠ n in along J, f n (b i n) ≤ b j n ∧
      q i j n ≤ max (f n (b i n)) (f n (b j n)) := by
    obtain ⟨k, hk⟩ := exists_gt (max i j)
    have hik := (le_max_left i j).trans_lt hk
    have hjk := (le_max_right i j).trans_lt hk
    have hs : ({i, j} : Set Stage) ⊆ Iio k := insert_subset hik (singleton_subset_iff.2 hjk)
    filter_upwards [ht k, (hw k _ (finite_singleton j |>.insert i) hs).filter_mono
      (along_mono hJA), (h.decreasing j k hjk).filter_mono (along_mono (hJA.trans hAI))]
      with n hf hn hkj
    have had := hn.1.sound _ hf
    exact ⟨(had.1 i (by simp)).trans hkj.le, had.2 i (by simp) j (by simp)⟩
  exact ⟨J, fun i n ↦ f n (b i n), hJ, hJA.trans hAI,
    fun i j ↦ (H i j).mono fun _ h ↦ h.1, fun i j ↦ (H i j).mono fun _ h ↦ h.2⟩

end TopologyByExample.CardinalCharacteristics.TowerArgument.Assignments
