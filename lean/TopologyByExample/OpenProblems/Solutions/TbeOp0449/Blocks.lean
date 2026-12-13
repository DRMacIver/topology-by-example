/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rep
public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Thinning

/-!
# Combining separated blocks of tests

A row discrepancy from an earlier block may be large. In this case we omit
the current block. This permits a direct triangular argument after thinning.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

namespace Sky

variable {d : Bool → R → R} {δ : Bool → ℕ}

/-- Extra input sheet on one branch. -/
def offset (b : Bool) : ℕ := if b then 0 else 1

/-- Both output branches start at zero. -/
def flat (_ : Bool) : ℕ := 0

/-- Index in the shared part, or a dummy value before the offset and on the remainder. -/
def pos : Sky d δ → ℕ
  | node b n _ => n - δ b
  | roof _ _ => 0

/-- Values on a finite block, with zero on the remainder. -/
def sample (F : ℕ → R → ℝ) : Sky d δ → ℝ
  | node b n t => if δ b ≤ n then F (n - δ b) t else 0
  | roof _ _ => 0

variable (T : Rep d δ flat) (r : R)

/-- Discrepancy on an arbitrary function, using the finite rows. -/
def gap (n : ℕ) (f : Sky d δ → ℝ) : ℝ :=
  (∑ x ∈ (T.a (node false n r)).support, T.a (node false n r) x * f x) -
    ∑ x ∈ (T.a (node true n r)).support, T.a (node true n r) x * f x

theorem gap_tendsto (f : CpSpace (Sky d δ)) : Tendsto (fun n => gap T r n f.val) atTop (𝓝 0) := by
  simpa [gap, seq, flat, T.ha] using seq_close (T.T f).property r

/-- Only finitely many coordinates matter at a given row. -/
def relevant (n : ℕ) : Finset (Sky d δ) := by
  classical
  exact (T.a (node false n r)).support ∪ (T.a (node true n r)).support

theorem mem_relevant (b : Bool) (n : ℕ) (x : Sky d δ)
    (hx : x ∈ (T.a (node b n r)).support) : x ∈ relevant T r n := by
  classical
  cases b
  · exact Finset.mem_union_left _ hx
  · exact Finset.mem_union_right _ hx

