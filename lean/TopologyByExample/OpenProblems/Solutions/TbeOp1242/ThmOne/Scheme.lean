/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.Defs

/-!
# The tree of discs in the proof of Charalambous's Theorem 1

In the proof of Theorem 1 of M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*,
Fund. Math. 192 (2006) 67–76 (pp. 72–73), points `d t` of a proper continuum `K` and discs around
them are attached to the finite tuples `t` of natural numbers, the children `d (n :: t)` of
`d t` lying in the annuli `ann a (d t) (m + n)` around `d t`. We encode tuples as lists, the
extension of `t` by `n` being `n :: t`, and record the properties used later in the structure
`DiscTree`. From them we derive:

* a general decomposition lemma for closures of unions over a tree (`treeCl_eq`): if the pieces
  attached to the descendants of `u` lie in nested closed sets `B` which accumulate only at the
  piece `R u`, then the closure over the descendants of `u` is `R u` together with the closures
  over the children;
* the set `E = closure (range d)`: the pieces `Ebar t` over the descendants of `t` are the traces
  of `E` on the discs (`Ebar_eq_inter_closedBall`), so `E` is compact, zero-dimensional, lies in
  `K` and misses the avoided set `C`;
* the nested intervals `[l t, r t]` of length `2 ^ (-|t|)` (the paper's `I_x`), the sets `F t`
  (the paper's `F_x`), and the closure `Fstar` of the union of the segments `{d t} × [l t, r t]`
  and of the horizontal pieces `F t × {mid t}`; over points outside `range d` the fibres of
  `Fstar` have at most one point (`Fstar_fibre_unique`).

The paper proves that its set `F` is closed by a three-case sequence argument and then reads off
the fibres; we instead take the closure `Fstar` and compute its fibres by descending the tree.
The paper's binary scheme `E_t` (used to show that `E` is a Cantor set) is replaced by the clopen
traces of `E` on the discs, which suffice for zero-dimensionality.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-! ### Closed unions accumulating at a closed set -/

section ClosedUnion

variable {X : Type*} [TopologicalSpace X] [RegularSpace X]

/-- In a regular space, the union of a closed set `L` and of a sequence of closed sets which
eventually enter every neighbourhood of `L` is closed. -/
theorem isClosed_union_iUnion_of_eventually {L : Set X} {S : ℕ → Set X} (hL : IsClosed L)
    (hS : ∀ n, IsClosed (S n))
    (hev : ∀ U : Set X, IsOpen U → L ⊆ U → ∀ᶠ n in atTop, S n ⊆ U) :
    IsClosed (L ∪ ⋃ n, S n) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro z hz
  simp only [mem_compl_iff, mem_union, mem_iUnion, not_or, not_exists] at hz
  obtain ⟨U₁, hU₁, V, hV, hUV⟩ := Filter.disjoint_iff.1 (RegularSpace.regular hL hz.1)
  obtain ⟨U, hUo, hLU, hUU₁⟩ := mem_nhdsSet_iff_exists.1 hU₁
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hev U hUo hLU)
  have hfin : (⋂ n ∈ Finset.range N, (S n)ᶜ) ∈ 𝓝 z := by
    rw [Finset.iInter_mem_sets]
    intro n _
    exact (hS n).isOpen_compl.mem_nhds (hz.2 n)
  filter_upwards [hV, hfin] with w hwV hwS
  simp only [mem_compl_iff, mem_union, mem_iUnion, not_or, not_exists]
  refine ⟨fun hwL => Set.disjoint_left.1 hUV (hUU₁ (hLU hwL)) hwV, fun n hn => ?_⟩
  by_cases hnN : n < N
  · exact (mem_iInter₂.1 hwS n (Finset.mem_range.2 hnN)) hn
  · exact Set.disjoint_left.1 hUV (hUU₁ (hN n (not_lt.1 hnN) hn)) hwV

end ClosedUnion

/-! ### Closures over a tree -/

section TreeClosure

variable {X : Type*} [TopologicalSpace X]

/-- The closure of the union of the pieces `R v` over the descendants `v` of `u` (the lists
ending with `u`). -/
def treeCl (R : List ℕ → Set X) (u : List ℕ) : Set X :=
  closure (⋃ v : List ℕ, R (v ++ u))

/-- Closures over a tree are closed. -/
theorem isClosed_treeCl (R : List ℕ → Set X) (u : List ℕ) : IsClosed (treeCl R u) :=
  isClosed_closure

/-- Each piece attached to a descendant lies in the closure over the tree. -/
theorem subset_treeCl (R : List ℕ → Set X) (v u : List ℕ) : R (v ++ u) ⊆ treeCl R u :=
  (subset_iUnion (fun v => R (v ++ u)) v).trans subset_closure

/-- The closure over a child lies in the closure over its parent. -/
theorem treeCl_cons_subset (R : List ℕ → Set X) (n : ℕ) (u : List ℕ) :
    treeCl R (n :: u) ⊆ treeCl R u := by
  refine closure_mono (iUnion_subset fun v => ?_)
  have : v ++ n :: u = (v ++ [n]) ++ u := by simp
  rw [this]
  exact subset_iUnion (fun v => R (v ++ u)) _

/-- The closure over a descendant lies in the closure over its ancestor. -/
theorem treeCl_append_subset (R : List ℕ → Set X) (v u : List ℕ) :
    treeCl R (v ++ u) ⊆ treeCl R u := by
  induction v with
  | nil => simp
  | cons n v ih => exact (treeCl_cons_subset R n (v ++ u)).trans ih

omit [TopologicalSpace X] in
/-- Nested bounds propagate to all descendants. -/
theorem bound_append_subset {B : List ℕ → Set X} (hBB : ∀ u n, B (n :: u) ⊆ B u)
    (v u : List ℕ) : B (v ++ u) ⊆ B u := by
  induction v with
  | nil => simp
  | cons n v ih => exact (hBB (v ++ u) n).trans ih

/-- The closure over the descendants of `u` lies in a closed bound `B u` when the bounds are
nested and contain the pieces. -/
theorem treeCl_subset {R B : List ℕ → Set X} (hB : ∀ u, IsClosed (B u))
    (hRB : ∀ u, R u ⊆ B u) (hBB : ∀ u n, B (n :: u) ⊆ B u) (u : List ℕ) :
    treeCl R u ⊆ B u :=
  closure_minimal (iUnion_subset fun v => (hRB _).trans (bound_append_subset hBB v u)) (hB u)

/-- The decomposition of a closure over a tree: the closure over the descendants of `u` is the
piece `R u` together with the closures over the children of `u`, provided the bounds of the
children eventually enter every neighbourhood of `R u`. -/
theorem treeCl_eq [RegularSpace X] {R B : List ℕ → Set X} (hR : ∀ u, IsClosed (R u))
    (hB : ∀ u, IsClosed (B u)) (hRB : ∀ u, R u ⊆ B u) (hBB : ∀ u n, B (n :: u) ⊆ B u)
    (hev : ∀ u (U : Set X), IsOpen U → R u ⊆ U → ∀ᶠ n in atTop, B (n :: u) ⊆ U)
    (u : List ℕ) : treeCl R u = R u ∪ ⋃ n, treeCl R (n :: u) := by
  refine Subset.antisymm ?_ (union_subset (by simpa using subset_treeCl R [] u)
    (iUnion_subset fun n => treeCl_cons_subset R n u))
  refine closure_minimal (iUnion_subset fun v => ?_) ?_
  · rcases List.eq_nil_or_concat v with rfl | ⟨v', n, rfl⟩
    · exact subset_union_left
    · refine Subset.trans ?_ ((subset_iUnion (fun n => treeCl R (n :: u)) n).trans
        subset_union_right)
      have : v'.concat n ++ u = v' ++ n :: u := by simp
      rw [this]
      exact subset_treeCl R v' (n :: u)
  · refine isClosed_union_iUnion_of_eventually (hR u) (fun n => isClosed_treeCl R _) ?_
    intro U hU hRU
    filter_upwards [hev u U hU hRU] with n hn
    exact (treeCl_subset hB hRB hBB _).trans hn

end TreeClosure

/-! ### Annuli -/

section Annuli

variable {a : ℕ → ℕ}

/-- The annulus `ann a x k` lies in the ball of radius `1 / a k` around `x`. -/
theorem ann_subset_ball (x : ℂ) (k : ℕ) : ann a x k ⊆ ball x (1 / (a k : ℝ)) :=
  fun _ hz => hz.2

/-- The centre of an annulus does not lie in it. -/
theorem center_notMem_ann (x : ℂ) (k : ℕ) : x ∉ ann a x k := by
  intro h
  have h1 := h.1
  rw [dist_self] at h1
  have : (0 : ℝ) < 1 / ((a k : ℝ) + 1) := by positivity
  linarith

/-- The outer radii of the annuli decrease. -/
theorem one_div_a_anti (ha : StrictMono a) {j k : ℕ} (hjk : j ≤ k) (hj : 1 ≤ a j) :
    1 / (a k : ℝ) ≤ 1 / (a j : ℝ) := by
  have h1 : (1 : ℝ) ≤ a j := by exact_mod_cast hj
  have h2 : (a j : ℝ) ≤ a k := by exact_mod_cast ha.monotone hjk
  exact one_div_le_one_div_of_le (by linarith) h2

/-- All terms of an annulus system are positive. -/
theorem one_le_a (ha : StrictMono a) (ha0 : 1 ≤ a 0) (k : ℕ) : 1 ≤ a k :=
  ha0.trans (ha.monotone (Nat.zero_le k))

/-- Distinct annuli of an annulus system around the same point are disjoint. -/
theorem disjoint_ann (ha : StrictMono a) (x : ℂ) {j k : ℕ} (hjk : j ≠ k) :
    Disjoint (ann a x j) (ann a x k) := by
  wlog h : j < k generalizing j k
  · exact (this hjk.symm (lt_of_le_of_ne (not_lt.1 h) hjk.symm)).symm
  rw [Set.disjoint_left]
  intro z hzj hzk
  have h1 : a j + 1 ≤ a k := ha h
  have h2 : ((a j : ℝ) + 1) ≤ a k := by exact_mod_cast h1
  have h3 : (0 : ℝ) < a j + 1 := by positivity
  have h4 : 1 / (a k : ℝ) ≤ 1 / ((a j : ℝ) + 1) := one_div_le_one_div_of_le h3 h2
  have := hzj.1
  have := hzk.2
  linarith

/-- The radii of the annuli of an annulus system tend to `0`. -/
theorem tendsto_one_div_a (ha : StrictMono a) :
    Tendsto (fun k => 1 / (a k : ℝ)) atTop (𝓝 0) := by
  have h1 : Tendsto (fun k => (a k : ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp ha.tendsto_atTop
  simpa [one_div, Function.comp_def] using tendsto_inv_atTop_zero.comp h1

end Annuli

/-! ### Nested intervals -/

/-- The left endpoint of the interval `I t` (the paper's `l_x`): the root has `[0, 1]`, and the
child `n :: t` gets the upper half of `I t` for even `n` and the lower half for odd `n`. -/
def lft : List ℕ → ℝ
  | [] => 0
  | n :: t => if Even n then lft t + (1 / 2 : ℝ) ^ (t.length + 1) else lft t

/-- The right endpoint of `I t`, which has length `2 ^ (-|t|)`. -/
def rgt (t : List ℕ) : ℝ := lft t + (1 / 2 : ℝ) ^ t.length

/-- The midpoint of `I t`. -/
def mid (t : List ℕ) : ℝ := lft t + (1 / 2 : ℝ) ^ (t.length + 1)

/-- The interval `I t` has length `2 ^ (-|t|)`. -/
theorem rgt_sub_lft (t : List ℕ) : rgt t - lft t = (1 / 2 : ℝ) ^ t.length := by
  simp [rgt]

/-- Halving a power of `1 / 2`. -/
theorem pow_succ_half (k : ℕ) : (1 / 2 : ℝ) ^ (k + 1) = (1 / 2 : ℝ) ^ k / 2 := by
  rw [pow_succ]; ring

/-- The left endpoint lies below the midpoint. -/
theorem lft_lt_mid (t : List ℕ) : lft t < mid t := by
  simp only [mid]; linarith [pow_pos (show (0 : ℝ) < 1 / 2 by norm_num) (t.length + 1)]

/-- The midpoint lies below the right endpoint. -/
theorem mid_lt_rgt (t : List ℕ) : mid t < rgt t := by
  simp only [mid, rgt]
  rw [pow_succ_half]
  linarith [pow_pos (show (0 : ℝ) < 1 / 2 by norm_num) t.length]

/-- The left endpoint lies below the midpoint. -/
theorem lft_le_mid (t : List ℕ) : lft t ≤ mid t := (lft_lt_mid t).le

/-- The midpoint lies below the right endpoint. -/
theorem mid_le_rgt (t : List ℕ) : mid t ≤ rgt t := (mid_lt_rgt t).le

/-- An even child carries the upper half: its left endpoint is the midpoint. -/
theorem lft_cons_even {n : ℕ} (hn : Even n) (t : List ℕ) : lft (n :: t) = mid t := by
  simp [lft, hn, mid]

/-- An even child carries the upper half: same right endpoint. -/
theorem rgt_cons_even {n : ℕ} (hn : Even n) (t : List ℕ) : rgt (n :: t) = rgt t := by
  simp only [rgt, lft, hn, ite_true, List.length_cons]
  rw [pow_succ_half]; ring

/-- An odd child carries the lower half: same left endpoint. -/
theorem lft_cons_odd {n : ℕ} (hn : ¬ Even n) (t : List ℕ) : lft (n :: t) = lft t := by
  simp [lft, hn]

/-- An odd child carries the lower half: its right endpoint is the midpoint. -/
theorem rgt_cons_odd {n : ℕ} (hn : ¬ Even n) (t : List ℕ) : rgt (n :: t) = mid t := by
  simp [rgt, lft, hn, mid]

/-- The interval of a child lies in the interval of its parent. -/
theorem Icc_cons_subset (t : List ℕ) (n : ℕ) :
    Icc (lft (n :: t)) (rgt (n :: t)) ⊆ Icc (lft t) (rgt t) := by
  by_cases hn : Even n
  · rw [lft_cons_even hn, rgt_cons_even hn]
    exact Icc_subset_Icc_left (lft_le_mid t)
  · rw [lft_cons_odd hn, rgt_cons_odd hn]
    exact Icc_subset_Icc_right (mid_le_rgt t)

/-- All intervals lie in `[0, 1]`. -/
theorem Icc_subset_unit (t : List ℕ) : Icc (lft t) (rgt t) ⊆ Icc 0 1 := by
  induction t with
  | nil => simp [lft, rgt]
  | cons n t ih => exact (Icc_cons_subset t n).trans ih

/-! ### Trees of discs -/

/-- The data of the tree of discs in the proof of Charalambous's Theorem 1: points `d t ∈ K ∩ P`
with radii `ρ t ≤ 2 ^ (-|t|)`, the closed disc of each child `n :: t` lying in the annulus
`ann a (d t) (off t + n)`, these annuli lying in the disc of radius `ρ t / 2` around `d t`, the
children's discs missing the rational circle through `d t` when `d t ∉ Q`, and every point of
`C` avoided by all discs of sufficiently high level. -/
structure DiscTree (K C : Set ℂ) (a : ℕ → ℕ) where
  /-- The points of the tree. -/
  d : List ℕ → ℂ
  /-- The radii of the discs. -/
  ρ : List ℕ → ℝ
  /-- The offsets `m(x)` of the annuli. -/
  off : List ℕ → ℕ
  a_mono : StrictMono a
  a_pos : 1 ≤ a 0
  ρ_pos : ∀ t, 0 < ρ t
  ρ_le : ∀ t, ρ t ≤ (1 / 2 : ℝ) ^ t.length
  d_mem : ∀ t, d t ∈ K ∩ P
  child_ann : ∀ t n, closedBall (d (n :: t)) (ρ (n :: t)) ⊆ ann a (d t) (off t + n)
  ann_small : ∀ t, 1 / (a (off t) : ℝ) < ρ t / 2
  child_circle : ∀ t n, d t ∉ Q → ∀ c, d t ∈ ratCircle c →
    Disjoint (closedBall (d (n :: t)) (ρ (n :: t))) (ratCircle c)
  avoid : ∀ z ∈ C, ∃ k, ∀ t : List ℕ, k ≤ t.length → z ∉ closedBall (d t) (ρ t)

namespace DiscTree

variable {K C : Set ℂ} {a : ℕ → ℕ} (T : DiscTree K C a)

/-! #### The children's discs -/

/-- A child's closed disc lies in the half-radius disc of its parent. -/
theorem child_subset_ball_half (t : List ℕ) (n : ℕ) :
    closedBall (T.d (n :: t)) (T.ρ (n :: t)) ⊆ ball (T.d t) (T.ρ t / 2) := by
  refine (T.child_ann t n).trans ((ann_subset_ball _ _).trans (ball_subset_ball ?_))
  exact (one_div_a_anti T.a_mono (Nat.le_add_right _ _)
    (one_le_a T.a_mono T.a_pos _)).trans (T.ann_small t).le

/-- A child's closed disc misses the parent point. -/
theorem center_notMem_child (t : List ℕ) (n : ℕ) :
    T.d t ∉ closedBall (T.d (n :: t)) (T.ρ (n :: t)) :=
  fun h => center_notMem_ann _ _ (T.child_ann t n h)

/-- Distinct children have disjoint closed discs. -/
theorem disjoint_child (t : List ℕ) {n n' : ℕ} (h : n ≠ n') :
    Disjoint (closedBall (T.d (n :: t)) (T.ρ (n :: t)))
      (closedBall (T.d (n' :: t)) (T.ρ (n' :: t))) :=
  ((disjoint_ann T.a_mono _ (by omega)).mono (T.child_ann t n) (T.child_ann t n'))

/-- The children's discs converge to the parent point. -/
theorem eventually_child_subset (t : List ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in atTop, closedBall (T.d (n :: t)) (T.ρ (n :: t)) ⊆ ball (T.d t) ε := by
  have h1 : Tendsto (fun n => 1 / (a (T.off t + n) : ℝ)) atTop (𝓝 0) :=
    (tendsto_one_div_a T.a_mono).comp
      (tendsto_atTop_atTop.2 fun b => ⟨b, fun n hn => by omega⟩)
  filter_upwards [h1.eventually (gt_mem_nhds hε)] with n hn
  exact (T.child_ann t n).trans ((ann_subset_ball _ _).trans (ball_subset_ball hn.le))

/-- The children's discs eventually enter every neighbourhood of the parent point. -/
theorem eventually_child_subset_open (t : List ℕ) {U : Set ℂ} (hU : IsOpen U)
    (ht : T.d t ∈ U) : ∀ᶠ n in atTop, closedBall (T.d (n :: t)) (T.ρ (n :: t)) ⊆ U := by
  obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.1 hU _ ht
  filter_upwards [T.eventually_child_subset t hε] with n hn
  exact hn.trans hεU

/-- The half-radius closed discs are nested. -/
theorem closedBall_half_subset (t : List ℕ) (n : ℕ) :
    closedBall (T.d (n :: t)) (T.ρ (n :: t) / 2) ⊆ closedBall (T.d t) (T.ρ t / 2) :=
  (closedBall_subset_closedBall (by linarith [T.ρ_pos (n :: t)])).trans
    ((T.child_subset_ball_half t n).trans ball_subset_closedBall)

/-! #### The set `E` -/

/-- The closure of the points of the tree descending from `u`. -/
def Ebar (u : List ℕ) : Set ℂ := treeCl (fun t => {T.d t}) u

/-- The paper's Cantor set `E`, the closure of the points of the tree. -/
def E : Set ℂ := closure (range T.d)

/-- `E` is the closure over the whole tree. -/
theorem E_eq_Ebar_nil : T.E = T.Ebar [] := by
  simp [E, Ebar, treeCl, range]

/-- The sets `Ebar u` are closed. -/
theorem isClosed_Ebar (u : List ℕ) : IsClosed (T.Ebar u) := isClosed_treeCl _ _

/-- The descendants of `u` lie in `Ebar u`. -/
theorem d_mem_Ebar (v u : List ℕ) : T.d (v ++ u) ∈ T.Ebar u :=
  subset_treeCl (fun t => {T.d t}) v u rfl

/-- `Ebar u` lies in the half-radius closed disc of `u`. -/
theorem Ebar_subset_closedBall (u : List ℕ) : T.Ebar u ⊆ closedBall (T.d u) (T.ρ u / 2) :=
  treeCl_subset (B := fun u => closedBall (T.d u) (T.ρ u / 2)) (fun _ => isClosed_closedBall)
    (fun w => singleton_subset_iff.2 (mem_closedBall_self (half_pos (T.ρ_pos w)).le))
    T.closedBall_half_subset u

/-- `Ebar u` is `d u` together with the `Ebar` of the children. -/
theorem Ebar_eq (u : List ℕ) : T.Ebar u = {T.d u} ∪ ⋃ n, T.Ebar (n :: u) :=
  treeCl_eq (B := fun u => closedBall (T.d u) (T.ρ u / 2)) (fun _ => isClosed_singleton)
    (fun _ => isClosed_closedBall)
    (fun w => singleton_subset_iff.2 (mem_closedBall_self (half_pos (T.ρ_pos w)).le))
    T.closedBall_half_subset
    (fun w U hU hRU => by
      filter_upwards [T.eventually_child_subset_open w hU (hRU rfl)] with n hn
      exact (closedBall_subset_closedBall (half_le_self (T.ρ_pos (n :: w)).le)).trans hn) u

/-- `Ebar` of a child lies in `Ebar` of the parent. -/
theorem Ebar_cons_subset (n : ℕ) (u : List ℕ) : T.Ebar (n :: u) ⊆ T.Ebar u :=
  treeCl_cons_subset _ n u

/-- Each `Ebar u` lies in `E`. -/
theorem Ebar_subset_E (u : List ℕ) : T.Ebar u ⊆ T.E := by
  rw [E_eq_Ebar_nil]
  have := treeCl_append_subset (fun t => ({T.d t} : Set ℂ)) u []
  rw [List.append_nil] at this
  exact this

/-- `Ebar` of a child lies in the open disc of the child. -/
theorem Ebar_cons_subset_ball (n : ℕ) (u : List ℕ) :
    T.Ebar (n :: u) ⊆ ball (T.d (n :: u)) (T.ρ (n :: u)) :=
  (T.Ebar_subset_closedBall _).trans (closedBall_subset_ball (by linarith [T.ρ_pos (n :: u)]))

/-- `Ebar u` lies in the open disc of `u`. -/
theorem Ebar_subset_ball (u : List ℕ) : T.Ebar u ⊆ ball (T.d u) (T.ρ u) :=
  (T.Ebar_subset_closedBall _).trans (closedBall_subset_ball (by linarith [T.ρ_pos u]))

/-- The parent point is not in `Ebar` of a child. -/
theorem notMem_Ebar_cons (n : ℕ) (u : List ℕ) : T.d u ∉ T.Ebar (n :: u) :=
  fun h => T.center_notMem_child u n (ball_subset_closedBall (T.Ebar_cons_subset_ball n u h))

/-- `Ebar` of distinct children are disjoint. -/
theorem disjoint_Ebar_cons (u : List ℕ) {n n' : ℕ} (h : n ≠ n') :
    Disjoint (T.Ebar (n :: u)) (T.Ebar (n' :: u)) :=
  (T.disjoint_child u h).mono ((T.Ebar_cons_subset_ball n u).trans ball_subset_closedBall)
    ((T.Ebar_cons_subset_ball n' u).trans ball_subset_closedBall)

/-- The trace of `E` on the closed disc of `t` is `Ebar t`. -/
theorem E_inter_closedBall (t : List ℕ) : T.E ∩ closedBall (T.d t) (T.ρ t) ⊆ T.Ebar t := by
  induction t with
  | nil => exact fun z hz => T.E_eq_Ebar_nil ▸ hz.1
  | cons n t ih =>
    rintro z ⟨hzE, hzB⟩
    have hz' : z ∈ T.Ebar t :=
      ih ⟨hzE, closedBall_subset_closedBall (half_le_self (T.ρ_pos t).le)
        (ball_subset_closedBall (T.child_subset_ball_half t n hzB))⟩
    rw [Ebar_eq] at hz'
    rcases hz' with hz' | hz'
    · rw [mem_singleton_iff] at hz'
      subst hz'
      exact absurd hzB (T.center_notMem_child t n)
    · obtain ⟨k, hk⟩ := mem_iUnion.1 hz'
      by_cases hkn : k = n
      · subst hkn; exact hk
      · exact absurd hzB (Set.disjoint_left.1 (T.disjoint_child t hkn)
          (ball_subset_closedBall (T.Ebar_cons_subset_ball k t hk)))

/-- `Ebar t` is the trace of `E` on the open disc of `t`. -/
theorem Ebar_eq_inter_ball (t : List ℕ) : T.Ebar t = T.E ∩ ball (T.d t) (T.ρ t) :=
  Subset.antisymm (subset_inter (T.Ebar_subset_E t) (T.Ebar_subset_ball t))
    (fun _ hz => T.E_inter_closedBall t ⟨hz.1, ball_subset_closedBall hz.2⟩)

/-- If `d t` descends from `u` in the sense of `Ebar`, then `u` is a suffix of `t`. -/
theorem suffix_of_d_mem_Ebar (u : List ℕ) : ∀ t : List ℕ, T.d t ∈ T.Ebar u → ∃ v, t = v ++ u := by
  induction u with
  | nil => exact fun t _ => ⟨t, by simp⟩
  | cons k u ih =>
    intro t h
    obtain ⟨v, rfl⟩ := ih t (T.Ebar_cons_subset k u h)
    rcases List.eq_nil_or_concat v with rfl | ⟨v', j, rfl⟩
    · exact absurd h (T.notMem_Ebar_cons k u)
    · have hj : T.d (v' ++ j :: u) ∈ T.Ebar (j :: u) := T.d_mem_Ebar v' (j :: u)
      have heq : v'.concat j ++ u = v' ++ j :: u := by simp
      rw [heq] at h ⊢
      by_cases hjk : j = k
      · subst hjk; exact ⟨v', rfl⟩
      · exact absurd h (Set.disjoint_left.1 (T.disjoint_Ebar_cons u hjk) hj)

/-- Distinct tuples give distinct points. -/
theorem d_injective : Function.Injective T.d := by
  intro t u h
  obtain ⟨v, hv⟩ := T.suffix_of_d_mem_Ebar u t (h ▸ T.d_mem_Ebar [] u)
  obtain ⟨w, hw⟩ := T.suffix_of_d_mem_Ebar t u (h ▸ T.d_mem_Ebar [] t)
  have hl := congrArg List.length hv
  have hl' := congrArg List.length hw
  simp only [List.length_append] at hl hl'
  have : v = [] := List.eq_nil_of_length_eq_zero (by omega)
  simpa [this] using hv

/-- A point of `E` which is not a point of the tree lies in some `Ebar u` of every level. -/
theorem exists_level (z : ℂ) (hz : z ∈ T.E) (hzd : z ∉ range T.d) :
    ∀ k, ∃ u : List ℕ, u.length = k ∧ z ∈ T.Ebar u := by
  intro k
  induction k with
  | zero => exact ⟨[], rfl, T.E_eq_Ebar_nil ▸ hz⟩
  | succ k ih =>
    obtain ⟨u, hu, hzu⟩ := ih
    rw [Ebar_eq] at hzu
    rcases hzu with h | h
    · exact absurd ⟨u, (mem_singleton_iff.1 h).symm⟩ hzd
    · obtain ⟨n, hn⟩ := mem_iUnion.1 h
      exact ⟨n :: u, by simp [hu], hn⟩

/-- The points of the tree lie in `E`. -/
theorem range_d_subset_E : range T.d ⊆ T.E := subset_closure

/-- `E` lies in `K` when `K` is closed. -/
theorem E_subset (hK : IsClosed K) : T.E ⊆ K :=
  closure_minimal (range_subset_iff.2 fun t => (T.d_mem t).1) hK

/-- `E` is compact. -/
theorem isCompact_E : IsCompact T.E := by
  refine Metric.isCompact_of_isClosed_isBounded isClosed_closure ?_
  rw [E_eq_Ebar_nil]
  exact isBounded_closedBall.subset (T.Ebar_subset_closedBall [])

/-- `E` misses `C`. -/
theorem disjoint_E (hCP : Disjoint C P) : Disjoint T.E C := by
  rw [Set.disjoint_left]
  intro z hzE hzC
  have hzd : z ∉ range T.d := by
    rintro ⟨t, rfl⟩
    exact Set.disjoint_left.1 hCP hzC (T.d_mem t).2
  obtain ⟨k, hk⟩ := T.avoid z hzC
  obtain ⟨u, hu, hzu⟩ := T.exists_level z hzE hzd k
  exact hk u hu.ge ((closedBall_subset_closedBall (by linarith [T.ρ_pos u]))
    (T.Ebar_subset_closedBall u hzu))

/-- `Ebar u` is clopen in `E`. -/
theorem isClopen_preimage_Ebar (u : List ℕ) :
    IsClopen (((↑) : T.E → ℂ) ⁻¹' T.Ebar u) := by
  refine ⟨(T.isClosed_Ebar u).preimage continuous_subtypeVal, ?_⟩
  have : ((↑) : T.E → ℂ) ⁻¹' T.Ebar u = ((↑) : T.E → ℂ) ⁻¹' ball (T.d u) (T.ρ u) := by
    ext x
    simp only [mem_preimage, Ebar_eq_inter_ball, mem_inter_iff, x.property, true_and]
  rw [this]
  exact isOpen_ball.preimage continuous_subtypeVal

/-- `E` is zero-dimensional. -/
theorem zeroDimensionalSpace_E : ZeroDimensionalSpace T.E := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h.isOpen) ?_
  intro x U hxU hU
  obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.1 hU x hxU
  by_cases hx : (x : ℂ) ∈ range T.d
  · obtain ⟨u, hu⟩ := hx
    obtain ⟨N, hN⟩ := eventually_atTop.1 (T.eventually_child_subset u hε)
    refine ⟨((↑) : T.E → ℂ) ⁻¹' T.Ebar u \ ⋃ n ∈ Finset.range N,
      ((↑) : T.E → ℂ) ⁻¹' T.Ebar (n :: u), ?_, ?_, ?_⟩
    · exact (T.isClopen_preimage_Ebar u).diff
        (isClopen_biUnion_finset fun n _ => T.isClopen_preimage_Ebar (n :: u))
    · refine ⟨by simpa [hu] using T.d_mem_Ebar [] u, ?_⟩
      simp only [mem_iUnion, mem_preimage, not_exists]
      intro n _ h
      exact T.notMem_Ebar_cons n u (hu ▸ h)
    · rintro y ⟨hy1, hy2⟩
      apply hεU
      simp only [mem_iUnion, mem_preimage, not_exists] at hy2
      rw [mem_preimage, Ebar_eq] at hy1
      rw [mem_ball, Subtype.dist_eq, ← hu]
      rcases hy1 with h | h
      · rw [mem_singleton_iff.1 h, dist_self]; exact hε
      · obtain ⟨n, hn⟩ := mem_iUnion.1 h
        have hnN : N ≤ n := by
          by_contra hlt
          exact hy2 n (Finset.mem_range.2 (not_le.1 hlt)) hn
        exact hN n hnN (ball_subset_closedBall (T.Ebar_cons_subset_ball n u hn))
  · obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
    obtain ⟨u, hu, hxu⟩ := T.exists_level x x.property hx k
    refine ⟨((↑) : T.E → ℂ) ⁻¹' T.Ebar u, T.isClopen_preimage_Ebar u, hxu, ?_⟩
    intro y hy
    apply hεU
    have h1 := T.Ebar_subset_closedBall u hy
    have h2 := T.Ebar_subset_closedBall u hxu
    rw [mem_closedBall] at h1 h2
    have h3 := T.ρ_le u
    rw [hu] at h3
    rw [mem_ball, Subtype.dist_eq]
    calc dist (y : ℂ) x ≤ dist (y : ℂ) (T.d u) + dist (x : ℂ) (T.d u) :=
          dist_triangle_right _ _ _
      _ ≤ T.ρ u := by linarith
      _ < ε := lt_of_le_of_lt h3 hk

/-! #### The sets `F t` and the closure `Fstar` -/

/-- The paper's `F_x` for `x = d t`: the closed disc of radius `ρ t / 2` around `d t` minus the
open discs of the children. -/
def F (t : List ℕ) : Set ℂ :=
  closedBall (T.d t) (T.ρ t / 2) \ ⋃ n, ball (T.d (n :: t)) (T.ρ (n :: t))

/-- The sets `F t` are closed. -/
theorem isClosed_F (t : List ℕ) : IsClosed (T.F t) :=
  isClosed_closedBall.sdiff (isOpen_iUnion fun _ => isOpen_ball)

/-- `d t` lies in `F t`. -/
theorem d_mem_F (t : List ℕ) : T.d t ∈ T.F t := by
  refine ⟨mem_closedBall_self (half_pos (T.ρ_pos t)).le, ?_⟩
  simp only [mem_iUnion, not_exists]
  exact fun n h => T.center_notMem_child t n (ball_subset_closedBall h)

/-- `F t` misses the open discs of the children of `t`. -/
theorem notMem_ball_child_of_mem_F {t : List ℕ} {z : ℂ} (hz : z ∈ T.F t) (n : ℕ) :
    z ∉ ball (T.d (n :: t)) (T.ρ (n :: t)) := fun h => hz.2 (mem_iUnion.2 ⟨n, h⟩)

/-- Near `d t`, the points outside all annuli around `d t` lie in `F t`. -/
theorem ball_diff_ann_subset_F (t : List ℕ) :
    ball (T.d t) (T.ρ t / 2) \ ⋃ n, ann a (T.d t) n ⊆ T.F t := by
  rintro z ⟨hz, hzA⟩
  refine ⟨ball_subset_closedBall hz, ?_⟩
  simp only [mem_iUnion, not_exists] at hzA ⊢
  exact fun n h => hzA _ (T.child_ann t n (ball_subset_closedBall h))

/-- Near `d t ∉ Q`, the rational circle through `d t` lies in `F t`. -/
theorem ratCircle_inter_ball_subset_F (t : List ℕ) (ht : T.d t ∉ Q) (c : RatCircleIdx)
    (hc : T.d t ∈ ratCircle c) : ratCircle c ∩ ball (T.d t) (T.ρ t / 2) ⊆ T.F t := by
  rintro z ⟨hzc, hz⟩
  refine ⟨ball_subset_closedBall hz, ?_⟩
  simp only [mem_iUnion, not_exists]
  exact fun n h => Set.disjoint_left.1 (T.child_circle t n ht c hc) (ball_subset_closedBall h) hzc

/-- The only point of the tree in `F t` is `d t`. -/
theorem eq_of_d_mem_F {t w : List ℕ} (h : T.d w ∈ T.F t) : w = t := by
  have hE : T.d w ∈ T.Ebar t := T.E_inter_closedBall t
    ⟨T.range_d_subset_E ⟨w, rfl⟩, closedBall_subset_closedBall (half_le_self (T.ρ_pos t).le) h.1⟩
  obtain ⟨v, rfl⟩ := T.suffix_of_d_mem_Ebar t w hE
  rcases List.eq_nil_or_concat v with rfl | ⟨v', n, rfl⟩
  · rfl
  · have heq : v'.concat n ++ t = v' ++ n :: t := by simp
    rw [heq] at h
    exact absurd (T.Ebar_cons_subset_ball n t (T.d_mem_Ebar v' (n :: t)))
      (T.notMem_ball_child_of_mem_F h n)

/-- The piece of `Fstar` attached to `t`: the vertical segment over `d t` and the horizontal
piece `F t × {mid t}`. -/
def Rf (t : List ℕ) : Set (ℂ × ℝ) := ({T.d t} ×ˢ Icc (lft t) (rgt t)) ∪ (T.F t ×ˢ {mid t})

/-- The closed bound of the pieces of `Fstar` descending from `t`. -/
def Bf (t : List ℕ) : Set (ℂ × ℝ) := closedBall (T.d t) (T.ρ t / 2) ×ˢ Icc (lft t) (rgt t)

/-- The pieces `Rf t` are closed. -/
theorem isClosed_Rf (t : List ℕ) : IsClosed (T.Rf t) :=
  (isClosed_singleton.prod isClosed_Icc).union ((T.isClosed_F t).prod isClosed_singleton)

/-- The bounds `Bf t` are closed. -/
theorem isClosed_Bf (t : List ℕ) : IsClosed (T.Bf t) := isClosed_closedBall.prod isClosed_Icc

/-- The segment over `d t` lies in `Bf t`. -/
theorem seg_subset_Bf (t : List ℕ) : {T.d t} ×ˢ Icc (lft t) (rgt t) ⊆ T.Bf t :=
  prod_mono (singleton_subset_iff.2 (mem_closedBall_self (half_pos (T.ρ_pos t)).le)) le_rfl

/-- The piece `Rf t` lies in `Bf t`. -/
theorem Rf_subset_Bf (t : List ℕ) : T.Rf t ⊆ T.Bf t :=
  union_subset (T.seg_subset_Bf t) (prod_mono (fun _ hz => hz.1)
    (singleton_subset_iff.2 ⟨lft_le_mid t, mid_le_rgt t⟩))

/-- The bounds `Bf` are nested. -/
theorem Bf_cons_subset (t : List ℕ) (n : ℕ) : T.Bf (n :: t) ⊆ T.Bf t :=
  prod_mono (T.closedBall_half_subset t n) (Icc_cons_subset t n)

/-- The bounds `Bf` lie over `[0, 1]`. -/
theorem Bf_subset (t : List ℕ) : T.Bf t ⊆ univ ×ˢ Icc 0 1 :=
  prod_mono (subset_univ _) (Icc_subset_unit t)

/-- The bounds of the children eventually enter every neighbourhood of the segment over the
parent. -/
theorem Bf_eventually (t : List ℕ) {U : Set (ℂ × ℝ)} (hU : IsOpen U)
    (h : {T.d t} ×ˢ Icc (lft t) (rgt t) ⊆ U) : ∀ᶠ n in atTop, T.Bf (n :: t) ⊆ U := by
  obtain ⟨u', v', hu', -, hdu, hIv, huv⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_Icc hU h
  filter_upwards [T.eventually_child_subset_open t hu' (hdu rfl)] with n hn
  exact (prod_mono ((closedBall_subset_closedBall (half_le_self (T.ρ_pos (n :: t)).le)).trans hn)
    ((Icc_cons_subset t n).trans hIv)).trans huv

/-- The closure of the pieces `Rf v` over the descendants `v` of `u`. -/
def FstarU (u : List ℕ) : Set (ℂ × ℝ) := treeCl T.Rf u

/-- The closed set `Fstar ⊆ ℂ × [0, 1]` (our version of the paper's `F`). -/
def Fstar : Set (ℂ × ℝ) := T.FstarU []

/-- The closure `T` of the union of the vertical segments (the paper's `T`). -/
def Tseg : Set (ℂ × ℝ) := treeCl (fun t => {T.d t} ×ˢ Icc (lft t) (rgt t)) []

/-- The decomposition of `FstarU u` along the children of `u`. -/
theorem FstarU_eq (u : List ℕ) : T.FstarU u = T.Rf u ∪ ⋃ n, T.FstarU (n :: u) :=
  treeCl_eq T.isClosed_Rf T.isClosed_Bf T.Rf_subset_Bf T.Bf_cons_subset
    (fun w _ hU hRU => T.Bf_eventually w hU (subset_union_left.trans hRU)) u

/-- `FstarU u` lies in `Bf u`. -/
theorem FstarU_subset_Bf (u : List ℕ) : T.FstarU u ⊆ T.Bf u :=
  treeCl_subset T.isClosed_Bf T.Rf_subset_Bf T.Bf_cons_subset u

/-- `Fstar` is closed. -/
theorem isClosed_Fstar : IsClosed T.Fstar := isClosed_treeCl _ _

/-- `Fstar` lies over `[0, 1]`. -/
theorem Fstar_subset : T.Fstar ⊆ univ ×ˢ Icc 0 1 :=
  (T.FstarU_subset_Bf []).trans (T.Bf_subset [])

/-- Each piece `Rf t` lies in `Fstar`. -/
theorem Rf_subset_Fstar (t : List ℕ) : T.Rf t ⊆ T.Fstar := by
  have := subset_treeCl T.Rf t []
  rw [List.append_nil] at this
  exact this

/-- The horizontal piece `F t × {mid t}` lies in `Fstar`. -/
theorem mem_Fstar_of_mem_F {t : List ℕ} {z : ℂ} (hz : z ∈ T.F t) : (z, mid t) ∈ T.Fstar :=
  T.Rf_subset_Fstar t (Or.inr ⟨hz, rfl⟩)

/-- `(d t, mid t)` lies in `Fstar`. -/
theorem d_mem_Fstar (t : List ℕ) : (T.d t, mid t) ∈ T.Fstar := T.mem_Fstar_of_mem_F (T.d_mem_F t)

/-- `Tseg` is closed. -/
theorem isClosed_Tseg : IsClosed T.Tseg := isClosed_treeCl _ _

/-- The segment over `d t` lies in `Tseg`. -/
theorem seg_subset_Tseg (t : List ℕ) : {T.d t} ×ˢ Icc (lft t) (rgt t) ⊆ T.Tseg := by
  have := subset_treeCl (fun t => {T.d t} ×ˢ Icc (lft t) (rgt t)) t []
  rw [List.append_nil] at this
  exact this

/-- `Tseg` lies in `Fstar`. -/
theorem Tseg_subset_Fstar : T.Tseg ⊆ T.Fstar :=
  closure_mono (iUnion_mono fun _ => subset_union_left)

/-- `Tseg` lies over `[0, 1]`. -/
theorem Tseg_subset : T.Tseg ⊆ univ ×ˢ Icc 0 1 := T.Tseg_subset_Fstar.trans T.Fstar_subset

/-- `Tseg` lies over `E`. -/
theorem fst_mem_E_of_mem_Tseg {p : ℂ × ℝ} (hp : p ∈ T.Tseg) : p.1 ∈ T.E := by
  refine closure_minimal (s := ⋃ v : List ℕ, {T.d (v ++ [])} ×ˢ Icc (lft (v ++ []))
    (rgt (v ++ []))) (t := Prod.fst ⁻¹' T.E) ?_ (isClosed_closure.preimage continuous_fst) hp
  refine iUnion_subset fun v => ?_
  rintro ⟨z, s⟩ ⟨hz, -⟩
  rw [mem_singleton_iff] at hz
  subst hz
  exact T.range_d_subset_E ⟨_, rfl⟩

/-- `FstarU` of a child lies over the open disc of the child. -/
theorem mem_ball_of_mem_FstarU_cons {u : List ℕ} {n : ℕ} {p : ℂ × ℝ}
    (hp : p ∈ T.FstarU (n :: u)) : p.1 ∈ ball (T.d (n :: u)) (T.ρ (n :: u)) :=
  closedBall_subset_ball (half_lt_self (T.ρ_pos (n :: u))) (T.FstarU_subset_Bf _ hp).1

/-- Over a point outside the tree, the fibre of `Fstar` has at most one point. -/
theorem Fstar_fibre_unique {z : ℂ} (hz : z ∉ range T.d) {s s' : ℝ} (hs : (z, s) ∈ T.Fstar)
    (hs' : (z, s') ∈ T.Fstar) : s = s' := by
  by_contra hne
  have hRf : ∀ {u : List ℕ} {x : ℝ}, (z, x) ∈ T.Rf u → z ∈ T.F u ∧ x = mid u := by
    intro u x h
    rcases h with ⟨h1, -⟩ | ⟨h1, h2⟩
    · exact absurd ⟨u, (mem_singleton_iff.1 h1).symm⟩ hz
    · exact ⟨h1, h2⟩
  have step : ∀ k, ∃ u : List ℕ, u.length = k ∧ (z, s) ∈ T.FstarU u ∧ (z, s') ∈ T.FstarU u := by
    intro k
    induction k with
    | zero => exact ⟨[], rfl, hs, hs'⟩
    | succ k ih =>
      obtain ⟨u, hu, h1, h2⟩ := ih
      rw [FstarU_eq] at h1 h2
      rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
      · exact absurd ((hRf h1).2.trans (hRf h2).2.symm) hne
      · obtain ⟨n, hn⟩ := mem_iUnion.1 h2
        exact absurd (T.mem_ball_of_mem_FstarU_cons hn)
          (T.notMem_ball_child_of_mem_F (hRf h1).1 n)
      · obtain ⟨n, hn⟩ := mem_iUnion.1 h1
        exact absurd (T.mem_ball_of_mem_FstarU_cons hn)
          (T.notMem_ball_child_of_mem_F (hRf h2).1 n)
      · obtain ⟨n, hn⟩ := mem_iUnion.1 h1
        obtain ⟨n', hn'⟩ := mem_iUnion.1 h2
        have hnn : n = n' := by
          by_contra hnn
          have e1 : z ∈ ball (T.d (n :: u)) (T.ρ (n :: u)) := T.mem_ball_of_mem_FstarU_cons hn
          have e2 : z ∈ ball (T.d (n' :: u)) (T.ρ (n' :: u)) :=
            T.mem_ball_of_mem_FstarU_cons hn'
          exact Set.disjoint_left.1 (T.disjoint_child u hnn)
            (ball_subset_closedBall e1) (ball_subset_closedBall e2)
        subst hnn
        exact ⟨n :: u, by simp [hu], hn, hn'⟩
  have hpos : 0 < |s - s'| := abs_pos.2 (sub_ne_zero.2 hne)
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hpos (show (1 / 2 : ℝ) < 1 by norm_num)
  obtain ⟨u, hu, h1, h2⟩ := step k
  have i1 := (T.FstarU_subset_Bf u h1).2
  have i2 := (T.FstarU_subset_Bf u h2).2
  have hlen : rgt u - lft u = (1 / 2 : ℝ) ^ k := by rw [rgt_sub_lft, hu]
  have : |s - s'| ≤ (1 / 2 : ℝ) ^ k := by
    rw [abs_le]
    constructor <;> linarith [i1.1, i1.2, i2.1, i2.2]
  linarith

end DiscTree

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
