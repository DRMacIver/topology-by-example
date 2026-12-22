/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PoolOracle
public import TopologyByExample.Spaces.CompactSelectionSpace
public import TopologyByExample.Theorems.GapFilterCH

/-!
# Ladders from finite pools

At each observation time retain the candidates passing the current finite
test at the endpoint. Earlier observation times pass that test, and later
times belong to the candidate labels because the lists of consulted
indices increase. Prediction gives both infinite hits and filter gaps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.LabelledLadders.Pools

variable {o : Pools} {B : I → Set ℕ} {F : Finset I → ℕ → ℕ}

private theorem filter_of_labels (hl : o.Labels B F) :
    ∃ G : Filter ℕ, (∀ i, B i ∈ G) ∧ (∀ A ∈ G, ∃ i, B i ⊆ A) ∧ GapFilter.CofiniteBasis G := by
  classical
  let G : Filter ℕ := {
    sets := {A | ∃ i, B i ⊆ A}
    univ_sets := ⟨⊥, subset_univ _⟩
    sets_of_superset := by
      rintro _ _ ⟨i, hi⟩ hs
      exact ⟨i, hi.trans hs⟩
    inter_sets := by
      rintro _ _ ⟨i, hi⟩ ⟨j, hj⟩
      obtain ⟨a, ha⟩ := o.seed {i, j} 0
      refine ⟨a, ?_⟩
      rw [hl.eq a]
      refine range_subset_iff.mpr fun n ↦ ⟨hi (hl.mem a n i ?_), hj (hl.mem a n j ?_)⟩
      · exact (ha _).1 (Finset.mem_insert_self _ _)
      exact (ha _).1 (Finset.mem_insert_of_mem (Finset.mem_singleton_self _)) }
  refine ⟨G, fun i ↦ ⟨i, Subset.rfl⟩, fun _ h ↦ h, ?_, ?_⟩
  · apply forall_mem_nonempty_iff_neBot.mp
    rintro A ⟨i, hi⟩
    rw [hl.eq i] at hi
    exact ⟨_, hi (mem_range_self 0)⟩
  rw [Nat.cofinite_eq_atTop]
  intro A hA
  obtain ⟨k, hk⟩ := mem_atTop_sets.mp hA
  obtain ⟨a, ha⟩ := o.seed ∅ k
  refine ⟨a, ?_⟩
  rw [hl.eq a]
  exact range_subset_iff.mpr fun n ↦ hk _ ((ha _).2.trans (hl.step _ _).le)

