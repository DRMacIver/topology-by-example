/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Random.TreeMeasure
import TopologyByExample.Forcing.Sequence.Nodes

/-!
# Trees of positive measure are definable

On the binary tree the pruning test only quantifies over nodes and natural
numbers. Positivity is witnessed by one natural number bounding the ratio
between the full tree and the given tree at every level. The graphs of the
level injections all belong to a single powerset in the model.

This file was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) revised the definability arguments
under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The name for domain equality in the original bounded tree tests. -/
theorem rnd_pureDelta0_domEq (s n : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ dom (ρ s) = ρ n) := pureDelta0_dom_eq s n

/-- The pruning test on a set of binary sequences, with `N` standing for `ω`. -/
abbrev rndPrunedTest (T N : ZFSet.{u}) : Prop :=
  ∅ ∈ T ∧
  (∀ s ∈ T, ∀ m ∈ N, (∀ i ∈ m, i ∈ dom s) → ∃ r ∈ T, dom r = m ∧ r ⊆ s) ∧
  (∀ s ∈ T, ∀ n ∈ N, dom s = n →
    ∃ t ∈ T, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧ n ∈ dom t ∧ s ⊆ t)

open PureDelta0 in
/-- The pruning test has a bounded formula with parameters `T` and `ω`. -/
theorem rnd_pureDelta0_isPrunedTree :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ rndPrunedTest (ρ 0) (ρ 1)) := by
  have root : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∅ ∈ ρ 0) :=
    (bex 0 (isEmpty 0)).of_iff fun _ ↦
      ⟨fun ⟨_, h, e⟩ ↦ e ▸ h, fun h ↦ ⟨∅, h, rfl⟩⟩
  exact root.and ((ball 0 (ball 2 ((ball 0 (PureDelta0.mem_dom 0 2)).imp
    (bex 2 ((pureDelta0_dom_eq 0 1).and (subset 0 2)))))).and
    (ball 0 (ball 2 ((pureDelta0_dom_eq 1 0).imp (bex 2
      ((ball_dom 0 ((mem 0 2).or (eq 0 2))).and
        ((ball 1 (PureDelta0.mem_dom 0 1)).and
          ((PureDelta0.mem_dom 1 0).and (subset 2 0)))))))))

/-- A prefix is determined by its domain and a child by its final bit. -/
theorem rnd_isPrunedTree_iff_delta0 {T : ZFSet.{u}} (hTSub : T ⊆ rndBinSeqs) :
    rndIsPrunedTree T ↔ rndPrunedTest T ZFSet.omega := by
  have seq {s} (hs : s ∈ T) := rndBinSeqs_subset_finSeqs (hTSub hs)
  constructor
  · rintro ⟨⟨-, hp⟩, h0, he⟩
    refine ⟨h0, fun s hs m hm h ↦ ⟨_, hp s hs m hm h, dom_restrict_of_subset h,
      fun _ hx ↦ (mem_restrict.mp hx).1⟩, fun s hs _ _ hd ↦ ?_⟩
    obtain ⟨b, hb, ht⟩ := he s hs
    refine ⟨snoc s b, ht, ?_⟩
    rw [dom_snoc_of_isFunc (BinarySequence.seq_isFunc (hTSub hs)) hb, ← hd]
    exact ⟨fun _ h ↦ (mem_zfSucc.mp h).symm, fun _ h ↦ mem_zfSucc.mpr (.inr h),
      mem_zfSucc_self _, subset_snoc _ _⟩
  · rintro ⟨h0, hp, he⟩
    refine ⟨⟨hTSub, fun s hs m hm h ↦ ?_⟩, h0, fun s hs ↦ ?_⟩
    · obtain ⟨r, hr, hd, hsub⟩ := hp s hs m hm h
      rwa [← hd, finSeqs_restrict_subset (seq hr) (seq hs) hsub]
    obtain ⟨t, ht, hd, -, hn, hst⟩ := he s hs (dom s) (finSeqs_dom_mem_omega (seq hs)) rfl
    obtain ⟨b, hb⟩ := mem_dom.mp hn
    have hb2 := (ZFSet.pair_mem_prod.mp ((BinarySequence.seq_isFunc (hTSub ht)).1 hb)).2
    have hsub : snoc s b ⊆ t :=
      fun _ h ↦ (mem_snoc.mp h).elim (fun e ↦ e.symm ▸ hb) (hst ·)
    have heq : snoc s b = t := finSeqs_eq_of_subset_dom
      (rndBinSeqs_subset_finSeqs (snoc_mem_rndBinSeqs (hTSub hs) hb2)) (seq ht) hsub (by
        rw [dom_snoc_of_isFunc (BinarySequence.seq_isFunc (hTSub hs)) hb2]
        exact fun i hi ↦ mem_zfSucc.mpr (hd i hi).symm)
    exact ⟨b, hb2, show snoc s b ∈ T from heq.symm ▸ ht⟩

