/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# Compact hereditarily Lindelöf spaces are sequentially compact (TBE-OP-10663)

No separation axiom is assumed. Fix a sequence `x`. For an infinite set `A ⊆ ℕ` let `clu x A`
be the set of cluster points of `x` along `A`: the intersection of the closures of the tails
`x '' (A ∩ [n, ∞))`. It is closed, nonempty by compactness, and decreases when `A` is replaced by
an almost subset (a set `B` with `B \ A` finite).

Call `A` *stable* if `clu x B = clu x A` for every infinite `B ⊆ A`. If `A` is stable and
`p ∈ clu x A`, then `x` converges to `p` along `A`: otherwise some open `U ∋ p` misses `x k` for
infinitely many `k ∈ A`, and these `k` form a set whose cluster points lie outside `U`.

A stable set exists. By Zorn's lemma take a maximal family `Σ` of infinite sets that is a chain
for almost inclusion along which `clu x` is strictly monotone. Hereditary Lindelöfness makes the
intersection `K` of the cluster sets of `Σ` a countable subintersection. If some member of `Σ` has
cluster set `K` and is not stable, a subset of it with a smaller cluster set extends `Σ`;
otherwise a pseudointersection of the countably many members extends `Σ`. Both contradict
maximality.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10663

/-- `B` is almost contained in `A`: only finitely many elements of `B` lie outside `A`. -/
def AlmostSub (B A : Set ℕ) : Prop := (B \ A).Finite

/-- A subset is an almost subset. -/
theorem almostSubOfSubset {A B : Set ℕ} (h : B ⊆ A) : AlmostSub B A :=
  finite_empty.subset fun _ hk => (hk.2 (h hk.1)).elim

/-- Almost inclusion is transitive. -/
theorem almostSubTrans {A B C : Set ℕ} (h1 : AlmostSub C B) (h2 : AlmostSub B A) :
    AlmostSub C A := by
  refine (h1.union h2).subset fun k hk => ?_
  by_cases hkB : k ∈ B
  · exact Or.inr ⟨hkB, hk.2⟩
  · exact Or.inl ⟨hk.1, hkB⟩

