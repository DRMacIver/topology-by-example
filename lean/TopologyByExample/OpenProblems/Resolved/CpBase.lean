/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpLower
import Mathlib.Topology.NatEmbedding
import Mathlib.Tactic

/-!
# Function spaces of infinite spaces reach the analytic sets

Let `Y` be an infinite Tychonoff cosmic space. We find a closed subset of `C_p(Y)` that maps
continuously onto the Baire space. If `Y` contains an infinite closed discrete sequence, we take the
functions with natural values on this sequence. Otherwise there is a discrete sequence `y` with a
cluster point `p`, and we consider functions that vanish at `p` and whose values on `y` avoid the
intervals between consecutive powers of `1 / 2`. For such a function and each `n` there is a least
index `i` with value at most `(1 / 2) ^ (n + 1)` at `y i`, and this index depends continuously on
the function.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpProjectiveClass

variable {Y : Type} [TopologicalSpace Y]

private theorem reach_cluster [CompletelyRegularSpace Y] {O : ℕ → Set Y} (hO : ∀ i, IsOpen (O i))
    (hd : Pairwise (Disjoint on O)) {y : ℕ → Y} (hy : ∀ i, y i ∈ O i) {p : Y}
    (hp : ∀ U ∈ 𝓝 p, ∃ᶠ i in atTop, y i ∈ U) : Reach 1 (CpSpace Y) := by
  let B : Set (CpSpace Y) := {g | g.val p = 0 ∧ ∀ i n : ℕ,
    g.val (y i) ≤ (1 / 2) ^ (n + 1) ∨ (1 / 2) ^ n ≤ g.val (y i)}
  let S : CpSpace Y → ℕ → Set ℕ := fun g n ↦ {i | g.val (y i) ≤ (1 / 2) ^ (n + 1)}
  let m : CpSpace Y → ℕ → ℕ := fun g n ↦ sInf (S g n)
  have hpow : ∀ n : ℕ, (1 / 2 : ℝ) ^ (n + 1) < (1 / 2) ^ n := fun n ↦
    pow_lt_pow_right_of_lt_one₀ (by norm_num) (by norm_num) n.lt_succ_self
  have hne : ∀ g ∈ B, ∀ n, (S g n).Nonempty := fun g hg n ↦ by
    have h1 : ∀ᶠ z in 𝓝 p, g.val z < (1 / 2) ^ (n + 1) :=
      (g.property.tendsto p).eventually_lt_const (by rw [hg.1]; positivity)
    obtain ⟨i, hi⟩ := (hp _ h1).exists
    exact ⟨i, (show g.val (y i) < _ from hi).le⟩
  have hm : ∀ g ∈ B, ∀ n, ∀ᶠ g' in 𝓝[B] g, m g' n = m g n := fun g hg n ↦ by
    have h1 : ∀ i, ∀ᶠ g' in 𝓝[B] g, (i ∈ S g' n ↔ i ∈ S g n) := fun i ↦ by
      have ht : Tendsto (fun g' : CpSpace Y ↦ g'.val (y i)) (𝓝[B] g) (𝓝 (g.val (y i))) :=
        ((continuous_cp_eval (y i)).tendsto g).mono_left nhdsWithin_le_nhds
      by_cases hi : i ∈ S g n
      · filter_upwards [ht.eventually_lt_const (lt_of_le_of_lt hi (hpow n)),
          self_mem_nhdsWithin] with g' h2 h3
        exact iff_of_true ((h3.2 i n).resolve_right (not_le.2 h2)) hi
      · filter_upwards [ht.eventually_const_lt (not_le.1 hi)] with g' h2
        exact iff_of_false (not_le.2 h2) hi
    filter_upwards [(eventually_all_finset (Finset.range (m g n + 1))).2 fun i _ ↦ h1 i]
      with g' h2
    have h3 : m g n ∈ S g' n := (h2 _ (Finset.self_mem_range_succ _)).2 (Nat.sInf_mem (hne g hg n))
    refine le_antisymm (Nat.sInf_le h3) (not_lt.1 fun h4 ↦ ?_)
    have h5 : m g' n ∈ S g n := (h2 _ (Finset.mem_range.2 (h4.trans (Nat.lt_succ_self _)))).1
      (Nat.sInf_mem ⟨_, h3⟩)
    exact (Nat.sInf_le h5).not_gt h4
  refine reach_one (B := B) (ξ := fun g n ↦ m g (n + 1) - m g n - 1) ?_
    (continuousOn_nat fun g hg n ↦ ?_) fun w ↦ ?_
  · have h1 : B = {g : CpSpace Y | g.val p = 0} ∩ ⋂ i : ℕ, ⋂ n : ℕ,
        ({g | g.val (y i) ≤ (1 / 2) ^ (n + 1)} ∪ {g | (1 / 2) ^ n ≤ g.val (y i)}) := by
      ext g
      simp [B]
    rw [h1]
    exact (isClosed_eq (continuous_cp_eval p) continuous_const).inter
      (isClosed_iInter fun i ↦ isClosed_iInter fun n ↦
        (isClosed_le (continuous_cp_eval _) continuous_const).union
          (isClosed_le continuous_const (continuous_cp_eval _)))
  · filter_upwards [hm g hg n, hm g hg (n + 1)] with g' h1 h2
    rw [h1, h2]
  · let s : ℕ → ℕ := fun n ↦ ∑ k ∈ Finset.range n, (w k + 1)
    have hs1 : ∀ n, s (n + 1) = s n + (w n + 1) := fun n ↦ Finset.sum_range_succ _ _
    have hs : StrictMono s := strictMono_nat_of_lt_succ fun n ↦ by rw [hs1]; lia
    have hs0 : s 0 = 0 := Finset.sum_range_zero _
    let c : ℕ → ℕ := fun i ↦ Nat.findGreatest (fun k ↦ s k ≤ i) i
    have hc : ∀ i n, n ≤ c i ↔ s n ≤ i := fun i n ↦ by
      refine ⟨fun h ↦ (hs.monotone h).trans ?_, fun h ↦ Nat.le_findGreatest
        ((hs.le_apply).trans h) h⟩
      exact Nat.findGreatest_spec (P := fun k ↦ s k ≤ i) (Nat.zero_le i) (by simp [hs0])
    have ha : Tendsto (fun i ↦ (1 / 2 : ℝ) ^ (c i + 1)) atTop (𝓝 0) := by
      refine (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).comp
        (tendsto_atTop_mono (fun i ↦ Nat.le_succ (c i)) (tendsto_atTop.2 fun n ↦ ?_))
      filter_upwards [eventually_ge_atTop (s n)] with i hi
      exact (hc i n).2 hi
    obtain ⟨g, hg, hgy, hg0⟩ := exists_spread hO hd hy ha
    have hpO : ∀ i, p ∉ O i := fun i hi ↦ by
      obtain ⟨j, hj, hij⟩ := ((hp _ ((hO i).mem_nhds hi)).and_eventually
        (eventually_gt_atTop i)).exists
      exact disjoint_left.1 (hd hij.ne) hj (hy j)
    have hmem : ∀ i n : ℕ, g (y i) ≤ (1 / 2) ^ (n + 1) ↔ s n ≤ i := fun i n ↦ by
      rw [hgy, ← hc, pow_le_pow_iff_right_of_lt_one₀ (by norm_num) (by norm_num),
        Nat.add_le_add_iff_right]
    have hmn : ∀ n, m ⟨g, hg⟩ n = s n := fun n ↦ by
      have h1 : S ⟨g, hg⟩ n = Ici (s n) := ext fun i ↦ hmem i n
      change sInf (S ⟨g, hg⟩ n) = s n
      rw [h1, csInf_Ici]
    refine ⟨⟨g, hg⟩, ⟨hg0 p hpO, fun i n ↦ ?_⟩, funext fun n ↦ ?_⟩
    · refine (le_or_gt (s n) i).imp (hmem i n).2 fun h ↦ ?_
      change _ ≤ g (y i)
      rw [hgy]
      exact pow_le_pow_of_le_one (by norm_num) (by norm_num)
        (not_le.1 fun h1 ↦ ((hc i n).1 h1).not_gt h)
    · rw [hmn, hmn, hs1]
      lia

