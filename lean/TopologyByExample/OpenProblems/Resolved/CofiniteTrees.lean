/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Data.List.Infix
import Mathlib.Data.Nat.Nth

/-!
# Cofinitely branching trees and splitting

We consider trees of finite sequences of natural numbers in which each node above a stem has all
but finitely many successors. Given a sequence of sets of points of Baire space, either some tree
of this kind consists of points that are in only finitely many of the sets, or there is a set `B`
of natural numbers such that each tree contains points that are in the `k`th set for large `k` in
`B` and for large `k` outside `B`. In the second case `B` can also be required to split countably
many given infinite sets. A rank argument, similar to those for Hechler forcing in
J. E. Baumgartner and P. Dordal, *Adjoining dominating functions*, J. Symbolic Logic 50 (1985),
94–101, reduces this to countably many sequences of finite sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology PiNat

namespace TopologyByExample.OpenProblems.Resolved.CofiniteTrees

variable {g g' : List ℕ → ℕ} {s : List ℕ} {y y' : ℕ → ℕ} {U : ℕ → Set (ℕ → ℕ)} {m : ℕ}

/-- The branch `y` passes through `s`, and above `s` its values are bounded below by `g`. -/
def Through (g : List ℕ → ℕ) (s : List ℕ) (y : ℕ → ℕ) : Prop :=
  res y s.length = s ∧ ∀ n, s.length ≤ n → g (res y n) ≤ y n

theorem Through.mono (h : Through g' s y) (hg : ∀ t, g t ≤ g' t) : Through g s y :=
  ⟨h.1, fun n hn ↦ (hg _).trans (h.2 n hn)⟩

theorem Through.of_cons {i : ℕ} (h : Through g (i :: s) y) (hi : g s ≤ i) : Through g s y := by
  obtain ⟨h1, h2⟩ := h
  rw [List.length_cons, res_succ, List.cons.injEq] at h1
  refine ⟨h1.2, fun n hn ↦ ?_⟩
  rcases hn.eq_or_lt with rfl | hn
  · rwa [h1.2, h1.1]
  · exact h2 n hn

theorem Through.res (h : Through g s y) {n : ℕ} (hn : s.length ≤ n) : Through g (res y n) y :=
  ⟨by rw [res_length], fun k hk ↦ h.2 k (hn.trans ((res_length y n).symm.trans_le hk))⟩

theorem Through.trans (h : Through g s y) {n : ℕ} (hn : s.length ≤ n)
    (h' : Through g (PiNat.res y n) y') : Through g s y' := by
  have h1 : PiNat.res y' n = PiNat.res y n := by simpa using h'.1
  have h2 := res_eq_res.mp h1
  have h3 {k : ℕ} (hk : k ≤ n) : PiNat.res y' k = PiNat.res y k :=
    res_eq_res.mpr fun i hi ↦ h2 (hi.trans_le hk)
  refine ⟨(h3 hn).trans h.1, fun k hk ↦ ?_⟩
  rcases lt_or_ge k n with hkn | hkn
  · rw [h3 hkn.le, h2 hkn]
    exact h.2 k hk
  · exact h'.2 k (by simpa using hkn)

theorem exists_res (s : List ℕ) : ∃ y : ℕ → ℕ, res y s.length = s := by
  induction s with
  | nil => exact ⟨0, rfl⟩
  | cons i s ih =>
    obtain ⟨y, hy⟩ := ih
    refine ⟨Function.update y s.length i, ?_⟩
    rw [List.length_cons, res_succ, Function.update_self, List.cons.injEq]
    refine ⟨rfl, Eq.trans (res_eq_res.mpr fun j hj ↦ ?_) hy⟩
    exact Function.update_of_ne hj.ne _ _

theorem exists_through (g : List ℕ → ℕ) (s : List ℕ) : ∃ y, Through g s y := by
  obtain ⟨z, hz⟩ := exists_res s
  let L : ℕ → List ℕ := Nat.rec s fun _ t ↦ g t :: t
  let y (n : ℕ) : ℕ := if n < s.length then z n else g (L (n - s.length))
  have hy (k : ℕ) : y (s.length + k) = g (L k) := by simp [y]
  have h0 : res y s.length = s :=
    (res_eq_res.mpr fun i hi ↦ by simp [y, hi]).trans hz
  have hL (k : ℕ) : res y (s.length + k) = L k := by
    induction k with
    | zero => exact h0
    | succ k ih =>
      rw [← Nat.add_assoc, res_succ, ih, hy]
  refine ⟨y, h0, fun n hn ↦ ?_⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [hL, hy]

