/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0773.Avoid

/-!
# Horizontal sums with sets having the Weiss property are meagre in the plane

For `X ⊆ ℝ` and `M ⊆ ℝ × ℝ` let `hsum X M` be the set of points `(x + m₁, m₂)` with `x ∈ X` and
`m ∈ M`, that is, the sum `X × {0} + M`. The main result, `isMeagre_hsum`, says that if `X` has
the Weiss property (`WeissProp`) and `M` is meagre, then `hsum X M` is meagre.

The argument follows the scheme of the proof of Theorem 1 of T. Weiss, *On meager additive and
null additive sets in the Cantor space `2^ω` and in `ℝ`*, Bull. Pol. Acad. Sci. Math. 57 (2009),
91–99 (read directly), transplanted from the line to the horizontal direction of the plane as
Weiss indicates in the proof of his Corollary 3. The bookkeeping is ours: for a compact nowhere
dense `K` we choose the levels `f k` together with finite families of balls (containing the first
balls of a countable base) so that each ball of the `k`-th family contains, for every offset, a
ball of the next family missing the `k`-th obstruction (`exists_avoid`). Running through one
group of indices given by the Weiss property then produces, inside any basic ball, a ball missing
the set of points that lie in the obstructions of all later groups; hence each such set is nowhere
dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0773

/-- The horizontal sum `X × {0} + M`. -/
def hsum (X : Set ℝ) (M : Set (ℝ × ℝ)) : Set (ℝ × ℝ) :=
  {q | ∃ x ∈ X, ∃ m ∈ M, q = (x + m.1, m.2)}

/-- The horizontal sum is monotone in the second set. -/
lemma hsum_mono {X : Set ℝ} {M M' : Set (ℝ × ℝ)} (h : M ⊆ M') : hsum X M ⊆ hsum X M' := by
  rintro q ⟨x, hx, m, hm, rfl⟩
  exact ⟨x, hx, m, h hm, rfl⟩

/-! ### A countable family of balls -/

/-- A countable family of balls (centre, radius) such that every nonempty open set contains one
of them. -/
lemma exists_ball_base :
    ∃ U : ℕ → (ℝ × ℝ) × ℝ, (∀ i, 0 < (U i).2) ∧
      ∀ V : Set (ℝ × ℝ), IsOpen V → V.Nonempty → ∃ i, ball (U i).1 (U i).2 ⊆ V := by
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq (ℝ × ℝ)
  refine ⟨fun i => (u i.unpair.1, 1 / ((i.unpair.2 : ℝ) + 1)), fun i => by positivity, ?_⟩
  rintro V hV ⟨y, hy⟩
  obtain ⟨δ, hδ, hsub⟩ := Metric.isOpen_iff.1 hV y hy
  obtain ⟨r, hr⟩ := exists_nat_one_div_lt (half_pos hδ)
  obtain ⟨p, hp⟩ := hu.exists_dist_lt y (Nat.one_div_pos_of_nat (n := r))
  refine ⟨Nat.pair p r, ?_⟩
  simp only [Nat.unpair_pair]
  intro q hq
  apply hsub
  rw [mem_ball] at hq ⊢
  have := dist_triangle q (u p) y
  rw [dist_comm] at hp
  linarith

/-- A set is nowhere dense if every ball of a family as in `exists_ball_base` contains a ball of
positive radius disjoint from it. -/
lemma isNowhereDense_of_balls {U : ℕ → (ℝ × ℝ) × ℝ}
    (hU : ∀ V : Set (ℝ × ℝ), IsOpen V → V.Nonempty → ∃ i, ball (U i).1 (U i).2 ⊆ V)
    {s : Set (ℝ × ℝ)}
    (h : ∀ i, ∃ w : ℝ × ℝ, ∃ r > 0, ball w r ⊆ ball (U i).1 (U i).2 ∧ Disjoint (ball w r) s) :
    IsNowhereDense s := by
  rw [IsNowhereDense, eq_empty_iff_forall_notMem]
  intro y hy
  obtain ⟨i, hi⟩ := hU _ isOpen_interior ⟨y, hy⟩
  obtain ⟨w, r, hr, hsub, hdis⟩ := h i
  have hcl : Disjoint (ball w r) (closure s) := hdis.closure_right isOpen_ball
  have hw : w ∈ closure s := interior_subset (hi (hsub (mem_ball_self hr)))
  exact Set.disjoint_left.1 hcl (mem_ball_self hr) hw

/-! ### The recursion -/

section Recursion

variable {K : Set (ℝ × ℝ)}

