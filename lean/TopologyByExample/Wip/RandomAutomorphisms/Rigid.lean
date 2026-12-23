/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.RandomAutomorphisms.Compare
import TopologyByExample.Wip.RandomAutomorphisms.Averaging
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.Cube

/-!
# Automorphisms which fix the ground model fix the random real

Let `Z` represent an automorphism which fixes the sets not depending on the point of the
probability space, as in `NameAut`. If the liftings of `Z` are covered by countably many, then `Z`
is close to the identity on all random sets given by a sequence of digits.

Suppose that `Z` moves such a set. There are disjoint intervals on each of which it is moved with a
fixed positive probability, and random strings which describe `Z` there. Many of these strings are
wrong but begin with many correct digits. We group the intervals. Strings for the groups extend the
strings for the intervals, so in most groups there are many different strings with a positive
probability. Hence there are sets `A n` such that the digits are in `A n` with probability at most
`4 / 2 ^ n`, but some string for the group `n` is in `A n` with a fixed positive probability. The
sets `A n` give a random set which is almost surely finite, and its image is not.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller MeasureTheory Filter Topology

variable {N : Set ZFSet.{u}} {Ω : Type v} [MeasurableSpace Ω] {μ : Measure Ω}

private theorem var [TransitiveModel N] (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ i)) :=
  .ofDef (.var i)

private theorem Term.finIco [TransitiveModel N] {a b : (ℕ → ZFSet.{u}) → ℕ} (ha : Term N a)
    (hb : Term N b) : Term N (fun ρ ↦ Finset.Ico (a ρ) (b ρ)) :=
  .finset (((Term.le ha.shift (var 0)).and (Term.lt (var 0) hb.shift)).of_iff
    fun _ _ ↦ Finset.mem_Ico.symm)

/-! ### Intervals on which a random set is moved -/

section Intervals

variable [IsFiniteMeasure μ]

private theorem exists_differ {A B : ℕ → Set Ω} {δ : ℝ} {m : ℕ}
    (h : δ < μ.real (tailDiffer m A B)) : ∃ b, δ < μ.real (differ (Finset.Ico m b) A B) := by
  have h1 : tailDiffer m A B = ⋃ b, differ (Finset.Ico m b) A B := by
    ext ω
    simp only [tailDiffer, differ, Set.mem_iUnion, Set.mem_ofPred_eq, Finset.mem_Ico]
    exact ⟨fun ⟨k, hk, h⟩ ↦ ⟨k + 1, k, ⟨hk, k.lt_succ_self⟩, h⟩,
      fun ⟨_, k, ⟨hk, _⟩, h⟩ ↦ ⟨k, hk, h⟩⟩
  have hm : Monotone fun b ↦ differ (Finset.Ico m b) A B := fun b b' hb ↦
    differ_mono (Finset.Ico_subset_Ico_right hb) A B
  have h2 := (ENNReal.tendsto_toReal (measure_ne_top μ _)).comp
    (tendsto_measure_iUnion_atTop (μ := μ) hm)
  rw [← h1] at h2
  exact (h2.eventually (lt_mem_nhds h)).exists

variable [TransitiveModel N]

/-- If two random sets are not close, there are consecutive intervals in the model on which they
differ with a fixed positive probability. -/
private theorem exists_intervals {E : EventModel N μ} {A B : ℕ → Set Ω} (hA : A ∈ E.seqs)
    (hB : B ∈ E.seqs) (h : ¬ Close μ A B) : ∃ q : ℕ, 0 < q ∧ ∃ a : ℕ → ℕ, RealFun N a ∧
      StrictMono a ∧ a 0 = 0 ∧
        ∀ j, 1 / (q : ℝ) ≤ μ.real (differ (Finset.Ico (a j) (a (j + 1))) A B) := by
  simp only [Close, not_forall, not_exists, not_le] at h
  obtain ⟨ε, hε, h⟩ := h
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have hq : (0 : ℝ) < (n + 1 : ℕ) := by positivity
  obtain ⟨d, hd, hd1, hd2⟩ := E.exists_common hA hB
  have x : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have hS : Real N {p : ℕ × ℕ × ℕ | ((1 : ℕ) : ℝ) <
      (n + 1 : ℕ) * μ.real (differ (Finset.Ico p.2.1 p.2.2) A B)} := by
    refine STerm.real (.setOf (E.lt_measure hd ?_ (.const 1) (.const (n + 1))))
    exact EvTerm.differ (A := fun k _ ↦ A k) (B := fun k _ ↦ B k)
      (Term.finIco x.snd.fst x.snd.snd) (hd1 _ (EvTerm.base (var 0))) (hd2 _ (EvTerm.base (var 0)))
  obtain ⟨a, ha, ha0, h1⟩ := TrivialInPowerRows.exists_chain hS (fun _ m ↦ by
    obtain ⟨b, hb⟩ := exists_differ (h m)
    refine ⟨b, ?_⟩
    change ((1 : ℕ) : ℝ) < (n + 1 : ℕ) * μ.real (differ (Finset.Ico m b) A B)
    have h2 := mul_lt_mul_of_pos_left (hn.trans hb) hq
    push_cast at h2 ⊢
    rwa [mul_one_div_cancel (by positivity)] at h2) 0
  refine ⟨n + 1, n.succ_pos, a, ha, strictMono_nat_of_lt_succ fun j ↦ ?_, ha0, fun j ↦ ?_⟩
  · by_contra hle
    have h2 : ((1 : ℕ) : ℝ) < (n + 1 : ℕ) *
      μ.real (differ (Finset.Ico (a j) (a (j + 1))) A B) := h1 j
    rw [Finset.Ico_eq_empty hle] at h2
    simp only [differ, Finset.notMem_empty, false_and, exists_false, Set.ofPred_false,
      measureReal_empty, mul_zero, Nat.cast_one] at h2
    linarith
  · have h2 : ((1 : ℕ) : ℝ) < (n + 1 : ℕ) *
      μ.real (differ (Finset.Ico (a j) (a (j + 1))) A B) := h1 j
    rw [div_le_iff₀ hq, mul_comm]
    exact_mod_cast h2.le