theorem isClosed_through (g : List ℕ → ℕ) (s : List ℕ) : IsClosed {y | Through g s y} := by
  let : TopologicalSpace (List ℕ) := ⊥
  have : DiscreteTopology (List ℕ) := ⟨rfl⟩
  have hres (n : ℕ) : Continuous fun y : ℕ → ℕ ↦ res y n := by
    induction n with
    | zero => exact continuous_const
    | succ n ih =>
      exact (continuous_of_discreteTopology (f := fun p : ℕ × List ℕ ↦ p.1 :: p.2)).comp
        ((continuous_apply n).prodMk ih)
  have h1 : IsClosed {y : ℕ → ℕ | res y s.length = s} := isClosed_eq (hres _) continuous_const
  have h2 (n : ℕ) : IsClosed {y : ℕ → ℕ | s.length ≤ n → g (res y n) ≤ y n} := by
    by_cases hn : s.length ≤ n
    · simpa [hn] using isClosed_le (continuous_of_discreteTopology.comp (hres n))
        (continuous_apply n)
    · simp [hn]
  have : {y | Through g s y} = {y : ℕ → ℕ | res y s.length = s} ∩
      ⋂ n, {y : ℕ → ℕ | s.length ≤ n → g (res y n) ≤ y n} := by
    ext y
    simp [Through]
  rw [this]
  exact h1.inter (isClosed_iInter h2)

