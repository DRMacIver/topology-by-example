/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Solutions.TbeOp0218

/-!
# A monotonically normal space which is not a `K₀`-space

Van Douwen asked whether every monotonically normal space is a `K₀`-space (TBE-OP-0300; van Mill
and Reed, *Open Problems in Topology* (1990), Ch. 14, Section 3, p. 249). A space is `K₀` if every
closed subspace `F` has an operator `κ` from open subsets of `F` to open subsets of the space with
`κ U ∩ F = U`, `κ ∅ = ∅` and `κ (U ∩ V) = κ U ∩ κ V`. The answer is negative, as the title of
M. E. Rudin, *A cyclic monotonically normal space which is not `K₀`*, Proc. Amer. Math. Soc. 119
(1993), 303-307, announces. This file proves that the presentation `RudinTree` of her space, shown
to be monotonically normal in the solution of TBE-OP-0218, is not `K₀`. As explained there, this
presentation is a variant of her space in which each node is replaced by a discrete set of copies
and the mirror-image sibling is used. The argument was written for that presentation and has not
been compared with the one in Rudin's paper. No novelty is claimed.

## The argument

Let `F` be the closed set of branches and let `κ` be an operator for `F`. Write `U y n` for the
trace on `F` of the basic neighbourhood `nbhd n y`. Since `κ (U y n)` is an open set containing
the branch `y`, it contains `nbhd (G y n) y` for some level `G y n`.

* `RudinTree.exists_dense_node` is a category argument on the ternary tree: for every assignment
  `f` of levels to branches and every node there are a bound `j` and an extension of the node all
  of whose extensions have a branch `y` with `f y ≤ j`.
* Apply it to `G · 0` to get a node of height `n` all of whose extensions have a branch `z` with
  `G z 0 < n`. Apply it again, starting from that node, to `G · n` to get a node `w ↾ m`
  extending it all of whose extensions have a branch `y` with `G y n < m`.
* Branches `yᵢ` through the three children of `w ↾ m` with `G yᵢ n < m` put the isolated point
  `p = ⟨w, m⟩` in `κ (U yᵢ n)`. For `n < k < m` a branch `z k` through the sibling
  `(w ↾ k) ⌢ (w k + 1)` with `G (z k) 0 < k` puts `p` in `κ (U (z k) 0)`.
* As `κ` preserves finite intersections of open sets, `p` lies in `κ` of the intersection of
  these finitely many sets. That intersection is empty. A branch `x` in it agrees with `y₀` up to
  level `n`. If it passes through `w ↾ m`, then it leaves some `yᵢ` at level `m` on the side
  that `nbhd 0 yᵢ` excludes. Otherwise it leaves `w` at a level `k` with `n < k < m`, and it is
  excluded from `nbhd 0 y₀` or from `nbhd 0 (z k)` according to the side on which it leaves.
  So `p ∈ κ ∅ = ∅`, which is absurd.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0300

open TopologyByExample.OpenProblems.Solutions.TbeOp0218

namespace RudinTree

open TopologyByExample.OpenProblems.Solutions.TbeOp0218.RudinTree

/-- Every element of `Fin 3` is its own third successor. -/
lemma fin_three_eq_add_three (a : Fin 3) : a = a + 1 + 1 + 1 := by decide +revert