/-- Being a pruned tree is definable over the model. -/
theorem definable_rndIsPrunedTree : Definable1 M rndIsPrunedTree := by
  have hd := ((PureDelta0.subset 0 2).and rnd_pureDelta0_isPrunedTree).toDefinable1
    (M := M) [ZFSet.omega, rndBinSeqs] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl)
      exacts [TransitiveModel.omega_mem, rndBinSeqs_mem])
  exact hd.of_iff fun _ _ ↦ ⟨fun h ↦ (rnd_isPrunedTree_iff_delta0 h.1).mpr h.2,
    fun h ↦ ⟨h.1.1, (rnd_isPrunedTree_iff_delta0 h.1.1).mp h⟩⟩

/-- A positive measure is witnessed by one ratio bound at every level. -/
theorem rndMeas_pos_iff_hasInjectionIn {T : ZFSet.{u}} (hT : T ∈ M) :
    0 < rndMeas T ↔ ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      HasInjectionIn M (rndLevel n) (ZFSet.prod (insert k k) (T ∩ rndLevel n)) := by
  constructor
  · intro h
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt h
    exact ⟨zfNat k, zfNat_mem_omega k, (le_rndMeas_iff_hasInjectionIn hT k).mp hk.le⟩
  · rintro ⟨k, hk, h⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
    exact lt_of_lt_of_le (by positivity) ((le_rndMeas_iff_hasInjectionIn hT i).mpr h)

/-- The four bounded clauses saying that `f` embeds level `n` in `k + 1` copies
of level `n` of `T`. The bounds `N`, `B` and `W` stand for the natural numbers,
the binary sequences and their product, respectively. -/
abbrev rndLevelInjectionTest (T N B W k n f : ZFSet.{u}) : Prop :=
  (∀ pr ∈ f, ∃ s ∈ B, ∃ y ∈ W, pr = ZFSet.pair s y ∧ dom s = n ∧
    ∃ a ∈ N, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
  (∀ s ∈ B, dom s = n → ∃ y ∈ W, ZFSet.pair s y ∈ f) ∧
  (∀ s ∈ B, ∀ y₁ ∈ W, ∀ y₂ ∈ W,
    ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
  (∀ s₁ ∈ B, ∀ s₂ ∈ B, ∀ y ∈ W,
    ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)

open PureDelta0 in
/-- With the ratio parameter `k` in slot zero, the test on every level is bounded. -/
theorem rnd_pureDelta0_hasK :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ n ∈ ρ 2, ∃ f ∈ ρ 5,
      rndLevelInjectionTest (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 0) n f) := by
  -- Inside the level and graph quantifiers the variables are f, n, k, T, N, B, W.
  have pairs := ball 0 (bex 6 (bex 8 ((isPair 1 0 2).and ((pureDelta0_dom_eq 1 4).and
    (bex 7 (bex 7 ((isPair 1 0 2).and
      (((mem 1 7).or (eq 1 7)).and (pureDelta0_dom_eq 0 6)))))))))
  have total := ball 5 ((pureDelta0_dom_eq 0 2).imp (bex 7 (pair_mem 1 0 2)))
  have unique := ball 5 (ball 7 (ball 8
    ((pair_mem 2 1 3).imp ((pair_mem 2 0 3).imp (eq 1 0)))))
  have inj := ball 5 (ball 6 (ball 8
    ((pair_mem 2 0 3).imp ((pair_mem 1 0 3).imp (eq 2 1)))))
  exact ball 2 (bex 6 (pairs.and (total.and (unique.and inj))))

/-- Quantify over a single ratio parameter for all the levels of the tree. -/
theorem rnd_pureDelta0_posMeas :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ k ∈ ρ 1, ∀ n ∈ ρ 1, ∃ f ∈ ρ 4,
      rndLevelInjectionTest (ρ 0) (ρ 1) (ρ 2) (ρ 3) k n f) :=
  PureDelta0.bex 1 rnd_pureDelta0_hasK

open TransitiveModel

