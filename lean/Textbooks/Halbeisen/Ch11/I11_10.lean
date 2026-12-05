/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.10: Ramsey ultrafilters as P-point and Q-point ultrafilters

The item characterises Ramsey ultrafilters: an ultrafilter on `ω` is Ramsey exactly when it is both a P-point
and a Q-point. The statement is a single biconditional between the glossary predicates `IsRamseyUltrafilter`,
`IsPPointUltrafilter` and `IsQPointUltrafilter`. Freeness is part of each glossary predicate, so no separate
freeness hypothesis is stated. No claim of the item is deferred.

The proof is self-contained. A Ramsey ultrafilter meets every partition of `ω` into pieces none of which lies
in the ultrafilter in a set that meets each piece at most once, by colouring pairs according to whether they
lie in a common piece; this gives both the P-point and the Q-point property. Conversely, from the two
properties we build a homogeneous set directly: a pseudo-intersection of countably many sets is obtained from
the P-point property, and a sparse selector is obtained from the Q-point property applied to a partition into
finite intervals.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Auxiliary facts -/

/-- A finite set of naturals has complement in every free ultrafilter. -/
private lemma ramsey10_compl_mem {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {t : Set ℕ} (ht : t.Finite) :
    tᶜ ∈ U :=
  ((isFreeFilter_iff (U : Filter ℕ)).1 hU).2 tᶜ (by rwa [compl_compl])

/-- Membership in `finSubsets` is membership of the finset in the set's powerset with the right size. -/
private lemma ramsey10_mem_finSubsets {x : Set ℕ} {n : ℕ} {s : Finset ℕ} :
    s ∈ finSubsets x n ↔ (s : Set ℕ) ⊆ x ∧ s.card = n :=
  Iff.rfl

/-- A colouring that is constant on the pairs of a set takes the same value on any two distinct members. -/
private lemma ramsey10_pair_colour {x : Set ℕ} {π : Finset ℕ → Fin 2} {κ : Fin 2}
    (hκ : ∀ y ∈ finSubsets x 2, π y = κ) {a b : ℕ} (ha : a ∈ x) (hb : b ∈ x) (hab : a ≠ b) :
    π {a, b} = κ := by
  refine hκ {a, b} (ramsey10_mem_finSubsets.2 ⟨fun z hz => ?_, Finset.card_pair hab⟩)
  simp at hz
  rcases hz with rfl | rfl
  · exact ha
  · exact hb

/-- A value in `Fin 2` other than `0` is `1`. -/
private lemma ramsey10_fin_two {v : Fin 2} (h : v ≠ 0) : v = 1 := by
  fin_cases v <;> simp_all

/-- For a natural number `x` and an increasing sequence `p` with `p 0 = 0`, `x` lies in some interval
`[p j, p (j + 1))`. -/
private lemma ramsey10_interval (p : ℕ → ℕ) (h0 : p 0 = 0) (hmono : StrictMono p) (x : ℕ) :
    ∃ j, p j ≤ x ∧ x < p (j + 1) := by
  classical
  have hex : ∃ m, x < p m := ⟨x + 1, lt_of_lt_of_le (Nat.lt_succ_self x) (hmono.id_le (x + 1))⟩
  obtain ⟨m, hm, hmin⟩ : ∃ m, x < p m ∧ ∀ k < m, ¬ x < p k :=
    ⟨Nat.find hex, Nat.find_spec hex, fun k hk => Nat.find_min hex hk⟩
  cases m with
  | zero =>
    rw [h0] at hm
    exact absurd hm (Nat.not_lt_zero x)
  | succ j => exact ⟨j, not_lt.1 (hmin j (Nat.lt_succ_self j)), hm⟩

/-! ### Pseudo-intersections from the P-point property -/

/-- The finite intersections `E 0 ∩ ⋯ ∩ E n`. -/
private def ramsey10_pseudoB (E : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => E 0
  | n + 1 => ramsey10_pseudoB E n ∩ E (n + 1)

/-- The pieces of the partition used to extract a pseudo-intersection. -/
private def ramsey10_piece (E : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => (ramsey10_pseudoB E 0)ᶜ ∪ ⋂ n, ramsey10_pseudoB E n
  | n + 1 => ramsey10_pseudoB E n \ ramsey10_pseudoB E (n + 1)

private lemma ramsey10_pseudoB_succ (E : ℕ → Set ℕ) (n : ℕ) :
    ramsey10_pseudoB E (n + 1) = ramsey10_pseudoB E n ∩ E (n + 1) :=
  rfl

private lemma ramsey10_pseudoB_mem {U : Ultrafilter ℕ} {E : ℕ → Set ℕ} (hE : ∀ c, E c ∈ U) :
    ∀ n, ramsey10_pseudoB E n ∈ U
  | 0 => hE 0
  | n + 1 => by
    rw [ramsey10_pseudoB_succ]
    exact Filter.inter_mem (ramsey10_pseudoB_mem hE n) (hE (n + 1))

private lemma ramsey10_pseudoB_subset (E : ℕ → Set ℕ) (n : ℕ) : ramsey10_pseudoB E n ⊆ E n := by
  cases n with
  | zero => exact Set.Subset.rfl
  | succ n =>
    rw [ramsey10_pseudoB_succ]
    exact Set.inter_subset_right

private lemma ramsey10_pseudoB_anti (E : ℕ → Set ℕ) : Antitone (ramsey10_pseudoB E) :=
  antitone_nat_of_succ_le (fun n => by
    rw [ramsey10_pseudoB_succ]
    exact Set.inter_subset_left)

private lemma ramsey10_piece_cover (E : ℕ → Set ℕ) (x : ℕ) : ∃ n, x ∈ ramsey10_piece E n := by
  classical
  by_cases h : ∀ n, x ∈ ramsey10_pseudoB E n
  · exact ⟨0, Or.inr (Set.mem_iInter.2 h)⟩
  · push Not at h
    obtain ⟨m, hm, hmin⟩ : ∃ m, x ∉ ramsey10_pseudoB E m ∧ ∀ k < m, x ∈ ramsey10_pseudoB E k :=
      ⟨Nat.find h, Nat.find_spec h, fun k hk => not_not.1 (Nat.find_min h hk)⟩
    cases m with
    | zero => exact ⟨0, Or.inl hm⟩
    | succ j => exact ⟨j + 1, hmin j (Nat.lt_succ_self j), hm⟩

private lemma ramsey10_piece_partition (E : ℕ → Set ℕ) : IsIndexedPartition (ramsey10_piece E) := by
  refine ⟨Set.eq_univ_of_forall (fun x => Set.mem_iUnion.2 (ramsey10_piece_cover E x)), fun m n hmn => ?_⟩
  rw [Set.eq_empty_iff_forall_notMem]
  rintro x ⟨hxm, hxn⟩
  rcases m with _ | m <;> rcases n with _ | n
  · exact absurd rfl hmn
  · rcases hxm with h | h
    · exact h (ramsey10_pseudoB_anti E (Nat.zero_le n) hxn.1)
    · exact hxn.2 (Set.mem_iInter.1 h (n + 1))
  · rcases hxn with h | h
    · exact h (ramsey10_pseudoB_anti E (Nat.zero_le m) hxm.1)
    · exact hxm.2 (Set.mem_iInter.1 h (m + 1))
  · rcases Nat.lt_or_gt_of_ne hmn with h | h
    · exact hxm.2 (ramsey10_pseudoB_anti E (show m + 1 ≤ n by omega) hxn.1)
    · exact hxn.2 (ramsey10_pseudoB_anti E (show n + 1 ≤ m by omega) hxm.1)

/-- The P-point property yields a pseudo-intersection of any countable family of members of the
ultrafilter: a member of the ultrafilter that is almost contained in each of them. -/
private theorem ramsey10_pseudo_inter {U : Ultrafilter ℕ} (hP : IsPPointUltrafilter U) (E : ℕ → Set ℕ)
    (hE : ∀ c, E c ∈ U) : ∃ y ∈ U, ∀ k, (y \ E k).Finite := by
  classical
  have hB := ramsey10_pseudoB_mem hE
  by_cases h0 : ramsey10_piece E 0 ∈ U
  · refine ⟨ramsey10_piece E 0 ∩ ramsey10_pseudoB E 0, Filter.inter_mem h0 (hB 0), fun k => ?_⟩
    refine Set.Finite.subset Set.finite_empty (fun x hx => ?_)
    rcases hx.1.1 with h | h
    · exact absurd hx.1.2 h
    · exact absurd (ramsey10_pseudoB_subset E k (Set.mem_iInter.1 h k)) hx.2
  · rcases hP.2 (ramsey10_piece E) (ramsey10_piece_partition E) with ⟨n, hn, _⟩ | ⟨y, hyU, hyfin⟩
    · cases n with
      | zero => exact absurd hn h0
      | succ m =>
        have h2 := Filter.inter_mem hn (hB (m + 1))
        have he : ramsey10_piece E (m + 1) ∩ ramsey10_pseudoB E (m + 1) = ∅ := by
          rw [Set.eq_empty_iff_forall_notMem]
          rintro x ⟨⟨_, hx2⟩, hx3⟩
          exact hx2 hx3
        rw [he] at h2
        exact absurd h2 U.empty_notMem
    · have hfinB : ∀ a, (y \ ramsey10_pseudoB E a).Finite := by
        intro a
        induction a with
        | zero => exact (hyfin 0).subset (fun x hx => ⟨hx.1, Or.inl hx.2⟩)
        | succ a ih =>
          refine (ih.union (hyfin (a + 1))).subset (fun x hx => ?_)
          by_cases hxa : x ∈ ramsey10_pseudoB E a
          · exact Or.inr ⟨hx.1, hxa, hx.2⟩
          · exact Or.inl ⟨hx.1, hxa⟩
      exact ⟨y, hyU, fun k => (hfinB k).subset (fun x hx => ⟨hx.1, fun h => hx.2 (ramsey10_pseudoB_subset E k h)⟩)⟩

/-! ### The core construction: a homogeneous set from the P-point and Q-point properties -/

private theorem ramsey10_core (U : Ultrafilter ℕ) (π : Finset ℕ → Fin 2) (i : Fin 2) (H : Set ℕ)
    (hH : H ∈ U) (E : ℕ → Set ℕ) (y : Set ℕ) (hyU : y ∈ U) (hyfin : ∀ k, (y \ E k).Finite)
    (hEsub : ∀ c b, c ∈ H → c < b → b ∈ H → b ∈ E c → π {c, b} = i)
    (hQ : ∀ K : ℕ → Set ℕ, IsIndexedPartition K → (∀ n, (K n).Finite) →
      ∃ x ∈ U, ∀ n, (x ∩ K n).Subsingleton) :
    ∃ T ∈ U, ∀ c ∈ T, ∀ b ∈ T, c < b → π {c, b} = i := by
  classical
  -- Bounds on the finitely many exceptional points of each `E k` inside `y`.
  have hbd : ∀ k, ∃ M : ℕ, ∀ m ∈ y \ E k, m ≤ M := by
    intro k
    obtain ⟨M, hM⟩ := (hyfin k).bddAbove
    exact ⟨M, fun m hm => hM hm⟩
  choose bd hbd using hbd
  -- A strictly increasing growth function dominating the bounds.
  obtain ⟨G, hG⟩ : ∃ G : ℕ → ℕ, ∀ c, G c = c + 1 + ∑ k ∈ Finset.range (c + 1), bd k :=
    ⟨fun c => c + 1 + ∑ k ∈ Finset.range (c + 1), bd k, fun c => rfl⟩
  have hbdG : ∀ c, bd c < G c := by
    intro c
    have h1 : bd c ≤ ∑ k ∈ Finset.range (c + 1), bd k :=
      Finset.single_le_sum (f := bd) (fun k _ => Nat.zero_le _) (Finset.self_mem_range_succ c)
    rw [hG c]
    omega
  have hGmono : StrictMono G := by
    refine strictMono_nat_of_lt_succ (fun n => ?_)
    rw [hG n, hG (n + 1), Finset.sum_range_succ bd (n + 1)]
    omega
  have hcG : ∀ c, c < G c := fun c => by
    rw [hG c]
    omega
  -- The sequence of interval endpoints `p 0 = 0`, `p (j + 1) = G (p j)`.
  obtain ⟨p, hp0, hpsucc⟩ : ∃ p : ℕ → ℕ, p 0 = 0 ∧ ∀ j, p (j + 1) = G (p j) :=
    ⟨fun j => G^[j] 0, rfl, fun j => Function.iterate_succ_apply' G j 0⟩
  have hpmono : StrictMono p :=
    strictMono_nat_of_lt_succ (fun j => by
      rw [hpsucc j]
      exact hcG _)
  -- The sets of points lying in intervals of a fixed parity.
  obtain ⟨S, hS⟩ : ∃ S : ℕ → Set ℕ, ∀ β x, x ∈ S β ↔ ∃ k, p (2 * k + β) ≤ x ∧ x < p (2 * k + β + 1) :=
    ⟨fun β => {x | ∃ k, p (2 * k + β) ≤ x ∧ x < p (2 * k + β + 1)}, fun β x => Iff.rfl⟩
  have hSU : ∃ β, β ≤ 1 ∧ S β ∈ U := by
    rcases U.mem_or_compl_mem (S 0) with h | h
    · exact ⟨0, zero_le_one, h⟩
    · refine ⟨1, le_refl _, Filter.mem_of_superset h (fun x hx => ?_)⟩
      obtain ⟨j, hj1, hj2⟩ := ramsey10_interval p hp0 hpmono x
      rcases Nat.even_or_odd' j with ⟨k, rfl | rfl⟩
      · exact (hx ((hS 0 x).2 ⟨k, by simpa using hj1, by simpa using hj2⟩)).elim
      · exact (hS 1 x).2 ⟨k, hj1, hj2⟩
  obtain ⟨β, hβ1, hβU⟩ := hSU
  -- The partition into the blocks `[p (2n), p (2n + 2))`, to which the Q-point property applies.
  have hKpart : IsIndexedPartition (fun n => Set.Ico (p (2 * n)) (p (2 * n + 2))) := by
    refine ⟨Set.eq_univ_of_forall (fun x => ?_), fun m n hmn => ?_⟩
    · obtain ⟨j, hj1, hj2⟩ := ramsey10_interval p hp0 hpmono x
      exact Set.mem_iUnion.2 ⟨j / 2, le_trans (hpmono.monotone (by omega)) hj1,
        lt_of_lt_of_le hj2 (hpmono.monotone (by omega))⟩
    · rw [Set.eq_empty_iff_forall_notMem]
      rintro x ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩
      rcases Nat.lt_or_gt_of_ne hmn with h | h
      · have := hpmono.monotone (show 2 * m + 2 ≤ 2 * n by omega)
        omega
      · have := hpmono.monotone (show 2 * n + 2 ≤ 2 * m by omega)
        omega
  obtain ⟨x', hx'U, hx'sub⟩ := hQ _ hKpart (fun n => Set.finite_Ico _ _)
  refine ⟨x' ∩ y ∩ H ∩ S β, Filter.inter_mem (Filter.inter_mem (Filter.inter_mem hx'U hyU) hH) hβU, ?_⟩
  intro c hc b hb hcb
  obtain ⟨⟨⟨hcx, _hcy⟩, hcH⟩, hcS⟩ := hc
  obtain ⟨⟨⟨hbx, hby⟩, hbH⟩, hbS⟩ := hb
  obtain ⟨k, hk1, hk2⟩ := (hS β c).1 hcS
  obtain ⟨k', hk1', hk2'⟩ := (hS β b).1 hbS
  -- Two chosen points are separated by more than the growth function.
  have hbG : G c < b := by
    rcases lt_trichotomy k k' with hkk | hkk | hkk
    · have h1 : p (2 * k + β + 1 + 1) ≤ p (2 * k' + β) := hpmono.monotone (by omega)
      have h2 : p (2 * k + β + 1 + 1) = G (p (2 * k + β + 1)) := hpsucc _
      have h3 : G c < G (p (2 * k + β + 1)) := hGmono hk2
      omega
    · subst hkk
      have hcK : c ∈ Set.Ico (p (2 * k)) (p (2 * k + 2)) :=
        ⟨le_trans (hpmono.monotone (by omega)) hk1, lt_of_lt_of_le hk2 (hpmono.monotone (by omega))⟩
      have hbK : b ∈ Set.Ico (p (2 * k)) (p (2 * k + 2)) :=
        ⟨le_trans (hpmono.monotone (by omega)) hk1', lt_of_lt_of_le hk2' (hpmono.monotone (by omega))⟩
      have hcb' := hx'sub k ⟨hcx, hcK⟩ ⟨hbx, hbK⟩
      exact absurd hcb' (ne_of_lt hcb)
    · have h1 : p (2 * k' + β + 1) ≤ p (2 * k + β) := hpmono.monotone (by omega)
      omega
  -- Then `b` lies in `E c`, since `E c` misses only points below the bound of `c`.
  have hbE : b ∈ E c := by
    by_contra hbE
    have h1 := hbd c b ⟨hby, hbE⟩
    have h2 := hbdG c
    omega
  exact hEsub c b hcH hcb hbH hbE

/-! ### Ramsey ultrafilters are P-point and Q-point ultrafilters -/

/-- In a Ramsey ultrafilter, a partition none of whose pieces lies in the ultrafilter is met by some
member of the ultrafilter in at most one point of each piece. -/
private theorem ramsey10_partition_of_ramsey {U : Ultrafilter ℕ} (hR : IsRamseyUltrafilter U)
    {u : ℕ → Set ℕ} (hu : IsIndexedPartition u) (hnot : ∀ n, u n ∉ U) :
    ∃ x ∈ U, ∀ n, (x ∩ u n).Subsingleton := by
  classical
  obtain ⟨hfree, hhom⟩ := hR
  obtain ⟨x, hxU, hx⟩ := hhom (fun s => if ∃ n, (s : Set ℕ) ⊆ u n then 0 else 1)
  obtain ⟨κ, hκ⟩ := hx
  have hinf : x.Infinite := ((isFreeFilter_iff (U : Filter ℕ)).1 hfree).1 x hxU
  fin_cases κ
  · exfalso
    obtain ⟨a, ha⟩ := hinf.nonempty
    have hcov : ∃ n, a ∈ u n := by
      have : a ∈ ⋃ n, u n := by
        rw [hu.1]
        exact Set.mem_univ a
      exact Set.mem_iUnion.1 this
    obtain ⟨n, hn⟩ := hcov
    have hsub : x ⊆ u n := by
      intro b hb
      by_cases hab : a = b
      · subst hab
        exact hn
      · have hc : (if ∃ n, (({a, b} : Finset ℕ) : Set ℕ) ⊆ u n then (0 : Fin 2) else 1) = 0 :=
          ramsey10_pair_colour hκ ha hb hab
        have hex : ∃ m, (({a, b} : Finset ℕ) : Set ℕ) ⊆ u m := by
          by_contra hno
          simp only [hno, ↓reduceIte] at hc
          revert hc
          decide
        obtain ⟨m, hm⟩ := hex
        have ham : a ∈ u m := hm (show a ∈ (({a, b} : Finset ℕ) : Set ℕ) by simp)
        have hbm : b ∈ u m := hm (show b ∈ (({a, b} : Finset ℕ) : Set ℕ) by simp)
        have hmn : m = n := by
          by_contra hmn
          have h2 : a ∈ u m ∩ u n := ⟨ham, hn⟩
          rw [hu.2 m n hmn] at h2
          exact h2
        rw [← hmn]
        exact hbm
    exact hnot n (Filter.mem_of_superset hxU hsub)
  · refine ⟨x, hxU, fun n a ha b hb => ?_⟩
    by_contra hab
    have hc : (if ∃ n, (({a, b} : Finset ℕ) : Set ℕ) ⊆ u n then (0 : Fin 2) else 1) = 1 :=
      ramsey10_pair_colour hκ ha.1 hb.1 hab
    have hex : ∃ m, (({a, b} : Finset ℕ) : Set ℕ) ⊆ u m := by
      refine ⟨n, fun z hz => ?_⟩
      simp at hz
      rcases hz with rfl | rfl
      · exact ha.2
      · exact hb.2
    simp only [hex, ↓reduceIte] at hc
    revert hc
    decide

/-- Every P-point and Q-point ultrafilter is Ramsey. -/
private theorem ramsey10_ramsey_of_pq {U : Ultrafilter ℕ} (hP : IsPPointUltrafilter U)
    (hQ : IsQPointUltrafilter U) : IsRamseyUltrafilter U := by
  classical
  refine ⟨hP.1, fun π => ?_⟩
  -- Every point `c` has a colour `v` such that the points above `c` coloured `v` with `c` form a member.
  have hcolour : ∀ c : ℕ, ∃ v : Fin 2, {m : ℕ | c < m ∧ π {c, m} = v} ∈ U := by
    intro c
    have hgt : {m : ℕ | c < m} ∈ U := by
      have e : {m : ℕ | c < m} = (Set.Iic c)ᶜ := by
        ext m
        simp
      rw [e]
      exact ramsey10_compl_mem hP.1 (Set.finite_Iic c)
    rcases U.mem_or_compl_mem {m : ℕ | π {c, m} = 0} with h | h
    · exact ⟨0, Filter.mem_of_superset (Filter.inter_mem hgt h) (fun m hm => hm)⟩
    · exact ⟨1, Filter.mem_of_superset (Filter.inter_mem hgt h)
        (fun m hm => ⟨hm.1, ramsey10_fin_two hm.2⟩)⟩
  choose col hcolU using hcolour
  obtain ⟨i, hH⟩ : ∃ i : Fin 2, {c : ℕ | col c = i} ∈ U := by
    rcases U.mem_or_compl_mem {c : ℕ | col c = 0} with h | h
    · exact ⟨0, h⟩
    · exact ⟨1, Filter.mem_of_superset h (fun c hc => ramsey10_fin_two hc)⟩
  obtain ⟨E, hEdef⟩ : ∃ E : ℕ → Set ℕ, ∀ c m, m ∈ E c ↔ (c < m ∧ π {c, m} = col c) ∨ col m ≠ i :=
    ⟨fun c => {m : ℕ | (c < m ∧ π {c, m} = col c) ∨ col m ≠ i}, fun c m => Iff.rfl⟩
  have hEU : ∀ c, E c ∈ U := fun c =>
    Filter.mem_of_superset (hcolU c) (fun m hm => (hEdef c m).2 (Or.inl hm))
  obtain ⟨y, hyU, hyfin⟩ := ramsey10_pseudo_inter hP E hEU
  have hEsub : ∀ c b, c ∈ {c : ℕ | col c = i} → c < b → b ∈ {c : ℕ | col c = i} → b ∈ E c →
      π {c, b} = i := by
    intro c b hc hcb hb hbE
    rcases (hEdef c b).1 hbE with ⟨_, h⟩ | h
    · exact h.trans (show col c = i from hc)
    · exact absurd (show col b = i from hb) h
  have hQ' : ∀ K : ℕ → Set ℕ, IsIndexedPartition K → (∀ n, (K n).Finite) →
      ∃ x ∈ U, ∀ n, (x ∩ K n).Subsingleton :=
    fun K hK hKf => hQ.2 K hK hKf
  obtain ⟨T, hTU, hT⟩ := ramsey10_core U π i {c : ℕ | col c = i} hH E y hyU hyfin hEsub hQ'
  refine ⟨T, hTU, ?_⟩
  refine ⟨i, fun s hs => ?_⟩
  obtain ⟨a, b, hab, rfl⟩ := Finset.card_eq_two.1 (ramsey10_mem_finSubsets.1 hs).2
  have ha : a ∈ T := (ramsey10_mem_finSubsets.1 hs).1 (show a ∈ (({a, b} : Finset ℕ) : Set ℕ) by simp)
  have hb : b ∈ T := (ramsey10_mem_finSubsets.1 hs).1 (show b ∈ (({a, b} : Finset ℕ) : Set ℕ) by simp)
  rcases lt_or_gt_of_ne hab with h | h
  · exact hT a ha b hb h
  · rw [Finset.pair_comm]
    exact hT b hb a ha h

/-- Halbeisen 11.10. An ultrafilter on `ω` is a Ramsey ultrafilter if and only if it is both a P-point and a
Q-point. -/
theorem isRamseyUltrafilter_iff_pPoint_and_qPoint (U : Ultrafilter ℕ) :
    IsRamseyUltrafilter U ↔ IsPPointUltrafilter U ∧ IsQPointUltrafilter U := by
  constructor
  · intro hR
    refine ⟨⟨hR.1, fun u hu => ?_⟩, ⟨hR.1, fun u hu hfin => ?_⟩⟩
    · by_cases h : ∃ n, u n ∈ U
      · obtain ⟨n, hn⟩ := h
        refine Or.inl ⟨n, hn, fun m hm => ?_⟩
        by_contra hmn
        have h2 : u m ∩ u n ∈ U := Filter.inter_mem hm hn
        rw [hu.2 m n hmn] at h2
        exact U.empty_notMem h2
      · push Not at h
        obtain ⟨x, hxU, hx⟩ := ramsey10_partition_of_ramsey hR hu h
        exact Or.inr ⟨x, hxU, fun n => (hx n).finite⟩
    · have hnotU : ∀ n, u n ∉ U := by
        intro n hn
        have h2 := Filter.inter_mem hn (ramsey10_compl_mem hR.1 (hfin n))
        rw [Set.inter_compl_self] at h2
        exact U.empty_notMem h2
      exact ramsey10_partition_of_ramsey hR hu hnotU
  · rintro ⟨hP, hQ⟩
    exact ramsey10_ramsey_of_pq hP hQ

end Halbeisen
