/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.Interval.Set.Basic
import Mathlib.Basic.Finite.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Data.Set.Finite.Lemmas

/-!
# Finite trees with active nodes

Let `L` be a linear order. The nodes are the pairs `(d, n)` of a level `d` in `L` and a natural
number `n`. A condition is a finite set of nodes with a tree order, such that each node has a
predecessor at each lower level of the condition. A node `(d, n)` is active if `n % 3 = 1`. Its twin
`(d, n - 1)` has the same predecessors. A node with `n % 3 = 2` has no twin.

If `q` extends `p` and `d` is a level of `p`, then for each active node of `q` at `d` there is an
active node of `p` at `d` such that the predecessors of the two nodes at the levels of `p` below `d`
are active at the same levels. So the finitely many active nodes of `p` at `d` approximate all later
ones.

* `FiniteTrees.IsTree.exists_level`, `.exists_node`, `.exists_above`: extensions with a new level,
  a new node, and nodes above given ones.
* `FiniteTrees.IsTree.exists_glue`: a tree can be extended by a tree which extends its part below
  a level, and the nodes above a given node can be prescribed.
* `FiniteTrees.IsTree.exists_split`: a node has a copy which differs from it at a new level.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.GenericLSpace.FiniteTrees

variable {L : Type*} [LinearOrder L]

/-- The numbers of active nodes. -/
@[expose] def Act (n : ℕ) : Prop := n % 3 = 1

/-- The common number of a node and its twin. -/
@[expose] def rep (n : ℕ) : ℕ := if n % 3 = 1 then n - 1 else n

/-- The relation `p u v` says that `v` is `u` or a predecessor of `u`. -/
structure IsTree (p : L × ℕ → L × ℕ → Prop) : Prop where
  finite : {z : (L × ℕ) × (L × ℕ) | p z.1 z.2}.Finite
  left : ∀ {u v}, p u v → p u u
  right : ∀ {u v}, p u v → p v v
  lt : ∀ {u v}, p u v → u = v ∨ v.1 < u.1
  trans : ∀ {u v w}, p u v → p v w → p u w
  total : ∀ {u w}, p u u → p w w → w.1 < u.1 → ∃ k, p u (w.1, k)
  uniq : ∀ {u d n m}, p u (d, n) → p u (d, m) → n = m
  twin_node : ∀ {d n m}, rep n = rep m → p (d, n) (d, n) → p (d, m) (d, m)
  twin : ∀ {d n m v}, rep n = rep m → p (d, n) v → v.1 < d → p (d, m) v
  active : ∀ {d n}, p (d, n) (d, n) → ∃ m, Act m ∧ p (d, m) (d, m)

/-- The order `d` is a level of `p`. -/
@[expose] def IsLevel (p : L × ℕ → L × ℕ → Prop) (d : L) : Prop := ∃ n, p (d, n) (d, n)

/-- The tree `q` extends `p`, and the active nodes of `p` approximate those of `q`. -/
structure Ext (q p : L × ℕ → L × ℕ → Prop) : Prop where
  sub : ∀ {u v}, p u v → q u v
  approx : ∀ {d n}, Act n → q (d, n) (d, n) → IsLevel p d →
    ∃ m, Act m ∧ p (d, m) (d, m) ∧ ∀ {e i j}, e < d → IsLevel p e → q (d, n) (e, i) →
      q (d, m) (e, j) → (Act i ↔ Act j)

/-- The part of a tree below a level. -/
@[expose] def below (p : L × ℕ → L × ℕ → Prop) (d : L) : L × ℕ → L × ℕ → Prop :=
  fun u v ↦ p u v ∧ u.1 < d

variable {p q r s : L × ℕ → L × ℕ → Prop} {d e t : L} {k n m : ℕ} {u v w : L × ℕ}

theorem mem_below : below p d u v ↔ p u v ∧ u.1 < d := Iff.rfl

omit [LinearOrder L] in
theorem IsLevel.mono (h : IsLevel p d) (hq : ∀ {u v}, p u v → q u v) : IsLevel q d :=
  h.imp fun _ h ↦ hq h

theorem IsTree.level_left (h : IsTree p) (hu : p u v) : IsLevel p u.1 := ⟨u.2, h.left hu⟩

theorem IsTree.level_right (h : IsTree p) (hu : p u v) : IsLevel p v.1 := ⟨v.2, h.right hu⟩

theorem IsTree.le (h : IsTree p) (hu : p u v) : v.1 ≤ u.1 := by
  rcases h.lt hu with rfl | h
  exacts [le_rfl, h.le]

theorem Ext.refl (h : IsTree p) : Ext p p where
  sub := id
  approx := fun {_ n} hn hd _ ↦ ⟨n, hn, hd, fun _ _ h1 h2 ↦ by rw [h.uniq h1 h2]⟩