/-- Countably many open sets that meet all trees have a common point in each tree. -/
theorem exists_through_mem {ι : Type*} [Countable ι] {R : ι → Set (ℕ → ℕ)}
    (ho : ∀ i, IsOpen (R i)) (hR : ∀ i g s, ∃ y ∈ R i, Through g s y) (g : List ℕ → ℕ)
    (s : List ℕ) : ∃ y, Through g s y ∧ ∀ i, y ∈ R i := by
  let T := {y // Through g s y}
  have hT : IsClosed {y | Through g s y} := isClosed_through g s
  have : TopologicalSpace.IsCompletelyMetrizableSpace T := hT.isCompletelyMetrizableSpace
  have : Nonempty T := (exists_through g s).elim fun y hy ↦ ⟨⟨y, hy⟩⟩
  have hd (i) : Dense {y : T | y.val ∈ R i} := by
    refine dense_iff_inter_open.mpr fun V hV ⟨y, hy⟩ ↦ ?_
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hV
    obtain ⟨n, hn⟩ := (isTopologicalBasis_cylinders fun _ ↦ ℕ).mem_nhds_iff.mp (hW.mem_nhds hy)
      |>.imp fun _ h ↦ h
    obtain ⟨⟨x, k, rfl⟩, hyx, hxW⟩ := hn
    have hyk : cylinder y.val (max k s.length) ⊆ W := by
      refine Subset.trans (fun z hz ↦ ?_) hxW
      exact fun j hj ↦ (hz j (hj.trans_le (le_max_left _ _))).trans (hyx j hj)
    obtain ⟨z, hz, hzt⟩ := hR i g (res y.val (max k s.length))
    refine ⟨⟨z, y.property.trans (le_max_right _ _) hzt⟩, hyk ?_, hz⟩
    have := hzt.1
    rw [res_length] at this
    exact fun j hj ↦ res_eq_res.mp this hj
  obtain ⟨y, hy⟩ := (dense_iInter_of_isOpen
    (fun i ↦ (ho i).preimage continuous_subtypeVal) hd).nonempty
  exact ⟨y, y.property, fun i ↦ mem_iInter.mp hy i⟩

/-- Some branch of the tree given by `g` and `s` is in the `k`th set. -/
def Hit (U : ℕ → Set (ℕ → ℕ)) (g : List ℕ → ℕ) (s : List ℕ) (k : ℕ) : Prop :=
  ∃ y ∈ U k, Through g s y

theorem Hit.mono {k : ℕ} (h : Hit U g' s k) (hg : ∀ t, g t ≤ g' t) : Hit U g s k :=
  h.imp fun _ hy ↦ ⟨hy.1, hy.2.mono hg⟩

theorem Hit.of_cons {i k : ℕ} (h : Hit U g (i :: s) k) (hi : g s ≤ i) : Hit U g s k :=
  h.imp fun _ hy ↦ ⟨hy.1, hy.2.of_cons hi⟩

/-- Some finite set of numbers above `m` is met by the hits of all trees with stem `s`. -/
def Decided (U : ℕ → Set (ℕ → ℕ)) (m : ℕ) (s : List ℕ) : Prop :=
  ∃ a : Finset ℕ, (∀ k ∈ a, m < k) ∧ ∀ g, ∃ k ∈ a, Hit U g s k

/-- The smallest set of nodes that contains the decided ones, and each node with infinitely many
successors in the set. -/
inductive Good (U : ℕ → Set (ℕ → ℕ)) (m : ℕ) : List ℕ → Prop
  /-- Decided nodes are good. -/
  | dec (s : List ℕ) : Decided U m s → Good U m s
  /-- A node with infinitely many good successors is good. -/
  | step (s : List ℕ) (f : ℕ → ℕ) : (∀ n, n ≤ f n) → (∀ n, Good U m (f n :: s)) → Good U m s

theorem res_isSuffix (y : ℕ → ℕ) {n k : ℕ} (h : n ≤ k) : res y n <:+ res y k := by
  induction k, h using Nat.le_induction with
  | base => exact List.suffix_rfl
  | succ k _ ih => exact ih.trans (List.suffix_cons _ _)

/-- Below a node that is not good, there is a tree all branches of which are in none of the sets
with large numbers. -/
theorem exists_tree_of_not_good (h : ¬Good U m s) :
    ∃ g, ∀ y, Through g s y → ∀ k, y ∈ U k → k ≤ m := by
  classical
  have h1 (t) (ht : ¬Good U m t) : ∃ N, ∀ i, N ≤ i → ¬Good U m (i :: t) := by
    by_contra! hc
    choose f hf hfg using hc
    exact ht (.step t f hf hfg)
  have h2 (t) (ht : ¬Good U m t) (j : ℕ) : ∃ g, ∀ k ∈ Finset.Ioc m j, ¬Hit U g t k := by
    by_contra! hc
    exact ht (.dec t ⟨Finset.Ioc m j, fun k hk ↦ (Finset.mem_Ioc.mp hk).1, hc⟩)
  choose! N hN using h1
  choose! G hG using h2
  let g (t : List ℕ) : ℕ := max (N t)
    ((t.tails.toFinset ×ˢ Finset.range (t.length + 1)).sup fun p ↦ G p.1 p.2 t)
  refine ⟨g, fun y hy k hk ↦ ?_⟩
  have hng (n) (hn : s.length ≤ n) : ¬Good U m (res y n) := by
    induction n, hn using Nat.le_induction with
    | base => rwa [hy.1]
    | succ n hn ih => exact hN _ ih _ ((le_max_left _ _).trans (hy.2 n hn))
  by_contra! hmk
  let n := max k s.length
  refine hG _ (hng n (le_max_right _ _)) k k (Finset.mem_Ioc.mpr ⟨hmk, le_rfl⟩) ⟨y, hk, ?_, ?_⟩
  · rw [res_length]
  · intro j hj
    rw [res_length] at hj
    refine le_trans ?_ (hy.2 j ((le_max_right _ _).trans hj))
    refine le_trans ?_ (le_max_right _ _)
    refine Finset.le_sup (f := fun p : List ℕ × ℕ ↦ G p.1 p.2 (res y j))
      (b := (res y n, k)) (Finset.mem_product.mpr ⟨?_, ?_⟩)
    · exact List.mem_toFinset.mpr ((List.mem_tails _ _).mpr (res_isSuffix y hj))
    · rw [res_length]
      exact Finset.mem_range.mpr (Nat.lt_succ_of_le ((le_max_left _ _).trans hj))

/-- A sequence of finite sets that tend to infinity and almost all of which are met by the hits of
each tree with stem `s`. -/
def Blocks (U : ℕ → Set (ℕ → ℕ)) (s : List ℕ) (b : ℕ → Finset ℕ) : Prop :=
  (∀ j, ∀ k ∈ b j, j ≤ k) ∧ ∀ g, ∀ᶠ j in atTop, ∃ k ∈ b j, Hit U g s k

theorem exists_blocks_of_decided (h : ∀ m, Decided U m s) : ∃ b, Blocks U s b := by
  choose b hb hbg using h
  exact ⟨b, fun j k hk ↦ (hb j k hk).le, fun g ↦ .of_forall fun j ↦ hbg j g⟩

theorem exists_blocks_of_frequently (h : ¬Decided U m s)
    (hf : ∀ n, ∃ i, n ≤ i ∧ Decided U m (i :: s)) : ∃ b, Blocks U s b := by
  classical
  have h1 (j : ℕ) : ∃ g, ∀ k ∈ Finset.Ioc m j, ¬Hit U g s k := by
    by_contra! hc
    exact h ⟨Finset.Ioc m j, fun k hk ↦ (Finset.mem_Ioc.mp hk).1, hc⟩
  choose G hG using h1
  choose i hi hid using hf
  choose a ham ha using hid
  refine ⟨fun j ↦ (a (max j (G j s))).filter (j ≤ ·), fun j k hk ↦ (Finset.mem_filter.mp hk).2,
    fun g ↦ ?_⟩
  filter_upwards [eventually_ge_atTop (g s)] with j hj
  obtain ⟨k, hk, hkh⟩ := ha (max j (G j s)) fun t ↦ max (g t) (G j t)
  have hle := hi (max j (G j s))
  have h2 : Hit U (fun t ↦ max (g t) (G j t)) s k :=
    hkh.of_cons (max_le (hj.trans ((le_max_left _ _).trans hle)) ((le_max_right _ _).trans hle))
  refine ⟨k, Finset.mem_filter.mpr ⟨hk, ?_⟩, h2.mono fun t ↦ le_max_left _ _⟩
  by_contra! hkj
  exact hG j k (Finset.mem_Ioc.mpr ⟨ham _ k hk, hkj.le⟩) (h2.mono fun t ↦ le_max_right _ _)

/-- If a set contains infinitely many members of each chosen sequence of finite sets, then above
good nodes it contains arbitrarily large hits. -/
theorem exists_hit (hU : ∀ m s, Good U m s) {B : Set ℕ}
    (hB : ∀ s, (∃ b, Blocks U s b) → ∃ b, Blocks U s b ∧ ∃ᶠ j in atTop, ∀ k ∈ b j, k ∈ B)
    (s : List ℕ) (g : List ℕ → ℕ) (m : ℕ) : ∃ k ∈ B, m < k ∧ Hit U g s k := by
  have key (s) (h : ∃ b, Blocks U s b) (g : List ℕ → ℕ) (m : ℕ) :
      ∃ k ∈ B, m < k ∧ Hit U g s k := by
    obtain ⟨b, hb, hbB⟩ := hB s h
    obtain ⟨j, hj, ⟨k, hk, hkh⟩, hmj⟩ :=
      (hbB.and_eventually ((hb.2 g).and (eventually_gt_atTop m))).exists
    exact ⟨k, hj k hk, hmj.trans_le (hb.1 j k hk), hkh⟩
  by_cases hd : ∀ m, Decided U m s
  · exact key s (exists_blocks_of_decided hd) g m
  obtain ⟨M, hM⟩ := not_forall.mp hd
  have hg := hU M s
  induction hg generalizing g with
  | dec s h => exact (hM h).elim
  | step s f hf _ ih =>
    by_cases hc : ∀ n, ∃ i, n ≤ i ∧ Decided U M (i :: s)
    · exact key s (exists_blocks_of_frequently hM hc) g m
    · push Not at hc
      obtain ⟨n, hn⟩ := hc
      have h1 : n ≤ f (max n (g s)) := (le_max_left _ _).trans (hf _)
      obtain ⟨k, hk, hmk, hkh⟩ := ih (max n (g s)) g (fun h ↦ hn _ h1 (h M)) (hn _ h1)
      exact ⟨k, hk, hmk, hkh.of_cons ((le_max_right _ _).trans (hf _))⟩

/-- One set contains infinitely many members, and misses infinitely many members, of each of
countably many sequences of finite sets that tend to infinity. -/
theorem exists_splitting_blocks {ι : Type*} [Countable ι] {b : ι → ℕ → Finset ℕ}
    (hb : ∀ i j, ∀ k ∈ b i j, j ≤ k) :
    ∃ B : Set ℕ, ∀ i, (∃ᶠ j in atTop, ∀ k ∈ b i j, k ∈ B) ∧ ∃ᶠ j in atTop, ∀ k ∈ b i j, k ∉ B := by
  classical
  let E (q : ι × ℕ × Bool) : Set (ℕ → Bool) :=
    ⋃ j, ⋃ _ : q.2.1 ≤ j, {x | ∀ k ∈ b q.1 j, x k = q.2.2}
  have ho (q) : IsOpen (E q) := by
    refine isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ?_
    have : {x : ℕ → Bool | ∀ k ∈ b q.1 j, x k = q.2.2} =
        ⋂ k ∈ b q.1 j, (fun x ↦ x k) ⁻¹' {q.2.2} := by
      ext x
      simp
    rw [this]
    exact isOpen_biInter_finset fun k _ ↦ (isOpen_discrete _).preimage (continuous_apply k)
  have hd (q) : Dense (E q) := by
    intro x
    let z (j k : ℕ) : Bool := if k ∈ b q.1 j then q.2.2 else x k
    have ht : Tendsto z atTop (𝓝 x) := by
      refine tendsto_pi_nhds.mpr fun k ↦ tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_gt_atTop k] with j hj
      exact (ite_eq_right fun hk ↦ (hb _ j k hk).not_gt hj).symm
    refine mem_closure_of_tendsto ht ?_
    filter_upwards [eventually_ge_atTop q.2.1] with j hj
    exact mem_iUnion₂.mpr ⟨j, hj, fun k hk ↦ ite_eq_left hk⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  have hx (i) (c : Bool) : ∃ᶠ j in atTop, ∀ k ∈ b i j, x k = c := frequently_atTop.mpr fun N ↦ by
    obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp (mem_iInter.mp hx (i, N, c))
    exact ⟨j, hj, h⟩
  refine ⟨{k | x k = true}, fun i ↦ ⟨hx i true, (hx i false).mono fun j hj k hk hkt ↦ ?_⟩⟩
  exact Bool.false_ne_true ((hj k hk).symm.trans hkt)