private theorem gaps_of_labels (hp : o.Predicts) (hl : o.Labels B F)
    {G : Filter ℕ} (hg : ∀ i, B i ∈ G) : GapFilter.Gaps G := by
  intro h
  have hu : ¬ (univ : Set I).Countable := by
    intro hc
    obtain ⟨a, ha⟩ := OrdinalCombinatorics.exists_bound_of_countable hc
    exact lt_irrefl a (ha (mem_univ a))
  obtain ⟨a, -, ha⟩ := hp F hl.step ⊥ (fun _ ↦ univ) (fun m ↦ h (m + 1)) (fun _ ↦ hu)
  refine ⟨B a, hg a, fun k ↦ ?_⟩
  obtain ⟨n, hn, hn', -⟩ := ha k
  have hm := o.strictMono_times hl.step a
  refine ⟨o.times F a n + 1, (hn.trans (hm.id_le _)).trans (Nat.le_succ _), ?_⟩
  rw [hl.eq a]
  apply Set.disjoint_left.mpr
  rintro _ ⟨j, rfl⟩ ⟨he, he'⟩
  have hnj : n < j + 1 := hm.lt_iff_lt.mp he
  have hlt : h (o.times F a n + 1) < o.times F a (n + 1) := hn'.trans (hl.step _ _)
  exact hlt.not_ge ((hm.monotone hnj).trans he')

private def sampled (o : Pools) (B : I → Set ℕ) (F : Finset I → ℕ → ℕ) (a : I) : Set I :=
  {i | ∃ n, i ∈ o.L a (o.times F a n) ∧ B (o.tip a) ∩ Iic (o.times F a n) ⊆ B i}

private theorem below_sampled (o : Pools) (B : I → Set ℕ) (F : Finset I → ℕ → ℕ) (a : I) :
    o.sampled B F a ⊆ Iio a := by
  rintro i ⟨n, hi, -⟩
  exact o.below a _ _ (o.sub a _ hi)

private theorem thin_sampled (o : Pools) (B : I → Set ℕ) (F : Finset I → ℕ → ℕ)
    (a b : I) (hb : b < a) :
    (o.sampled B F a ∩ Iio b).Finite := by
  obtain ⟨k, hk⟩ := eventually_atTop.mp (o.thin a b hb)
  refine ((finite_Iio k).biUnion (fun m _ ↦ (o.L a m).finite_toSet)).subset ?_
  rintro i ⟨⟨n, hi, -⟩, hib⟩
  exact mem_iUnion₂.mpr ⟨_, mem_Iio.mpr (lt_of_not_ge fun h ↦
    (hk _ h _ hi).not_ge (le_of_lt hib)), hi⟩

private theorem converge_sampled (o : Pools) (F : Finset I → ℕ → ℕ) (a : I)
    (t : Finset ℕ) (ht : (t : Set ℕ) ⊆ B (o.tip a)) :
    {i ∈ o.sampled B F a | ¬(t : Set ℕ) ⊆ B i}.Finite := by
  obtain ⟨k, hk⟩ := t.finite_toSet.bddAbove
  refine ((finite_Iio k).biUnion (fun m _ ↦ (o.L a m).finite_toSet)).subset ?_
  rintro i ⟨⟨n, hi, hs⟩, hn⟩
  have hlt : o.times F a n < k :=
    lt_of_not_ge fun h ↦ hn fun _ hx ↦ hs ⟨ht hx, (hk hx).trans h⟩
  exact mem_iUnion₂.mpr ⟨_, hlt, hi⟩

private theorem common_sampled (hl : o.Labels B F) (a : I) (i : I) (hi : i ∈ o.sampled B F a) :
    B a ∩ B (o.tip a) ⊆ B i := by
  obtain ⟨n, hL, ht⟩ := hi
  have hm := (o.strictMono_times hl.step a).monotone
  rintro m ⟨hm', hx⟩
  rw [hl.eq a] at hm'
  obtain ⟨j, rfl⟩ := hm'
  rcases lt_or_ge j n with h | h
  · exact ht ⟨hx, hm h⟩
  exact hl.mem a j i (o.mono a (hm h) (o.sub a _ hL))

private theorem hit_sampled (hp : o.Predicts) (hl : o.Labels B F) (x : I) (S : Set I)
    (h : ∀ t : Finset ℕ, (t : Set ℕ) ⊆ B x → ¬{i ∈ S | (t : Set ℕ) ⊆ B i}.Countable) :
    ∃ a, o.tip a = x ∧ (o.sampled B F a ∩ S).Infinite := by
  classical
  let P (m : ℕ) := {i ∈ S | B x ∩ Iic m ⊆ B i}
  have hu (m : ℕ) : ¬ (P m).Countable := by
    have hf := (finite_Iic m).inter_of_right (B x)
    have hs := h hf.toFinset (by rw [hf.coe_toFinset]; exact inter_subset_left)
    rw [hf.coe_toFinset] at hs
    exact hs
  obtain ⟨a, ha, hhit⟩ := hp F hl.step x P (fun _ ↦ 0) hu
  refine ⟨a, ha, fun hfin ↦ ?_⟩
  have hev : ∀ᶠ m in atTop, ∀ i ∈ o.sampled B F a ∩ S, i ∉ o.L a m := by
    refine hfin.eventually_all.mpr fun i hi ↦ ?_
    exact (o.thin a i (o.below_sampled B F a hi.1)).mono fun _ hm hl' ↦ lt_irrefl i (hm i hl')
  obtain ⟨k, hk⟩ := eventually_atTop.mp hev
  obtain ⟨n, hn, -, i, hi, his, ht⟩ := hhit k
  have hr : i ∈ o.sampled B F a := ⟨n, hi, by rw [ha]; exact ht⟩
  exact hk _ (hn.trans ((o.strictMono_times hl.step a).id_le n)) i ⟨hr, his⟩ hi

/-- A successful predictor and labels given by its observation times yield
a system of ladders whose filter contains all cofinite sets and has gaps. -/
theorem exists_system (hp : o.Predicts) (hl : o.Labels B F) :
    ∃ d : System, GapFilter.CofiniteBasis d.F ∧ GapFilter.Gaps d.F := by
  obtain ⟨G, hg, hb, hc⟩ := filter_of_labels hl
  let d : System := {
    F := G
    label := B
    mem := hg
    base := hb
    row := o.sampled B F
    tip := o.tip
    below := o.below_sampled B F
    thin := o.thin_sampled B F
    converge := o.converge_sampled F
    common := fun a ↦ ⟨_, inter_mem (hg a) (hg (o.tip a)), common_sampled hl a⟩
    hit := hit_sampled hp hl
    quiet := by
      intro f
      obtain ⟨a, ha, he, hf⟩ := o.quiet f
      refine ⟨a, ha, eq_empty_of_forall_notMem ?_, hf⟩
      rintro i ⟨n, hi, -⟩
      rw [he] at hi
      exact Finset.notMem_empty _ hi }
  exact ⟨d, hc, gaps_of_labels hp hl hg⟩

end TopologyByExample.LabelledLadders.Pools