/-- The function space of an infinite Tychonoff cosmic space reaches the analytic sets. -/
theorem reach_cp_one [T35Space Y] [Infinite Y] (h : Cosmic Y) : Reach 1 (CpSpace Y) := by
  obtain ⟨O, hOi, hO, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint Y
  choose y hy using fun i ↦ (hOi i).nonempty
  by_cases hp : ∃ p, ∀ U ∈ 𝓝 p, ∃ᶠ i in atTop, y i ∈ U
  · obtain ⟨p, hp⟩ := hp
    exact reach_cluster hO hd hy hp
  · obtain ⟨M, _, q, _, hq, hqs⟩ := h
    have : LindelofSpace Y := ⟨by
      rw [← hqs.range_eq]
      exact isLindelof_range hq⟩
    have hfin : ∀ p, ∃ t ∈ 𝓝 p, {i | y i ∈ t}.Finite := fun p ↦ by
      by_contra h
      refine hp ⟨p, fun U hU hf ↦ h ⟨U, hU, ?_⟩⟩
      rw [← Nat.cofinite_eq_atTop] at hf
      simpa using hf
    have hinj : Injective y := fun i j hij ↦ by_contra fun hne ↦
      disjoint_left.1 (hd hne) (hy i) (hij ▸ hy j)
    refine reach_discrete (.of_continuous_injective_isClosedMap continuous_of_discreteTopology hinj
      fun A _ ↦ ?_)
    have hl : LocallyFinite fun i : A ↦ ({y i} : Set Y) := fun p ↦ by
      obtain ⟨t, ht, hf⟩ := hfin p
      refine ⟨t, ht, (hf.preimage Subtype.val_injective.injOn).subset ?_⟩
      rintro i ⟨_, rfl, hi⟩
      exact hi
    have h1 := hl.isClosed_iUnion fun i ↦ isClosed_singleton
    convert h1
    ext z
    simp [eq_comm]