omit [MeasurableSpace Ω] [IsFiniteMeasure μ] in
/-- An increasing bound for a function in the model. -/
private theorem exists_monotone {g : ℕ → ℕ} (hg : RealFun N g) :
    ∃ l : ℕ → ℕ, RealFun N l ∧ Monotone l ∧ ∀ k, k ≤ l k ∧ g k ≤ l k := by
  have x : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have hS : Real N {p : ℕ × ℕ × ℕ | p.2.1 ≤ p.2.2 ∧ p.1 + 1 ≤ p.2.2 ∧ g (p.1 + 1) ≤ p.2.2} :=
    STerm.real (.setOf (.and (Term.le x.snd.fst x.snd.snd) (.and (Term.le x.fst.succ x.snd.snd)
      (Term.le (Term.app hg x.fst.succ) x.snd.snd))))
  obtain ⟨l, hl, hl0, h⟩ := TrivialInPowerRows.exists_chain hS
    (fun k a ↦ ⟨a + (k + 1) + g (k + 1), by
      change a ≤ a + (k + 1) + g (k + 1) ∧ k + 1 ≤ a + (k + 1) + g (k + 1) ∧
        g (k + 1) ≤ a + (k + 1) + g (k + 1)
      omega⟩) (g 0)
  refine ⟨l, hl, monotone_nat_of_le_succ fun k ↦ (h k).1, fun k ↦ ?_⟩
  rcases k with _ | k
  · exact ⟨Nat.zero_le _, hl0.ge⟩
  · exact (h k).2

end Intervals

/-! ### Thinning -/

namespace Points

variable {E : EventModel N μ} {Y : ℕ → Set Ω} {Z : (ℕ → Set Ω) → ℕ → Set Ω}
  {J J' : ℕ → Finset ℕ} {l l' : ℕ → ℕ} {θ θ' : ℕ → Ω → ℕ} {q : ℕ}

private theorem measurableSet₂ (h : Points E Y Z J l θ q) (hY : Y ∈ E.seqs) (k m : ℕ)
    (R : ℕ → ℕ → Prop) : MeasurableSet {ω | R (θ k ω) (Coded.enc (trace Y m ω))} := by
  have h1 : {ω | R (θ k ω) (Coded.enc (trace Y m ω))} =
      ⋃ n, {ω | θ k ω = n} ∩ {ω | R n (Coded.enc (trace Y m ω))} := by
    ext ω
    simp
  rw [h1]
  exact .iUnion fun n ↦ (h.measurableSet k (· = n)).inter
    (measurableSet_trace (E.meas _ hY) m fun v ↦ R n (Coded.enc v))

private theorem measurableSet_exists (h : Points E Y Z J l θ q) (hY : Y ∈ E.seqs) (s : Finset ℕ)
    (m : ℕ → ℕ) (R : ℕ → ℕ → ℕ → Prop) :
    MeasurableSet {ω | ∃ k ∈ s, R k (θ k ω) (Coded.enc (trace Y (m k) ω))} := by
  have h1 : {ω | ∃ k ∈ s, R k (θ k ω) (Coded.enc (trace Y (m k) ω))} =
      ⋃ k ∈ s, {ω | R k (θ k ω) (Coded.enc (trace Y (m k) ω))} := by
    ext ω
    simp
  rw [h1]
  exact .biUnion s.countable_toSet fun k _ ↦ h.measurableSet₂ hY k (m k) (R k)

variable [TransitiveModel N] [IsFiniteMeasure μ]

/-- A subsequence in the model along which the strings begin with many correct digits. -/
private theorem exists_thin (hZ : NameAut E Y Z) (h : Points E Y Z J l θ q) (hq : 0 < q)
    (hkl : ∀ k, k ≤ l k) {G : ℕ → ℕ} (hG : RealFun N G) :
    ∃ f : ℕ → ℕ, RealFun N f ∧ StrictMono f ∧ ∀ i, q * μ.real {ω | ∃ k ∈ J (f (i + 1)),
      res (G (f i)) (θ k ω) ≠ Coded.enc (trace Y (G (f i)) ω)} ≤ 1406 := by
  obtain ⟨d, hd, hd1, hd2⟩ := E.exists_common h.fam hZ.base_mem
  have x (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ i)) := .ofDef (.var i)
  have hS : Real N {p : ℕ × ℕ × ℕ | p.2.1 < p.2.2 ∧ ¬ ((1406 : ℕ) : ℝ) <
      q * μ.real {ω | ∃ k ∈ J p.2.2, res (G p.2.1) (θ k ω) ≠
        Coded.enc (trace Y (G p.2.1) ω)}} := by
    refine STerm.real (.setOf (.and (Term.lt (x 0).snd.fst (x 0).snd.snd)
      (.not (E.lt_measure hd ?_ (.const 1406) (.const q)))))
    refine EvTerm.exists_mem (A := fun k ρ ↦ {ω | res (G (de (ℕ × ℕ × ℕ) (ρ 0)).2.1) (θ k ω) ≠
      Coded.enc (trace Y (G (de (ℕ × ℕ × ℕ) (ρ 0)).2.1) ω)})
      (Term.app h.realJ (x 0).snd.snd) ?_
    have h1 := EvTerm.exists_mem (e := d) (K := fun ρ ↦ codes (G (de (ℕ × ℕ × ℕ) (ρ 1)).2.1))
      (A := fun s ρ ↦ {ω | res (G (de (ℕ × ℕ × ℕ) (ρ 1)).2.1) (θ (de ℕ (ρ 0)) ω) = s} ∩
        {ω | Coded.enc (trace Y (G (de (ℕ × ℕ × ℕ) (ρ 1)).2.1) ω) = s})
      (Term.codes (Term.app hG (x 1).snd.fst)) (.inter (hd1 _ ?_) (hd2 _ ?_))
    · refine h1.compl.congr fun ρ ↦ ?_
      ext ω
      constructor
      · exact fun h2 h3 ↦ h2 ⟨_, res_mem_codes _ _, rfl, h3.symm⟩
      · rintro h2 ⟨s, -, h3, h4⟩
        exact h2 (Eq.trans h3 h4.symm)
    · exact h.evTerm (Q := fun s ρ ↦ res (G (de (ℕ × ℕ × ℕ) (ρ 2)).2.1) s = de ℕ (ρ 0))
        (Term.eq (Term.res (Term.app hG (x 3).snd.fst) (var 0)) (var 1)) (var 1)
    · exact EvTerm.of_trace (P := fun v ρ ↦ Coded.enc v = de ℕ (ρ 0))
        (Term.app hG (x 2).snd.fst)
        (Term.eq (Term.enc (α := Finset ℕ) (.ofDef (.var 0))) (var 1))
  obtain ⟨f, hf, -, h1⟩ := TrivialInPowerRows.exists_chain hS (fun _ j ↦ by
    obtain ⟨j', hj, hj'⟩ := ((h.converge hZ hq hkl (G j)).and (eventually_gt_atTop j)).exists
    exact ⟨j', hj', not_lt.mpr (by exact_mod_cast hj)⟩) 0
  exact ⟨f, hf, strictMono_nat_of_lt_succ fun i ↦ (h1 i).1,
    fun i ↦ by exact_mod_cast not_lt.mp (h1 i).2⟩