theorem Ext.trans (hr : IsTree r) (hq : IsTree q) (h : Ext r q) (h' : Ext q p) : Ext r p where
  sub := h.sub ∘ h'.sub
  approx := fun {d n} hn hd hp ↦ by
    obtain ⟨m, hm, hmq, h1⟩ := h.approx hn hd (hp.mono h'.sub)
    obtain ⟨l, hl, hlp, h2⟩ := h'.approx hm hmq hp
    refine ⟨l, hl, hlp, fun {e i j} he hep hi hj ↦ ?_⟩
    obtain ⟨a, ha⟩ := hep.mono h'.sub
    obtain ⟨i', hi'⟩ := hq.total hmq ha he
    obtain ⟨j', hj'⟩ := hq.total (h'.sub hlp) ha he
    rw [h1 he (hep.mono h'.sub) hi (h.sub hi'), h2 he hep hi' hj', hr.uniq hj (h.sub hj')]

omit [LinearOrder L] in
/-- A relation between the elements of a finite set of nodes is finite. -/
theorem finite_of_nodes {A : Set (L × ℕ)} (hA : A.Finite) (h : ∀ {u v}, q u v → u ∈ A ∧ v ∈ A) :
    {z : (L × ℕ) × (L × ℕ) | q z.1 z.2}.Finite :=
  (hA.prod hA).subset fun _ hz ↦ h hz

theorem finite_nodes (h : IsTree p) : {u | p u u}.Finite :=
  (h.finite.image Prod.fst).subset fun u hu ↦ ⟨(u, u), hu, rfl⟩

theorem finite_levels (h : IsTree p) : {d | IsLevel p d}.Finite :=
  (h.finite.image fun z ↦ z.1.1).subset fun d ⟨n, hn⟩ ↦ ⟨((d, n), (d, n)), hn, rfl⟩

theorem exists_bound (h : IsTree p) : ∃ N, ∀ d n, p (d, n) (d, n) → n < N := by
  obtain ⟨N, hN⟩ := (h.finite.image fun z ↦ z.1.2).bddAbove
  exact ⟨N + 1, fun d n hn ↦ Nat.lt_succ_of_le (hN ⟨((d, n), (d, n)), hn, rfl⟩)⟩

/-- The part below a level is a tree. -/
theorem isTree_below (h : IsTree p) (d : L) : IsTree (below p d) where
  finite := h.finite.subset fun _ h ↦ h.1
  left := fun hu ↦ ⟨h.left hu.1, hu.2⟩
  right := fun hu ↦ ⟨h.right hu.1, (h.le hu.1).trans_lt hu.2⟩
  lt := fun hu ↦ h.lt hu.1
  trans := fun hu hv ↦ ⟨h.trans hu.1 hv.1, hu.2⟩
  total := fun hu hw hl ↦ (h.total hu.1 hw.1 hl).imp fun _ h ↦ ⟨h, hu.2⟩
  uniq := fun hu hv ↦ h.uniq hu.1 hv.1
  twin_node := fun hn hd ↦ ⟨h.twin_node hn hd.1, hd.2⟩
  twin := fun hn hd hv ↦ ⟨h.twin hn hd.1 hv, hd.2⟩
  active := fun hd ↦ (h.active hd.1).imp fun _ h ↦ ⟨h.1, h.2, hd.2⟩

/-- A tree extends its part below a level. -/
theorem ext_below (h : IsTree p) (d : L) : Ext p (below p d) where
  sub := fun h ↦ h.1
  approx := fun {_ n} hn hd ⟨a, ha⟩ ↦
    ⟨n, hn, ⟨hd, ha.2⟩, fun _ _ h1 h2 ↦ by rw [h.uniq h1 h2]⟩

theorem isLevel_below : IsLevel (below p d) e ↔ IsLevel p e ∧ e < d :=
  ⟨fun ⟨n, h⟩ ↦ ⟨⟨n, h.1⟩, h.2⟩, fun ⟨⟨n, h⟩, h'⟩ ↦ ⟨n, h, h'⟩⟩

/-! ### New nodes at a level -/

/-- Nodes at `d` with numbers in `A` which are copies of the node `(d, m)`. -/
private def addNodes (p : L × ℕ → L × ℕ → Prop) (d : L) (m : ℕ) (A : Set ℕ) :
    L × ℕ → L × ℕ → Prop :=
  fun u v ↦ p u v ∨ u.1 = d ∧ u.2 ∈ A ∧ (v = u ∨ v.1 < d ∧ p (d, m) v)

/-- **New nodes.** Each number belongs to a node at each level of some extension. -/
theorem IsTree.exists_node (h : IsTree p) (hd : IsLevel p d) (n : ℕ) :
    ∃ q, IsTree q ∧ Ext q p ∧ q (d, n) (d, n) := by
  by_cases hn : p (d, n) (d, n)
  · exact ⟨p, h, .refl h, hn⟩
  obtain ⟨m₀, hm₀⟩ := hd
  obtain ⟨m, hm, hmp⟩ := h.active hm₀
  let A : Set ℕ := {k | rep k = rep n}
  have hA : A.Finite := (Set.finite_le_nat (n + 3)).subset fun k hk ↦ by
    simp only [A, rep, Set.mem_ofPred_eq] at hk ⊢
    split_ifs at hk <;> omega
  have hAp {k : ℕ} (hk : k ∈ A) {v} : ¬ p (d, k) v := fun hkp ↦ hn (h.twin_node hk (h.left hkp))
  have hAp' {k : ℕ} (hk : k ∈ A) {u} : ¬ p u (d, k) := fun hkp ↦ hAp hk (h.right hkp)
  refine ⟨addNodes p d m A, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨.inl, ?_⟩,
    .inr ⟨rfl, rfl, .inl rfl⟩⟩
  · refine finite_of_nodes ((finite_nodes h).union (hA.image fun k ↦ (d, k))) ?_
    rintro ⟨a, k⟩ v (hu | ⟨rfl, hk, rfl | ⟨-, hv⟩⟩)
    exacts [⟨.inl (h.left hu), .inl (h.right hu)⟩, ⟨.inr ⟨k, hk, rfl⟩, .inr ⟨k, hk, rfl⟩⟩,
      ⟨.inr ⟨k, hk, rfl⟩, .inl (h.right hv)⟩]
  · rintro u v (hu | ⟨hu, hu', -⟩)
    exacts [.inl (h.left hu), .inr ⟨hu, hu', .inl rfl⟩]
  · rintro u v (hu | ⟨hu, hu', rfl | ⟨-, hv⟩⟩)
    exacts [.inl (h.right hu), .inr ⟨hu, hu', .inl rfl⟩, .inl (h.right hv)]
  · rintro u v (hu | ⟨hu, hu', rfl | ⟨hv, -⟩⟩)
    exacts [h.lt hu, .inl rfl, .inr (hu ▸ hv)]
  · rintro ⟨a, i⟩ ⟨b, j⟩ w (hu | ⟨rfl, hu', hu⟩) (hv | ⟨hb', hv', hv⟩)
    · exact .inl (h.trans hu hv)
    · obtain rfl : b = d := hb'
      exact (hAp' hv' hu).elim
    · rcases hu with hu | ⟨hb, hu⟩
      · exact .inl (hu ▸ hv)
      · exact .inr ⟨rfl, hu', .inr ⟨(h.le hv).trans_lt hb, h.trans hu hv⟩⟩
    · rcases hu with hu | ⟨hb, hu⟩
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj hu
        exact .inr ⟨rfl, hu', hv⟩
      · exact (hb.ne hb').elim
  · intro u w hu hw hl
    have hw' : IsLevel p w.1 := by
      rcases hw with hw | ⟨hw, -⟩
      exacts [⟨w.2, hw⟩, hw ▸ ⟨m, hmp⟩]
    obtain ⟨a, ha⟩ := hw'
    rcases hu with hu | ⟨hu, hu', -⟩
    · exact (h.total hu ha hl).imp fun _ h ↦ .inl h
    · rw [hu] at hl
      exact (h.total hmp ha hl).imp fun _ h ↦ .inr ⟨hu, hu', .inr ⟨hl, h⟩⟩
  · rintro ⟨a, i⟩ b j l (hu | ⟨rfl, hu', hu⟩) (hv | ⟨h1, hv', hv⟩)
    · exact h.uniq hu hv
    · obtain rfl : a = d := h1
      exact (hAp hv' hu).elim
    · exact (hAp hu' hv).elim
    · rcases hu with hu | ⟨hb, hu⟩ <;> rcases hv with hv | ⟨hb', hv⟩
      · exact (Prod.mk.inj hu).2.trans (Prod.mk.inj hv).2.symm
      · exact (hb'.ne (Prod.mk.inj hu).1).elim
      · exact (hb.ne (Prod.mk.inj hv).1).elim
      · exact h.uniq hu hv
  · rintro a i j hij (hu | ⟨rfl, hu, -⟩)
    exacts [.inl (h.twin_node hij hu), .inr ⟨rfl, hij.symm.trans hu, .inl rfl⟩]
  · rintro a i j v hij (hu | ⟨rfl, hu, rfl | hv⟩) hl
    exacts [.inl (h.twin hij hu hl), (lt_irrefl _ hl).elim,
      .inr ⟨rfl, hij.symm.trans hu, .inr hv⟩]
  · rintro a i (hu | ⟨rfl, -⟩)
    exacts [(h.active hu).imp fun _ h ↦ ⟨h.1, .inl h.2⟩, ⟨m, hm, .inl hmp⟩]
  · rintro a i hi (hu | ⟨rfl, hu, -⟩) -
    · refine ⟨i, hi, hu, fun {e k l} he hep h1 h2 ↦ ?_⟩
      rcases h1 with h1 | ⟨rfl, h1, -⟩
      · rcases h2 with h2 | ⟨rfl, h2, -⟩
        exacts [by rw [h.uniq h1 h2], (hAp h2 hu).elim]
      · exact (hAp h1 hu).elim
    · refine ⟨m, hm, hmp, fun {e k l} he hep h1 h2 ↦ ?_⟩
      rcases h1 with h1 | ⟨-, -, h1 | ⟨-, h1⟩⟩
      · exact (hAp hu h1).elim
      · exact (he.ne (Prod.mk.inj h1).1).elim
      · rcases h2 with h2 | ⟨-, h2, -⟩
        exacts [by rw [h.uniq h1 h2], (hAp h2 hmp).elim]

/-! ### Nodes above a node -/

/-- **Nodes above a node.** A node has successors at all higher levels of some extension with the
same levels. -/
theorem IsTree.exists_above (h : IsTree p) (hu : p u u) : ∃ q, IsTree q ∧ Ext q p ∧
    (∀ d, IsLevel q d → IsLevel p d) ∧ ∀ d, IsLevel p d → u.1 < d → ∃ k, q (d, k) u := by
  obtain ⟨N, hN⟩ := exists_bound h
  let m := 3 * N + 2
  have hr {k : ℕ} : rep m = rep k → m = k := by
    simp only [rep, m]
    split_ifs <;> omega
  have hm (a : L) {v} : ¬ p (a, m) v := fun hp ↦ by
    have := hN _ _ (h.left hp)
    omega
  have hm' (a : L) {v} : ¬ p v (a, m) := fun hp ↦ hm a (h.right hp)
  let q : L × ℕ → L × ℕ → Prop := fun v w ↦ p v w ∨ v.2 = m ∧ u.1 < v.1 ∧
    IsLevel p v.1 ∧ (w.2 = m ∧ u.1 < w.1 ∧ IsLevel p w.1 ∧ w.1 ≤ v.1 ∨ p u w)
  have hqp (d : L) : IsLevel q d → IsLevel p d := by
    rintro ⟨n, hn | ⟨-, -, hn, -⟩⟩
    exacts [⟨n, hn⟩, hn]
  refine ⟨q, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨.inl, ?_⟩, hqp,
    fun d hd hud ↦ ⟨m, .inr ⟨rfl, hud, hd, .inr hu⟩⟩⟩
  · refine finite_of_nodes ((finite_nodes h).union ((finite_levels h).image fun d ↦ (d, m))) ?_
    rintro ⟨a, k⟩ ⟨b, l⟩ (hu | ⟨rfl, -, ha, ⟨rfl, -, hb, -⟩ | hv⟩)
    exacts [⟨.inl (h.left hu), .inl (h.right hu)⟩, ⟨.inr ⟨_, ha, rfl⟩, .inr ⟨_, hb, rfl⟩⟩,
      ⟨.inr ⟨_, ha, rfl⟩, .inl (h.right hv)⟩]
  · rintro ⟨a, k⟩ v (hp | ⟨hk, h1, h2, -⟩)
    exacts [.inl (h.left hp), .inr ⟨hk, h1, h2, .inl ⟨hk, h1, h2, le_rfl⟩⟩]
  · rintro v ⟨a, k⟩ (hp | ⟨-, -, -, ⟨hk, h1, h2, -⟩ | hp⟩)
    exacts [.inl (h.right hp), .inr ⟨hk, h1, h2, .inl ⟨hk, h1, h2, le_rfl⟩⟩, .inl (h.right hp)]
  · rintro ⟨a, k⟩ ⟨b, l⟩ (hp | ⟨hk, h1, -, ⟨hl, -, -, h2⟩ | hp⟩)
    · exact h.lt hp
    · obtain rfl : k = m := hk
      obtain rfl : l = m := hl
      rcases h2.eq_or_lt with h2 | h2
      exacts [.inl (Prod.ext h2.symm rfl), .inr h2]
    · exact .inr ((h.le hp).trans_lt h1)
  · rintro ⟨a, k⟩ ⟨b, l⟩ w (hp | ⟨hk, h1, h2, h3⟩) (hp' | ⟨hk', h1', h2', h3'⟩)
    · exact .inl (h.trans hp hp')
    · obtain rfl : l = m := hk'
      exact (hm' _ hp).elim
    · refine .inr ⟨hk, h1, h2, ?_⟩
      rcases h3 with ⟨hl, -⟩ | h3
      · obtain rfl : l = m := hl
        exact (hm _ hp').elim
      · exact .inr (h.trans h3 hp')
    · refine .inr ⟨hk, h1, h2, ?_⟩
      rcases h3 with ⟨hl, -, -, h3⟩ | h3
      · exact h3'.imp_left fun h ↦ ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.trans h3⟩
      · obtain rfl : l = m := hk'
        exact (hm' _ h3).elim
  · rintro ⟨a, k⟩ w hp hw hl
    obtain ⟨c, hc⟩ := hqp w.1 ⟨w.2, hw⟩
    rcases hp with hp | ⟨hk, h1, h2, -⟩
    · exact (h.total hp hc hl).imp fun _ h ↦ .inl h
    · rcases lt_trichotomy w.1 u.1 with h3 | h3 | h3
      · exact (h.total hu hc h3).imp fun _ h ↦ .inr ⟨hk, h1, h2, .inr h⟩
      · exact ⟨u.2, .inr ⟨hk, h1, h2, .inr (by rw [h3]; exact hu)⟩⟩
      · exact ⟨m, .inr ⟨hk, h1, h2, .inl ⟨rfl, h3, ⟨c, hc⟩, hl.le⟩⟩⟩
  · rintro ⟨a, k⟩ b i j (hp | ⟨hk, h1, h2, h3⟩) (hp' | ⟨hk', h1', h2', h3'⟩)
    · exact h.uniq hp hp'
    · obtain rfl : k = m := hk'
      exact (hm _ hp).elim
    · obtain rfl : k = m := hk
      exact (hm _ hp').elim
    · rcases h3 with ⟨hi, h3, -⟩ | h3 <;> rcases h3' with ⟨hj, h3', -⟩ | h3'
      · exact hi.trans hj.symm
      · exact ((h.le h3').not_gt h3).elim
      · exact ((h.le h3).not_gt h3').elim
      · exact h.uniq h3 h3'
  · rintro a i j hij (hp | ⟨hi, h1⟩)
    · exact .inl (h.twin_node hij hp)
    · obtain rfl : i = m := hi
      obtain rfl := hr hij
      exact .inr ⟨rfl, h1⟩
  · rintro a i j v hij (hp | ⟨hi, h1⟩) hl
    · exact .inl (h.twin hij hp hl)
    · obtain rfl : i = m := hi
      obtain rfl := hr hij
      exact .inr ⟨rfl, h1⟩
  · intro a i hi
    obtain ⟨j, hj⟩ := hqp a ⟨i, hi⟩
    exact (h.active hj).imp fun _ h ↦ ⟨h.1, .inl h.2⟩
  · rintro a i hi (hp | ⟨h1, -⟩) -
    · refine ⟨i, hi, hp, fun {e k l} he hep h1 h2 ↦ ?_⟩
      rcases h1 with h1 | ⟨h1, -⟩
      · rcases h2 with h2 | ⟨h2, -⟩
        · rw [h.uniq h1 h2]
        · obtain rfl : i = m := h2
          exact (hm _ hp).elim
      · obtain rfl : i = m := h1
        exact (hm _ hp).elim
    · obtain rfl : i = m := h1
      simp only [Act, m] at hi
      omega

/-- Finitely many nodes have successors at the highest level of some extension with the same
levels. -/
theorem IsTree.exists_above_finite (h : IsTree p) (ht : IsLevel p t)
    (htop : ∀ d, IsLevel p d → d ≤ t) (F : Finset (L × ℕ)) (hF : ∀ u ∈ F, p u u) :
    ∃ q, IsTree q ∧ Ext q p ∧ (∀ d, IsLevel q d → IsLevel p d) ∧
      ∀ u ∈ F, ∃ k, q (t, k) u := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨p, h, .refl h, fun _ h ↦ h, by simp⟩
  | insert u F hu ih =>
    obtain ⟨q, hq, hqp, hl, hqF⟩ := ih fun u hu ↦ hF u (Finset.mem_insert_of_mem hu)
    have huq := hqp.sub (hF u (Finset.mem_insert_self _ _))
    obtain ⟨r, hr, hrq, hl', hru⟩ := hq.exists_above huq
    refine ⟨r, hr, .trans hr hq hrq hqp, fun d hd ↦ hl d (hl' d hd), fun v hv ↦ ?_⟩
    rcases Finset.mem_insert.mp hv with rfl | hv
    · rcases (htop v.1 (hl _ ⟨v.2, huq⟩)).eq_or_lt with h1 | h1
      · exact ⟨v.2, hrq.sub (h1 ▸ huq)⟩
      · exact hru t (ht.mono hqp.sub) h1
    · exact (hqF v hv).imp fun _ h ↦ hrq.sub h

/-! ### Gluing -/

/-- The tree `r` with its part below `d` replaced by `s`, where the node `(d, n)` is put above the
node `(t, c n)`. -/
private def glue (r s : L × ℕ → L × ℕ → Prop) (d t : L) (c : ℕ → ℕ) (u w : L × ℕ) : Prop :=
  r u w ∨ s u w ∨ ∃ n, r u (d, n) ∧ s (t, c n) w

private theorem glue_isTree (hr : IsTree r) (hs : IsTree s) (hd : IsLevel r d) (htd : t < d)
    (hst : ∀ a, IsLevel s a → a ≤ t) (hrs : ∀ {u v}, r u v → u.1 < d → s u v) {c : ℕ → ℕ}
    (hc : ∀ n, r (d, n) (d, n) → s (t, c n) (t, c n) ∧ ∀ w, r (d, n) w → w.1 < d → s (t, c n) w)
    (hct : ∀ n m, rep n = rep m → c n = c m) : IsTree (glue r s d t c) := by
  obtain ⟨n₀, hn₀⟩ := hd
  have hsd {u v} (h : s u v) : u.1 < d := (hst _ (hs.level_left h)).trans_lt htd
  have hsd' {u v} (h : s u v) : v.1 < d := hsd (hs.right h)
  have hrd {u n} (h : r u (d, n)) : d ≤ u.1 := hr.le h
  -- nodes of `r` above `d` pass through `d`
  have key {u v w} (h : r u v) (h' : s v w) (hu : d ≤ u.1) : ∃ n, r u (d, n) ∧ s (t, c n) w := by
    have hv := hsd h'
    obtain ⟨n, hn⟩ : ∃ n, r u (d, n) := by
      rcases hu.eq_or_lt with rfl | hu
      · exact ⟨u.2, hr.left h⟩
      · exact hr.total (hr.left h) hn₀ hu
    refine ⟨n, hn, hs.trans ((hc n (hr.right hn)).2 v ?_ hv) h'⟩
    obtain ⟨k, hk⟩ := hr.total (hr.right hn) (hr.right h) hv
    obtain rfl := hr.uniq (d := v.1) (hr.trans hn hk) h
    exact hk
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine finite_of_nodes ((finite_nodes hr).union (finite_nodes hs)) ?_
    rintro u v (h | h | ⟨n, h, h'⟩)
    exacts [⟨.inl (hr.left h), .inl (hr.right h)⟩, ⟨.inr (hs.left h), .inr (hs.right h)⟩,
      ⟨.inl (hr.left h), .inr (hs.right h')⟩]
  · rintro u v (h | h | ⟨n, h, h'⟩)
    exacts [.inl (hr.left h), .inr (.inl (hs.left h)), .inl (hr.left h)]
  · rintro u v (h | h | ⟨n, h, h'⟩)
    exacts [.inl (hr.right h), .inr (.inl (hs.right h)), .inr (.inl (hs.right h'))]
  · rintro u v (h | h | ⟨n, h, h'⟩)
    exacts [hr.lt h, hs.lt h, .inr ((hsd' h').trans_le (hrd h))]
  · rintro u v w (h | h | ⟨n, h, h'⟩) (h₁ | h₁ | ⟨m, h₁, h₁'⟩)
    · exact .inl (hr.trans h h₁)
    · rcases lt_or_ge u.1 d with hu | hu
      · exact .inr (.inl (hs.trans (hrs h hu) h₁))
      · exact .inr (.inr (key h h₁ hu))
    · exact .inr (.inr ⟨m, hr.trans h h₁, h₁'⟩)
    · exact .inr (.inl (hs.trans h (hrs h₁ (hsd' h))))
    · exact .inr (.inl (hs.trans h h₁))
    · exact ((hrd h₁).not_gt (hsd' h)).elim
    · exact .inr (.inr ⟨n, h, hs.trans h' (hrs h₁ (hsd' h'))⟩)
    · exact .inr (.inr ⟨n, h, hs.trans h' h₁⟩)
    · exact ((hrd h₁).not_gt (hsd' h')).elim
  · intro u w hu hw hl
    have hw : r w w ∨ s w w := by
      rcases hw with h | h | ⟨n, h, h'⟩
      exacts [.inl h, .inr h, .inl (hr.left h)]
    have hu : r u u ∧ d ≤ u.1 ∨ s u u := by
      rcases hu with h | h | ⟨n, h, h'⟩
      · rcases lt_or_ge u.1 d with hu | hu
        exacts [.inr (hrs h hu), .inl ⟨h, hu⟩]
      exacts [.inr h, .inl ⟨hr.left h, hrd h⟩]
    rcases hu with ⟨hru, hud⟩ | hu
    · rcases hw with hw | hw
      · exact (hr.total hru hw hl).imp fun _ h ↦ .inl h
      · obtain ⟨n, hn⟩ : ∃ n, r u (d, n) := by
          rcases hud.eq_or_lt with rfl | hud
          · exact ⟨u.2, hru⟩
          · exact hr.total hru hn₀ hud
        rcases (hst _ ⟨w.2, hw⟩).eq_or_lt with hwt | hwt
        · exact ⟨c n, .inr (.inr ⟨n, hn, hwt ▸ (hc n (hr.right hn)).1⟩)⟩
        · obtain ⟨k, hk⟩ := hs.total (hc n (hr.right hn)).1 hw hwt
          exact ⟨k, .inr (.inr ⟨n, hn, hk⟩)⟩
    · have hw : s w w := by
        rcases hw with hw | hw
        exacts [hrs hw (hl.trans (hsd hu)), hw]
      exact (hs.total hu hw hl).imp fun _ h ↦ .inr (.inl h)
  · rintro u a i j h h₁
    -- a node of `r` below `d` which is a predecessor of a node above `d`
    have mix {i n} (h : r u (a, i)) (h' : r u (d, n)) (hj : s (t, c n) (a, j)) : i = j := by
      have ha := hsd' hj
      obtain ⟨k, hk⟩ := hr.total (hr.right h') (hr.right h) ha
      obtain rfl := hr.uniq h (hr.trans h' hk)
      exact hs.uniq ((hc n (hr.right h')).2 _ hk ha) hj
    have mix' {i j n} (h : r u (a, i)) (h' : r u (d, n)) (hj : s (t, c n) (a, j)) : i = j := by
      have ha := hsd' hj
      obtain ⟨k, hk⟩ := hr.total (hr.right h') (hr.right h) ha
      obtain rfl := hr.uniq h (hr.trans h' hk)
      exact hs.uniq ((hc n (hr.right h')).2 _ hk ha) hj
    rcases h with h | h | ⟨n, h, h'⟩ <;> rcases h₁ with h₁ | h₁ | ⟨m, h₁, h₁'⟩
    · exact hr.uniq h h₁
    · exact hs.uniq (hrs h (hsd h₁)) h₁
    · exact mix h h₁ h₁'
    · exact hs.uniq h (hrs h₁ (hsd h))
    · exact hs.uniq h h₁
    · exact ((hrd h₁).not_gt (hsd h)).elim
    · exact (mix' h₁ h h').symm
    · exact ((hrd h).not_gt (hsd h₁)).elim
    · obtain rfl := hr.uniq h h₁
      exact hs.uniq h' h₁'
  · rintro a i j hij (h | h | ⟨n, h, h'⟩)
    exacts [.inl (hr.twin_node hij h), .inr (.inl (hs.twin_node hij h)),
      .inl (hr.twin_node hij (hr.left h))]
  · rintro a i j v hij (h | h | ⟨n, h, h'⟩) hl
    · exact .inl (hr.twin hij h hl)
    · exact .inr (.inl (hs.twin hij h hl))
    · rcases hr.lt h with h₁ | h₁
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h₁
        exact .inr (.inr ⟨j, hr.twin_node hij h, hct _ _ hij ▸ h'⟩)
      · exact .inr (.inr ⟨n, hr.twin hij h h₁, h'⟩)
  · rintro a i (h | h | ⟨n, h, h'⟩)
    exacts [(hr.active h).imp fun _ h ↦ ⟨h.1, .inl h.2⟩,
      (hs.active h).imp fun _ h ↦ ⟨h.1, .inr (.inl h.2)⟩,
      (hr.active (hr.left h)).imp fun _ h ↦ ⟨h.1, .inl h.2⟩]

/-- **Gluing.** Let `d` be a level of the tree `r`, and let `s` extend the part of `r` below `d`,
with levels up to `t < d`. For each `n` let `c n` be the number of a node of `s` at `t` which is
above all predecessors of `(d, n)`, the same for the two members of a pair of twins. Then `r` and
`s` have a common extension in which `(t, c n)` is a predecessor of `(d, n)`. -/
theorem IsTree.exists_glue (hr : IsTree r) (hs : IsTree s) (hd : IsLevel r d) (htd : t < d)
    (hst : ∀ a, IsLevel s a → a ≤ t) (hrs : Ext s (below r d)) {c : ℕ → ℕ}
    (hc : ∀ n, r (d, n) (d, n) → s (t, c n) (t, c n) ∧ ∀ w, r (d, n) w → w.1 < d → s (t, c n) w)
    (hct : ∀ n m, rep n = rep m → c n = c m) :
    ∃ q, IsTree q ∧ Ext q r ∧ Ext q s ∧ (∀ n, r (d, n) (d, n) → q (d, n) (t, c n)) ∧
      ∀ u, q u u → r u u ∨ s u u := by
  have hq := glue_isTree hr hs hd htd hst (fun h h' ↦ hrs.sub ⟨h, h'⟩) hc hct
  have hsd {a} (h : IsLevel s a) : a < d := (hst _ h).trans_lt htd
  have hqs {a i} (ha : a < d) (h : glue r s d t c (a, i) (a, i)) : s (a, i) (a, i) := by
    rcases h with h | h | ⟨n, h, h'⟩
    exacts [hrs.sub ⟨h, ha⟩, h, ((hr.le h).not_gt ha).elim]
  refine ⟨_, hq, ⟨.inl, fun {a i} hi h ha ↦ ?_⟩, ⟨fun h ↦ .inr (.inl h), fun {a i} hi h ha ↦ ?_⟩,
    fun n hn ↦ .inr (.inr ⟨n, hn, (hc n hn).1⟩), fun u hu ↦ ?_⟩
  rotate_left 2
  · rcases hu with h | h | ⟨n, h, h'⟩
    exacts [.inl h, .inr h, .inl (hr.left h)]
  · rcases lt_or_ge a d with had | had
    · obtain ⟨m, hm, hmr, h₁⟩ := hrs.approx hi (hqs had h) (isLevel_below.mpr ⟨ha, had⟩)
      refine ⟨m, hm, hmr.1, fun {e k l} he hel hk hl ↦ ?_⟩
      obtain ⟨b, hb⟩ := hel
      have hed := he.trans had
      obtain ⟨k', hk'⟩ := hs.total (hqs had h) (hrs.sub ⟨hb, hed⟩) he
      obtain ⟨l', hl'⟩ := hs.total (hrs.sub hmr) (hrs.sub ⟨hb, hed⟩) he
      rw [hq.uniq hk (.inr (.inl hk')), hq.uniq hl (.inr (.inl hl'))]
      exact h₁ he (isLevel_below.mpr ⟨⟨b, hb⟩, hed⟩) hk' hl'
    · refine ⟨i, hi, ?_, fun _ _ h1 h2 ↦ by rw [hq.uniq h1 h2]⟩
      rcases h with h | h | ⟨n, h, h'⟩
      exacts [h, (had.not_gt (hsd ⟨i, h⟩)).elim, hr.left h]
  · exact ⟨i, hi, hqs (hsd ha) h, fun _ _ h1 h2 ↦ by rw [hq.uniq h1 h2]⟩

/-! ### Copies of the part above a level -/

/-- The nodes at levels from `d` on are moved by `3 * N`. -/
private def shift (d : L) (N : ℕ) (u : L × ℕ) : L × ℕ := if u.1 < d then u else (u.1, u.2 + 3 * N)

private theorem shift_low {N : ℕ} (h : u.1 < d) : shift d N u = u := ite_eq_left h

private theorem shift_high {N : ℕ} (h : d ≤ u.1) : shift d N u = (u.1, u.2 + 3 * N) :=
  ite_eq_right h.not_gt

private theorem shift_fst {N : ℕ} : (shift d N u).1 = u.1 := by
  unfold shift
  split_ifs <;> rfl

private theorem rep_add (N n : ℕ) : rep (n + 3 * N) = rep n + 3 * N := by
  simp only [rep]
  split_ifs <;> omega

private theorem act_add (N n : ℕ) : Act (n + 3 * N) ↔ Act n := by
  simp [Act, Nat.add_mul_mod_self_left]

/-- **Copies.** All nodes at levels from `d` on have copies with the same predecessors below `d`,
and with predecessors of the same kind at the levels from `d` on. The numbers of the copies are
large. -/
theorem IsTree.exists_copy (h : IsTree p) (d : L) : ∃ q N, IsTree q ∧ Ext q p ∧
    (∀ a, IsLevel q a → IsLevel p a) ∧ (∀ a n, p (a, n) (a, n) → n < 3 * N) ∧
    (∀ {a n b m}, d ≤ a → d ≤ b → p (a, n) (b, m) → q (a, n + 3 * N) (b, m + 3 * N)) ∧
    ∀ {a n v}, d ≤ a → v.1 < d → p (a, n) v → q (a, n + 3 * N) v := by
  obtain ⟨N, hN⟩ := exists_bound h
  have hN {a n} (hn : p (a, n) (a, n)) : n < 3 * N := by have := hN a n hn; omega
  let q : L × ℕ → L × ℕ → Prop := fun u v ↦
    p u v ∨ ∃ u' v', p u' v' ∧ shift d N u' = u ∧ shift d N v' = v
  have hinj {u v} (h : shift d N u = shift d N v) : u = v := by
    have h1 : u.1 = v.1 := by rw [← shift_fst (d := d) (N := N) (u := u), h, shift_fst]
    rcases lt_or_ge u.1 d with hu | hu
    · rwa [shift_low hu, shift_low (h1 ▸ hu)] at h
    · rw [shift_high hu, shift_high (h1 ▸ hu)] at h
      exact Prod.ext h1 (by simpa using (Prod.mk.inj h).2)
  -- a node of `p` in the copy is below `d`
  have hlow {u} (hu : p u u) (h : p (shift d N u) (shift d N u)) : u.1 < d := by
    by_contra! hd
    rw [shift_high hd] at h
    have := hN h
    omega
  have hql (a : L) : IsLevel q a → IsLevel p a := by
    rintro ⟨n, hn | ⟨u, v, huv, hu, -⟩⟩
    · exact ⟨n, hn⟩
    · have h1 : u.1 = a := by rw [← shift_fst (d := d) (N := N), hu]
      exact h1 ▸ h.level_left huv
  refine ⟨q, N, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨.inl, ?_⟩, hql, fun a n hn ↦ hN hn,
    fun {a n b m} ha hb hab ↦ .inr ⟨_, _, hab, shift_high ha, shift_high hb⟩,
    fun {a n v} ha hv hav ↦ .inr ⟨_, _, hav, shift_high ha, shift_low hv⟩⟩
  · refine finite_of_nodes ((finite_nodes h).union ((finite_nodes h).image (shift d N))) ?_
    rintro u v (hu | ⟨u, v, hu, rfl, rfl⟩)
    exacts [⟨.inl (h.left hu), .inl (h.right hu)⟩,
      ⟨.inr ⟨u, h.left hu, rfl⟩, .inr ⟨v, h.right hu, rfl⟩⟩]
  · rintro u v (hu | ⟨u, v, hu, rfl, rfl⟩)
    exacts [.inl (h.left hu), .inr ⟨u, u, h.left hu, rfl, rfl⟩]
  · rintro u v (hu | ⟨u, v, hu, rfl, rfl⟩)
    exacts [.inl (h.right hu), .inr ⟨v, v, h.right hu, rfl, rfl⟩]
  · rintro u v (hu | ⟨u, v, hu, rfl, rfl⟩)
    · exact h.lt hu
    · rw [shift_fst, shift_fst]
      exact (h.lt hu).imp_left fun h ↦ congrArg _ h
  · rintro u v w (hu | ⟨u, v, hu, rfl, rfl⟩) (hv | ⟨v', w, hv, hv', rfl⟩)
    · exact .inl (h.trans hu hv)
    · have h1 := hlow (h.left hv) (hv' ▸ h.right hu)
      rw [shift_low h1] at hv'
      rw [shift_low ((h.le hv).trans_lt h1)]
      exact .inl (h.trans hu (hv' ▸ hv))
    · have h1 := hlow (h.right hu) (h.left hv)
      rw [shift_low h1] at hv
      exact .inr ⟨u, w, h.trans hu hv, rfl, shift_low ((h.le hv).trans_lt h1)⟩
    · obtain rfl := hinj hv'
      exact .inr ⟨u, w, h.trans hu hv, rfl, rfl⟩
  · intro u w hu hw hl
    obtain ⟨b, hb⟩ := hql w.1 ⟨w.2, hw⟩
    rcases hu with hu | ⟨u, _, hu, rfl, -⟩
    · exact (h.total hu hb hl).imp fun _ h ↦ .inl h
    · rw [shift_fst] at hl
      obtain ⟨k, hk⟩ := h.total (h.left hu) hb hl
      refine ⟨(shift d N (w.1, k)).2, .inr ⟨u, _, hk, rfl, ?_⟩⟩
      exact Prod.ext shift_fst rfl
  · rintro u a i j (hu | ⟨u, v, hu, rfl, hv⟩) (hu' | ⟨u', v', hu', h1, hv'⟩)
    · exact h.uniq hu hu'
    · have h2 := hlow (h.left hu') (h1 ▸ h.left hu)
      rw [shift_low h2] at h1
      rw [shift_low ((h.le hu').trans_lt h2)] at hv'
      exact h.uniq hu (h1 ▸ hv' ▸ hu')
    · have h2 := hlow (h.left hu) (h.left hu')
      rw [shift_low h2] at hu'
      rw [shift_low ((h.le hu).trans_lt h2)] at hv
      exact h.uniq (hv ▸ hu) hu'
    · obtain rfl := hinj h1
      have h2 : v = v' := by
        have h3 : v.1 = v'.1 := by
          rw [← shift_fst (d := d) (N := N) (u := v), hv, ← shift_fst (d := d) (N := N) (u := v'),
            hv']
        exact Prod.ext h3 (h.uniq (d := v.1) hu (h3 ▸ hu'))
      exact (Prod.mk.inj (hv.symm.trans (h2 ▸ hv'))).2
  · rintro a i j hij (hu | ⟨⟨b, u⟩, _, hu, hv, -⟩)
    · exact .inl (h.twin_node hij hu)
    · rcases lt_or_ge b d with hb | hb
      · rw [shift_low hb] at hv
        exact .inl (h.twin_node hij (hv ▸ h.left hu))
      · rw [shift_high hb] at hv
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj hv
        dsimp only at hij
        have h1 : 3 * N ≤ j ∧ rep u = rep (j - 3 * N) := by
          rw [rep_add] at hij
          simp only [rep] at hij ⊢
          split_ifs at hij ⊢ <;> omega
        have h2 := h.twin_node h1.2 (h.left hu)
        exact .inr ⟨_, _, h2, by rw [shift_high hb]; simp [Nat.sub_add_cancel h1.1],
          by rw [shift_high hb]; simp [Nat.sub_add_cancel h1.1]⟩
  · rintro a i j v hij (hu | ⟨⟨b, u⟩, v, hu, hv, rfl⟩) hl
    · exact .inl (h.twin hij hu hl)
    · rw [shift_fst] at hl
      rcases lt_or_ge b d with hb | hb
      · rw [shift_low hb] at hv
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj hv
        rw [shift_low (hl.trans hb)]
        exact .inl (h.twin hij hu hl)
      · rw [shift_high hb] at hv
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj hv
        dsimp only at hij
        have h1 : 3 * N ≤ j ∧ rep u = rep (j - 3 * N) := by
          rw [rep_add] at hij
          simp only [rep] at hij ⊢
          split_ifs at hij ⊢ <;> omega
        exact .inr ⟨_, _, h.twin h1.2 hu hl,
          by rw [shift_high hb]; simp [Nat.sub_add_cancel h1.1], rfl⟩
  · intro a i hi
    obtain ⟨j, hj⟩ := hql a ⟨i, hi⟩
    exact (h.active hj).imp fun _ h ↦ ⟨h.1, .inl h.2⟩
  · rintro a i hi (hu | ⟨⟨b, u⟩, _, hu, hv, -⟩) ha
    · refine ⟨i, hi, hu, fun {e k l} he hep h1 h2 ↦ ?_⟩
      obtain ⟨c, hc⟩ := hep
      have hun {k} (h1 : q (a, i) (e, k)) : p (a, i) (e, k) := by
        rcases h1 with h1 | ⟨u, v, h1, h2, h3⟩
        · exact h1
        · have h4 := hlow (h.left h1) (h2 ▸ hu)
          rw [shift_low h4] at h2
          rw [shift_low ((h.le h1).trans_lt h4)] at h3
          exact h2 ▸ h3 ▸ h1
      rw [h.uniq (hun h1) (hun h2)]
    · have hu := h.left hu
      have hb : b = a := by simpa [shift_fst] using congrArg Prod.fst hv
      subst hb
      have hact : Act u := by
        rcases lt_or_ge b d with hb | hb
        · rw [shift_low hb] at hv
          exact (Prod.mk.inj hv).2 ▸ hi
        · rw [shift_high hb] at hv
          exact (act_add N u).mp ((Prod.mk.inj hv).2 ▸ hi)
      refine ⟨u, hact, hu, fun {e k l} he hep h1 h2 ↦ ?_⟩
      obtain ⟨c, hc⟩ := hep
      obtain ⟨m, hm⟩ := h.total hu hc he
      -- the predecessors of the two nodes at `e` are `m` and its image
      have hl : Act l ↔ Act m := by
        rcases h2 with h2 | ⟨u', v, h2, h3, h4⟩
        · rw [h.uniq h2 hm]
        · have h5 := hlow (h.left h2) (h3 ▸ hu)
          rw [shift_low h5] at h3
          rw [shift_low ((h.le h2).trans_lt h5)] at h4
          rw [h.uniq (n := l) (h3 ▸ h4 ▸ h2) hm]
      have hk : Act k ↔ Act m := by
        have aux {v} (hv₁ : p (b, u) v) (hv₂ : shift d N v = (e, k)) : Act k ↔ Act m := by
          have h5 : v.1 = e := by simpa [shift_fst] using congrArg Prod.fst hv₂
          subst h5
          obtain rfl := h.uniq (u := (b, u)) (d := v.1) (n := v.2) (m := m) hv₁ hm
          rcases lt_or_ge v.1 d with hv | hv
          · rw [shift_low hv] at hv₂
            exact iff_of_eq (congrArg Act (congrArg Prod.snd hv₂).symm)
          · rw [shift_high hv] at hv₂
            rw [← (Prod.mk.inj hv₂).2, act_add]
        rcases h1 with h1 | ⟨u', v, h2, h3, h4⟩
        · have h6 : p (shift d N (b, u)) (shift d N (b, u)) := hv ▸ h.left h1
          have h5 := hlow hu h6
          rw [shift_low h5] at hv
          exact aux (hv ▸ h1) (shift_low (he.trans h5))
        · obtain rfl := hinj (h3.trans hv.symm)
          exact aux h2 h4
      exact hk.trans hl.symm

/-! ### New levels -/

/-- Two copies of each node at the highest level `e`, at a new level `x`. -/
private def addTop (p : L × ℕ → L × ℕ → Prop) (e x : L) (u v : L × ℕ) : Prop :=
  p u v ∨ u.1 = x ∧ u.2 % 3 < 2 ∧ p (e, u.2 / 3) (e, u.2 / 3) ∧ (v = u ∨ p (e, u.2 / 3) v)

private theorem rep_div {i j : ℕ} (h : rep i = rep j) (hi : i % 3 < 2) :
    j % 3 < 2 ∧ j / 3 = i / 3 := by
  simp only [rep] at h
  split_ifs at h <;> omega

private theorem exists_top (h : IsTree p) {x : L} (he : IsLevel p e)
    (htop : ∀ a, IsLevel p a → a ≤ e) (hex : e < x) : ∃ q, IsTree q ∧ Ext q p ∧
      (∀ a, IsLevel q a → a ≤ x) ∧ (∀ k, p (e, k) (e, k) → ∀ i < 2,
        q (x, 3 * k + i) (x, 3 * k + i) ∧ ∀ v, p (e, k) v → q (x, 3 * k + i) v) ∧
      ∀ u, u.1 ≠ x → q u u → p u u := by
  have hlt {u v} (hp : p u v) : u.1 < x := (htop _ (h.level_left hp)).trans_lt hex
  have hlt' {u v} (hp : p u v) : v.1 < x := hlt (h.right hp)
  obtain ⟨n₀, hn₀⟩ := he
  have hnew {k i} (hk : p (e, k) (e, k)) (hi : i < 2) {v}
      (hv : v = (x, 3 * k + i) ∨ p (e, k) v) : addTop p e x (x, 3 * k + i) v := by
    have h1 : (3 * k + i) / 3 = k := by omega
    refine .inr ⟨rfl, ?_, ?_, ?_⟩ <;> dsimp only
    exacts [by omega, by rwa [h1], by rwa [h1]]
  refine ⟨addTop p e x, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨.inl, ?_⟩, ?_, fun k hk i hi ↦
    ⟨hnew hk hi (.inl rfl), fun v hv ↦ hnew hk hi (.inr hv)⟩,
    fun u hux hu ↦ hu.elim id fun h ↦ (hux h.1).elim⟩
  · obtain ⟨N, hN⟩ := exists_bound h
    refine finite_of_nodes ((finite_nodes h).union
      ((Set.finite_le_nat (3 * N + 2)).image fun n ↦ (x, n))) ?_
    have hb {n : ℕ} (hn : p (e, n / 3) (e, n / 3)) : n ≤ 3 * N + 2 := by
      have := hN _ _ hn
      omega
    rintro ⟨a, n⟩ v (hp | ⟨rfl, -, hn, rfl | hv⟩)
    exacts [⟨.inl (h.left hp), .inl (h.right hp)⟩, ⟨.inr ⟨n, hb hn, rfl⟩, .inr ⟨n, hb hn, rfl⟩⟩,
      ⟨.inr ⟨n, hb hn, rfl⟩, .inl (h.right hv)⟩]
  · rintro u v (hp | ⟨h1, h2, h3, -⟩)
    exacts [.inl (h.left hp), .inr ⟨h1, h2, h3, .inl rfl⟩]
  · rintro u v (hp | ⟨h1, h2, h3, rfl | hv⟩)
    exacts [.inl (h.right hp), .inr ⟨h1, h2, h3, .inl rfl⟩, .inl (h.right hv)]
  · rintro u v (hp | ⟨h1, -, -, rfl | hv⟩)
    exacts [h.lt hp, .inl rfl, .inr (h1 ▸ hlt' hv)]
  · rintro u v w (hp | ⟨h1, h2, h3, rfl | hv⟩) (hp' | ⟨h1', h2', h3', hv'⟩)
    · exact .inl (h.trans hp hp')
    · exact ((hlt' hp).ne h1').elim
    · exact .inl hp'
    · exact .inr ⟨h1', h2', h3', hv'⟩
    · exact .inr ⟨h1, h2, h3, .inr (h.trans hv hp')⟩
    · exact ((hlt' hv).ne h1').elim
  · rintro u w hu hw hl
    have hux : u.1 ≤ x := by
      rcases hu with hu | ⟨hu, -⟩
      exacts [(hlt hu).le, hu.le]
    have hw : p w w := by
      rcases hw with hw | ⟨hw, -⟩
      exacts [hw, (hl.trans_le hux).ne hw |>.elim]
    rcases hu with hu | ⟨h1, h2, h3, -⟩
    · exact (h.total hu hw hl).imp fun _ h ↦ .inl h
    · rcases (htop _ ⟨w.2, hw⟩).eq_or_lt with hwe | hwe
      · exact ⟨u.2 / 3, .inr ⟨h1, h2, h3, .inr (hwe ▸ h3)⟩⟩
      · exact (h.total h3 hw hwe).imp fun _ h ↦ .inr ⟨h1, h2, h3, .inr h⟩
  · rintro ⟨a, l⟩ b i j (hu | ⟨h1, h2, h3, h4⟩) (hu' | ⟨h1', h2', h3', h4'⟩)
    · exact h.uniq hu hu'
    · exact ((hlt hu).ne h1').elim
    · exact ((hlt hu').ne h1).elim
    · rcases h4 with h4 | h4 <;> rcases h4' with h4' | h4'
      · exact congrArg Prod.snd (h4.trans h4'.symm)
      · exact ((hlt' h4').ne ((congrArg Prod.fst h4).trans h1)).elim
      · exact ((hlt' h4).ne ((congrArg Prod.fst h4').trans h1)).elim
      · exact h.uniq h4 h4'
  · rintro a i j hij (hu | ⟨h1, h2, h3, -⟩)
    · exact .inl (h.twin_node hij hu)
    · obtain ⟨h4, h5⟩ := rep_div hij h2
      exact .inr ⟨h1, h4, by dsimp only at h3 ⊢; rwa [h5], .inl rfl⟩
  · rintro a i j v hij (hu | ⟨h1, h2, h3, rfl | hv⟩) hl
    · exact .inl (h.twin hij hu hl)
    · exact (lt_irrefl _ hl).elim
    · obtain ⟨h4, h5⟩ := rep_div hij h2
      dsimp only at h3 hv
      exact .inr ⟨h1, h4, by dsimp only; rwa [h5], .inr (by dsimp only; rwa [h5])⟩
  · rintro a i (hu | ⟨h1, h2, h3, -⟩)
    · exact (h.active hu).imp fun _ h ↦ ⟨h.1, .inl h.2⟩
    · obtain rfl : a = x := h1
      exact ⟨3 * n₀ + 1, by simp [Act, Nat.add_mod], hnew hn₀ (by omega) (.inl rfl)⟩
  · rintro a i hi (hu | ⟨h1, -⟩) ⟨m, hm⟩
    · have hun {v} (hv : addTop p e x (a, i) v) : p (a, i) v := by
        rcases hv with hv | ⟨hv, -⟩
        exacts [hv, ((hlt hu).ne hv).elim]
      exact ⟨i, hi, hu, fun _ _ h1 h2 ↦ by rw [h.uniq (hun h1) (hun h2)]⟩
    · exact ((hlt hm).ne h1).elim
  · rintro a ⟨n, hn | ⟨h1, -⟩⟩
    exacts [(hlt hn).le, h1.le]

/-- **Gluing at given nodes.** Let `d` be a level of the tree `r`, and let `s` extend the part of
`r` below `d`, with levels below `d`. For each node `(d, n)` of `r` let `w n` be a node of `s` above
all predecessors of `(d, n)`, the same for the two members of a pair of twins. Then `r` and `s` have
a common extension in which `w n` is a predecessor of `(d, n)`. -/
theorem IsTree.exists_glue_nodes (hr : IsTree r) (hs : IsTree s) (hd : IsLevel r d)
    (hrs : Ext s (below r d)) (hsd : ∀ a, IsLevel s a → a < d) {w : ℕ → L × ℕ}
    (hw : ∀ n, r (d, n) (d, n) → s (w n) (w n) ∧ ∀ v, r (d, n) v → v.1 < d → s (w n) v)
    (hwt : ∀ n m, rep n = rep m → w n = w m) :
    ∃ q, IsTree q ∧ Ext q r ∧ Ext q s ∧ (∀ n, r (d, n) (d, n) → q (d, n) (w n)) ∧
      ∀ u, d ≤ u.1 → q u u → r u u := by
  classical
  obtain ⟨n₀, hn₀⟩ := hd
  obtain ⟨t, ht, htop⟩ := Set.exists_max_image _ id (finite_levels hs)
    ⟨_, (w n₀).2, (hw n₀ hn₀).1⟩
  have hF : {n | r (d, n) (d, n)}.Finite :=
    (finite_nodes hr).preimage (f := fun n ↦ (d, n)) fun _ _ _ _ h ↦ (Prod.mk.inj h).2
  obtain ⟨s', hs', hss, hl, hu⟩ := hs.exists_above_finite ht htop (hF.toFinset.image w)
    fun u hu ↦ by
      obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hu
      exact (hw n (hF.mem_toFinset.mp hn)).1
  let c (n : ℕ) : ℕ := if h : ∃ k, s' (t, k) (w n) then h.choose else 0
  have hc (n : ℕ) (hn : r (d, n) (d, n)) : s' (t, c n) (w n) := by
    have h := hu (w n) (Finset.mem_image.mpr ⟨n, hF.mem_toFinset.mpr hn, rfl⟩)
    simp only [c, h, dite_true]
    exact h.choose_spec
  obtain ⟨q, hq, hqr, hqs, hqc, hqn⟩ := hr.exists_glue hs' ⟨n₀, hn₀⟩ (hsd t ht)
    (fun a ha ↦ htop a (hl a ha)) (hss.trans hs' hs hrs) (c := c)
    (fun n hn ↦ ⟨hs'.left (hc n hn), fun v hv hvd ↦
      hs'.trans (hc n hn) (hss.sub ((hw n hn).2 v hv hvd))⟩)
    fun n m hnm ↦ by simp only [c, hwt n m hnm]
  exact ⟨q, hq, hqr, hqs.trans hq hs' hss, fun n hn ↦ hq.trans (hqc n hn) (hqs.sub (hc n hn)),
    fun u hu hqu ↦ (hqn u hqu).resolve_right fun h ↦
      ((hsd _ (hl _ ⟨u.2, h⟩)).not_ge hu).elim⟩

/-- The predecessors of a node at the levels below `d` are those of its predecessor at the highest
of these levels. -/
theorem IsTree.of_max (h : IsTree p) (hk : p u (e, k)) (hv : p u v) (hvd : v.1 < d)
    (htop : ∀ a, IsLevel p a → a < d → a ≤ e) : p (e, k) v := by
  rcases (htop v.1 (h.level_right hv) hvd).eq_or_lt with h1 | h1
  · obtain rfl : v = (e, k) := Prod.ext h1 (h.uniq (d := v.1) (n := v.2) hv (h1 ▸ hk))
    exact h.right hk
  · obtain ⟨j, hj⟩ := h.total (h.right hk) (h.right hv) h1
    have h2 : v = (v.1, j) := Prod.ext rfl (h.uniq (d := v.1) (n := v.2) hv (h.trans hk hj))
    exact h2 ▸ hj

/-- **Gluing at some nodes.** As `IsTree.exists_glue_nodes`, but nodes of `s` are prescribed only
for some nodes at `d`. -/
theorem IsTree.exists_common (hr : IsTree r) (hs : IsTree s) (hd : IsLevel r d)
    (hrs : Ext s (below r d)) (hsd : ∀ a, IsLevel s a → a < d) (he : ∃ e < d, IsLevel r e)
    {ι : Type*} {ν : ι → ℕ} {w : ι → L × ℕ} (hν : ∀ i, r (d, ν i) (d, ν i))
    (hw : ∀ i, s (w i) (w i) ∧ ∀ v, r (d, ν i) v → v.1 < d → s (w i) v)
    (hi : ∀ i j, rep (ν i) = rep (ν j) → w i = w j) :
    ∃ q, IsTree q ∧ Ext q r ∧ Ext q s ∧ (∀ i, q (d, ν i) (w i)) ∧
      ∀ u, d ≤ u.1 → q u u → r u u := by
  classical
  obtain ⟨e₀, he₀, he₀'⟩ := he
  obtain ⟨e, he, htop⟩ := Set.exists_max_image _ id (finite_levels (isTree_below hr d))
    ⟨e₀, isLevel_below.mpr ⟨he₀', he₀⟩⟩
  obtain ⟨⟨n₀, hn₀⟩, hed⟩ := isLevel_below.mp he
  have hrr (n : ℕ) : rep n = rep (rep n) := by
    simp only [rep]
    split_ifs <;> omega
  let w' (n : ℕ) : L × ℕ := if h : ∃ i, rep (ν i) = rep n then w h.choose else
    (e, if h : ∃ k, r (d, rep n) (e, k) then h.choose else 0)
  obtain ⟨q, hq, hqr, hqs, hqw, hqn⟩ := hr.exists_glue_nodes hs hd hrs hsd (w := w') (fun n hn ↦ by
    by_cases h : ∃ i, rep (ν i) = rep n
    · simp only [w', h, dite_true]
      exact ⟨(hw _).1, fun v hv hvd ↦ (hw _).2 v (hr.twin h.choose_spec.symm hv hvd) hvd⟩
    · have h1 : ∃ k, r (d, rep n) (e, k) := hr.total (hr.twin_node (hrr n) hn) hn₀ hed
      simp only [w', h, h1, dite_true, dite_false]
      have h2 := hr.twin (hrr n).symm h1.choose_spec hed
      exact ⟨hrs.sub ⟨hr.right h2, hed⟩, fun v hv hvd ↦ hrs.sub ⟨hr.of_max h2 hv hvd fun a ha had ↦
        htop a (isLevel_below.mpr ⟨ha, had⟩), hed⟩⟩) fun n m hnm ↦ by simp only [w', hnm]
  refine ⟨q, hq, hqr, hqs, fun i ↦ ?_, hqn⟩
  have h : ∃ j, rep (ν j) = rep (ν i) := ⟨i, rfl⟩
  have h1 := hqw (ν i) (hν i)
  simp only [w', h, dite_true] at h1
  rwa [hi _ _ h.choose_spec] at h1

/-- **New levels.** An order `x` above some level is a level of an extension. If `d` is the next
level, then it can be prescribed for the nodes at `d` whether their predecessor at `x` is active,
in the same way for the two members of a pair of twins. -/
theorem IsTree.exists_level (h : IsTree p) {x : L} (hx : ¬ IsLevel p x) (he : ∃ e < x, IsLevel p e)
    {B : ℕ → Prop} (hB : ∀ n m, rep n = rep m → (B n ↔ B m)) : ∃ q, IsTree q ∧ Ext q p ∧
      IsLevel q x ∧ (∀ d, IsLevel p d → x < d → (∀ a, IsLevel p a → x < a → d ≤ a) →
        ∀ n, p (d, n) (d, n) → ∃ k, q (d, n) (x, k) ∧ (Act k ↔ B n)) ∧
      ∀ u, u.1 ≠ x → q u u → p u u := by
  classical
  obtain ⟨e₀, he₀, he₀'⟩ := he
  have hb := isTree_below h x
  obtain ⟨e, he, htop⟩ := Set.exists_max_image _ id (finite_levels hb)
    ⟨e₀, isLevel_below.mpr ⟨he₀', he₀⟩⟩
  have hex := (isLevel_below.mp he).2
  obtain ⟨s, hs, hsb, hsx, hsn, hsn'⟩ := exists_top hb he htop hex
  obtain ⟨n₀, hn₀⟩ := he
  have hslev : IsLevel s x := ⟨_, (hsn n₀ hn₀ 0 (by omega)).1⟩
  by_cases hd : ∃ d, IsLevel p d ∧ x < d
  · obtain ⟨d, ⟨hd, hxd⟩, hmin⟩ := Set.exists_min_image {d | IsLevel p d ∧ x < d} id
      ((finite_levels h).subset fun _ h ↦ h.1) hd
    have hbd {u v} (hp : p u v) (hu : u.1 < d) : u.1 < x := by
      rcases lt_trichotomy u.1 x with h1 | h1 | h1
      · exact h1
      · exact (hx (h1 ▸ h.level_left hp)).elim
      · exact ((hmin _ ⟨h.level_left hp, h1⟩).not_gt hu).elim
    -- the predecessor at `e`
    have hpr (n : ℕ) (hn : p (d, n) (d, n)) : ∃ k, p (d, n) (e, k) :=
      h.total hn hn₀.1 (hex.trans hxd)
    let k (n : ℕ) : ℕ := if h : ∃ k, p (d, rep n) (e, k) then h.choose else 0
    have hrr (n : ℕ) : rep n = rep (rep n) := by
      simp only [rep]
      split_ifs <;> omega
    have hk (n : ℕ) (hn : p (d, n) (d, n)) : p (d, n) (e, k n) := by
      have h1 := hpr _ (h.twin_node (hrr n) hn)
      simp only [k, h1, dite_true]
      exact h.twin (hrr n).symm h1.choose_spec (hex.trans hxd)
    let c (n : ℕ) : ℕ := 3 * k n + if B n then 1 else 0
    have hw (n : ℕ) (hn : p (d, n) (d, n)) := hsn (k n) ⟨h.right (hk n hn), hex⟩
      (if B n then 1 else 0) (by split_ifs <;> omega)
    have hwv (n : ℕ) (hn : p (d, n) (d, n)) (v : L × ℕ) (hv : p (d, n) v) (hvd : v.1 < d) :
        s (x, c n) v := (hw n hn).2 v ⟨h.of_max (hk n hn) hv hvd fun a ha had ↦
      htop a (isLevel_below.mpr ⟨ha, by
        obtain ⟨m, hm⟩ := ha
        exact hbd hm had⟩), hex⟩
    obtain ⟨q, hq, hqp, hqs, hqw, hqn⟩ := h.exists_glue hs hd hxd hsx (c := c)
      ⟨fun h1 ↦ hsb.sub ⟨h1.1, hbd h1.1 h1.2⟩, fun hn h1 h2 ↦ by
        obtain ⟨⟨a, ha⟩, h2⟩ := isLevel_below.mp h2
        obtain ⟨m, hm, hmp, h3⟩ := hsb.approx hn h1 (isLevel_below.mpr ⟨⟨a, ha⟩, hbd ha h2⟩)
        exact ⟨m, hm, ⟨hmp.1, h2⟩, fun he hel ↦ h3 he (isLevel_below.mpr
          ⟨(isLevel_below.mp hel).1, he.trans hmp.2⟩)⟩⟩
      (fun n hn ↦ ⟨(hw n hn).1, hwv n hn⟩)
      fun n m hnm ↦ by simp only [c, k, hnm, hB n m hnm]
    refine ⟨q, hq, hqp, hslev.mono hqs.sub, fun a ha hxa hmina n hn ↦ ?_, fun u hux hu ↦
      (hqn u hu).elim id fun h ↦ ((hsn' u hux h).1)⟩
    obtain rfl : a = d := (hmina d hd hxd).antisymm (hmin a ⟨ha, hxa⟩)
    refine ⟨_, hqw n hn, ?_⟩
    simp only [Act, c]
    split_ifs with hBn <;> simp [hBn, Nat.add_mod]
  · push Not at hd
    have hbp {u v} (hp : p u v) : below p x u v :=
      ⟨hp, (hd _ (h.level_left hp)).lt_of_ne fun h1 ↦ hx (h1 ▸ h.level_left hp)⟩
    exact ⟨s, hs, ⟨fun h1 ↦ hsb.sub (hbp h1), fun hn h1 ⟨a, ha⟩ ↦ by
      obtain ⟨m, hm, hmp, h3⟩ := hsb.approx hn h1 ⟨a, hbp ha⟩
      exact ⟨m, hm, hmp.1, fun he ⟨b, hb⟩ ↦ h3 he ⟨b, hbp hb⟩⟩⟩, hslev,
      fun d hd' hxd ↦ ((hd d hd').not_gt hxd).elim, fun u hux hu ↦ (hsn' u hux hu).1⟩

/-- **Splitting.** Each node `(d, n)` has a copy at `d` in an extension with a new level `x`, such
that the two nodes have the same predecessors below `x`, and different kinds of predecessors
at `x`. -/
theorem IsTree.exists_split (h : IsTree p) (hn : p (d, n) (d, n)) {x : L} (hx : ¬ IsLevel p x)
    (he : ∃ e < x, IsLevel p e) (hxd : x < d) : ∃ q m, IsTree q ∧ Ext q p ∧ q (d, m) (d, m) ∧
      (∀ v, p (d, n) v → v.1 < x → q (d, m) v) ∧
      (∀ a i, p (d, n) (a, i) → ∃ j, q (d, m) (a, j) ∧ (Act i ↔ Act j)) ∧
      ∃ i j, q (d, n) (x, i) ∧ q (d, m) (x, j) ∧ Act j ∧ ¬ Act i := by
  obtain ⟨d₁, ⟨hd₁, hxd₁⟩, hmin⟩ := Set.exists_min_image {d | IsLevel p d ∧ x < d} id
    ((finite_levels h).subset fun _ h ↦ h.1) ⟨d, ⟨n, hn⟩, hxd⟩
  have hdd : d₁ ≤ d := hmin d ⟨⟨n, hn⟩, hxd⟩
  obtain ⟨r, N, hr, hrp, hl, hN, h1, h2⟩ := h.exists_copy d₁
  have hB (i j : ℕ) (hij : rep i = rep j) : 3 * N ≤ i ↔ 3 * N ≤ j := by
    simp only [rep] at hij
    split_ifs at hij <;> omega
  obtain ⟨q, hq, hqr, -, hqx, -⟩ := hr.exists_level (fun hx' ↦ hx (hl x hx'))
    (he.imp fun _ h ↦ ⟨h.1, h.2.mono hrp.sub⟩) hB
  have hqx := hqx d₁ (hd₁.mono hrp.sub) hxd₁ fun a ha hxa ↦ hmin a ⟨hl a ha, hxa⟩
  have hlow {v} (hv : p (d, n) v) (hvd : v.1 < d₁) : q (d, n + 3 * N) v :=
    hqr.sub (h2 hdd hvd hv)
  obtain ⟨k, hk⟩ : ∃ k, p (d, n) (d₁, k) := by
    rcases hdd.eq_or_lt with rfl | hdd
    · exact ⟨n, hn⟩
    · obtain ⟨a, ha⟩ := hd₁
      exact h.total hn ha hdd
  obtain ⟨i, hi, hi'⟩ := hqx k (hrp.sub (h.right hk))
  have hk' := h1 hdd le_rfl hk
  obtain ⟨j, hj, hj'⟩ := hqx (k + 3 * N) (hr.right hk')
  refine ⟨q, n + 3 * N, hq, hqr.trans hq hr hrp, hqr.sub (h1 hdd hdd hn),
    fun v hv hvx ↦ hlow hv (hvx.trans hxd₁), fun a l hl ↦ ?_, i, j,
    hq.trans (hqr.sub (hrp.sub hk)) hi, hq.trans (hqr.sub hk') hj, hj'.mpr (by omega), fun hi ↦ ?_⟩
  · rcases lt_or_ge a d₁ with ha | ha
    · exact ⟨l, hlow hl ha, Iff.rfl⟩
    · exact ⟨l + 3 * N, hqr.sub (h1 hdd ha hl), (act_add N l).symm⟩
  · have := hN _ _ (h.right hk)
    have := hi'.mp hi
    omega

end TopologyByExample.Forcing.GenericLSpace.FiniteTrees
