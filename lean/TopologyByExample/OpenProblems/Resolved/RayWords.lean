/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Basic.NNReal.Basic
import TopologyByExample.OpenProblems.Resolved.ContinuumTools
import Mathlib.Tactic

/-!
# Sequences in a continuum with different patterns

In a metric continuum `X` with a continuous function `φ` from `a` with `φ a = 0` to `b` with
`φ b = 1` there are sequences with small steps, dense tails and any prescribed pattern `x` of
repetitions: after the `n`-th loop through a net of `X` a loop on which `φ ≤ 1 / 2` is run
through `x n` times. For countably many of these sequences there is another one which is not
similar to any of them, where two sequences are similar if a change of time makes the values of
`φ` nearly equal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

open scoped NNReal

namespace TopologyByExample.OpenProblems.Resolved.RayWords

/-- Two sequences of numbers are similar if their values, read as step functions on `[0, ∞)`, are
nearly equal after a change of time. -/
@[expose] public def Similar (u v : ℕ → ℝ) : Prop :=
  ∃ θ : ℝ≥0 ≃o ℝ≥0, ∀ t, |v ⌊θ t⌋₊ - u ⌊t⌋₊| ≤ 1 / 8

/-! ### Concatenation of lists -/

private theorem exists_block {E : ℕ → ℕ} (hE : StrictMono E) (h0 : E 0 = 0) (k : ℕ) :
    ∃ n, E n ≤ k ∧ k < E (n + 1) := by
  induction k with
  | zero => exact ⟨0, h0.le, by have := hE (Nat.lt_add_one 0); omega⟩
  | succ k ih =>
    obtain ⟨n, h1, h2⟩ := ih
    rcases (Nat.succ_le_of_lt h2).lt_or_eq with h | h
    · exact ⟨n, by omega, h⟩
    · exact ⟨n + 1, h.ge, by have := hE (Nat.lt_add_one (n + 1)); omega⟩

private theorem exists_concat {X : Type*} [Nonempty X] (l : ℕ → List X) (hl : ∀ n, l n ≠ []) :
    ∃ (p : ℕ → X) (E : ℕ → ℕ), StrictMono E ∧ E 0 = 0 ∧
      (∀ n, E (n + 1) = E n + (l n).length) ∧ ∀ n i, i < (l n).length →
        (l n)[i]? = some (p (E n + i)) := by
  let E (n : ℕ) : ℕ := ∑ i ∈ Finset.range n, (l i).length
  have hs (n : ℕ) : E (n + 1) = E n + (l n).length := Finset.sum_range_succ _ _
  have hE : StrictMono E := strictMono_nat_of_lt_succ fun n ↦ by
    have := List.length_pos_of_ne_nil (hl n); have := hs n; omega
  choose N hN1 hN2 using exists_block hE (by simp [E])
  refine ⟨fun k ↦ ((l (N k))[k - E (N k)]?).getD (Classical.arbitrary X), E, hE, by simp [E], hs,
    fun n i hi ↦ ?_⟩
  have hn : N (E n + i) = n := by
    have h1 := hN1 (E n + i)
    have h2 := hN2 (E n + i)
    have h3 := hs n
    exact le_antisymm (Nat.lt_add_one_iff.1 (hE.lt_iff_lt.1 (h1.trans_lt (by omega))))
      (Nat.lt_add_one_iff.1 (hE.lt_iff_lt.1 (lt_of_le_of_lt (Nat.le_add_right _ i) h2)))
  simp only [hn, Nat.add_sub_cancel_left]
  rw [List.getElem?_eq_getElem hi]; rfl

private theorem getElem?_flatten_replicate {X : Type*} (O : List X) (N k r : ℕ) (hk : k < N)
    (hr : r < O.length) : (List.replicate N O).flatten[k * O.length + r]? = O[r]? := by
  induction N generalizing k with
  | zero => omega
  | succ N ih =>
    rw [List.replicate_succ, List.flatten_cons]
    cases k with
    | zero => rw [zero_mul, zero_add, List.getElem?_append_left hr]
    | succ k =>
      rw [List.getElem?_append_right (by rw [Nat.succ_mul]; omega), Nat.succ_mul,
        ← ih k (by omega)]
      congr 1; omega

/-! ### Loops -/

section Loops

variable {X : Type*} [MetricSpace X]

