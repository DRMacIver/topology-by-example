/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.3: open subsets of the Ellentuck space are completely Ramsey

Item 10.3 has one claim: every open subset of `[ω]^ω`, open for the Ellentuck topology, is completely
Ramsey. The statement is one theorem. "Open" means that the set `ellentuckSet O` is open in the glossary's
`EllentuckSpace`, and "completely Ramsey" is the glossary's `IsCompletelyRamsey`. The book's standing
restriction `O ⊆ [ω]^ω` is restored as an explicit hypothesis, because the glossary predicate accepts any
family of sets (see the dropped-notions list of Chapter 10).

The proof follows the good and bad basic sets of the item. Fix an open `O`. A basic set `[t, v]` is
*good* when some infinite `y ⊆ v` has `[t, y] ⊆ O`, and *bad* otherwise. The argument has four steps:

* Every point of `O` has a basic neighbourhood inside `O` (from the generated topology, by induction on
  the generating construction, with a trimming step that cuts a basic set down to a common threshold).
* If `[t, v]` is bad, some infinite `y ⊆ v` is *ugly*: each `[t ∪ {a}, y ∩ (a, ∞)]` is bad for `a ∈ y`.
  This is built by a diagonal sequence of shrinkings.
* A finite family of bad basic sets can be shrunk simultaneously, so the ugliness holds for every finite
  part of the diagonal set. Iterating along a diagonal sequence gives a set `z` such that every basic set
  `[s ∪ F, z ∩ (max F, ∞)]` with `F ⊆ z` finite and nonempty is bad.
* Such a `z` has `[s, z] ∩ O = ∅`: a point of `O` inside `[s, z]` has a trimmed basic neighbourhood inside
  `O`, and that neighbourhood contradicts badness.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it. The proofs of this file were written by Claude Haiku 5.5 (Anthropic's
AI model) working under the same direction.
-/

namespace Halbeisen

open Set

open scoped Classical

/-- The book's "good" notion, relative to the open set `O`: some infinite `y ⊆ v` has `[t, y] ⊆ O`. -/
abbrev GoodB (O : Set (Set ℕ)) (t : Finset ℕ) (v : Set ℕ) : Prop :=
  ∃ y : Set ℕ, y ⊆ v ∧ y.Infinite ∧ basicOpen t y ⊆ O

private theorem notGoodB_of_subset {O : Set (Set ℕ)} {t : Finset ℕ} {v u : Set ℕ}
    (h : ¬GoodB O t v) (huv : u ⊆ v) : ¬GoodB O t u := by
  rintro ⟨y, hyu, hy, hO⟩
  exact h ⟨y, hyu.trans huv, hy, hO⟩

private theorem infinite_above {x : Set ℕ} (hx : x.Infinite) (a : ℕ) :
    {n | n ∈ x ∧ a < n}.Infinite := by
  have hsub : x \ Set.Iic a ⊆ {n | n ∈ x ∧ a < n} := fun n hn => ⟨hn.1, by simpa using hn.2⟩
  exact (hx.sdiff (Set.finite_Iic a)).mono hsub

private theorem lt_bound (F : Finset ℕ) : ∃ N : ℕ, ∀ n ∈ F, n < N :=
  ⟨F.sup id + 1, fun _ hn => Nat.lt_succ_of_le (Finset.le_sup (f := id) hn)⟩

private theorem exists_trim_finset (p : Set ℕ) (N : ℕ) :
    ∃ T : Finset ℕ, ∀ n, n ∈ T ↔ (n ∈ p ∧ n < N) := by
  have hfin : ({n | n ∈ p ∧ n < N} : Set ℕ).Finite :=
    (Set.finite_Iio N).subset (fun n hn => hn.2)
  exact ⟨hfin.toFinset, fun n => by simp⟩

private theorem basicOpen_trim_subset {T : Finset ℕ} {N : ℕ} {p : Set ℕ} {t : Finset ℕ} {y : Set ℕ}
    (hT : ∀ n, n ∈ T ↔ (n ∈ p ∧ n < N)) (htp : (t : Set ℕ) ⊆ p) (htN : ∀ n ∈ t, n < N)
    (hpy : p ⊆ (t : Set ℕ) ∪ y) :
    basicOpen T {n | n ∈ p ∧ N ≤ n} ⊆ basicOpen t y := by
  rintro v ⟨hv, hTv, hvT⟩
  refine ⟨hv, fun n hn => hTv (Finset.mem_coe.2 ((hT n).2 ⟨htp hn, htN n (Finset.mem_coe.1 hn)⟩)), ?_⟩
  intro n hn
  rcases hvT hn with h | h
  · exact hpy ((hT n).1 (Finset.mem_coe.1 h)).1
  · exact hpy h.1