end Points

/-! ### Groups -/

section Groups

/-- The union of the sets with indices in the `n`-th group. -/
private def group (c : ℕ) (J : ℕ → Finset ℕ) (f : ℕ → ℕ) (n : ℕ) : Finset ℕ :=
  (Finset.Ico (c * 2 ^ n) (c * 2 ^ (n + 1))).biUnion fun i ↦ J (f i)

private theorem mem_group {c : ℕ} {J : ℕ → Finset ℕ} {f : ℕ → ℕ} {n k : ℕ} :
    k ∈ group c J f n ↔ ∃ i, i ∈ Finset.Ico (c * 2 ^ n) (c * 2 ^ (n + 1)) ∧ k ∈ J (f i) := by
  simp [group]

private theorem group_unique {c i n n' : ℕ} (h : i ∈ Finset.Ico (c * 2 ^ n) (c * 2 ^ (n + 1)))
    (h' : i ∈ Finset.Ico (c * 2 ^ n') (c * 2 ^ (n' + 1))) : n = n' := by
  rw [Finset.mem_Ico] at h h'
  by_contra hne
  rcases lt_or_gt_of_ne hne with h1 | h1
  · have := Nat.mul_le_mul_left c (Nat.pow_le_pow_right zero_lt_two (Nat.succ_le_of_lt h1))
    exact absurd (h.2.trans_le (this.trans h'.1)) (lt_irrefl _)
  · have := Nat.mul_le_mul_left c (Nat.pow_le_pow_right zero_lt_two (Nat.succ_le_of_lt h1))
    exact absurd (h'.2.trans_le (this.trans h.1)) (lt_irrefl _)

private theorem exists_group {c i : ℕ} (hc : 0 < c) (M : ℕ) (hi : c * 2 ^ M ≤ i) :
    ∃ n, M ≤ n ∧ i ∈ Finset.Ico (c * 2 ^ n) (c * 2 ^ (n + 1)) := by
  have h1 : 2 ^ M ≤ i / c := (Nat.le_div_iff_mul_le hc).mpr (by rwa [mul_comm])
  have h0 : i / c ≠ 0 := (Nat.pos_of_ne_zero (by positivity)|>.trans_le h1).ne'
  refine ⟨Nat.log 2 (i / c), (Nat.le_log_iff_pow_le one_lt_two h0).mpr h1,
    Finset.mem_Ico.mpr ⟨?_, ?_⟩⟩
  · have := Nat.pow_log_le_self 2 h0
    rw [mul_comm]
    exact (Nat.le_div_iff_mul_le hc).mp this
  · have := Nat.lt_pow_succ_log_self one_lt_two (i / c)
    rw [mul_comm]
    exact (Nat.div_lt_iff_lt_mul hc).mp this

private theorem group_disjoint {c : ℕ} {J : ℕ → Finset ℕ} {f : ℕ → ℕ} (hf : StrictMono f)
    (hd : ∀ i j k, k ∈ J i → k ∈ J j → i = j) (i j k : ℕ) (hi : k ∈ group c J f i)
    (hj : k ∈ group c J f j) : i = j := by
  obtain ⟨a, ha, hka⟩ := mem_group.mp hi
  obtain ⟨b, hb, hkb⟩ := mem_group.mp hj
  obtain rfl := hf.injective (hd _ _ _ hka hkb)
  exact group_unique ha hb

variable [TransitiveModel N]

private theorem group_real {c : ℕ} {J : ℕ → Finset ℕ} {f : ℕ → ℕ} (hJ : RealFun N J)
    (hf : RealFun N f) : RealFun N (group c J f) := by
  have x : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
  refine STerm.real (.setOf (Term.eq x.snd (.finset ?_)))
  have y : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 2)) := .ofDef (.var 2)
  have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ i,
      i ∈ Finset.Ico (c * 2 ^ (de (ℕ × Finset ℕ) (ρ 1)).1)
        (c * 2 ^ ((de (ℕ × Finset ℕ) (ρ 1)).1 + 1)) ∧ de ℕ (ρ 0) ∈ J (f i)) :=
    ex_coded (.and (Term.finMem (var 0) (Term.finIco (.mul (.const c) (.pow (.const 2) y.fst))
      (.mul (.const c) (.pow (.const 2) y.fst.succ))))
      (Term.finMem (var 1) (Term.app hJ (Term.app hf (var 0)))))
  exact h1.of_iff fun _ _ ↦ mem_group.symm

end Groups

/-! ### Many different strings -/

private theorem pow_bound (m K : ℕ) (hm : 1 ≤ m) :
    (1 - 1 / (m : ℝ)) ^ (K * m) ≤ 1 / (1 + K) := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have h0 : (0 : ℝ) ≤ 1 / m := by positivity
  have h0' : 1 / (m : ℝ) ≤ 1 := by
    rw [div_le_one hm']
    exact_mod_cast hm
  have h1 := one_add_mul_le_pow (a := 1 / (m : ℝ)) (by linarith) (K * m)
  have h2 : ((K * m : ℕ) : ℝ) * (1 / m) = K := by
    push_cast
    field_simp
  rw [h2] at h1
  have h3 : (1 - 1 / (m : ℝ)) ^ (K * m) * (1 + 1 / (m : ℝ)) ^ (K * m) ≤ 1 := by
    rw [← mul_pow]
    refine pow_le_one₀ (mul_nonneg (by linarith) (by linarith)) ?_
    nlinarith
  rw [le_div_iff₀ (by positivity)]
  exact (mul_le_mul_of_nonneg_left h1 (pow_nonneg (by linarith) _)).trans h3

/-- **Many strings.** If a point is in many of the good events, there are many different long
strings. -/
private theorem card_strings {s : Finset ℕ} {J : ℕ → Finset ℕ} {J' : Finset ℕ} {f G l : ℕ → ℕ}
    {ϑ ϑ' : ℕ → ℕ} {y : ℕ → ℕ} (hy : ∀ m m', m ≤ m' → res m (y m') = y m)
    (hs : ∀ i ∈ s, J (f i) ⊆ J')
    (hG : ∀ i i', i < i' → ∀ k ∈ J (f i), l k ≤ G (i' - 1))
    (hl : ∀ i i', i < i' → ∀ k ∈ J (f i), ∀ k' ∈ J (f i'), l k ≤ l k')
    (h1 : ∀ i ∈ s, ∃ k ∈ J (f i), ϑ k ≠ y (l k))
    (h2 : ∀ i ∈ s, ∀ k ∈ J (f i), res (G (i - 1)) (ϑ k) = y (G (i - 1)))
    (h3 : ∀ i ∈ s, ∀ k ∈ J (f i), res (l k) (ϑ' k) = ϑ k) :
    s.card ≤ (J'.image ϑ').card := by
  classical
  choose! κ hκ hκ' using h1
  refine Finset.card_le_card_of_injOn (fun i ↦ ϑ' (κ i))
    (fun i hi ↦ Finset.mem_image_of_mem _ (hs i hi (hκ i hi))) ?_
  have h4 : ∀ i ∈ s, ∀ i' ∈ s, i < i' → ϑ' (κ i) ≠ ϑ' (κ i') := by
    intro i hi i' hi' hlt heq
    have h5 := hG i i' hlt _ (hκ i hi)
    have h6 := hl i i' hlt _ (hκ i hi) _ (hκ i' hi')
    refine hκ' i hi ?_
    rw [← h3 i hi _ (hκ i hi), heq, ← res_res h6, h3 i' hi' _ (hκ i' hi'), ← res_res h5,
      h2 i' hi' _ (hκ i' hi'), hy _ _ h5]
  intro i hi i' hi' heq
  by_contra hne
  rcases lt_or_gt_of_ne hne with h5 | h5
  · exact h4 i hi i' hi' h5 heq
  · exact h4 i' hi' i hi h5 heq.symm

private theorem eventually_group {c : ℕ} (hc : 0 < c) {P : ℕ → Prop} (h : ∀ᶠ i in atTop, P i) :
    ∀ᶠ n in atTop, ∀ i ∈ Finset.Ico (c * 2 ^ n) (c * 2 ^ (n + 1)), P i := by
  obtain ⟨M, hM⟩ := eventually_atTop.mp h
  filter_upwards [eventually_ge_atTop M] with n hn i hi
  refine hM i (hn.trans ?_)
  have h1 : n ≤ 2 ^ n := Nat.lt_two_pow_self.le
  exact (h1.trans (Nat.le_mul_of_pos_left _ hc)).trans (Finset.mem_Ico.mp hi).1

/-- **Averaging over a group.** For almost all `n` there is a finite set which contains the initial
segment of the digits with a small probability, and some long string for the `n`-th group with a
fixed positive probability. -/
private theorem eventually_hit [IsProbabilityMeasure μ] {E : EventModel N μ} {Y : ℕ → Set Ω}
    {Z : (ℕ → Set Ω) → ℕ → Set Ω} {J J' : ℕ → Finset ℕ} {l l' G f L : ℕ → ℕ}
    {θ θ' : ℕ → Ω → ℕ} {q₀ : ℕ} (hq₀ : 0 < q₀) (hY : Y ∈ E.seqs)
    (h : Points E Y Z J l θ (20000 * q₀)) (h' : Points E Y Z J' l' θ' (20000 * q₀))
    (hJ' : J' = group (64 * q₀ ^ 2) J f) (hL : ∀ n, ∀ k ∈ J' n, l' k = L n)
    (hG : ∀ i i', i < i' → ∀ k ∈ J (f i), l k ≤ G (i' - 1))
    (hl : ∀ i i', i < i' → ∀ k ∈ J (f i), ∀ k' ∈ J (f i'), l k ≤ l k')
    (h1 : ∀ᶠ i in atTop, ((20000 * q₀ : ℕ) : ℝ) * (1 / q₀) ≤ 702 + (20000 * q₀ : ℕ) *
      μ.real {ω | ∃ k ∈ J (f i), θ k ω ≠ Coded.enc (trace Y (l k) ω)})
    (h2 : ∀ i, (20000 * q₀ : ℕ) * μ.real {ω | ∃ k ∈ J (f (i + 1)),
      res (G i) (θ k ω) ≠ Coded.enc (trace Y (G i) ω)} ≤ 1406)
    (h3 : ∀ᶠ i in atTop, (20000 * q₀ : ℕ) *
      μ.real {ω | ∃ k ∈ J (f i), res (l k) (θ' k ω) ≠ θ k ω} ≤ 2810) :
    ∀ᶠ n in atTop, ∃ A : Finset ℕ, (2 ^ n : ℕ) * μ.real {ω | Coded.enc (trace Y (L n) ω) ∈ A} ≤
      (4 : ℕ) ∧ ((2 : ℕ) : ℝ) < (8 * q₀ : ℕ) * μ.real {ω | ∃ k ∈ J' n, θ' k ω ∈ A} := by
  classical
  have hq : (0 : ℝ) < q₀ := by exact_mod_cast hq₀
  have hc : 0 < 64 * q₀ ^ 2 := by positivity
  let W (i : ℕ) : Set Ω := {ω | ∃ k ∈ J (f i), θ k ω ≠ Coded.enc (trace Y (l k) ω)}
  let C (i : ℕ) : Set Ω := {ω | ∃ k ∈ J (f i), res (G (i - 1)) (θ k ω) ≠
    Coded.enc (trace Y (G (i - 1)) ω)}
  let M (i : ℕ) : Set Ω := {ω | ∃ k ∈ J (f i), res (l k) (θ' k ω) ≠ θ k ω}
  let H (i : ℕ) : Set Ω := W i \ (C i ∪ M i)
  have hW : ∀ i, MeasurableSet (W i) := fun i ↦
    h.measurableSet_exists hY (J (f i)) l fun _ a b ↦ a ≠ b
  have hC : ∀ i, MeasurableSet (C i) := fun i ↦
    h.measurableSet_exists hY (J (f i)) (fun _ ↦ G (i - 1)) fun _ a b ↦ res (G (i - 1)) a ≠ b
  have hM : ∀ i, MeasurableSet (M i) := fun i ↦ by
    have h4 : M i = ⋃ k ∈ J (f i), ⋃ n, {ω | θ k ω = n} ∩ {ω | res (l k) (θ' k ω) ≠ n} := by
      ext ω
      simp [M]
    rw [h4]
    exact .biUnion (J (f i)).countable_toSet fun k _ ↦ .iUnion fun n ↦
      (h.measurableSet k (· = n)).inter (h'.measurableSet k fun s ↦ res (l k) s ≠ n)
  have hH : ∀ i, MeasurableSet (H i) := fun i ↦ (hW i).diff ((hC i).union (hM i))
  -- the good events have a large measure
  have h4 : ∀ᶠ i in atTop, 3 / (4 * q₀) ≤ μ.real (H i) := by
    filter_upwards [h1, h3, eventually_ge_atTop 1] with i g1 g3 hi
    have g2 : ((20000 * q₀ : ℕ) : ℝ) * μ.real (C i) ≤ 1406 := by
      have := h2 (i - 1)
      rwa [Nat.sub_add_cancel hi] at this
    have g4 : W i ⊆ H i ∪ (C i ∪ M i) := fun ω hω ↦ by
      by_cases h5 : ω ∈ C i ∪ M i
      · exact .inr h5
      · exact .inl ⟨hω, h5⟩
    have g5 := (measureReal_mono (μ := μ) g4).trans ((measureReal_union_le _ _).trans
      (add_le_add_right (measureReal_union_le _ _) _))
    have g6 := mul_le_mul_of_nonneg_left g5 (Nat.cast_nonneg (α := ℝ) (20000 * q₀))
    simp only [mul_add] at g6
    have g7 : ((20000 * q₀ : ℕ) : ℝ) * (1 / q₀) = 20000 := by
      push_cast
      field_simp
    rw [g7] at g1
    have g1' : (20000 : ℝ) ≤ 702 + (20000 * q₀ : ℕ) * μ.real (W i) := g1
    have g3' : ((20000 * q₀ : ℕ) : ℝ) * μ.real (M i) ≤ 2810 := g3
    have g8 : (15000 : ℝ) ≤ (20000 * q₀ : ℕ) * μ.real (H i) := by linarith
    rw [div_le_iff₀ (by positivity)]
    push_cast at g8
    linarith
  filter_upwards [eventually_group hc h4, eventually_ge_atTop 1] with n hn hn1
  let s := Finset.Ico (64 * q₀ ^ 2 * 2 ^ n) (64 * q₀ ^ 2 * 2 ^ (n + 1))
  have hs : s.card = 64 * q₀ ^ 2 * 2 ^ n := by
    rw [Nat.card_Ico, pow_succ 2 n, ← mul_assoc, mul_two, Nat.add_sub_cancel]
  have h5 := measure_card_ge (μ := μ) (s := s) (H := H) (fun i _ ↦ hH i) hn
    (t := 16 * q₀ * 2 ^ n)
  have h2n : (0 : ℝ) < 2 ^ n := by positivity
  have h6 : 1 / (2 * (q₀ : ℝ)) ≤
      μ.real {ω | 16 * q₀ * 2 ^ n ≤ (s.filter fun i ↦ ω ∈ H i).card} := by
    rw [hs] at h5
    push_cast at h5
    have h7 : (64 * (q₀ : ℝ) ^ 2 * 2 ^ n) * (3 / (4 * q₀)) = (16 * q₀ * 2 ^ n) * 3 := by
      field_simp
      ring
    have h8 : ∀ x : ℝ, (64 * (q₀ : ℝ) ^ 2 * 2 ^ n) * x = (16 * q₀ * 2 ^ n) * (4 * q₀ * x) :=
      fun x ↦ by ring
    rw [h7, h8] at h5
    have h9 : (16 * (q₀ : ℝ) * 2 ^ n) * 3 ≤ (16 * q₀ * 2 ^ n) * (4 * q₀ *
        μ.real {ω | 16 * q₀ * 2 ^ n ≤ (s.filter fun i ↦ ω ∈ H i).card} + 1) := by
      rw [mul_add, mul_one]
      convert h5
    have h10 := le_of_mul_le_mul_left h9 (by positivity)
    rw [div_le_iff₀ (by positivity)]
    linarith
  -- many good events give many strings
  have h7 : {ω | 16 * q₀ * 2 ^ n ≤ (s.filter fun i ↦ ω ∈ H i).card} ⊆
      {ω | 16 * q₀ * 2 ^ n ≤ ((J' n).image fun k ↦ θ' k ω).card} := by
    intro ω hω
    refine le_trans hω (card_strings (J := J) (f := f) (G := G) (l := l) (ϑ := fun k ↦ θ k ω)
      (y := fun m ↦ Coded.enc (trace Y m ω)) (fun m m' hm ↦ res_trace hm ω) ?_ hG hl ?_ ?_ ?_)
    · intro i hi k hk
      rw [hJ']
      exact mem_group.mpr ⟨i, (Finset.mem_filter.mp hi).1, hk⟩
    · exact fun i hi ↦ (Finset.mem_filter.mp hi).2.1
    · intro i hi k hk
      by_contra h8
      exact (Finset.mem_filter.mp hi).2.2 (.inl ⟨k, hk, h8⟩)
    · intro i hi k hk
      by_contra h8
      exact (Finset.mem_filter.mp hi).2.2 (.inr ⟨k, hk, h8⟩)
  have hm2 : 2 ≤ 2 ^ n := by
    calc 2 = 2 ^ 1 := rfl
      _ ≤ 2 ^ n := Nat.pow_le_pow_right zero_lt_two hn1
  obtain ⟨A, hA1, hA2⟩ := exists_set_hitting (μ := μ) (J := J' n) (T := codes (L n)) (p := θ')
    (v := fun ω ↦ Coded.enc (trace Y (L n) ω)) (fun k ω hk ↦ hL n k hk ▸ h'.mem k ω)
    (fun ω ↦ trace_mem_codes _ _ _) (fun k n ↦ h'.measurableSet k (· = n))
    (fun a ↦ measurableSet_trace (E.meas _ hY) (L n) fun v ↦ Coded.enc v = a) hm2
    (h6.trans (measureReal_mono h7))
  refine ⟨A, ?_, ?_⟩
  · rw [le_div_iff₀ (by positivity)] at hA1
    push_cast at hA1 ⊢
    linarith
  · have h8 := pow_bound (2 ^ n) (16 * q₀) (by omega)
    have h9 : 2 * (1 / (1 + ((16 * q₀ : ℕ) : ℝ))) < 1 / (4 * q₀) := by
      rw [mul_one_div, div_lt_div_iff₀ (by positivity) (by positivity)]
      push_cast
      linarith
    have h10 : 1 / (2 * (q₀ : ℝ)) - 1 / (4 * q₀) = 1 / (4 * q₀) := by
      field_simp
      norm_num
    have h11 : 1 / (4 * (q₀ : ℝ)) < μ.real {ω | ∃ k ∈ J' n, θ' k ω ∈ A} := by linarith
    rw [div_lt_iff₀ (by positivity)] at h11
    push_cast
    linarith

/-! ### The theorem -/

section Main

variable [TransitiveModel N] [IsProbabilityMeasure μ] {E : EventModel N μ} {Y : ℕ → Set Ω}
  {Z : (ℕ → Set Ω) → ℕ → Set Ω}

/-- A random set which has a point in the `n`-th of disjoint sets with probability at most
`4 / 2 ^ n` is almost surely finite. -/
private theorem close_empty {J : ℕ → Finset ℕ} {B : ℕ → Set Ω} {D : ℕ → Set Ω}
    (h0 : ∀ k, (∀ n, k ∉ J n) → B k = ∅) (h1 : ∀ n, ∀ k ∈ J n, B k ⊆ D n)
    (h2 : ∀ᶠ n in atTop, (2 ^ n : ℕ) * μ.real (D n) ≤ (4 : ℕ)) : Close μ B (rConst ∅) := by
  intro ε hε
  obtain ⟨M, hM⟩ := eventually_atTop.mp h2
  obtain ⟨M', hM'⟩ := exists_pow_lt_of_lt_one (show 0 < ε / 8 by positivity)
    (show (1 / 2 : ℝ) < 1 by norm_num)
  let n₀ := max M M'
  refine ⟨((Finset.range n₀).sup fun n ↦ (J n).sup id) + 1, ?_⟩
  have h3 : tailDiffer (((Finset.range n₀).sup fun n ↦ (J n).sup id) + 1) B (rConst ∅) ⊆
      ⋃ n, D (n₀ + n) := by
    rintro ω ⟨k, hk, hne⟩
    have h4 : ω ∈ B k := by
      by_contra h4
      exact hne ⟨fun h ↦ (h4 h).elim, fun h ↦ (Set.notMem_empty k h).elim⟩
    by_cases h5 : ∃ n, k ∈ J n
    · obtain ⟨n, hn⟩ := h5
      have h6 : n₀ ≤ n := by
        by_contra! h6
        have h7 : k ≤ (J n).sup id := Finset.le_sup (f := id) hn
        have h8 := h7.trans (Finset.le_sup (f := fun n ↦ (J n).sup id) (Finset.mem_range.mpr h6))
        omega
      refine Set.mem_iUnion.mpr ⟨n - n₀, ?_⟩
      rw [Nat.add_sub_cancel' h6]
      exact h1 n k hn h4
    · rw [h0 k fun n hn ↦ h5 ⟨n, hn⟩] at h4
      exact h4.elim
  have h4 : ∀ n, μ (D (n₀ + n)) ≤ ENNReal.ofReal (8 * (1 / 2) ^ n₀ / 2 / 2 ^ n) := by
    intro n
    rw [← ofReal_measureReal]
    refine ENNReal.ofReal_le_ofReal ?_
    have h5 := hM (n₀ + n) ((le_max_left _ _).trans (Nat.le_add_right _ _))
    rw [mul_comm, ← le_div_iff₀ (by positivity)] at h5
    refine h5.trans (le_of_eq ?_)
    push_cast
    rw [pow_add, one_div, inv_pow]
    field_simp
    norm_num
  have h5 : μ (⋃ n, D (n₀ + n)) ≤ ENNReal.ofReal (8 * (1 / 2) ^ n₀) := by
    refine (measure_iUnion_le _).trans ((tsum_le_tsum h4).trans (le_of_eq ?_))
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun n ↦ by positivity)
      (hasSum_geometric_two' _).summable, tsum_geometric_two']
  have h6 := (measureReal_mono (μ := μ) h3).trans (ENNReal.toReal_le_of_le_ofReal
    (by positivity) h5)
  refine h6.trans ?_
  have h7 : (1 / 2 : ℝ) ^ n₀ ≤ (1 / 2) ^ M' :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (le_max_right _ _)
  linarith

/-- **Rigidity.** Let `Z` represent an automorphism which fixes the sets not depending on the point.
Suppose that, for each family of disjoint finite sets and lengths in the model, the liftings of `Z`
are covered by countably many, and bad sequences can be chosen in the model. Then `Z` is close to
the identity. -/
theorem NameAut.close_self (hZ : NameAut E Y Z)
    (hlift : ∀ (J : ℕ → Finset ℕ) (l : ℕ → ℕ) (q : ℕ), RealFun N J → RealFun N l →
      (∀ i j k, k ∈ J i → k ∈ J j → i = j) → 0 < q →
      Covered E J (fun b ↦ Z (lev Y J l b)) q ∧ Selects E J (fun b ↦ Z (lev Y J l b)) q)
    {A : ℕ → Set Ω} (hA : A ∈ gen N Y) : Close μ (Z A) A := by
  have hpoints (J : ℕ → Finset ℕ) (l : ℕ → ℕ) (q : ℕ) (hJ : RealFun N J) (hl : RealFun N l)
      (hd : ∀ i j k, k ∈ J i → k ∈ J j → i = j) (hq : 0 < q) : ∃ θ, Points E Y Z J l θ q := by
    obtain ⟨h1, h2⟩ := hlift J l q hJ hl hd hq
    obtain ⟨θ, h3, h4, h5⟩ := hZ.exists_points hJ hl hd h1 h2
    exact ⟨θ, hJ, hl, hd, h3, h4, h5⟩
  by_contra hne
  obtain ⟨t, ht, rfl⟩ := hA
  obtain ⟨q₀, hq₀, a, ha, ham, ha0, hδ⟩ :=
    exists_intervals (hZ.mem _ ⟨t, ht, rfl⟩) (E.closed _ hZ.base_mem t ht) hne
  have x : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
  obtain ⟨l, hl, hlm, hlt⟩ := exists_monotone (N := N) (g := fun k ↦ (t k).1) (by
    have y : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (Term.eq y.snd (Term.app ht y.fst).fst)))
  -- the intervals
  let J : ℕ → Finset ℕ := fun j ↦ Finset.Ico (a j) (a (j + 1))
  have hJ : RealFun N J := by
    have y : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (Term.eq y.snd
      (Term.finIco (Term.app ha y.fst) (Term.app ha y.fst.succ))))
  have hJlt : ∀ i j k k', i < j → k ∈ J i → k' ∈ J j → k < k' := fun i j k k' hij hk hk' ↦
    ((Finset.mem_Ico.mp hk).2.trans_le (ham.monotone (Nat.succ_le_of_lt hij))).trans_le
      (Finset.mem_Ico.mp hk').1
  have hd : ∀ i j k, k ∈ J i → k ∈ J j → i = j := fun i j k hi hj ↦ by
    by_contra hij
    rcases lt_or_gt_of_ne hij with h1 | h1
    · exact lt_irrefl _ (hJlt i j k k h1 hi hj)
    · exact lt_irrefl _ (hJlt j i k k h1 hj hi)
  have hcover : ∀ k, ∃ j, k ∈ J j := by
    intro k
    have h1 : ∃ j, k < a (j + 1) := ⟨k, k.lt_succ_self.trans_le (ham.le_apply (x := k + 1))⟩
    refine ⟨Nat.find h1, Finset.mem_Ico.mpr ⟨?_, Nat.find_spec h1⟩⟩
    rcases h2 : Nat.find h1 with _ | j
    · rw [ha0]
      exact Nat.zero_le _
    · exact not_lt.mp (Nat.find_min h1 (m := j) (by omega))
  have hq : 0 < 20000 * q₀ := by positivity
  obtain ⟨θ, hθ⟩ := hpoints J l _ hJ hl hd hq
  have g1 := hθ.wrong hcover ht (fun k ↦ (hlt k).2) hδ
  -- thinning
  let G : ℕ → ℕ := fun j ↦ l (a (j + 1))
  have hG : RealFun N G := by
    have y : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (Term.eq y.snd (Term.app hl (Term.app ha y.fst.succ))))
  obtain ⟨f, hf, hfm, g2⟩ := hθ.exists_thin hZ hq (fun k ↦ (hlt k).1) hG
  have hJG : ∀ i i', i ≤ i' → ∀ k ∈ J (f i), l k ≤ G (f i') := fun i i' hi k hk ↦
    hlm ((Finset.mem_Ico.mp hk).2.le.trans (ham.monotone (Nat.succ_le_succ (hfm.monotone hi))))
  -- groups
  let c := 64 * q₀ ^ 2
  have hc : 0 < c := by positivity
  let J' : ℕ → Finset ℕ := group c J f
  have hJ' : RealFun N J' := group_real hJ hf
  have hd' : ∀ i j k, k ∈ J' i → k ∈ J' j → i = j := group_disjoint hfm hd
  let L : ℕ → ℕ := fun n ↦ G (f (c * 2 ^ (n + 1)))
  have hL {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term N n) : Term N (fun ρ ↦ L (n ρ)) :=
    Term.app hG (Term.app hf (.mul (.const c) (.pow (.const 2) hn.succ)))
  obtain ⟨l', hl', hl'L⟩ : ∃ l' : ℕ → ℕ, RealFun N l' ∧ ∀ n, ∀ k ∈ J' n, l' k = L n := by
    have hS : Real N {p : ℕ × ℕ | ∃ n, p.1 ∈ J' n ∧ p.2 = L n} := by
      have y : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 1)) := .ofDef (.var 1)
      exact STerm.real (.setOf (ex_coded (.and (Term.finMem y.fst (Term.app hJ' (var 0)))
        (Term.eq y.snd (hL (var 0))))))
    obtain ⟨l', hl', h1⟩ := exists_real_choice hS
    refine ⟨l', hl', fun n k hk ↦ ?_⟩
    obtain ⟨n', hn', h2⟩ := h1 k ⟨L n, n, hk, rfl⟩
    obtain rfl := hd' _ _ _ hk hn'
    exact h2
  obtain ⟨θ', hθ'⟩ := hpoints J' l' _ hJ' hl' hd' hq
  have g3 := hθ.compare hZ hθ' hq hf hfm (fun M ↦ by
    filter_upwards [eventually_ge_atTop (c * 2 ^ M)] with i hi
    obtain ⟨n, hn, h1⟩ := exists_group hc M hi
    exact ⟨n, hn, fun k hk ↦ mem_group.mpr ⟨i, h1, hk⟩⟩) (fun n k hk ↦ by
    obtain ⟨i, hi, hki⟩ := mem_group.mp hk
    refine ⟨?_, f i, hki⟩
    rw [hl'L n k hk]
    exact hJG i _ (Finset.mem_Ico.mp hi).2.le k hki)
  have g4 := eventually_hit (μ := μ) (G := fun i ↦ G (f i)) (L := L) hq₀ hZ.base_mem hθ hθ' rfl
    hl'L (fun i i' hi k hk ↦ hJG i (i' - 1) (by omega) k hk)
    (fun i i' hi k hk k' hk' ↦ hlm (hJlt _ _ _ _ (hfm hi) hk hk').le)
    (hfm.tendsto_atTop.eventually g1) g2 g3
  -- the sets for the groups are chosen in the model
  obtain ⟨d, hdE, hd1, hd2⟩ := E.exists_common hZ.base_mem hθ'.fam
  have z (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ i)) := .ofDef (.var i)
  have hS : Real N {p : ℕ × Finset ℕ |
      ¬ ((4 : ℕ) : ℝ) < (2 ^ p.1 : ℕ) * μ.real {ω | Coded.enc (trace Y (L p.1) ω) ∈ p.2} ∧
      ((2 : ℕ) : ℝ) < (8 * q₀ : ℕ) * μ.real {ω | ∃ k ∈ J' p.1, θ' k ω ∈ p.2}} := by
    refine STerm.real (.setOf (.and (.not (E.lt_measure hdE (hd1 _ ?_) (.const 4)
      (.pow (.const 2) (z 0).fst))) (E.lt_measure hdE (hd2 _ ?_) (.const 2) (.const (8 * q₀)))))
    · exact EvTerm.of_trace (P := fun v ρ ↦ Coded.enc v ∈ (de (ℕ × Finset ℕ) (ρ 0)).2)
        (hL (z 0).fst) (Term.finMem (Term.enc (α := Finset ℕ) (.ofDef (.var 0))) (z 1).snd)
    · exact EvTerm.exists_mem (A := fun k ρ ↦ {ω | θ' k ω ∈ (de (ℕ × Finset ℕ) (ρ 0)).2})
        (Term.app hJ' (z 0).fst) (hθ'.evTerm
          (Q := fun s ρ ↦ s ∈ (de (ℕ × Finset ℕ) (ρ 1)).2) (Term.finMem (var 0) (z 2).snd) (var 0))
  obtain ⟨T, hT, hTS⟩ := exists_real_choice hS
  have g5 : ∀ᶠ n in atTop,
      (2 ^ n : ℕ) * μ.real {ω | Coded.enc (trace Y (L n) ω) ∈ T n} ≤ (4 : ℕ) ∧
      ((2 : ℕ) : ℝ) < (8 * q₀ : ℕ) * μ.real {ω | ∃ k ∈ J' n, θ' k ω ∈ T n} := by
    filter_upwards [g4] with n ⟨A, hA1, hA2⟩
    obtain ⟨h1, h2⟩ := hTS n ⟨A, not_lt.mpr hA1, hA2⟩
    exact ⟨not_lt.mp h1, h2⟩
  -- the resulting random set is almost surely finite, but its image is not
  obtain ⟨B, hBg, hB, hB0, g6⟩ := hθ'.family (P := fun k s ↦ ∃ n, k ∈ J' n ∧ s ∈ T n) (by
    have y : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 1)) := .ofDef (.var 1)
    exact STerm.real (.setOf (ex_coded (.and (Term.finMem y.fst (Term.app hJ' (var 0)))
      (Term.finMem y.snd (Term.app hT (var 0)))))))
  have g7 : Close μ B (rConst ∅) := by
    refine close_empty (J := J') (D := fun n ↦ {ω | Coded.enc (trace Y (L n) ω) ∈ T n}) hB0
      (fun n k hk ω hω ↦ ?_) (g5.mono fun _ h ↦ h.1)
    rw [hB n k hk] at hω
    obtain ⟨n', hn', h1⟩ := hω
    obtain rfl := hd' _ _ _ hk hn'
    rw [hl'L _ k hk] at h1
    exact h1
  have g8 := (hZ.null B hBg g7).eventually hd' (ε := 1 / (20000 * q₀ : ℕ)) (by positivity)
  obtain ⟨n, h5, h6, h8⟩ := (g5.and (g6.and g8)).exists
  have hq' : (0 : ℝ) < (20000 * q₀ : ℕ) := by exact_mod_cast hq
  have h9 : {ω | ∃ k ∈ J' n, θ' k ω ∈ T n} ⊆
      differ (J' n) (fun k ↦ {ω | ∃ n, k ∈ J' n ∧ θ' k ω ∈ T n}) (rConst ∅) :=
    fun ω ⟨k, hk, h⟩ ↦ ⟨k, hk, fun h' ↦ Set.notMem_empty k (h'.mp ⟨n, hk, h⟩)⟩
  have h10 := (measureReal_mono (μ := μ) h9).trans (differ_le (J' n) _ (Z B) _)
  have h11 := mul_le_mul_of_nonneg_left h10 hq'.le
  rw [mul_add] at h11
  have h12 : ((20000 * q₀ : ℕ) : ℝ) * μ.real (differ (J' n) (Z B) (rConst ∅)) ≤ 1 := by
    rw [mul_comm]
    exact (le_div_iff₀ hq').mp h8
  have h13 := h5.2
  push_cast at h6 h11 h12 h13
  linarith

end Main

end TopologyByExample.RandomAutomorphisms