/-- If `F` is a sequence of iterated function spaces of an infinite Tychonoff cosmic space, then the
space with index `n + 2` is not a continuous image of a set of level `n + 1`. -/
theorem not_img_iterate {F : ℕ → Type} [∀ n, TopologicalSpace (F n)]
    (hF : ∀ n, Nonempty (F (n + 1) ≃ₜ CpSpace (F n))) [T35Space (F 0)] [Infinite (F 0)]
    (h : Cosmic (F 0)) (n : ℕ) : ¬ Img (n + 1) (F (n + 2)) := by
  have hinv : ∀ n, Cosmic (F (n + 1)) ∧ T35Space (F (n + 1)) ∧ Reach (n + 1) (F (n + 1)) := by
    have key : ∀ n k, Cosmic (F n) → Reach k (CpSpace (F n)) →
        Cosmic (F (n + 1)) ∧ T35Space (F (n + 1)) ∧ Reach k (F (n + 1)) := fun n k hc hr ↦ by
      obtain ⟨e⟩ := hF n
      have := t35Space_cp (F n)
      refine ⟨hc.cp.of_isInducing e.isInducing, e.isEmbedding.t35Space, fun K _ _ _ R hR ↦ ?_⟩
      obtain ⟨C, hC, rfl⟩ := hr K R hR
      refine ⟨Prod.map e id ⁻¹' C, hC.preimage (e.continuous.prodMap continuous_id), ?_⟩
      ext k
      exact ⟨fun ⟨p, hp, hk⟩ ↦ ⟨(e.symm p.1, p.2), by simpa using hp, hk⟩,
        fun ⟨p, hp, hk⟩ ↦ ⟨_, hp, hk⟩⟩
    intro n
    induction n with
    | zero => exact key 0 1 h (reach_cp_one h)
    | succ n ih =>
      obtain ⟨hc, _, hr⟩ := ih
      exact key (n + 1) (n + 2) hc (hr.cp hc)
  obtain ⟨hc, _, hr⟩ := hinv n
  rintro ⟨P, _, S, f, hP, hS, hf, hfs⟩
  obtain ⟨e⟩ := hF (n + 1)
  exact hr.not_img hc ⟨P, _, S, e ∘ f, hP, hS, e.continuous.comp hf, e.surjective.comp hfs⟩

end TopologyByExample.OpenProblems.Resolved.CpProjectiveClass