private theorem mem_basicOpen_trim {T : Finset ℕ} {N : ℕ} {p : Set ℕ}
    (hT : ∀ n, n ∈ T ↔ (n ∈ p ∧ n < N)) (hp : p ∈ infSubsets (univ : Set ℕ)) :
    p ∈ basicOpen T {n | n ∈ p ∧ N ≤ n} := by
  refine ⟨hp, fun n hn => ((hT n).1 (Finset.mem_coe.1 hn)).1, fun n hn => ?_⟩
  by_cases h : n < N
  · exact Set.mem_union_left _ (Finset.mem_coe.2 ((hT n).2 ⟨hn, h⟩))
  · exact Set.mem_union_right _ ⟨hn, not_lt.1 h⟩

private theorem infinite_trim {p : Set ℕ} (N : ℕ) (hp : p.Infinite) :
    {n | n ∈ p ∧ N ≤ n}.Infinite := by
  have hsub : p \ Set.Iio N ⊆ {n | n ∈ p ∧ N ≤ n} := fun n hn => ⟨hn.1, by simpa using hn.2⟩
  exact (hp.sdiff (Set.finite_Iio N)).mono hsub

/-- The book's "ugly" construction: the one-step shrinking. -/
abbrev StepOK (O : Set (Set ℕ)) (t : Finset ℕ) (x u : Set ℕ) : Prop :=
  u ⊆ {n | n ∈ x ∧ sInf x < n} ∧ u.Infinite ∧ basicOpen (insert (sInf x) t) u ⊆ O

abbrev CanStep (O : Set (Set ℕ)) (t : Finset ℕ) (x : Set ℕ) : Prop :=
  ∃ u, StepOK O t x u

private noncomputable def nextSet (O : Set (Set ℕ)) (t : Finset ℕ) (x : Set ℕ) : Set ℕ :=
  if h : CanStep O t x then Classical.choose h else {n | n ∈ x ∧ sInf x < n}

private theorem nextSet_of_canStep {O : Set (Set ℕ)} {t : Finset ℕ} {x : Set ℕ}
    (h : CanStep O t x) : StepOK O t x (nextSet O t x) := by
  unfold nextSet
  split_ifs
  exact Classical.choose_spec h

private theorem nextSet_of_not_canStep {O : Set (Set ℕ)} {t : Finset ℕ} {x : Set ℕ}
    (h : ¬CanStep O t x) : nextSet O t x = {n | n ∈ x ∧ sInf x < n} := by
  unfold nextSet
  split_ifs
  rfl

private theorem nextSet_sub (O : Set (Set ℕ)) (t : Finset ℕ) (x : Set ℕ) :
    nextSet O t x ⊆ {n | n ∈ x ∧ sInf x < n} := by
  by_cases h : CanStep O t x
  · exact (nextSet_of_canStep h).1
  · intro n hn
    rw [nextSet_of_not_canStep h] at hn
    exact hn

private theorem nextSet_infinite {O : Set (Set ℕ)} {t : Finset ℕ} {x : Set ℕ} (hx : x.Infinite) :
    (nextSet O t x).Infinite := by
  by_cases h : CanStep O t x
  · exact (nextSet_of_canStep h).2.1
  · rw [nextSet_of_not_canStep h]
    exact infinite_above hx _