/-- A closed chain with steps less than `ε` at `a`. -/
private def Loop (ε : ℝ) (a : X) (l : List X) : Prop :=
  l.IsChain (fun x y ↦ dist x y < ε) ∧ l.head? = some a ∧ l.getLast? = some a

private theorem Loop.ne_nil {ε : ℝ} {a : X} {l : List X} (h : Loop ε a l) : l ≠ [] := by
  rintro rfl; simp [Loop] at h

private theorem Loop.append {ε : ℝ} (hε : 0 < ε) {a : X} {l m : List X} (hl : Loop ε a l)
    (hm : Loop ε a m) : Loop ε a (l ++ m) := by
  refine ⟨List.isChain_append.2 ⟨hl.1, hm.1, fun x hx y hy ↦ ?_⟩, ?_, ?_⟩
  · rw [hl.2.2] at hx; rw [hm.2.1] at hy
    cases hx; cases hy; simpa using hε
  · rw [List.head?_append, hl.2.1]; rfl
  · rw [List.getLast?_append, hm.2.2]; rfl

private theorem Loop.replicate {ε : ℝ} (hε : 0 < ε) {a : X} {l m : List X} (hl : Loop ε a l)
    (hm : Loop ε a m) (N : ℕ) : Loop ε a (l ++ (List.replicate N m).flatten) := by
  induction N with
  | zero => simpa using hl
  | succ N ih =>
    rw [List.replicate_succ', List.flatten_append, ← List.append_assoc]
    simpa using ih.append hε hm

private theorem exists_loop [PreconnectedSpace X] {ε : ℝ} (hε : 0 < ε) (a q : X) :
    ∃ l, Loop ε a l ∧ q ∈ l := by
  have key (x y : X) : Relation.ReflTransGen (fun x y : X ↦ dist x y < ε) x y := by
    refine PreconnectedSpace.induction₂' _ (fun x ↦ ?_) ⟨fun _ _ _ ↦ Relation.ReflTransGen.trans⟩
      x y
    filter_upwards [Metric.ball_mem_nhds x hε] with y hy
    exact ⟨.single (by rwa [dist_comm]), .single hy⟩
  obtain ⟨l, h1, h2⟩ := List.exists_isChain_cons_of_relationReflTransGen (key a q)
  obtain ⟨m, h3, h4⟩ := List.exists_isChain_cons_of_relationReflTransGen (key q a)
  have h2' : (a :: l).getLast? = some q := by
    rw [List.getLast?_eq_some_getLast (List.cons_ne_nil _ _), h2]
  have h4' : (q :: m).getLast? = some a := by
    rw [List.getLast?_eq_some_getLast (List.cons_ne_nil _ _), h4]
  refine ⟨(a :: l) ++ (q :: m), ⟨List.isChain_append.2 ⟨h1, h3, fun x hx y hy ↦ ?_⟩, rfl, ?_⟩,
    by simp⟩
  · rw [h2'] at hx; cases hx; cases hy; simpa using hε
  · rw [List.getLast?_append, h4']; rfl

private theorem exists_loop_of_list [PreconnectedSpace X] {ε : ℝ} (hε : 0 < ε) (a : X)
    (Q : List X) : ∃ l, Loop ε a l ∧ ∀ q ∈ Q, q ∈ l := by
  induction Q with
  | nil => exact ⟨[a], ⟨.singleton _, rfl, rfl⟩, by simp⟩
  | cons q Q ih =>
    obtain ⟨l, h1, h2⟩ := ih
    obtain ⟨m, h3, h4⟩ := exists_loop hε a q
    refine ⟨l ++ m, h1.append hε h3, fun r hr ↦ List.mem_append.2 ?_⟩
    rcases List.mem_cons.1 hr with rfl | hr
    · exact Or.inr h4
    · exact Or.inl (h2 r hr)

/-- A loop which is nearly dense. -/
private theorem exists_dense_loop [CompactSpace X] [PreconnectedSpace X] {ε : ℝ} (hε : 0 < ε)
    (a b : X) : ∃ l, Loop ε a l ∧ b ∈ l ∧ ∀ q, ∃ y ∈ l, dist y q < ε := by
  obtain ⟨t, -, ht, hc⟩ := (isCompact_univ (X := X)).finite_cover_balls hε
  obtain ⟨l, h1, h2⟩ := exists_loop_of_list hε a (b :: ht.toFinset.toList)
  refine ⟨l, h1, h2 b (by simp), fun q ↦ ?_⟩
  obtain ⟨y, hy, hq⟩ := mem_iUnion₂.1 (hc (mem_univ q))
  exact ⟨y, h2 y (by simp [hy]), by rw [dist_comm]; exact hq⟩

/-- A loop on which `φ` is at most `1 / 2` and takes this value. -/
private theorem exists_low_loop [CompactSpace X] [ConnectedSpace X] {φ : X → ℝ}
    (hφ : Continuous φ) {a b : X} (ha : φ a = 0) (hb : φ b = 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ l, Loop ε a l ∧ (∀ y ∈ l, φ y ≤ 1 / 2) ∧ ∃ c ∈ l, φ c = 1 / 2 := by
  obtain ⟨C, hC, -, hCc, haC, c, hcC, hc⟩ := ContinuumTools.bump isCompact_univ isConnected_univ
    (O := {y | φ y < 1 / 2}) (isOpen_lt hφ continuous_const)
    (fun h ↦ by have : φ b < 1 / 2 := h (mem_univ b); linarith) (mem_univ a)
    (show φ a < 1 / 2 by rw [ha]; norm_num)
  have hle (y : X) (hy : y ∈ C) : φ y ≤ 1 / 2 :=
    closure_minimal (s := {y | φ y < 1 / 2}) (t := {y | φ y ≤ 1 / 2})
      (fun z (hz : φ z < 1 / 2) ↦ le_of_lt hz) (isClosed_le hφ continuous_const) (hC hy).1
  have : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.1 hCc.isPreconnected
  obtain ⟨l, h1, h2⟩ := exists_loop hε (⟨a, haC⟩ : C) ⟨c, hcC⟩
  refine ⟨l.map Subtype.val, ⟨(List.isChain_map _).2 h1.1, by rw [List.head?_map, h1.2.1]; rfl,
    by rw [List.getLast?_map, h1.2.2]; rfl⟩,
    fun y hy ↦ ?_, c, List.mem_map.2 ⟨_, h2, rfl⟩, le_antisymm (hle c hcC) (not_lt.1 hc)⟩
  obtain ⟨z, -, rfl⟩ := List.mem_map.1 hy
  exact hle _ z.property

end Loops

/-! ### Counting oscillations -/

/-- Oscillations between `lo` and `hi` survive a change of time and use different indices. -/
private theorem count_le {u v : ℕ → ℝ} {θ : ℝ≥0 → ℝ≥0} (hθ : Monotone θ)
    (h : ∀ t, |v ⌊θ t⌋₊ - u ⌊t⌋₊| ≤ 1 / 8) {lo hi : ℝ} (hlh : lo + 1 / 4 < hi) {i j : ℕ → ℕ}
    (hij : ∀ k, i k ≤ j k) (hji : ∀ k, j k ≤ i (k + 1)) {N : ℕ}
    (hi' : ∀ k < N, u (i k) ≤ lo) (hj' : ∀ k < N, hi ≤ u (j k)) {s : Finset ℕ}
    (hs : ∀ k < N, ⌊θ (j k)⌋₊ ∈ s) : N ≤ s.card := by
  have hj (k : ℕ) (hk : k < N) : hi - 1 / 8 ≤ v ⌊θ (j k)⌋₊ := by
    have := abs_le.1 (h (j k))
    rw [Nat.floor_natCast] at this
    linarith [this.1, hj' k hk]
  have hi (k : ℕ) (hk : k < N) : v ⌊θ (i k)⌋₊ ≤ lo + 1 / 8 := by
    have := abs_le.1 (h (i k))
    rw [Nat.floor_natCast] at this
    linarith [this.2, hi' k hk]
  have hm : Monotone j := monotone_nat_of_le_succ fun k ↦ (hji k).trans (hij _)
  have hf {k l : ℕ} (hkl : k ≤ l) : ⌊θ k⌋₊ ≤ ⌊θ l⌋₊ :=
    Nat.floor_mono (hθ (by exact_mod_cast hkl))
  have hinj {k l : ℕ} (hkl : k < l) (hl : l < N) : ⌊θ (j k)⌋₊ ≠ ⌊θ (j l)⌋₊ := fun he ↦ by
    have h1 : ⌊θ (j k)⌋₊ ≤ ⌊θ (i (k + 1))⌋₊ := hf (hji k)
    have h2 : ⌊θ (i (k + 1))⌋₊ ≤ ⌊θ (j l)⌋₊ := hf ((hij _).trans (hm hkl))
    have h3 := hi (k + 1) (by omega)
    rw [← le_antisymm h1 (he ▸ h2)] at h3
    linarith [hj k (by omega)]
  rw [← Finset.card_range N]
  refine Finset.card_le_card_of_injOn (fun k ↦ ⌊θ (j k)⌋₊)
    (fun k hk ↦ hs k (Finset.mem_range.1 hk)) fun k hk l hl he ↦ ?_
  rcases lt_trichotomy k l with hkl | rfl | hkl
  · exact absurd he (hinj hkl (Finset.mem_range.1 hl))
  · rfl
  · exact absurd he.symm (hinj hkl (Finset.mem_range.1 hk))

/-- For every pattern there is a sequence with small steps and dense tails, and for countably many
patterns there is one whose sequence is not similar to any of theirs. -/
public theorem exists_sequences {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    {φ : X → ℝ} (hφ : Continuous φ) {a b : X} (ha : φ a = 0) (hb : φ b = 1) {η : ℝ}
    (hη : 0 < η) : ∃ p : (ℕ → ℕ) → ℕ → X,
      (∀ x k, dist (p x k) (p x (k + 1)) < η) ∧
      (∀ x, Tendsto (fun k ↦ dist (p x k) (p x (k + 1))) atTop (𝓝 0)) ∧
      (∀ x q, ∀ δ > 0, ∃ᶠ k in atTop, dist (p x k) q < δ) ∧
      ∀ z : ℕ → ℕ → ℕ, ∃ x, ∀ n, ¬ Similar (φ ∘ p x) (φ ∘ p (z n)) := by
  let ε (n : ℕ) : ℝ := η * (1 / ((n : ℝ) + 1))
  have hε (n : ℕ) : 0 < ε n := by positivity
  have hε0 (n : ℕ) : ε n ≤ η := mul_le_of_le_one_right hη.le
    ((div_le_one (by positivity)).2 (by linarith [Nat.cast_nonneg (α := ℝ) n]))
  have hεlim : Tendsto ε atTop (𝓝 0) := by
    have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul η
    rwa [mul_zero] at this
  choose S hS hSb hSd using fun n ↦ exists_dense_loop (hε n) a b
  choose O hO hOl c hcO hc using fun n ↦ exists_low_loop hφ ha hb (hε n)
  let W (x : ℕ → ℕ) (n : ℕ) : List X := S n ++ (List.replicate (x n) (O n)).flatten
  have hW (x : ℕ → ℕ) (n : ℕ) : Loop (ε n) a (W x n) := (hS n).replicate (hε n) (hO n) (x n)
  have : Nonempty X := ⟨a⟩
  choose p E hE hE0 hE1 hp using fun x ↦ exists_concat (W x) fun n ↦ (hW x n).ne_nil
  have hstart (x : ℕ → ℕ) (n : ℕ) : p x (E x n) = a := by
    have h1 := hp x n 0 (List.length_pos_of_ne_nil (hW x n).ne_nil)
    rw [← List.head?_eq_getElem?, (hW x n).2.1] at h1
    exact (Option.some.inj h1).symm
  have hstep (x : ℕ → ℕ) (n k : ℕ) (h1 : E x n ≤ k) (h2 : k < E x (n + 1)) :
      dist (p x k) (p x (k + 1)) < ε n := by
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le h1
    have h3 := hE1 x n
    have h4 := hp x n i (by omega)
    rcases (show i + 1 ≤ (W x n).length by omega).lt_or_eq with h | h
    · have h5 := hp x n (i + 1) h
      have h6 := List.isChain_iff_getElem.1 (hW x n).1 i h
      rw [List.getElem?_eq_getElem (by omega)] at h4 h5
      rwa [Option.some.inj h4, Option.some.inj h5] at h6
    · have h5 := (hW x n).2.2
      rw [List.getLast?_eq_getElem?, show (W x n).length - 1 = i by omega, h4] at h5
      rw [Option.some.inj h5, show E x n + i + 1 = E x (n + 1) by omega, hstart, dist_self]
      exact hε n
  -- positions of the points `b` and `c`
  have hbpos (n : ℕ) : ∃ i, ∃ h : i < (S n).length, (S n)[i] = b := List.getElem_of_mem (hSb n)
  have hcpos (n : ℕ) : ∃ i, ∃ h : i < (O n).length, (O n)[i] = c n :=
    List.getElem_of_mem (hcO n)
  choose ib hib hib' using hbpos
  choose ic hic hic' using hcpos
  have hlen (x : ℕ → ℕ) (n : ℕ) : (W x n).length = (S n).length + x n * (O n).length := by
    simp [W, List.length_flatten, List.sum_replicate]
  have hpS (x : ℕ → ℕ) (n i : ℕ) (hi : i < (S n).length) : p x (E x n + i) = (S n)[i] := by
    have h := hp x n i (by rw [hlen]; omega)
    rw [List.getElem?_append_left hi, List.getElem?_eq_getElem hi] at h
    exact (Option.some.inj h).symm
  have hpO (x : ℕ → ℕ) (n k r : ℕ) (hk : k < x n) (hr : r < (O n).length) :
      p x (E x n + ((S n).length + (k * (O n).length + r))) = (O n)[r] := by
    have h0 : (k + 1) * (O n).length ≤ x n * (O n).length := Nat.mul_le_mul_right _ hk
    rw [Nat.succ_mul] at h0
    have h := hp x n ((S n).length + (k * (O n).length + r)) (by rw [hlen]; omega)
    rw [List.getElem?_append_right (Nat.le_add_right _ _), Nat.add_sub_cancel_left,
      getElem?_flatten_replicate _ _ _ _ hk hr, List.getElem?_eq_getElem hr] at h
    exact (Option.some.inj h).symm
  refine ⟨p, fun x k ↦ ?_, fun x ↦ ?_, fun x q δ hδ ↦ ?_, fun z ↦ ?_⟩
  · obtain ⟨n, h1, h2⟩ := exists_block (hE x) (hE0 x) k
    exact (hstep x n k h1 h2).trans_le (hε0 n)
  · choose N hN1 hN2 using exists_block (hE x) (hE0 x)
    have hN : Tendsto N atTop atTop := by
      refine tendsto_atTop.2 fun m ↦ ?_
      filter_upwards [eventually_ge_atTop (E x m)] with k hk
      exact Nat.lt_succ_iff.1 ((hE x).lt_iff_lt.1 (hk.trans_lt (hN2 k)))
    exact squeeze_zero (fun _ ↦ dist_nonneg)
      (fun k ↦ (hstep x (N k) k (hN1 k) (hN2 k)).le) (hεlim.comp hN)
  · refine frequently_atTop.2 fun m ↦ ?_
    obtain ⟨n, hn, hnm⟩ := ((hεlim.eventually (gt_mem_nhds hδ)).and (eventually_ge_atTop m)).exists
    obtain ⟨y, hy, hyq⟩ := hSd n q
    obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hy
    refine ⟨E x n + i, hnm.trans (((hE x).le_apply).trans (Nat.le_add_right _ _)), ?_⟩
    rw [hpS x n i hi]; exact hyq.trans hn
  · let m (n : ℕ) : ℕ := ∑ i ∈ Finset.range (n + 1), (S i).length
    let x (n : ℕ) : ℕ := E (z n) (m n + 1) + 1
    refine ⟨x, fun n ⟨θ, hθ⟩ ↦ ?_⟩
    -- the number of indices with large values
    have hbig (n : ℕ) : ((Finset.range (E x n)).filter fun k ↦ 1 / 2 < φ (p x k)).card ≤
        ∑ i ∈ Finset.range n, (S i).length := by
      induction n with
      | zero => simp [hE0]
      | succ n ih =>
        rw [Finset.sum_range_succ]
        have hsub : ((Finset.range (E x (n + 1))).filter fun k ↦ 1 / 2 < φ (p x k)) ⊆
            ((Finset.range (E x n)).filter fun k ↦ 1 / 2 < φ (p x k)) ∪
              Finset.Ico (E x n) (E x n + (S n).length) := by
          intro k hk
          rw [Finset.mem_filter, Finset.mem_range] at hk
          rw [Finset.mem_union, Finset.mem_filter, Finset.mem_range, Finset.mem_Ico]
          by_contra! hcon
          have h1 : E x n ≤ k := by
            by_contra! h; exact absurd hk.2 (not_lt.2 (hcon.1 h))
          obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le (hcon.2 h1)
          rw [add_assoc] at hk
          have h2 := hE1 x n
          have h3 := hp x n _ (show (S n).length + i < _ by omega)
          rw [List.getElem?_append_right (Nat.le_add_right _ _)] at h3
          obtain ⟨l, hl, hl'⟩ := List.mem_flatten.1 (List.mem_of_getElem? h3)
          rw [List.eq_of_mem_replicate hl] at hl'
          linarith [hOl n _ hl', hk.2]
        refine (Finset.card_le_card hsub).trans ((Finset.card_union_le _ _).trans ?_)
        rw [Nat.card_Ico, Nat.add_sub_cancel_left]
        exact Nat.add_le_add_right ih _
    have hθt : θ (E x (n + 1) : ℕ) ≤ (E (z n) (m n + 1) : ℕ) := by
      by_contra! hlt
      have := count_le (u := φ ∘ p (z n)) (v := φ ∘ p x) (θ := θ.symm) θ.symm.monotone
        (fun t ↦ by simpa [abs_sub_comm] using hθ (θ.symm t)) (lo := 0) (hi := 1) (by norm_num)
        (i := E (z n)) (j := fun k ↦ E (z n) k + ib k) (fun k ↦ Nat.le_add_right _ _)
        (fun k ↦ by have := hE1 (z n) k; have := hlen (z n) k; have := hib k; omega)
        (N := m n + 1) (fun k _ ↦ by simp [hstart, ha])
        (fun k _ ↦ by simp [hpS _ _ _ (hib k), hib', hb])
        (s := (Finset.range (E x (n + 1))).filter fun k ↦ 1 / 2 < φ (p x k)) (fun k hk ↦ by
          rw [Finset.mem_filter, Finset.mem_range]
          have h1 : E (z n) k + ib k ≤ E (z n) (m n + 1) := by
            have h2 := hE1 (z n) k; have h3 := hlen (z n) k; have h4 := hib k
            have h5 := (hE (z n)).monotone (Nat.succ_le_of_lt hk)
            rw [Nat.succ_eq_add_one] at h5
            omega
          constructor
          · rw [Nat.floor_lt zero_le, θ.symm_apply_lt]
            exact lt_of_le_of_lt (by exact_mod_cast h1) hlt
          · have h2 := hθ (θ.symm (E (z n) k + ib k : ℕ))
            rw [θ.apply_symm_apply, Nat.floor_natCast] at h2
            simp only [Function.comp, hpS _ _ _ (hib k), hib', hb] at h2
            linarith [(abs_le.1 h2).2])
      exact absurd (this.trans (hbig (n + 1))) (Nat.not_succ_le_self _)
    have := count_le (u := φ ∘ p x) (v := φ ∘ p (z n)) θ.monotone hθ (lo := 0) (hi := 1 / 2)
      (by norm_num) (i := fun k ↦ E x n + ((S n).length + (k * (O n).length + 0)))
      (j := fun k ↦ E x n + ((S n).length + (k * (O n).length + ic n))) (fun k ↦ by omega)
      (fun k ↦ by have := hic n; rw [Nat.succ_mul]; omega) (N := x n)
      (fun k hk ↦ by
        have h0 : (O n)[0]'(by have := hic n; omega) = a := by
          have h1 := (hO n).2.1
          rw [List.head?_eq_getElem?, List.getElem?_eq_getElem (by have := hic n; omega)] at h1
          exact Option.some.inj h1
        simp only [Function.comp]
        rw [hpO x n k 0 hk (by have := hic n; omega), h0, ha])
      (fun k hk ↦ by
        simp only [Function.comp]
        rw [hpO x n k (ic n) hk (hic n), hic', hc])
      (s := Finset.range (E (z n) (m n + 1))) (fun k hk ↦ by
        rw [Finset.mem_range, Nat.floor_lt zero_le]
        refine lt_of_lt_of_le (θ.strictMono ?_) hθt
        have h0 : (k + 1) * (O n).length ≤ x n * (O n).length := Nat.mul_le_mul_right _ hk
        rw [Nat.succ_mul] at h0
        have := hic n; have := hE1 x n; have := hlen x n
        exact_mod_cast (show _ < E x (n + 1) by omega))
    rw [Finset.card_range] at this
    change E (z n) (m n + 1) + 1 ≤ _ at this
    omega

end TopologyByExample.OpenProblems.Resolved.RayWords