/-- If all nodes are good, some set splits the hits of all trees, and countably many given infinite
sets. -/
theorem exists_splitting (hU : ∀ m s, Good U m s) {ι : Type} [Countable ι] {A : ι → Set ℕ}
    (hA : ∀ i, (A i).Infinite) :
    ∃ B : Set ℕ, (∀ s g m, (∃ k ∈ B, m < k ∧ Hit U g s k) ∧ ∃ k ∈ Bᶜ, m < k ∧ Hit U g s k) ∧
      ∀ i, {k ∈ B | k ∈ A i}.Infinite ∧ {k ∈ Bᶜ | k ∈ A i}.Infinite := by
  classical
  choose a haA ha using fun (i : ι) (j : ℕ) ↦ (hA i).exists_gt j
  let I := {s // ∃ b, Blocks U s b}
  choose c hc using fun s : I ↦ s.property
  obtain ⟨B, hB⟩ := exists_splitting_blocks (ι := I ⊕ ι)
    (b := Sum.elim c fun i j ↦ {a i j}) (by
      rintro (s | i) j k hk
      · exact (hc s).1 j k hk
      · rw [Sum.elim_inr, Finset.mem_singleton] at hk
        exact hk ▸ (ha i j).le)
  refine ⟨B, fun s g m ↦ ⟨exists_hit hU (fun s hs ↦ ⟨_, hc ⟨s, hs⟩, (hB (.inl ⟨s, hs⟩)).1⟩) s g m,
    exists_hit (B := Bᶜ) hU (fun s hs ↦ ⟨_, hc ⟨s, hs⟩, (hB (.inl ⟨s, hs⟩)).2⟩) s g m⟩, fun i ↦ ?_⟩
  have key {C : Set ℕ} (h : ∃ᶠ j in atTop, ∀ k ∈ ({a i j} : Finset ℕ), k ∈ C) :
      {k ∈ C | k ∈ A i}.Infinite := infinite_of_forall_exists_gt fun N ↦ by
    obtain ⟨j, hj, hN⟩ := (h.and_eventually (eventually_ge_atTop N)).exists
    exact ⟨a i j, ⟨hj _ (Finset.mem_singleton_self _), haA i j⟩, hN.trans_lt (ha i j)⟩
  exact ⟨key (hB (.inr i)).1, key (hB (.inr i)).2⟩

end TopologyByExample.OpenProblems.Resolved.CofiniteTrees