/-- Claim 1 of the item: a bad basic set `[t, v]` has an infinite `y ⊆ v` that is ugly, that is
`[t ∪ {a}, y ∩ (a, ∞)]` is bad for every `a ∈ y`. -/
private theorem exists_ugly {O : Set (Set ℕ)} {t : Finset ℕ} {v : Set ℕ} (hv : v.Infinite)
    (hbad : ¬GoodB O t v) :
    ∃ y : Set ℕ, y ⊆ v ∧ y.Infinite ∧ ∀ a ∈ y, ¬GoodB O (insert a t) {n | n ∈ y ∧ a < n} := by
  obtain ⟨x, hx0, hxs⟩ : ∃ x : ℕ → Set ℕ, x 0 = v ∧ ∀ i, x (i + 1) = nextSet O t (x i) :=
    ⟨fun i => Nat.rec (motive := fun _ => Set ℕ) v (fun _ xk => nextSet O t xk) i, rfl, fun i => rfl⟩
  have hxinf : ∀ i, (x i).Infinite := by
    intro i
    induction i with
    | zero => rw [hx0]; exact hv
    | succ k ih => rw [hxs]; exact nextSet_infinite ih
  have hxsub : ∀ i, x (i + 1) ⊆ {n | n ∈ x i ∧ sInf (x i) < n} := by
    intro i
    rw [hxs]
    exact nextSet_sub O t (x i)
  have hanti : ∀ i j, i ≤ j → x j ⊆ x i := by
    intro i j hij
    induction j, hij using Nat.le_induction with
    | base => exact subset_rfl
    | succ k _ ih =>
      have hstep : x (k + 1) ⊆ x k := fun n hn => (hxsub k hn).1
      exact hstep.trans ih
  have hamem : ∀ i, sInf (x i) ∈ x i := fun i => Nat.sInf_mem (hxinf i).nonempty
  have hasucc : ∀ i, sInf (x i) < sInf (x (i + 1)) := fun i => (hxsub i (hamem (i + 1))).2
  have hmono : StrictMono (fun i => sInf (x i)) :=
    strictMono_nat_of_lt_succ (f := fun i => sInf (x i)) hasucc
  have hY1 : {n | ∃ i, sInf (x i) = n ∧ ¬ CanStep O t (x i)} ⊆ v := by
    rintro n ⟨i, rfl, -⟩
    have h1 : sInf (x i) ∈ x 0 := hanti 0 i (Nat.zero_le i) (hamem i)
    rw [hx0] at h1
    exact h1
  have hY2 : ∀ a ∈ {n | ∃ i, sInf (x i) = n ∧ ¬ CanStep O t (x i)},
      ¬GoodB O (insert a t) {n | n ∈ {n | ∃ i, sInf (x i) = n ∧ ¬ CanStep O t (x i)} ∧ a < n} := by
    intro a ha
    obtain ⟨i, rfl, hnc⟩ := ha
    rintro ⟨u, huy, hu, hOu⟩
    apply hnc
    refine ⟨u, ?_, hu, hOu⟩
    intro n hn
    obtain ⟨⟨j, hjn, -⟩, hna⟩ := huy hn
    have hij : i < j := by
      by_contra hle
      have h3 : sInf (x j) ≤ sInf (x i) := hmono.monotone (Nat.le_of_not_lt hle)
      omega
    refine ⟨?_, hna⟩
    rw [← hjn]
    exact hanti i j hij.le (hamem j)
  have hY3 : {n | ∃ i, sInf (x i) = n ∧ ¬ CanStep O t (x i)}.Infinite := by
    apply Set.infinite_of_not_bddAbove
    rintro ⟨M, hM⟩
    have hcan : ∀ j, M < j → CanStep O t (x j) := by
      intro j hj
      by_contra hnc
      have hmem : sInf (x j) ∈ {n | ∃ i, sInf (x i) = n ∧ ¬ CanStep O t (x i)} := ⟨j, rfl, hnc⟩
      have h1 : sInf (x j) ≤ M := hM hmem
      have h2 : j ≤ sInf (x j) := hmono.id_le j
      omega
    have hsm : StrictMono (fun k : ℕ => sInf (x (k + M + 1))) :=
      fun a b hab => hmono (show a + M + 1 < b + M + 1 by omega)
    obtain ⟨Z, hZdef⟩ : ∃ Z : Set ℕ, Z = Set.range (fun k : ℕ => sInf (x (k + M + 1))) :=
      ⟨_, rfl⟩
    have hZmem : ∀ n, n ∈ Z ↔ ∃ j, M < j ∧ sInf (x j) = n := by
      intro n
      rw [hZdef, Set.mem_range]
      constructor
      · rintro ⟨k, hk⟩
        exact ⟨k + M + 1, by omega, hk⟩
      · rintro ⟨j, hj, hjn⟩
        have hjeq : j - M - 1 + M + 1 = j := by omega
        refine ⟨j - M - 1, ?_⟩
        show sInf (x (j - M - 1 + M + 1)) = n
        rw [hjeq]
        exact hjn
    have hZsub : Z ⊆ v := by
      intro n hn
      obtain ⟨j, -, rfl⟩ := (hZmem _).1 hn
      have h1 : sInf (x j) ∈ x 0 := hanti 0 j (Nat.zero_le j) (hamem j)
      rw [hx0] at h1
      exact h1
    have hZinf : Z.Infinite := by
      rw [hZdef]
      exact Set.infinite_range_of_injective hsm.injective
    have hZO : basicOpen t Z ⊆ O := by
      rintro w ⟨hwinf, htw, hwt⟩
      have hwi : w.Infinite := ((mem_infSubsets_nat _ _).1 hwinf).2
      obtain ⟨m, hmD, hmmin⟩ : ∃ m, m ∈ w \ (t : Set ℕ) ∧ ∀ n ∈ w \ (t : Set ℕ), m ≤ n :=
        ⟨sInf (w \ (t : Set ℕ)), Nat.sInf_mem (hwi.sdiff (Finset.finite_toSet t)).nonempty,
          fun n hn => Nat.sInf_le hn⟩
      have hmw : m ∈ w := hmD.1
      have hmt : m ∉ (t : Set ℕ) := hmD.2
      obtain ⟨j, hjM, hm⟩ : ∃ j, M < j ∧ sInf (x j) = m := by
        rcases hwt hmw with h | h
        · exact absurd h hmt
        · exact (hZmem m).1 h
      have hO' : basicOpen (insert m t) (x (j + 1)) ⊆ O := by
        rw [← hm]
        have hstep : StepOK O t (x j) (x (j + 1)) := by
          rw [hxs j]
          exact nextSet_of_canStep (hcan j hjM)
        exact hstep.2.2
      refine hO' ⟨hwinf, ?_, ?_⟩
      · intro n hn
        rw [Finset.coe_insert, Set.mem_insert_iff] at hn
        rcases hn with rfl | hn
        · exact hmw
        · exact htw hn
      · intro n hn
        by_cases hnt : n ∈ (t : Set ℕ)
        · exact Set.mem_union_left _ (Finset.mem_coe.2 (Finset.mem_insert_of_mem (Finset.mem_coe.1 hnt)))
        · have hnZ : n ∈ Z := by
            rcases hwt hn with h | h
            · exact absurd h hnt
            · exact h
          by_cases hnm : n = m
          · exact Set.mem_union_left _ (Finset.mem_coe.2 (Finset.mem_insert.2 (Or.inl hnm)))
          · obtain ⟨j', hj'M, hn'⟩ := (hZmem n).1 hnZ
            have hmn : m < n := lt_of_le_of_ne (hmmin n ⟨hn, hnt⟩) (Ne.symm hnm)
            have hjj : j < j' := by
              by_contra hle
              have h3 : sInf (x j') ≤ sInf (x j) := hmono.monotone (Nat.le_of_not_lt hle)
              omega
            apply Set.mem_union_right
            rw [← hn']
            exact hanti (j + 1) j' (by omega) (hamem j')
    exact hbad ⟨Z, hZsub, hZinf, hZO⟩
  exact ⟨_, hY1, hY3, hY2⟩

/-- Claim 1 iterated over a finite family: the ugliness can be achieved for all the members at once. -/
private theorem exists_shrink_family (O : Set (Set ℕ)) (s : Finset ℕ) (𝓕 : Finset (Finset ℕ)) :
    ∀ v : Set ℕ, v.Infinite → (∀ F ∈ 𝓕, ¬GoodB O (s ∪ F) v) →
      ∃ w : Set ℕ, w ⊆ v ∧ w.Infinite ∧
        ∀ F ∈ 𝓕, ∀ a ∈ w, ¬GoodB O (insert a (s ∪ F)) {n | n ∈ w ∧ a < n} := by
  induction 𝓕 using Finset.induction_on with
  | empty =>
    intro v hv _
    exact ⟨v, subset_rfl, hv, by simp⟩
  | @insert F 𝓕 hF ih =>
    intro v hv hyp
    obtain ⟨w1, hw1v, hw1, h1⟩ := ih v hv (fun G hG => hyp G (Finset.mem_insert_of_mem hG))
    obtain ⟨w2, hw2w1, hw2, h2⟩ :=
      exists_ugly (t := s ∪ F) hw1 (notGoodB_of_subset (hyp F (Finset.mem_insert_self F 𝓕)) hw1v)
    refine ⟨w2, hw2w1.trans hw1v, hw2, ?_⟩
    intro G hG a ha
    rcases Finset.mem_insert.1 hG with rfl | hG'
    · exact h2 a ha
    · exact notGoodB_of_subset (h1 G hG' a (hw2w1 ha)) (fun n hn => ⟨hw2w1 hn.1, hn.2⟩)

/-- The data of one stage of the diagonal: an infinite `w` inside the current tail, good for the
current finite family. -/
abbrev CondW (O : Set (Set ℕ)) (s A : Finset ℕ) (V w : Set ℕ) : Prop :=
  w ⊆ V ∧ w.Infinite ∧ ∀ F ∈ A.powerset, ∀ a ∈ w, ¬GoodB O (insert a (s ∪ F)) {n | n ∈ w ∧ a < n}

private noncomputable def pickW (O : Set (Set ℕ)) (s A : Finset ℕ) (V : Set ℕ) : Set ℕ :=
  if h : ∃ w, CondW O s A V w then Classical.choose h else ∅

/-- The diagonal construction: a set `z` all of whose finite parts above a point are bad. -/
private theorem exists_diag (O : Set (Set ℕ)) (s : Finset ℕ) (x : Set ℕ) (hx : x.Infinite)
    (hbad : ¬GoodB O s x) :
    ∃ Z : Set ℕ, Z ⊆ x ∧ Z.Infinite ∧ ¬GoodB O s Z ∧
      ∀ (F : Finset ℕ) (m : ℕ), (∀ n ∈ F, n ∈ Z ∧ n ≤ m) → m ∈ F →
        ¬GoodB O (s ∪ F) {n | n ∈ Z ∧ m < n} := by
  obtain ⟨q, hq0, hqs⟩ : ∃ q : ℕ → Finset ℕ × Set ℕ, q 0 = (∅, x) ∧
      ∀ i, q (i + 1) = (insert (sInf (pickW O s (q i).1 (q i).2)) (q i).1,
        {n | n ∈ pickW O s (q i).1 (q i).2 ∧ sInf (pickW O s (q i).1 (q i).2) < n}) :=
    ⟨fun i => Nat.rec (motive := fun _ => Finset ℕ × Set ℕ) (∅, x)
      (fun _ p => (insert (sInf (pickW O s p.1 p.2)) p.1,
        {n | n ∈ pickW O s p.1 p.2 ∧ sInf (pickW O s p.1 p.2) < n})) i, rfl, fun i => rfl⟩
  obtain ⟨pw, hpw⟩ : ∃ pw : ℕ → Set ℕ, ∀ i, pw i = pickW O s (q i).1 (q i).2 := ⟨_, fun i => rfl⟩
  obtain ⟨c, hc⟩ : ∃ c : ℕ → ℕ, ∀ i, c i = sInf (pw i) := ⟨_, fun i => rfl⟩
  have hAs : ∀ i, (q (i + 1)).1 = insert (c i) (q i).1 := by
    intro i
    rw [hqs i, hc i, hpw i]
  have hVs : ∀ i, (q (i + 1)).2 = {n | n ∈ pw i ∧ c i < n} := by
    intro i
    rw [hqs i, hc i, hpw i]
  have hexists : ∀ i, (q i).2.Infinite → (∀ G ∈ (q i).1.powerset, ¬GoodB O (s ∪ G) (q i).2) →
      ∃ w, CondW O s (q i).1 (q i).2 w := by
    intro i hi hG
    obtain ⟨w, h1, h2, h3⟩ := exists_shrink_family O s (q i).1.powerset (q i).2 hi hG
    exact ⟨w, h1, h2, h3⟩
  have hpick : ∀ i, (q i).2.Infinite → (∀ G ∈ (q i).1.powerset, ¬GoodB O (s ∪ G) (q i).2) →
      CondW O s (q i).1 (q i).2 (pw i) := by
    intro i hi hG
    rw [hpw i]
    unfold pickW
    split_ifs with hc
    · exact Classical.choose_spec hc
    · exact absurd (hexists i hi hG) hc
  have hInv : ∀ i, (q i).2.Infinite ∧ ∀ G ∈ (q i).1.powerset, ¬GoodB O (s ∪ G) (q i).2 := by
    intro i
    induction i with
    | zero =>
      rw [hq0]
      refine ⟨hx, ?_⟩
      intro G hG
      change G ∈ (∅ : Finset ℕ).powerset at hG
      rw [Finset.powerset_empty, Finset.mem_singleton] at hG
      subst hG
      rw [Finset.union_empty]
      exact hbad
    | succ k ih =>
      obtain ⟨hVi, hGk⟩ := ih
      obtain ⟨hpV, hpi, hpG⟩ := hpick k hVi hGk
      rw [hAs k, hVs k]
      refine ⟨infinite_above hpi _, ?_⟩
      intro G hG
      rw [Finset.powerset_insert, Finset.mem_union, Finset.mem_image] at hG
      rcases hG with hG | ⟨G', hG', rfl⟩
      · exact notGoodB_of_subset (hGk G hG) (fun n hn => hpV hn.1)
      · rw [Finset.union_insert]
        have hcpw : c k ∈ pw k := by
          rw [hc k]
          exact Nat.sInf_mem hpi.nonempty
        exact hpG G' hG' (c k) hcpw
  have hPick : ∀ i, CondW O s (q i).1 (q i).2 (pw i) := fun i => hpick i (hInv i).1 (hInv i).2
  have hpwV : ∀ i, pw i ⊆ (q i).2 := fun i => (hPick i).1
  have hpwI : ∀ i, (pw i).Infinite := fun i => (hPick i).2.1
  have hcpw : ∀ i, c i ∈ pw i := fun i => by
    rw [hc i]
    exact Nat.sInf_mem (hpwI i).nonempty
  have hVstep : ∀ k, (q (k + 1)).2 ⊆ (q k).2 := by
    intro k
    rw [hVs k]
    intro n hn
    exact hpwV k hn.1
  have hVanti : ∀ i j, i ≤ j → (q j).2 ⊆ (q i).2 := by
    intro i j hij
    induction j, hij using Nat.le_induction with
    | base => exact subset_rfl
    | succ k _ ih => exact (hVstep k).trans ih
  have hAstep : ∀ k, (q k).1 ⊆ (q (k + 1)).1 := by
    intro k
    rw [hAs k]
    exact Finset.subset_insert _ _
  have hAanti : ∀ i j, i ≤ j → (q i).1 ⊆ (q j).1 := by
    intro i j hij
    induction j, hij using Nat.le_induction with
    | base => exact Finset.Subset.refl _
    | succ k _ ih => exact ih.trans (hAstep k)
  have hcA : ∀ i, c i ∈ (q (i + 1)).1 := by
    intro i
    rw [hAs i]
    exact Finset.mem_insert_self _ _
  have hcV : ∀ i, c i ∈ (q i).2 := fun i => hpwV i (hcpw i)
  have hcmono : StrictMono c := by
    refine strictMono_nat_of_lt_succ (fun i => ?_)
    have h1 : c (i + 1) ∈ (q (i + 1)).2 := hcV (i + 1)
    rw [hVs i] at h1
    exact h1.2
  have hZx : Set.range c ⊆ x := by
    rintro _ ⟨i, rfl⟩
    have h1 : c i ∈ (q 0).2 := hVanti 0 i (Nat.zero_le i) (hcV i)
    rw [hq0] at h1
    exact h1
  have hZinf : (Set.range c).Infinite := Set.infinite_range_of_injective hcmono.injective
  have hbadZ : ¬GoodB O s (Set.range c) := by
    rintro ⟨y, hy, hyi, hO⟩
    exact hbad ⟨y, hy.trans hZx, hyi, hO⟩
  refine ⟨Set.range c, hZx, hZinf, hbadZ, ?_⟩
  intro F m hF hmF
  obtain ⟨i, rfl⟩ := (hF m hmF).1
  have hFA : F ⊆ (q (i + 1)).1 := by
    intro n hn
    obtain ⟨⟨j, rfl⟩, hnle⟩ := hF n hn
    have hji : j ≤ i := by
      by_contra h
      exact absurd hnle (not_le.2 (hcmono (Nat.lt_of_not_le h)))
    exact hAanti (j + 1) (i + 1) (by omega) (hcA j)
  have hG := (hInv (i + 1)).2 F (Finset.mem_powerset.2 hFA)
  refine notGoodB_of_subset hG ?_
  rintro n ⟨⟨j, rfl⟩, hlt⟩
  have hij : i < j := by
    by_contra h
    exact absurd hlt (not_lt.2 (hcmono.monotone (Nat.le_of_not_lt h)))
  exact hVanti (i + 1) j (by omega) (hcV j)

/-- The generated topology: every point of an open set has a basic neighbourhood inside it. -/
private theorem gen_nbhd {U : Set EllentuckSpace}
    (hU : TopologicalSpace.GenerateOpen
      {U : Set EllentuckSpace | ∃ B ∈ basicFamily, U = ellentuckSet B} U) :
    ∀ p ∈ U, ∃ t : Finset ℕ, ∃ y : Set ℕ, IsBasicPair t y ∧ p.val ∈ basicOpen t y ∧
      ∀ v, v ∈ basicOpen t y → ∀ hv : v.Infinite, toEllentuck v hv ∈ U := by
  induction hU with
  | basic U hUg =>
    obtain ⟨B, hB, rfl⟩ := hUg
    obtain ⟨s, x, hsx, rfl⟩ := hB
    intro p hp
    exact ⟨s, x, hsx, hp, fun v hv _ => hv⟩
  | univ =>
    intro p _
    have hpi : p.val.Infinite := p.property
    refine ⟨∅, p.val, ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, hpi⟩, fun a ha => absurd ha (by simp)⟩,
      ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, hpi⟩, by simp, fun n hn => Or.inr hn⟩,
      fun v _ _ => Set.mem_univ _⟩
  | inter U1 U2 _ _ ih1 ih2 =>
    intro p hp
    obtain ⟨t1, y1, h1, hp1, P1⟩ := ih1 p hp.1
    obtain ⟨t2, y2, h2, hp2, P2⟩ := ih2 p hp.2
    obtain ⟨N, hN⟩ := lt_bound (t1 ∪ t2)
    obtain ⟨T, hT⟩ := exists_trim_finset p.val N
    have hpt1 : (t1 : Set ℕ) ⊆ p.val := hp1.2.1
    have hpy1 : p.val ⊆ (t1 : Set ℕ) ∪ y1 := hp1.2.2
    have hpt2 : (t2 : Set ℕ) ⊆ p.val := hp2.2.1
    have hpy2 : p.val ⊆ (t2 : Set ℕ) ∪ y2 := hp2.2.2
    have ht1N : ∀ n ∈ t1, n < N := fun n hn => hN n (Finset.mem_union_left _ hn)
    have ht2N : ∀ n ∈ t2, n < N := fun n hn => hN n (Finset.mem_union_right _ hn)
    have hpinf : p.val.Infinite := p.property
    refine ⟨T, {n | n ∈ p.val ∧ N ≤ n},
      ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, infinite_trim N hpinf⟩,
        fun a ha b hb => lt_of_lt_of_le ((hT a).1 ha).2 hb.2⟩,
      mem_basicOpen_trim hT ((mem_infSubsets_nat _ _).2 ⟨subset_univ _, hpinf⟩), ?_⟩
    intro v hv hvi
    have hv1 : v ∈ basicOpen t1 y1 := basicOpen_trim_subset hT hpt1 ht1N hpy1 hv
    have hv2 : v ∈ basicOpen t2 y2 := basicOpen_trim_subset hT hpt2 ht2N hpy2 hv
    exact ⟨P1 v hv1 hvi, P2 v hv2 hvi⟩
  | sUnion S _ ih =>
    intro p hp
    obtain ⟨U, hUS, hpU⟩ := hp
    obtain ⟨t, y, h1, h2, h3⟩ := ih U hUS p hpU
    exact ⟨t, y, h1, h2, fun v hv hvi => ⟨U, hUS, h3 v hv hvi⟩⟩

private theorem nbhd_of_isOpen {O : Set (Set ℕ)} (hO : O ⊆ infSubsets (univ : Set ℕ))
    (hopen : IsOpen (ellentuckSet O)) :
    ∀ w ∈ O, ∃ t : Finset ℕ, ∃ y : Set ℕ, w ∈ basicOpen t y ∧ basicOpen t y ⊆ O := by
  intro w hw
  have hwi : w.Infinite := ((mem_infSubsets_nat _ _).1 (hO hw)).2
  have hg : TopologicalSpace.GenerateOpen
      {U : Set EllentuckSpace | ∃ B ∈ basicFamily, U = ellentuckSet B} (ellentuckSet O) := hopen
  obtain ⟨t, y, _, hwty, hP⟩ := gen_nbhd hg (toEllentuck w hwi) hw
  refine ⟨t, y, hwty, fun v hv => ?_⟩
  exact hP v hv ((mem_infSubsets_nat _ _).1 hv.1).2

/-- The trimming step: a basic neighbourhood of a point of `O` inside `[s, Z]` gives a contradiction. -/
private theorem no_open_meets {O : Set (Set ℕ)}
    (hnb : ∀ w ∈ O, ∃ t : Finset ℕ, ∃ y : Set ℕ, w ∈ basicOpen t y ∧ basicOpen t y ⊆ O)
    (s : Finset ℕ) (Z : Set ℕ) (hbad : ¬GoodB O s Z)
    (hdiag : ∀ (F : Finset ℕ) (m : ℕ), (∀ n ∈ F, n ∈ Z ∧ n ≤ m) → m ∈ F →
      ¬GoodB O (s ∪ F) {n | n ∈ Z ∧ m < n})
    (w : Set ℕ) (hw : w ∈ basicOpen s Z) (hwO : w ∈ O) : False := by
  obtain ⟨t, y, hwt, hsub⟩ := hnb w hwO
  have hwi : w.Infinite := ((mem_infSubsets_nat _ _).1 hw.1).2
  obtain ⟨N, hN⟩ := lt_bound (s ∪ t)
  have hsN : ∀ n ∈ s, n < N := fun n hn => hN n (Finset.mem_union_left _ hn)
  have htN : ∀ n ∈ t, n < N := fun n hn => hN n (Finset.mem_union_right _ hn)
  obtain ⟨T, hT⟩ := exists_trim_finset w N
  have hYinf : {n | n ∈ w ∧ N ≤ n}.Infinite := infinite_trim N hwi
  have hTO : basicOpen T {n | n ∈ w ∧ N ≤ n} ⊆ O :=
    (basicOpen_trim_subset hT hwt.2.1 htN hwt.2.2).trans hsub
  have hsT : s ⊆ T := fun n hn => (hT n).2 ⟨hw.2.1 (Finset.mem_coe.2 hn), hsN n hn⟩
  have hTw : ∀ n ∈ T, n ∈ w := fun n hn => ((hT n).1 hn).1
  have hYZ : ∀ n ∈ {n | n ∈ w ∧ N ≤ n}, n ∈ Z := by
    intro n hn
    rcases hw.2.2 hn.1 with h | h
    · exact absurd (hsN n (Finset.mem_coe.1 h)) (not_lt.2 hn.2)
    · exact h
  by_cases hF : ∃ n ∈ T, n ∉ s
  · obtain ⟨n0, hn0T, hn0s⟩ := hF
    have hFne : (T \ s).Nonempty := ⟨n0, Finset.mem_sdiff.2 ⟨hn0T, hn0s⟩⟩
    obtain ⟨m, hmF, hleF⟩ : ∃ m ∈ T \ s, ∀ n ∈ T \ s, n ≤ m :=
      ⟨(T \ s).max' hFne, Finset.max'_mem _ _, fun n hn => Finset.le_max' _ n hn⟩
    have hmT : m ∈ T := (Finset.mem_sdiff.1 hmF).1
    have hmlt : m < N := ((hT m).1 hmT).2
    have hFZ : ∀ n ∈ T \ s, n ∈ Z ∧ n ≤ m := by
      intro n hn
      refine ⟨?_, hleF n hn⟩
      rcases hw.2.2 (hTw n (Finset.mem_sdiff.1 hn).1) with h | h
      · exact absurd (Finset.mem_coe.1 h) (Finset.mem_sdiff.1 hn).2
      · exact h
    have hYsub : {n | n ∈ w ∧ N ≤ n} ⊆ {n | n ∈ Z ∧ m < n} :=
      fun n hn => ⟨hYZ n hn, lt_of_lt_of_le hmlt hn.2⟩
    have hGood : GoodB O (s ∪ (T \ s)) {n | n ∈ Z ∧ m < n} :=
      ⟨{n | n ∈ w ∧ N ≤ n}, hYsub, hYinf, by
        rw [Finset.union_sdiff_of_subset hsT]
        exact hTO⟩
    exact hdiag (T \ s) m hFZ hmF hGood
  · have hF' : ∀ n ∈ T, n ∈ s := fun n hn => by
      by_contra hns
      exact hF ⟨n, hn, hns⟩
    have hTs : T = s := Finset.Subset.antisymm (fun n hn => hF' n hn) hsT
    apply hbad
    refine ⟨{n | n ∈ w ∧ N ≤ n}, fun n hn => hYZ n hn, hYinf, ?_⟩
    rw [← hTs]
    exact hTO

theorem ellentuck_open_isCompletelyRamsey (O : Set (Set ℕ)) (hO : O ⊆ infSubsets (univ : Set ℕ))
    (hopen : IsOpen (ellentuckSet O)) : IsCompletelyRamsey O := by
  intro s x hx
  have hxi : x.Infinite := ((mem_infSubsets_nat _ _).1 hx.1).2
  by_cases hg : GoodB O s x
  · obtain ⟨y, hyx, hyi, hy⟩ := hg
    exact ⟨y, (mem_infSubsets_nat x y).2 ⟨hyx, hyi⟩, Or.inl hy⟩
  · obtain ⟨Z, hZx, hZi, hbadZ, hdiag⟩ := exists_diag O s x hxi hg
    refine ⟨Z, (mem_infSubsets_nat x Z).2 ⟨hZx, hZi⟩, Or.inr ?_⟩
    rw [Set.eq_empty_iff_forall_notMem]
    intro w hw
    exact no_open_meets (nbhd_of_isOpen hO hopen) s Z hbadZ hdiag w hw.1 hw.2

end Halbeisen