/-- The category step. For every assignment `f` of levels to branches and every node `w ↾ m`
there are a bound `j` and a node `w' ↾ m'` extending `w ↾ m` such that every node `w'' ↾ m''`
with `w''` through `w' ↾ m'` has a branch `y` through it with `f y ≤ j`. -/
lemma exists_dense_node (f : (ℕ → Fin 3) → ℕ) (w : ℕ → Fin 3) (m : ℕ) :
    ∃ (j : ℕ) (w' : ℕ → Fin 3) (m' : ℕ), m ≤ m' ∧ (∀ i < m, w' i = w i) ∧
      ∀ (w'' : ℕ → Fin 3) (m'' : ℕ), (∀ i < m', w'' i = w' i) →
        ∃ y : ℕ → Fin 3, (∀ i < m'', y i = w'' i) ∧ f y ≤ j := by
  by_contra hcon
  push Not at hcon
  choose! c d hc using hcon
  let S : ℕ → (ℕ → Fin 3) × ℕ := fun k =>
    Nat.rec (w, m) (fun j s => (c j s.1 s.2, max (d j s.1 s.2) (s.2 + 1))) k
  have hS : ∀ j, S (j + 1) =
      (c j (S j).1 (S j).2, max (d j (S j).1 (S j).2) ((S j).2 + 1)) := fun _ => rfl
  have hinv : ∀ j, m ≤ (S j).2 ∧ ∀ i < m, (S j).1 i = w i := by
    intro j
    induction j with
    | zero => exact ⟨le_rfl, fun _ _ => rfl⟩
    | succ j ih =>
      rw [hS]
      exact ⟨le_max_of_le_right (Nat.le_succ_of_le ih.1), fun i hi =>
        ((hc j _ _ ih.1 ih.2).1 i (lt_of_lt_of_le hi ih.1)).trans (ih.2 i hi)⟩
  have hmono : StrictMono fun j => (S j).2 := strictMono_nat_of_lt_succ fun j => by
    rw [hS]
    exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
  have hstab : ∀ k k', k ≤ k' → ∀ i < (S k).2, (S k').1 i = (S k).1 i := by
    intro k k' hkk'
    induction k', hkk' using Nat.le_induction with
    | base => exact fun _ _ => rfl
    | succ k' hk' ih =>
      intro i hi
      rw [hS]
      exact ((hc k' _ _ (hinv k').1 (hinv k').2).1 i
        (lt_of_lt_of_le hi (hmono.monotone hk'))).trans (ih i hi)
  let y : ℕ → Fin 3 := fun i => (S (i + 1)).1 i
  have hy : ∀ k, ∀ i < (S k).2, y i = (S k).1 i := by
    intro k i hi
    rcases le_total (i + 1) k with h | h
    · exact (hstab (i + 1) k h i (hmono.le_apply (x := i + 1))).symm
    · exact hstab k (i + 1) h i hi
  have hlt : f y < f y := (hc (f y) _ _ (hinv (f y)).1 (hinv (f y)).2).2 y fun i hi =>
    hy (f y + 1) i (lt_of_lt_of_le hi (le_max_left _ _))
  exact lt_irrefl _ hlt

/-- The branches of Rudin's space form a closed set. -/
lemma isClosed_setOf_height_eq_top : IsClosed {p : RudinTree | p.height = ⊤} := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 fun y hy => ?_)
  exact absurd rfl hy

/-- Rudin's space is not a `K₀`-space: the closed set of branches has no extension operator
for open sets which preserves the empty set and finite intersections. -/
theorem not_isKZeroSpace : ¬ Opit1GeneralContinuaAlgCp.IsKZeroSpace RudinTree := by
  intro hK
  obtain ⟨κ, hκ, hκe, hκi⟩ := hK _ isClosed_setOf_height_eq_top
  -- the traces of the basic neighbourhoods on the set of branches
  let U : (ℕ → Fin 3) → ℕ → Set ↥{p : RudinTree | p.height = ⊤} := fun y n =>
    Subtype.val ⁻¹' nbhd n y
  have hU : ∀ y n, IsOpen (U y n) := fun y n =>
    (isOpen_nbhd n y).preimage continuous_subtypeVal
  have hstar : ∀ y n, ∃ j, nbhd j y ⊆ κ (U y n) := by
    intro y n
    refine isOpen_iff.1 (hκ _ (hU y n)).1 y ?_
    have hmem : (⟨⟨y, ⊤⟩, rfl⟩ : ↥{p : RudinTree | p.height = ⊤}) ∈
        Subtype.val ⁻¹' κ (U y n) := by
      rw [(hκ _ (hU y n)).2]
      exact top_mem_nbhd n y
    exact hmem
  choose G hG using hstar
  -- the first node: each of its extensions has a branch `z` with `G z 0 < n`
  obtain ⟨j₀, w₀, m₀, -, -, hP₀⟩ := exists_dense_node (fun z => G z 0) (fun _ => 0) 0
  obtain ⟨n, hn⟩ : ∃ n, n = max m₀ (j₀ + 1) := ⟨_, rfl⟩
  have hm₀n : m₀ ≤ n := hn ▸ le_max_left _ _
  have hj₀n : j₀ < n := hn ▸ lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
  -- the second node: each of its extensions has a branch `y` with `G y n < m`
  obtain ⟨j₁, w₁, m₁, -, hw₁, hP₁⟩ := exists_dense_node (fun y => G y n) w₀ n
  obtain ⟨m, hm⟩ : ∃ m, m = max m₁ (j₁ + 1) := ⟨_, rfl⟩
  have hm₁m : m₁ ≤ m := hm ▸ le_max_left _ _
  have hj₁m : j₁ < m := hm ▸ lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
  -- branches through the three children of `w₁ ↾ m`
  have hys : ∀ i : Fin 3, ∃ y : ℕ → Fin 3, (∀ j < m, y j = w₁ j) ∧ y m = i ∧ G y n < m := by
    intro i
    obtain ⟨y, hy, hfy⟩ := hP₁ (update w₁ m i) (m + 1) fun j hj =>
      update_of_ne (by omega) _ _
    refine ⟨y, fun j hj => ?_, ?_, lt_of_le_of_lt hfy hj₁m⟩
    · rw [hy j (by omega), update_of_ne (by omega)]
    · rw [hy m (by omega), update_self]
  choose ys hysw hysm hysG using hys
  -- branches through the siblings `(w₁ ↾ k) ⌢ (w₁ k + 1)` for `k > n`
  have hz : ∀ k, ∃ z : ℕ → Fin 3, n < k →
      (∀ j < k, z j = w₁ j) ∧ z k = w₁ k + 1 ∧ G z 0 < k := by
    intro k
    by_cases hk : n < k
    · obtain ⟨z, hzk, hfz⟩ := hP₀ (update w₁ k (w₁ k + 1)) (k + 1) fun j hj => by
        rw [update_of_ne (by omega)]
        exact hw₁ j (by omega)
      refine ⟨z, fun _ => ⟨fun j hj => ?_, ?_, by omega⟩⟩
      · rw [hzk j (by omega), update_of_ne (by omega)]
      · rw [hzk k (by omega), update_self]
    · exact ⟨w₁, fun h => absurd h hk⟩
  choose z hz using hz
  -- the isolated point `⟨w₁, m⟩` lies in the value of `κ` at each of these traces
  have hpy : ∀ i, (⟨w₁, (m : ℕ∞)⟩ : RudinTree) ∈ κ (U (ys i) n) := fun i =>
    hG (ys i) n (Or.inl ⟨Nat.cast_lt.2 (hysG i), fun j hj =>
      (hysw i j (Nat.cast_lt.1 hj)).symm⟩)
  have hpz : ∀ k, n < k → k < m → (⟨w₁, (m : ℕ∞)⟩ : RudinTree) ∈ κ (U (z k) 0) :=
    fun k hnk hkm => hG (z k) 0 (Or.inr ⟨k, (hz k hnk).2.2, Nat.cast_lt.2 hkm,
      fun j hj => ((hz k hnk).1 j hj).symm, (hz k hnk).2.1⟩)
  -- hence in the value of `κ` at a finite intersection of them
  have hfin : ∀ l, ∃ V : Set ↥{p : RudinTree | p.height = ⊤}, IsOpen V ∧
      (⟨w₁, (m : ℕ∞)⟩ : RudinTree) ∈ κ V ∧ (∀ q ∈ V, ∀ i, q.val ∈ nbhd n (ys i)) ∧
      ∀ q ∈ V, ∀ k, n < k → k < l → k < m → q.val ∈ nbhd 0 (z k) := by
    intro l
    induction l with
    | zero =>
      refine ⟨U (ys 0) n ∩ U (ys 1) n ∩ U (ys 2) n,
        ((hU _ _).inter (hU _ _)).inter (hU _ _), ?_, ?_, fun _ _ k _ hk => absurd hk (by omega)⟩
      · rw [hκi _ _ ((hU _ _).inter (hU _ _)) (hU _ _), hκi _ _ (hU _ _) (hU _ _)]
        exact ⟨⟨hpy 0, hpy 1⟩, hpy 2⟩
      · intro q hq i
        fin_cases i
        · exact hq.1.1
        · exact hq.1.2
        · exact hq.2
    | succ l ih =>
      obtain ⟨V, hVo, hpV, hVy, hVz⟩ := ih
      by_cases hl : n < l ∧ l < m
      · refine ⟨V ∩ U (z l) 0, hVo.inter (hU _ _), ?_, fun q hq => hVy q hq.1, ?_⟩
        · rw [hκi _ _ hVo (hU _ _)]
          exact ⟨hpV, hpz l hl.1 hl.2⟩
        · intro q hq k hnk hkl hkm
          rcases Nat.lt_succ_iff_lt_or_eq.1 hkl with h | rfl
          · exact hVz q hq.1 k hnk h hkm
          · exact hq.2
      · refine ⟨V, hVo, hpV, hVy, fun q hq k hnk hkl hkm => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hkl with h | rfl
        · exact hVz q hq k hnk h hkm
        · exact absurd ⟨hnk, hkm⟩ hl
  obtain ⟨V, hVo, hpV, hVy, hVz⟩ := hfin m
  -- but that intersection is empty
  have hVe : V = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun q hq => ?_
    obtain ⟨⟨x, h⟩, hqF⟩ := q
    have hh : h = ⊤ := hqF
    subst hh
    have hxy : ∀ i, (⟨x, ⊤⟩ : RudinTree) ∈ nbhd n (ys i) := hVy _ hq
    have hxz : ∀ k, n < k → k < m → (⟨x, ⊤⟩ : RudinTree) ∈ nbhd 0 (z k) := fun k hnk hkm =>
      hVz _ hq k hnk hkm hkm
    by_cases hxw : ∀ j < m, x j = w₁ j
    · refine top_notMem_nbhd_zero (hysw (x m + 1 + 1)) hxw ?_
        (nbhd_anti (Nat.zero_le n) _ (hxy (x m + 1 + 1)))
      rw [hysm]
      exact fin_three_eq_add_three _
    · push Not at hxw
      have hex : ∃ k, k < m ∧ x k ≠ w₁ k := hxw
      classical
      have hkm : Nat.find hex < m := (Nat.find_spec hex).1
      have hne : x (Nat.find hex) ≠ w₁ (Nat.find hex) := (Nat.find_spec hex).2
      have hmin : ∀ j < Nat.find hex, x j = w₁ j := fun j hj =>
        not_not.1 fun hjne => Nat.find_min hex hj ⟨hj.trans hkm, hjne⟩
      have hnk : n < Nat.find hex := by
        by_contra hle
        have h1 : x (Nat.find hex) = ys 0 (Nat.find hex) :=
          (lt_height_and_eq_of_mem_nbhd (hxy 0)).2 _ (not_lt.1 hle)
        exact hne (h1.trans (hysw 0 _ hkm))
      rcases fin_three_eq_add_one_or _ _ hne with h1 | h1
      · refine top_notMem_nbhd_zero (fun j hj => hysw 0 j (hj.trans hkm)) hmin ?_
          (nbhd_anti (Nat.zero_le n) _ (hxy 0))
        rw [hysw 0 _ hkm]
        exact h1
      · refine top_notMem_nbhd_zero (hz _ hnk).1 hmin ?_ (hxz _ hnk hkm)
        rw [(hz _ hnk).2.1, h1]
        exact fin_three_eq_add_three _
  rw [hVe, hκe] at hpV
  exact hpV

end RudinTree

/-- **TBE-OP-0300** (van Douwen's `K₀` problem for monotonically normal spaces) has a negative
answer: Rudin's space is monotonically normal and not a `K₀`-space. -/
theorem not_vanDouwenMonotonicallyNormalIsKZero :
    ¬ Opit1GeneralContinuaAlgCp.VanDouwenMonotonicallyNormalIsKZero := fun h =>
  RudinTree.not_isKZeroSpace
    (h TbeOp0218.RudinTree TbeOp0218.RudinTree.isMonotonicallyNormal)

end TopologyByExample.OpenProblems.Solutions.TbeOp0300