/-- One step of the recursion: from a level `a` and finitely many balls to a higher level and
finitely many smaller balls, one inside each old ball for each offset, missing the obstruction. -/
lemma exists_step (hK : IsCompact K) (hKn : IsNowhereDense K) (a : ℕ)
    (𝓑 : Finset ((ℝ × ℝ) × ℝ)) :
    ∃ a' > a, ∃ 𝓑' : Finset ((ℝ × ℝ) × ℝ), (∀ b ∈ 𝓑', 0 < b.2) ∧
      ∀ b ∈ 𝓑, 0 < b.2 → ∀ c : ℝ, ∃ b' ∈ 𝓑', ball b'.1 b'.2 ⊆ ball b.1 b.2 ∧
        Disjoint (ball b'.1 b'.2) (obst a K c ((1 / 2) ^ a')) := by
  classical
  have hone : ∀ b : (ℝ × ℝ) × ℝ, ∃ ε > 0, ∃ T : Finset ((ℝ × ℝ) × ℝ),
      (∀ b' ∈ T, 0 < b'.2 ∧ ball b'.1 b'.2 ⊆ ball b.1 b.2) ∧
      (0 < b.2 → ∀ c : ℝ, ∃ b' ∈ T, Disjoint (ball b'.1 b'.2) (obst a K c ε)) := by
    intro b
    by_cases hb : 0 < b.2
    · obtain ⟨ε, hε, T, hT, hc⟩ := exists_avoid a hK hKn b.1 hb
      exact ⟨ε, hε, T, hT, fun _ => hc⟩
    · exact ⟨1, one_pos, ∅, by simp, fun h => absurd h hb⟩
  choose ε hε T hT hc using hone
  obtain ⟨ε₀, hε₀, hle⟩ := exists_pos_le_finset 𝓑 ε fun b _ => hε b
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε₀ (by norm_num : (1 / 2 : ℝ) < 1)
  refine ⟨max n a + 1, by omega, 𝓑.biUnion T, ?_, ?_⟩
  · intro b' hb'
    obtain ⟨b, -, hb'T⟩ := Finset.mem_biUnion.1 hb'
    exact (hT b b' hb'T).1
  · intro b hb hbpos c
    obtain ⟨b', hb'T, hdis⟩ := hc b hbpos c
    refine ⟨b', Finset.mem_biUnion.2 ⟨b, hb, hb'T⟩, (hT b b' hb'T).2, ?_⟩
    refine hdis.mono_right (obst_mono ?_)
    calc (1 / 2 : ℝ) ^ (max n a + 1) ≤ (1 / 2) ^ n :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      _ ≤ ε₀ := hn.le
      _ ≤ ε b := hle b hb

end Recursion

/-- **Horizontal sums with a compact nowhere dense set.** If `X` has the Weiss property and `K` is
compact and nowhere dense, then `hsum X K` is meagre. -/
theorem isMeagre_hsum_of_isCompact {X : Set ℝ} (hX : WeissProp X) {K : Set (ℝ × ℝ)}
    (hK : IsCompact K) (hKn : IsNowhereDense K) : IsMeagre (hsum X K) := by
  classical
  obtain ⟨U, hUpos, hU⟩ := exists_ball_base
  choose a' ha' 𝓑' h𝓑'pos h𝓑' using exists_step hK hKn
  -- the recursion on (level, finite family of balls)
  let seq : ℕ → ℕ × Finset ((ℝ × ℝ) × ℝ) := fun k =>
    Nat.rec (motive := fun _ => ℕ × Finset ((ℝ × ℝ) × ℝ)) (0, {U 0})
      (fun k s => (a' s.1 s.2, 𝓑' s.1 s.2 ∪ (Finset.range (k + 2)).image U)) k
  have hseq : ∀ k, seq (k + 1) =
      (a' (seq k).1 (seq k).2, 𝓑' (seq k).1 (seq k).2 ∪ (Finset.range (k + 2)).image U) :=
    fun k => rfl
  set f : ℕ → ℕ := fun k => (seq k).1 with hf_def
  set 𝓑 : ℕ → Finset ((ℝ × ℝ) × ℝ) := fun k => (seq k).2 with h𝓑_def
  have hf : StrictMono f := strictMono_nat_of_lt_succ fun k => by
    change (seq k).1 < (seq (k + 1)).1
    rw [hseq]; exact ha' _ _
  have hpos : ∀ k, ∀ b ∈ 𝓑 k, 0 < b.2 := by
    intro k
    cases k with
    | zero =>
      intro b hb
      change b ∈ ({U 0} : Finset _) at hb
      rw [Finset.mem_singleton.1 hb]; exact hUpos 0
    | succ k =>
      intro b hb
      change b ∈ (seq (k + 1)).2 at hb
      rw [hseq] at hb
      rcases Finset.mem_union.1 hb with hb | hb
      · exact h𝓑'pos _ _ b hb
      · obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hb; exact hUpos i
  have hbase : ∀ k, ∀ i ≤ k, U i ∈ 𝓑 k := by
    intro k
    cases k with
    | zero =>
      intro i hi
      rw [Nat.le_zero.1 hi]
      exact Finset.mem_singleton_self _
    | succ k =>
      intro i hi
      change U i ∈ (seq (k + 1)).2
      rw [hseq]
      exact Finset.mem_union_right _ (Finset.mem_image.2 ⟨i, Finset.mem_range.2 (by omega), rfl⟩)
  have hnext : ∀ k, ∀ b ∈ 𝓑 k, ∀ c : ℝ, ∃ b' ∈ 𝓑 (k + 1), ball b'.1 b'.2 ⊆ ball b.1 b.2 ∧
      Disjoint (ball b'.1 b'.2) (obst (f k) K c ((1 / 2) ^ f (k + 1))) := by
    intro k b hb c
    obtain ⟨b', hb', hsub, hdis⟩ := h𝓑' (seq k).1 (seq k).2 b hb (hpos k b hb) c
    refine ⟨b', ?_, hsub, ?_⟩
    · change b' ∈ (seq (k + 1)).2
      rw [hseq]; exact Finset.mem_union_left _ hb'
    · change Disjoint _ (obst (seq k).1 K c ((1 / 2) ^ (seq (k + 1)).1))
      rw [hseq]; exact hdis
  -- the Weiss property for `f`
  obtain ⟨G, hG, c, hXc⟩ := hX f hf
  -- chains of balls through consecutive levels
  have hchain : ∀ L k, ∀ b ∈ 𝓑 k, ∃ b' ∈ 𝓑 (k + L), ball b'.1 b'.2 ⊆ ball b.1 b.2 ∧
      ∀ i, k ≤ i → i < k + L →
        Disjoint (ball b'.1 b'.2) (obst (f i) K (c i) ((1 / 2) ^ f (i + 1))) := by
    intro L
    induction L with
    | zero => exact fun k b hb => ⟨b, hb, subset_rfl, fun i h₁ h₂ => by omega⟩
    | succ L ih =>
      intro k b hb
      obtain ⟨b₁, hb₁, hsub₁, hdis₁⟩ := ih k b hb
      obtain ⟨b₂, hb₂, hsub₂, hdis₂⟩ := hnext (k + L) b₁ hb₁ (c (k + L))
      refine ⟨b₂, hb₂, hsub₂.trans hsub₁, fun i h₁ h₂ => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.1 (show i < k + L + 1 by omega) with h | h
      · exact (hdis₁ i h₁ h).mono_left hsub₂
      · rw [h]; exact hdis₂
  -- the sets `C m`
  let C : ℕ → Set (ℝ × ℝ) := fun m =>
    {q | ∀ n ≥ m, ∃ k, G n ≤ k ∧ k < G (n + 1) ∧ q ∈ obst (f k) K (c k) ((1 / 2) ^ f (k + 1))}
  have hcover : hsum X K ⊆ ⋃ m, C m := by
    rintro q ⟨x, hx, p, hp, rfl⟩
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hXc x hx)
    refine mem_iUnion.2 ⟨N, fun n hn => ?_⟩
    obtain ⟨k, hk₁, hk₂, hband⟩ := hN n hn
    exact ⟨k, hk₁, hk₂, x, hband, p, hp, rfl⟩
  refine IsMeagre.mono hcover (isMeagre_iUnion fun m => IsNowhereDense.isMeagre ?_)
  refine isNowhereDense_of_balls hU fun i => ?_
  set n := max m i
  have hGn : i ≤ G n := le_trans (le_max_right m i) (hG.id_le n)
  have hlt : G n < G (n + 1) := hG (Nat.lt_succ_self n)
  obtain ⟨b', hb', hsub, hdis⟩ := hchain (G (n + 1) - G n) (G n) (U i) (hbase _ i hGn)
  refine ⟨b'.1, b'.2, hpos _ b' hb', hsub, Set.disjoint_left.2 fun q hq hqC => ?_⟩
  obtain ⟨k, hk₁, hk₂, hqk⟩ := hqC n (le_max_left m i)
  exact Set.disjoint_left.1 (hdis k hk₁ (by omega)) hq hqk

/-- **Horizontal sums with meagre sets.** If `X ⊆ ℝ` has the Weiss property and `M ⊆ ℝ × ℝ` is
meagre, then `X × {0} + M` is meagre. -/
theorem isMeagre_hsum {X : Set ℝ} (hX : WeissProp X) {M : Set (ℝ × ℝ)} (hM : IsMeagre M) :
    IsMeagre (hsum X M) := by
  obtain ⟨F, hFc, hFn, hMF⟩ := TbeOp1756.exists_seq_of_isMeagre hM
  have hsub : hsum X M ⊆ ⋃ n : ℕ, ⋃ R : ℕ, hsum X (F n ∩ closedBall 0 R) := by
    rintro q ⟨x, hx, m, hm, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hMF hm)
    obtain ⟨R, hR⟩ := exists_nat_ge (dist m 0)
    exact mem_iUnion₂.2 ⟨n, R, x, hx, m, ⟨hn, mem_closedBall.2 hR⟩, rfl⟩
  refine IsMeagre.mono hsub (isMeagre_iUnion fun n => isMeagre_iUnion fun R => ?_)
  exact isMeagre_hsum_of_isCompact hX ((isCompact_closedBall 0 _).inter_left (hFc n))
    ((hFn n).mono inter_subset_left)

end TopologyByExample.OpenProblems.Solutions.TbeOp0773