private theorem gap_sum (n : ℕ) (f : Sky d δ → ℝ) (s : Finset ℕ) (w : ℕ → ℝ)
    (g : ℕ → Sky d δ → ℝ) (h : ∀ x ∈ relevant T r n, f x = ∑ j ∈ s, w j * g j x) :
    gap T r n f = ∑ j ∈ s, w j * gap T r n (g j) := by
  have he (b : Bool) :
      (∑ x ∈ (T.a (node b n r)).support, T.a (node b n r) x * f x) =
      ∑ j ∈ s, w j * ∑ x ∈ (T.a (node b n r)).support, T.a (node b n r) x * g j x := by
    simp only [Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun x hx => ?_
    rw [h x (mem_relevant T r b n x hx), Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => mul_left_comm _ _ _
  unfold gap
  rw [he false, he true]
  simp only [mul_sub, Finset.sum_sub_distrib]

private theorem weights (D : ℕ → ℕ → ℝ) (ε : ℝ) (hd : ∀ i, ε < |D i i|) (t : Set ℕ) :
    ∃ w : ℕ → ℝ, (∀ i, w i = 0 ∨ w i = 1) ∧ (∀ i ∉ t, w i = 0) ∧
      ∀ i ∈ t, ε / 2 ≤ |∑ j ∈ Finset.range (i + 1), w j * D i j| := by
  classical
  let step (i : ℕ) (u : ∀ j, j < i → ℝ) : ℝ :=
    if i ∈ t ∧ |∑ j : Fin i, u j j.isLt * D i j| < ε / 2 then 1 else 0
  let w := Nat.lt_wfRel.wf.fix (C := fun _ => ℝ) step
  have hw (i : ℕ) : w i = if i ∈ t ∧ |∑ j ∈ Finset.range i, w j * D i j| < ε / 2
      then 1 else 0 := by
    rw [← Fin.sum_univ_eq_sum_range (fun j => w j * D i j)]
    exact WellFounded.fix_eq _ step i
  refine ⟨w, fun i => ?_, fun i hi => ?_, fun i hi => ?_⟩
  · rw [hw]
    split <;> simp
  · simp [hw i, hi]
  · rw [Finset.sum_range_succ, hw i]
    split
    next h =>
      rw [one_mul]
      generalize ∑ j ∈ Finset.range i, w j * D i j = a at *
      have ht := abs_add_le (a + D i i) (-a)
      rw [show a + D i i + -a = D i i by ring, abs_neg] at ht
      linarith [hd i, h.2]
    next h => simpa using (le_of_not_gt fun h' => h ⟨hi, h'⟩)

private theorem block_index (M : ℕ → ℕ) (hm : StrictMono M) (hz : M 0 = 0) :
    ∃ q : ℕ → ℕ, Tendsto q atTop atTop ∧ ∀ m, M (q m) ≤ m ∧ m < M (q m + 1) := by
  have h (m : ℕ) : ∃ i, m < M (i + 1) := ⟨m, lt_of_lt_of_le (Nat.lt_succ_self _) (hm.id_le _)⟩
  let q (m : ℕ) := Nat.find (h m)
  have he (m : ℕ) : m < M (q m + 1) := Nat.find_spec (h m)
  refine ⟨q, tendsto_atTop.2 fun i => ?_, fun m => ⟨?_, he m⟩⟩
  · filter_upwards [eventually_ge_atTop (M i)] with m hmi
    exact Nat.le_of_lt_succ (hm.lt_iff_lt.mp (hmi.trans_lt (he m)))
  · rcases hq : q m with _ | i
    · simp [hz]
    · exact le_of_not_gt (Nat.find_min (h m) (show i < q m by omega))

private theorem choose_blocks (q : ℕ → ℕ) (hq : Tendsto q atTop atTop) :
    ∃ t : Set ℕ, t.Infinite ∧ ∀ n (u : Free) y, roof u y ∈ relevant T r n →
      ∀ᶠ m in (u.val : Filter ℕ), q m ∉ t := by
  let H (x : Sky d δ) : Free :=
    match x with
    | node .. => ⟨Ultrafilter.of atTop, Ultrafilter.of_le _⟩
    | roof u _ => u
  let G (u : Free) : Free := ⟨Ultrafilter.map q u.val, by
    rw [Ultrafilter.coe_map]
    exact hq.mono_left u.property⟩
  let s : Set (Sky d δ) := ⋃ n, ↑(relevant T r n)
  have hs : s.Countable := countable_iUnion fun n => (relevant T r n).countable_toSet
  obtain ⟨t, ht, h⟩ := thinning _ (hs.image (G ∘ H))
  refine ⟨t, ht, fun n u y hmem => ?_⟩
  have hm : G u ∈ (G ∘ H) '' s :=
    ⟨roof u y, mem_iUnion.mpr ⟨n, hmem⟩, rfl⟩
  have ha := h _ hm
  change ∀ᶠ m in (Ultrafilter.map q u.val : Filter ℕ), m ∉ t at ha
  rw [Ultrafilter.coe_map, eventually_map] at ha
  exact ha

/-- Data for a single discrepancy witnessed on input indices in a finite interval. -/
structure Block (ε : ℝ) (m k : ℕ) where
  /-- Output row. -/
  n : ℕ
  /-- The output rows must escape to infinity. -/
  hn : m ≤ n
  /-- The output rows see no later input coordinates. -/
  hk : ∀ x ∈ relevant T r n, pos x < k
  /-- Data on the common coordinates. -/
  F : ℕ → R → ℝ
  /-- Continuity for each label test. -/
  hc : ∀ j, Continuous (F j)
  /-- Uniform bound. -/
  hb : ∀ j t, |F j t| ≤ 1
  /-- Support condition. -/
  hs : ∀ j t, F j t ≠ 0 → m ≤ j ∧ j < k
  /-- The required lower bound on the discrepancy. -/
  hd : ε < |gap T r n (sample F)|

private theorem no_sequence {ε : ℝ} (he : 0 < ε) (M : ℕ → ℕ)
    (hm : StrictMono M) (hz : M 0 = 0)
    (p : ∀ i, Block T r ε (M i) (M (i + 1))) : False := by
  obtain ⟨q, ht, hq⟩ := block_index M hm hz
  obtain ⟨t, hti, ht'⟩ := choose_blocks T r q ht
  let D (i j : ℕ) := gap T r (p i).n (sample (p j).F)
  obtain ⟨w, hw, hzero, hw'⟩ := weights D ε (fun i => (p i).hd) t
  let F (m : ℕ) (y : R) := w (q m) * (p (q m)).F m y
  have hc (m) : Continuous (F m) := continuous_const.mul ((p (q m)).hc m)
  have hb (m y) : |F m y| ≤ 1 := by
    unfold F
    rcases hw (q m) with h | h
    · simp [h]
    · simpa [h] using (p (q m)).hb m y
  obtain ⟨f, hf, hf'⟩ := shared (d := d) δ F hc hb
  have eq (i) (x) (hx : x ∈ relevant T r (p i).n) :
      f.val x = ∑ j ∈ Finset.range (i + 1), w j * sample (p j).F x := by
    cases x with
    | roof u y =>
      have hl : ∀ᶠ m in (u.val : Filter ℕ), F m y = 0 := by
        filter_upwards [ht' _ u y hx] with m h
        simp [F, hzero _ h]
      simp [hf' u y 0 hl, sample]
    | node b n y =>
      rw [hf]
      by_cases h : δ b ≤ n
      · simp only [sample, ite_eq_left h]
        let m := n - δ b
        have hi : q m < i + 1 := hm.lt_iff_lt.mp ((hq m).1.trans_lt ((p i).hk _ hx))
        rw [Finset.sum_eq_single_of_mem (q m) (Finset.mem_range.mpr hi)]
        intro j _ hj
        have h0 : (p j).F m y = 0 := by
          by_contra hn
          obtain ⟨hl, hu⟩ := (p j).hs m y hn
          have h₁ := hm.lt_iff_lt.mp (hl.trans_lt (hq m).2)
          have h₂ := hm.lt_iff_lt.mp ((hq m).1.trans_lt hu)
          omega
        exact mul_eq_zero_of_right _ h0
      · simp [sample, h]
  have limit := (gap_tendsto T r f).abs
  rw [abs_zero] at limit
  obtain ⟨N, hN⟩ := eventually_atTop.mp (limit.eventually_lt_const (half_pos he))
  obtain ⟨i,hi,hNi⟩ := hti.exists_gt N
  have hlt := hN (p i).n ((hNi.le.trans (hm.id_le i)).trans (p i).hn)
  rw [gap_sum T r (p i).n f.val _ w (fun j => sample (p j).F) (eq i)] at hlt
  exact absurd (hw' i hi) (not_le_of_gt hlt)

theorem no_blocks {ε : ℝ} (he : 0 < ε)
    (h : ∀ m, ∃ k > m, Nonempty (Block T r ε m k)) : False := by
  choose k hk hp using h
  let M (i : ℕ) : ℕ := Nat.rec (motive := fun _ => ℕ) 0 (fun _ a => k a) i
  exact no_sequence T r he M (strictMono_nat_of_lt_succ (fun i => hk (M i))) rfl
    (fun i => (hp (M i)).some)

end Sky

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