/-- A countable family of infinite sets that is a chain for almost inclusion has an infinite
pseudointersection. -/
theorem existsPseudo (e : ℕ → Set ℕ) (hinf : ∀ n, (e n).Infinite)
    (hcmp : ∀ i j, AlmostSub (e i) (e j) ∨ AlmostSub (e j) (e i)) :
    ∃ B : Set ℕ, B.Infinite ∧ ∀ n, AlmostSub B (e n) := by
  have hmin : ∀ n, ∃ j, ∀ i ≤ n, AlmostSub (e j) (e i) := by
    intro n
    induction n with
    | zero => exact ⟨0, fun i hi => by
        rw [Nat.le_zero.1 hi]; exact almostSubOfSubset subset_rfl⟩
    | succ n ih =>
      obtain ⟨j, hj⟩ := ih
      rcases hcmp j (n + 1) with h | h
      · refine ⟨j, fun i hi => ?_⟩
        rcases Nat.lt_or_ge i (n + 1) with hi' | hi'
        · exact hj i (Nat.lt_succ_iff.1 hi')
        · rw [le_antisymm hi hi']; exact h
      · refine ⟨n + 1, fun i hi => ?_⟩
        rcases Nat.lt_or_ge i (n + 1) with hi' | hi'
        · exact almostSubTrans h (hj i (Nat.lt_succ_iff.1 hi'))
        · rw [le_antisymm hi hi']; exact almostSubOfSubset subset_rfl
  let D : ℕ → Set ℕ := fun n => {k | ∀ i ≤ n, k ∈ e i}
  have hD : ∀ n, (D n).Infinite := by
    intro n
    obtain ⟨j, hj⟩ := hmin n
    have hF : (⋃ i ∈ Iic n, (e j \ e i)).Finite :=
      (finite_Iic n).biUnion fun i hi => hj i hi
    refine ((hinf j).sdiff hF).mono fun k hk i hi => ?_
    by_contra hki
    exact hk.2 (mem_biUnion (show i ∈ Iic n from hi) ⟨hk.1, hki⟩)
  choose f hfD hfn using fun n => (hD n).exists_gt n
  refine ⟨range f, ?_, fun i => ?_⟩
  · refine infinite_of_not_bddAbove fun ⟨M, hM⟩ => ?_
    have := hM ⟨M, rfl⟩
    have := hfn M
    omega
  · refine ((finite_Iio i).image f).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    refine ⟨n, ?_, rfl⟩
    by_contra hni
    exact hn (hfD n i (not_lt.1 hni))

variable {X : Type} [TopologicalSpace X]

/-- The cluster points of the sequence `x` along the set of indices `A`. -/
def clu (x : ℕ → X) (A : Set ℕ) : Set X := ⋂ n, closure (x '' (A ∩ Ici n))

/-- Cluster sets are closed. -/
theorem isClosedClu (x : ℕ → X) (A : Set ℕ) : IsClosed (clu x A) :=
  isClosed_iInter fun _ => isClosed_closure

/-- Cluster sets are monotone for almost inclusion. -/
theorem cluMono (x : ℕ → X) {A B : Set ℕ} (h : AlmostSub B A) : clu x B ⊆ clu x A := by
  intro p hp
  simp only [clu, mem_iInter] at hp ⊢
  intro n
  obtain ⟨m, hm⟩ := h.bddAbove
  refine closure_mono ?_ (hp (max n (m + 1)))
  rintro _ ⟨k, ⟨hkB, hk⟩, rfl⟩
  have hk' : max n (m + 1) ≤ k := hk
  refine ⟨k, ⟨?_, le_trans (le_max_left _ _) hk'⟩, rfl⟩
  by_contra hkA
  have h1 : k ≤ m := hm ⟨hkB, hkA⟩
  have h2 : m + 1 ≤ k := le_trans (le_max_right _ _) hk'
  omega

/-- In a compact space, the cluster set along an infinite set is nonempty. -/
theorem cluNonempty [CompactSpace X] (x : ℕ → X) {A : Set ℕ} (hA : A.Infinite) :
    (clu x A).Nonempty := by
  apply IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
  · intro i
    exact closure_mono (image_mono (inter_subset_inter_right _
      (Ici_subset_Ici.2 (Nat.le_succ i))))
  · intro i
    obtain ⟨k, hkA, hk⟩ := hA.exists_gt i
    exact ⟨x k, subset_closure ⟨k, ⟨hkA, hk.le⟩, rfl⟩⟩
  · exact isClosed_closure.isCompact
  · intro i
    exact isClosed_closure

/-- A family of infinite sets that is a chain for almost inclusion, along which the cluster set
is strictly monotone. -/
def Good (x : ℕ → X) (S : Set (Set ℕ)) : Prop :=
  (∀ A ∈ S, A.Infinite) ∧ ∀ A ∈ S, ∀ A' ∈ S, A ≠ A' →
    (AlmostSub A A' ∧ clu x A ⊂ clu x A') ∨ (AlmostSub A' A ∧ clu x A' ⊂ clu x A)

/-- In a hereditarily Lindelöf space every sequence has a stable infinite set of indices. -/
theorem existsStable [HereditarilyLindelofSpace X] (x : ℕ → X) :
    ∃ A : Set ℕ, A.Infinite ∧ ∀ B ⊆ A, B.Infinite → clu x A ⊆ clu x B := by
  by_contra hcon
  push Not at hcon
  obtain ⟨m, hm⟩ := zorn_subset {S | Good x S} (by
    intro c hc hchain
    refine ⟨⋃₀ c, ⟨fun A ⟨s, hs, hAs⟩ => (hc hs).1 A hAs, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
    rintro A ⟨s1, hs1, hA1⟩ A' ⟨s2, hs2, hA2⟩ hne
    rcases hchain.total hs1 hs2 with h | h
    · exact (hc hs2).2 A (h hA1) A' hA2 hne
    · exact (hc hs1).2 A hA1 A' (h hA2) hne)
  have hgood : Good x m := hm.prop
  -- an infinite set below every member of `m`, with a strictly smaller cluster set
  have hD : ∃ D : Set ℕ, D.Infinite ∧ ∀ A ∈ m, AlmostSub D A ∧ clu x D ⊂ clu x A := by
    rcases eq_empty_or_nonempty m with hm0 | hmne
    · exact ⟨univ, infinite_univ, fun A hA => by simp [hm0] at hA⟩
    have : Nonempty m := hmne.to_subtype
    obtain ⟨k, hk⟩ := eq_closed_inter_nat (fun A : m => clu x A) (fun A => isClosedClu x A)
    by_cases hmin : ∃ A0 ∈ m, clu x A0 ⊆ ⋂ A : m, clu x A
    · obtain ⟨A0, hA0, hA0K⟩ := hmin
      obtain ⟨B, hBA, hBinf, hBnot⟩ := hcon A0 (hgood.1 A0 hA0)
      refine ⟨B, hBinf, fun A hA => ?_⟩
      have hB0 : AlmostSub B A0 := almostSubOfSubset hBA
      have hBs : clu x B ⊂ clu x A0 := ⟨cluMono x hB0, hBnot⟩
      by_cases hAA : A0 = A
      · subst hAA; exact ⟨hB0, hBs⟩
      rcases hgood.2 A0 hA0 A hA hAA with h | h
      · exact ⟨almostSubTrans hB0 h.1, hBs.trans h.2⟩
      · exfalso
        have : clu x A0 ⊆ clu x A := hA0K.trans (iInter_subset (fun A : m => clu x A) ⟨A, hA⟩)
        exact h.2.2 this
    · push Not at hmin
      let e : ℕ → Set ℕ := fun n => (k n : Set ℕ)
      obtain ⟨B, hBinf, hBe⟩ := existsPseudo e (fun n => hgood.1 _ (k n).property) (by
        intro i j
        by_cases hij : e i = e j
        · left; rw [hij]; exact almostSubOfSubset subset_rfl
        rcases hgood.2 _ (k i).property _ (k j).property hij with h | h
        · exact Or.inl h.1
        · exact Or.inr h.1)
      have hBK : clu x B ⊆ ⋂ A : m, clu x A := by
        rw [← hk]
        exact subset_iInter fun n => cluMono x (hBe n)
      refine ⟨B, hBinf, fun A hA => ?_⟩
      have hex : ∃ n, AlmostSub (e n) A := by
        by_contra hno
        push Not at hno
        apply hmin A hA
        rw [← hk]
        refine subset_iInter fun n => ?_
        have hne : e n ≠ A := fun h => hno n (h ▸ almostSubOfSubset subset_rfl)
        rcases hgood.2 _ (k n).property A hA hne with h | h
        · exact absurd h.1 (hno n)
        · exact h.2.1
      obtain ⟨n, hn⟩ := hex
      refine ⟨almostSubTrans (hBe n) hn, hBK.trans (iInter_subset (fun A : m => clu x A) ⟨A, hA⟩),
        fun h => hmin A hA (h.trans hBK)⟩
  obtain ⟨D, hDinf, hDm⟩ := hD
  have hDnot : D ∉ m := fun h => (hDm D h).2.ne rfl
  have hgood' : Good x (insert D m) := by
    refine ⟨fun A hA => ?_, ?_⟩
    · rcases hA with rfl | hA
      · exact hDinf
      · exact hgood.1 A hA
    · rintro A hA A' hA' hne
      rcases hA with rfl | hA <;> rcases hA' with rfl | hA'
      · exact absurd rfl hne
      · exact Or.inl (hDm A' hA')
      · exact Or.inr (hDm A hA)
      · exact hgood.2 A hA A' hA' hne
  exact hDnot (hm.2 hgood' (subset_insert D m) (mem_insert D m))

/-- Every compact hereditarily Lindelöf space is sequentially compact. -/
theorem seqCompactSpaceOfCompactHL [CompactSpace X] [HereditarilyLindelofSpace X] :
    SeqCompactSpace X := by
  refine ⟨fun x _ => ?_⟩
  obtain ⟨A, hAinf, hstab⟩ := existsStable x
  obtain ⟨p, hp⟩ := cluNonempty x hAinf
  have hAinf' : (Set.ofPred (· ∈ A)).Infinite := hAinf
  refine ⟨p, mem_univ _, Nat.nth (· ∈ A), Nat.nth_strictMono hAinf', ?_⟩
  rw [(nhds_basis_opens p).tendsto_right_iff]
  rintro U ⟨hpU, hU⟩
  have hfin : {k | k ∈ A ∧ x k ∉ U}.Finite := by
    by_contra hinf
    have hpB := hstab {k | k ∈ A ∧ x k ∉ U} (fun k hk => hk.1) hinf hp
    have h0 : clu x {k | k ∈ A ∧ x k ∉ U} ⊆ Uᶜ := by
      intro q hq
      refine closure_minimal ?_ hU.isClosed_compl (mem_iInter.1 hq 0)
      rintro _ ⟨k, ⟨hk, -⟩, rfl⟩
      exact hk.2
    exact h0 hpB hpU
  have hfin' : {n | Nat.nth (· ∈ A) n ∈ {k | k ∈ A ∧ x k ∉ U}}.Finite :=
    hfin.preimage (Nat.nth_strictMono hAinf').injective.injOn
  rw [← Nat.cofinite_eq_atTop]
  filter_upwards [hfin'.eventually_cofinite_notMem] with n hn
  by_contra hxU
  exact hn ⟨Nat.nth_mem_of_infinite hAinf' n, hxU⟩

/-- TBE-OP-10663 has a negative answer: every compact hereditarily Lindelöf space is sequentially
compact. -/
theorem not_curated100Frontier10663 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10663 := by
  rintro ⟨X, _, hC, hL, hS⟩
  exact hS seqCompactSpaceOfCompactHL

end TopologyByExample.OpenProblems.Solutions.TbeOp10663