private theorem level_test_iff (T n : ZFSet.{u}) {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) :
    HasInjectionIn M (rndLevel n) (ZFSet.prod (insert k k) (T ∩ rndLevel n)) ↔
      ∃ f ∈ powersetIn M (ZFSet.prod rndBinSeqs (ZFSet.prod ZFSet.omega rndBinSeqs)),
        rndLevelInjectionTest T ZFSet.omega rndBinSeqs
          (ZFSet.prod ZFSet.omega rndBinSeqs) k n f := by
  have hB := rndBinSeqs_mem (M := M)
  have hP := prod_mem hB (prod_mem omega_mem hB)
  constructor
  · rintro ⟨f, hf, hi⟩
    have pairs : ∀ z ∈ f, ∃ s ∈ rndBinSeqs, ∃ y ∈ ZFSet.prod ZFSet.omega rndBinSeqs,
        z = ZFSet.pair s y ∧ dom s = n ∧
        ∃ a ∈ ZFSet.omega, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n := by
      intro z hz
      obtain ⟨s, hs, _, hy, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hz)
      obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp hy
      have haw := isOrdinal_omega.isTransitive _ (ZFSet.omega_succ hk) ha
      obtain ⟨ht, ht'⟩ := ZFSet.mem_inter.mp ht
      obtain ⟨htB, hd⟩ := ZFSet.mem_sep.mp ht'
      exact ⟨s, ZFSet.sep_subset hs, _, ZFSet.pair_mem_prod.mpr ⟨haw, htB⟩, rfl,
        (ZFSet.mem_sep.mp hs).2, a, haw, t, ht, rfl, (ZFSet.mem_insert_iff.mp ha).symm, hd⟩
    have hsub : f ⊆ ZFSet.prod rndBinSeqs (ZFSet.prod ZFSet.omega rndBinSeqs) := by
      intro z hz
      obtain ⟨_, hs, _, hy, rfl, -⟩ := pairs z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩
    refine ⟨f, (mem_powersetIn hP).mpr ⟨hf, hsub⟩, pairs, ?_,
      fun _ _ _ _ _ _ ↦ (isFunction_of_isFunc hi.1).2 _ _ _,
      fun _ _ _ _ _ _ ↦ hi.eq_of_pair_mem⟩
    intro s hs hd
    obtain ⟨y, hy, -⟩ := hi.1.2 s (ZFSet.mem_sep.mpr ⟨hs, hd⟩)
    exact ⟨y, (ZFSet.pair_mem_prod.mp (hsub hy)).2, hy⟩
  · rintro ⟨f, hf, pairs, total, unique, inj⟩
    obtain ⟨hf, hsub⟩ := (mem_powersetIn hP).mp hf
    have val {s y} (h : ZFSet.pair s y ∈ f) := (ZFSet.pair_mem_prod.mp (hsub h)).2
    refine ⟨f, hf, ⟨fun z hz ↦ ?_, fun s hs ↦ ?_⟩, fun s hs t ht y _ h ↦
      inj s (ZFSet.sep_subset hs) t (ZFSet.sep_subset ht) y (val h) h⟩
    · obtain ⟨_, hs, _, hy, rfl, hd, _, -, _, ht, rfl, ha, he⟩ := pairs z hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hs, hd⟩,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr ha.symm, ZFSet.mem_inter.mpr
          ⟨ht, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp hy).2, he⟩⟩⟩⟩
    · obtain ⟨hs, hd⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨y, hy, h⟩ := total s hs hd
      exact ⟨y, h, fun y' h' ↦ unique s hs y' (val h') y hy h' h⟩

/-- The bounded formula tests positivity for any set in the model. The output
bound on the graph already restricts each node to a binary sequence. -/
theorem rnd_posMeas_iff_bounded {T : ZFSet.{u}} (hTM : T ∈ M) :
    0 < rndMeas T ↔ ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      ∃ f ∈ powersetIn M (ZFSet.prod rndBinSeqs (ZFSet.prod ZFSet.omega rndBinSeqs)),
        rndLevelInjectionTest T ZFSet.omega rndBinSeqs (ZFSet.prod ZFSet.omega rndBinSeqs) k n f :=
  (rndMeas_pos_iff_hasInjectionIn hTM).trans (exists_congr fun _ ↦ and_congr_right fun hk ↦
    forall_congr' fun n ↦ imp_congr_right fun _ ↦ level_test_iff T n hk)

/-- The bounded positive-measure criterion for a set of binary sequences. -/
theorem rnd_posMeas_iff_delta0 {T : ZFSet.{u}} (hTM : T ∈ M) (hTSub : T ⊆ rndBinSeqs) :
    0 < rndMeas T ↔ ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      ∃ f ∈ powersetIn M (ZFSet.prod rndBinSeqs (ZFSet.prod ZFSet.omega rndBinSeqs)),
        rndLevelInjectionTest T ZFSet.omega rndBinSeqs (ZFSet.prod ZFSet.omega rndBinSeqs) k n f :=
  -- Keep the named subset argument for callers of the original criterion.
  let _ := hTSub
  rnd_posMeas_iff_bounded hTM

/-- Positivity is definable by comparing the levels to those of the full tree. -/
theorem definable_pos_rndMeas : Definable1 M (fun T ↦ 0 < rndMeas T) := by
  have hB := rndBinSeqs_mem (M := M)
  have hW := prod_mem omega_mem hB
  have hd := rnd_pureDelta0_posMeas.toDefinable1 (M := M)
    [ZFSet.omega, rndBinSeqs, ZFSet.prod ZFSet.omega rndBinSeqs,
      powersetIn M (ZFSet.prod rndBinSeqs (ZFSet.prod ZFSet.omega rndBinSeqs))] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false]
        rintro _ (rfl | rfl | rfl | rfl)
        exacts [omega_mem, hB, hW, powersetIn_mem (prod_mem hB hW)])
  exact hd.of_iff fun _ hρ ↦ (rnd_posMeas_iff_bounded (hρ 0)).symm

end RandomForcingTrees

end TopologyByExample.Forcing
