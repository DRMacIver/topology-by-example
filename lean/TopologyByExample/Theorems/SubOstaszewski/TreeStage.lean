/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.Order.SuccPred.Limit
public import TopologyByExample.Theorems.SubOstaszewski.Stage

/-!
# Systems of neighbourhoods on trees

Let the points of a well-order be the nodes of a tree, listed level by level. We construct a system
of neighbourhoods in which each neighbourhood of a node of limit level contains all sufficiently
high predecessors of the node, and in which every later point is in the closure of the set of nodes
of a limit level above a given node.

At a node `d` of limit level, enumerate the earlier points as `x j`, and take neighbourhoods of the
points `x j` which contain predecessors of the first few nodes of the level only if `x j` is a
predecessor of the same nodes. The sets `piece N c j` divide the earlier points, and `d` receives
those pieces that contain predecessors of `d`. At other levels the pieces are divided in such a way
that both halves accumulate at each of countably many sets.

The construction follows ideas from an unpublished construction of M. Dahroug, reported by
A. Dow and by A. Rinot and R. Shalev.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order

universe u v

namespace TopologyByExample.NeighbourhoodSystem

/-- Countably many infinite sets of natural numbers are split by one set. -/
theorem exists_split {ι : Type*} [Countable ι] (J : ι → Set ℕ) (hJ : ∀ i m, ∃ j ∈ J i, m ≤ j) :
    ∃ a : Set ℕ, ∀ i m, (∃ j ∈ a, m ≤ j ∧ j ∈ J i) ∧ ∃ j ∉ a, m ≤ j ∧ j ∈ J i := by
  cases isEmpty_or_nonempty ι
  · exact ⟨∅, fun i ↦ isEmptyElim i⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  choose g hg hgm using hJ
  -- the `n`th choice serves the set with number `(n / 2).unpair.1`
  let f : ℕ → ℕ := fun n ↦ n.rec (g (e 0) 0) fun n k ↦ g (e ((n + 1) / 2).unpair.1) (k + 1)
  have hf (n : ℕ) : f (n + 1) = g (e ((n + 1) / 2).unpair.1) (f n + 1) := rfl
  have hmono : StrictMono f := strictMono_nat_of_lt_succ fun n ↦ by
    rw [hf]
    exact hgm _ _
  have hfJ (n : ℕ) : f n ∈ J (e (n / 2).unpair.1) := by
    cases n with
    | zero => exact hg _ _
    | succ n => exact hg _ _
  refine ⟨{j | ∃ n, j = f (2 * n)}, fun i m ↦ ?_⟩
  obtain ⟨k, rfl⟩ := he i
  have hu : (Nat.pair k m).unpair.1 = k := by simp
  have hle : m ≤ Nat.pair k m := Nat.right_le_pair k m
  refine ⟨⟨f (2 * Nat.pair k m), ⟨_, rfl⟩, ?_, ?_⟩, f (2 * Nat.pair k m + 1), ?_, ?_, ?_⟩
  · exact (hle.trans (by lia)).trans (hmono.le_apply (x := 2 * Nat.pair k m))
  · have := hfJ (2 * Nat.pair k m)
    rwa [Nat.mul_div_cancel_left _ two_pos, hu] at this
  · rintro ⟨n, hn⟩
    have := hmono.injective (a₁ := 2 * Nat.pair k m + 1) (a₂ := 2 * n) hn
    lia
  · exact (hle.trans (by lia)).trans (hmono.le_apply (x := 2 * Nat.pair k m + 1))
  · have := hfJ (2 * Nat.pair k m + 1)
    rwa [show (2 * Nat.pair k m + 1) / 2 = Nat.pair k m by lia, hu] at this

/-- A tree whose nodes are listed level by level. Here `P s t` means that `s` is an initial segment
of `t`. -/
structure IsLevelTree {X : Type u} {L : Type v} [LinearOrder X] [LinearOrder L] [SuccOrder L]
    (P : X → X → Prop) (lev : X → L) : Prop where
  /-- The tree order is reflexive. -/
  refl (s : X) : P s s
  /-- The tree order is transitive. -/
  trans {s t v : X} (h : P s t) (h' : P t v) : P s v
  /-- The level increases along the tree order. -/
  lev_le {s t : X} (h : P s t) : lev s ≤ lev t
  /-- Predecessors of a node are comparable. -/
  lin {s t v : X} (h : P s v) (h' : P t v) (hl : lev s ≤ lev t) : P s t
  /-- Comparable nodes of one level are equal. -/
  eq_of_lev {s t : X} (h : P s t) (hl : lev s = lev t) : s = t
  /-- A node has a predecessor on each lower level. -/
  exists_pred (t : X) {a : L} (ha : a ≤ lev t) : ∃ s, lev s = a ∧ P s t
  /-- Lower levels come first. -/
  lt_of_lev {s t : X} (h : lev s < lev t) : s < t
  /-- Initial segments of the list are countable. -/
  countable_Iio (t : X) : (Iio t).Countable
  /-- Finitely many nodes of a level precede a given node. -/
  finite_le (t : X) : {s | lev s = lev t ∧ s ≤ t}.Finite
  /-- A node has infinitely many successors on each higher limit level. -/
  infinite_cone {a : L} (ha : IsSuccLimit a) {t : X} (ht : lev t < a) :
    {s | lev s = a ∧ P t s}.Infinite
  /-- A node of limit level is determined by its predecessors. -/
  eq_of_limit {s t : X} (hs : IsSuccLimit (lev s)) (h : lev s = lev t)
    (hp : ∀ v, P v s → lev v < lev s → P v t) : s = t
  /-- Each level is inhabited. -/
  exists_lev (a : L) : ∃ s, lev s = a

variable {X : Type u} {L : Type v} [LinearOrder X] [LinearOrder L] [SuccOrder L]
  {P : X → X → Prop} {lev : X → L}

/-- The sets to be kept dense. They consist of the nodes of a limit level above a given node, and
are considered from the next level on. -/
@[expose] def Cones (P : X → X → Prop) (lev : X → L) (b : X) (h : Set X) : Prop :=
  ∃ (a : L) (v : X), IsSuccLimit a ∧ lev v < a ∧ lev b = succ a ∧ (∀ x, lev x = succ a → b ≤ x) ∧
    h = {s | lev s = a ∧ P v s}

/-- The requirements on the row added at the node `d`. The infinite sets of the list `E` are to
have accumulation points. -/
structure IsTreeStage (P : X → X → Prop) (lev : X → L) (E : X → Set X) (N : X → ℕ → Set X) (d : X)
    (R : ℕ → Set X) : Prop where
  /-- The requirements of a stage. -/
  stage : IsStage N (Cones P lev) d R
  /-- At a limit level the sets contain all high predecessors. -/
  tail (hd : IsSuccLimit (lev d)) (n : ℕ) : ∃ a < lev d, ∀ p, P p d → a ≤ lev p → p ∈ R n
  /-- The point is separated from the predecessors of other nodes. -/
  sep {t : X} (ht : ¬ P d t) : ∃ n, ∀ p ∈ R n, ¬ P p t
  /-- At the other levels the earlier sets of the list have accumulation points. -/
  acc (hd : ¬ IsSuccLimit (lev d)) {z : X} (hz : z < d) (hE : (E z).Infinite) (hzd : E z ⊆ Iio d) :
    (∃ x < d, ∀ n, (N x n ∩ E z).Infinite) ∨ ∀ n, (R n ∩ E z).Infinite

namespace IsLevelTree

variable {E : X → Set X} (hT : IsLevelTree P lev)

include hT

theorem lev_mono {x y : X} (h : x ≤ y) : lev x ≤ lev y :=
  le_of_not_gt fun hlt ↦ (hT.lt_of_lev hlt).not_ge h

theorem lt_of_pred {s t : X} (h : P s t) (hne : s ≠ t) : s < t :=
  hT.lt_of_lev ((hT.lev_le h).lt_of_ne fun he ↦ hne (hT.eq_of_lev h he))

/-- The sets to be kept dense are cofinal in the point from which they are considered. -/
theorem cones_cofinal [NoMaxOrder L] {b : X} {h : Set X} (hb : Cones P lev b h) :
    h.Nonempty ∧ ∀ c < b, ∃ x ∈ h, c < x := by
  obtain ⟨a, v, ha, hv, hba, hbf, rfl⟩ := hb
  have hinf := hT.infinite_cone ha hv
  refine ⟨hinf.nonempty, fun c hc ↦ ?_⟩
  have hca : lev c ≤ a := lt_succ_iff.mp
    ((hba ▸ hT.lev_mono hc.le).lt_of_ne fun he ↦ (hbf c he).not_gt hc)
  rcases hca.lt_or_eq with hlt | rfl
  · obtain ⟨x, hx⟩ := hinf.nonempty
    exact ⟨x, hx, hT.lt_of_lev (hx.1 ▸ hlt)⟩
  · obtain ⟨x, hx, hxc⟩ := hinf.exists_notMem_finite (hT.finite_le c)
    exact ⟨x, hx, not_le.mp fun hle ↦ hxc ⟨hx.1, hle⟩⟩

variable [WellFoundedLT X] {N : X → ℕ → Set X} {d : X} {c : ℕ → X × ℕ}

/-- The predecessors of a node form a compact set, in a combinatorial formulation. -/
theorem exists_finset_pred [NoMaxOrder L] (hS : ∀ x < d, IsTreeStage P lev E N x (N x))
    (U : X → Set X) {s : X}
    (hs : ∀ p, P p s → p < d) (hU : ∀ p, P p s → ∃ n, N p n ⊆ U p) :
    ∃ F : Finset X, (∀ p ∈ F, P p s) ∧ ∀ q, P q s → ∃ p ∈ F, q ∈ U p := by
  classical
  induction s using WellFoundedLT.induction with
  | ind s ih =>
    have hss := hT.refl s
    obtain ⟨n, hn⟩ := hU s hss
    have hsU : s ∈ U s := hn ((hS s (hs s hss)).stage.mem n)
    -- it is enough to treat the predecessors of a smaller node
    have key {s' : X} (hs' : P s' s) (hlt : lev s' < lev s)
        (h : ∀ q, P q s → P q s' ∨ q ∈ U s) :
        ∃ F : Finset X, (∀ p ∈ F, P p s) ∧ ∀ q, P q s → ∃ p ∈ F, q ∈ U p := by
      obtain ⟨F, hF, hFU⟩ := ih s' (hT.lt_of_lev hlt) (fun p hp ↦ hs p (hT.trans hp hs'))
        fun p hp ↦ hU p (hT.trans hp hs')
      refine ⟨insert s F, fun p hp ↦ ?_, fun q hq ↦ ?_⟩
      · rcases Finset.mem_insert.mp hp with rfl | hp
        exacts [hss, hT.trans (hF p hp) hs']
      · rcases h q hq with hq | hq
        · obtain ⟨p, hp, hqp⟩ := hFU q hq
          exact ⟨p, Finset.mem_insert_of_mem hp, hqp⟩
        · exact ⟨s, Finset.mem_insert_self _ _, hq⟩
    rcases isMin_or_mem_range_succ_or_isSuccLimit (lev s) with hmin | ⟨a, ha⟩ | hlim
    · refine ⟨{s}, by simp [hss], fun q hq ↦ ⟨s, by simp, ?_⟩⟩
      rwa [hT.eq_of_lev hq ((hT.lev_le hq).antisymm (hmin (hT.lev_le hq)))]
    · have hlt : a < lev s := ha ▸ lt_succ a
      obtain ⟨s', rfl, hs'⟩ := hT.exists_pred s hlt.le
      refine key hs' hlt fun q hq ↦ ?_
      rcases (hT.lev_le hq).lt_or_eq with h | h
      · exact Or.inl (hT.lin hq hs' (lt_succ_iff.mp (ha ▸ h)))
      · exact Or.inr (hT.eq_of_lev hq h ▸ hsU)
    · obtain ⟨a, ha, hat⟩ := (hS s (hs s hss)).tail hlim n
      obtain ⟨s', rfl, hs'⟩ := hT.exists_pred s ha.le
      refine key hs' ha fun q hq ↦ ?_
      rcases le_total (lev q) (lev s') with h | h
      · exact Or.inl (hT.lin hq hs' h)
      · exact Or.inr (hn (hat q hq h))

/-- Only finitely many pieces meet the set of predecessors of a node. -/
theorem exists_forall_piece_disjoint [NoMaxOrder L] (hN : IsSystem N)
    (hS : ∀ x < d, IsTreeStage P lev E N x (N x)) (hc : ∀ x < d, ∃ i, x ∈ N (c i).1 (c i).2)
    {s : X} (hs : ∀ p, P p s → p < d) : ∃ k, ∀ j, k ≤ j → ∀ p ∈ piece N c j, ¬ P p s := by
  choose! J hJ using fun x (hx : x < d) ↦ exists_mem_piece hc hx
  obtain ⟨F, hF, hFU⟩ := hT.exists_finset_pred hS (fun p ↦ piece N c (J p)) hs fun p hp ↦
    (isCompact_piece (c := c) hN (J p)).2 p (hJ p (hs p hp))
  refine ⟨F.sup J + 1, fun j hj p hp hps ↦ ?_⟩
  obtain ⟨q, hq, hpq⟩ := hFU p hps
  have := Finset.le_sup (f := J) hq
  rw [← piece_unique hp hpq] at this
  lia

omit [WellFoundedLT X] in
/-- The points of finitely many of the sets which are predecessors of a node of limit level have
bounded level. -/
private theorem exists_lev_bound [NoMaxOrder L] {t : X} (ht : IsSuccLimit (lev t))
    (hN : IsSystem N) (hcd : ∀ i, (c i).1 < d) (htd : ¬ t < d)
    (hct : ∀ j, ¬ P (c j).1 t → ∀ p ∈ N (c j).1 (c j).2, ¬ P p t) (m : ℕ) :
    ∃ a < lev t, ∀ q, P q t → a ≤ lev q → ∀ j, q ∈ piece N c j → m ≤ j := by
  have h : ∃ a < lev t, ∀ j < m, lev (c j).1 < lev t → lev (c j).1 < a := by
    induction m with
    | zero =>
      obtain ⟨a, ha⟩ := not_isMin_iff.mp ht.not_isMin
      exact ⟨a, ha, by simp⟩
    | succ m ih =>
      obtain ⟨a, ha, h⟩ := ih
      by_cases hm : lev (c m).1 < lev t
      · refine ⟨max a (succ (lev (c m).1)), max_lt ha (ht.succ_lt hm), fun j hj hjt ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
        · exact lt_max_of_lt_left (h j hj hjt)
        · exact lt_max_of_lt_right (lt_succ _)
      · refine ⟨a, ha, fun j hj hjt ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
        · exact h j hj hjt
        · exact (hm hjt).elim
  obtain ⟨a, ha, h⟩ := h
  refine ⟨a, ha, fun q hq haq j hj ↦ not_lt.mp fun hjm ↦ ?_⟩
  have hcj : P (c j).1 t := by
    by_contra hcj
    exact hct j hcj q hj.1 hq
  have hlt : lev (c j).1 < lev t := (hT.lev_le hcj).lt_of_ne fun he ↦
    htd (hT.eq_of_lev hcj he ▸ hcd j)
  exact ((h j hjm hlt).trans_le haq).not_ge (hT.lev_mono ((hN _).le hj.1))

omit hT in
/-- An infinite set which is met by infinitely many of the chosen pieces, if it is met by infinitely
many pieces, has an accumulation point. -/
private theorem splitRow_acc {D : Set X} (hN : IsSystem N)
    (hc : ∀ x < d, ∃ i, x ∈ N (c i).1 (c i).2) (hcd : ∀ i, (c i).1 < d) {a : Set ℕ}
    (haD : (∀ m, ∃ j, m ≤ j ∧ (piece N c j ∩ D).Nonempty) →
      ∀ m, ∃ j ∈ a, m ≤ j ∧ (piece N c j ∩ D).Nonempty) (hD : D.Infinite) (hDd : D ⊆ Iio d) :
    (∃ x < d, ∀ n, (N x n ∩ D).Infinite) ∨ ∀ n, (splitRow N c a d n ∩ D).Infinite := by
  by_cases hf : ∀ j, (piece N c j ∩ D).Finite
  · refine Or.inr fun m ↦ ?_
    have h := haD fun k ↦ by
      by_contra! hk
      refine hD (((finite_lt_nat k).biUnion fun j _ ↦ hf j).subset fun y hy ↦ ?_)
      obtain ⟨j, hj⟩ := exists_mem_piece hc (hDd hy)
      have hjk : j < k := not_le.mp fun hle ↦ (hk j hle ▸ ⟨hj, hy⟩ : y ∈ (∅ : Set X))
      exact mem_iUnion₂.mpr ⟨j, hjk, hj, hy⟩
    choose f hfa hfm y hyp hyE using h
    intro hfin
    obtain ⟨M, hM⟩ : ∃ M, ∀ k, f (max m k) ≤ M := by
      have h : (range fun k ↦ y (max m k)).Finite := hfin.subset (by
        rintro _ ⟨k, rfl⟩
        exact ⟨Or.inr ⟨_, hfa _, (le_max_left _ _).trans (hfm _), hyp _⟩, hyE _⟩)
      have h' : (range fun k ↦ f (max m k)).Finite := by
        choose! g hg using fun x (hx : x < d) ↦ exists_mem_piece (N := N) hc hx
        refine (h.image g).subset ?_
        rintro _ ⟨k, rfl⟩
        exact ⟨_, mem_range_self k, piece_unique (hg _ (((hN _).le (hyp _).1).trans_lt (hcd _)))
          (hyp _)⟩
      obtain ⟨M, hM⟩ := h'.bddAbove
      exact ⟨M, fun k ↦ hM (mem_range_self k)⟩
    exact ((le_max_right m (M + 1)).trans (hfm _)).not_gt (Nat.lt_succ_of_le (hM (M + 1)))
  · left
    push Not at hf
    obtain ⟨j, hj⟩ := hf
    by_contra! hno
    let _ := topology N hN
    refine hj ((isCompact_piece (c := c) hN j).1.induction_on
      (p := fun s ↦ (s ∩ D).Finite) (by simp)
      (fun s t hst ht ↦ ht.subset (inter_subset_inter_left _ hst))
      (fun s t hs ht ↦ union_inter_distrib_right s t _ ▸ hs.union ht) fun y hy ↦ ?_)
    obtain ⟨i, hi⟩ := hno y (((hN _).le hy.1).trans_lt (hcd _))
    exact ⟨N y i, mem_nhdsWithin_of_mem_nhds ((hN.hasBasis y).mem_of_mem trivial),
      hi⟩

/-- **The step of the construction.** -/
theorem exists_isTreeStage [NoMaxOrder L] (hN : IsSystem N)
    (hS : ∀ x < d, IsTreeStage P lev E N x (N x)) : ∃ R, IsTreeStage P lev E N d R := by
  classical
  have hSt (x : X) (hx : x < d) := (hS x hx).stage
  have hH (b : X) (h : Set X) (hb : Cones P lev b h) := hT.cones_cofinal hb
  have hHlt {b : X} {h : Set X} (hb : Cones P lev b h) {x : X} (hx : x ∈ h) : x < b := by
    obtain ⟨a, v, -, -, hba, -, rfl⟩ := hb
    exact hT.lt_of_lev (hx.1 ▸ hba ▸ lt_succ a)
  rcases (Iio d).eq_empty_or_nonempty with he | hne
  · -- the first point is isolated
    have hno {x : X} (hx : x < d) : False := (he ▸ hx : x ∈ (∅ : Set X))
    refine ⟨fun _ ↦ {d}, ⟨fun _ ↦ rfl, fun hb ↦ (hb : _ = d).le, fun _ ↦ subset_rfl,
      fun hb ↦ (hno hb).elim, fun _ _ ↦ ⟨∅, by simp⟩, fun hb hbd ↦ ?_, fun hb hbd ↦ ?_⟩,
      fun hd n ↦ ?_, fun {t} ht ↦ ⟨0, ?_⟩, fun _ _ hz ↦ (hno hz).elim⟩
    · obtain ⟨x, hx⟩ := (hH _ _ hb).1
      exact (hno ((hHlt hb hx).trans_le hbd)).elim
    · obtain ⟨x, hx⟩ := (hH _ _ hb).1
      exact (hno ((hHlt hb hx).trans_le hbd)).elim
    · obtain ⟨a, ha⟩ := not_isMin_iff.mp hd.not_isMin
      obtain ⟨s, rfl, -⟩ := hT.exists_pred d ha.le
      exact (hno (hT.lt_of_lev ha)).elim
    · rintro p rfl
      exact ht
  obtain ⟨x, hx⟩ := (hT.countable_Iio d).exists_eq_range hne
  have hxd (j : ℕ) : x j < d := (hx ▸ mem_range_self j : x j ∈ Iio d)
  have hxs {y : X} (hy : y < d) : ∃ j, x j = y := (hx ▸ hy : y ∈ range x)
  -- another node of the level, not yet treated if the level is a limit
  obtain ⟨w, hwl, hw⟩ : ∃ w, lev w = lev d ∧ (IsSuccLimit (lev d) → d < w) := by
    by_cases hlim : IsSuccLimit (lev d)
    · obtain ⟨a, ha⟩ := not_isMin_iff.mp hlim.not_isMin
      obtain ⟨s, rfl⟩ := hT.exists_lev a
      obtain ⟨w, hw, hwd⟩ := (hT.infinite_cone hlim ha).exists_notMem_finite (hT.finite_le d)
      exact ⟨w, hw.1, fun _ ↦ not_le.mp fun hle ↦ hwd ⟨hw.1, hle⟩⟩
    · exact ⟨d, rfl, fun h ↦ (hlim h).elim⟩
  obtain ⟨V, hV0, hV1, hVs⟩ : ∃ V : ℕ → X, V 0 = d ∧ V 1 = w ∧
      ∀ t, lev t = lev d → ∃ i, V i = t := by
    obtain ⟨b, hb⟩ := hT.exists_lev (succ (lev d))
    have hc : {t | lev t = lev d}.Countable := (hT.countable_Iio b).mono fun t ht ↦
      hT.lt_of_lev (hb ▸ (ht : lev t = lev d) ▸ lt_succ _)
    obtain ⟨V, hV⟩ := hc.exists_eq_range ⟨d, rfl⟩
    refine ⟨fun | 0 => d | 1 => w | i + 2 => V i, rfl, rfl, fun t ht ↦ ?_⟩
    obtain ⟨i, hi⟩ := (hV ▸ ht : t ∈ range V)
    exact ⟨i + 2, hi⟩
  -- small neighbourhoods of the earlier points
  have hn (j : ℕ) : ∃ n, ∀ i ≤ j + 1, ¬ P (x j) (V i) → ∀ p ∈ N (x j) n, ¬ P p (V i) := by
    have h (i : ℕ) : ∃ n, ¬ P (x j) (V i) → ∀ p ∈ N (x j) n, ¬ P p (V i) := by
      by_cases hP : P (x j) (V i)
      · exact ⟨0, fun h ↦ (h hP).elim⟩
      · obtain ⟨n, hn⟩ := (hS _ (hxd j)).sep hP
        exact ⟨n, fun _ ↦ hn⟩
    choose m hm using h
    refine ⟨(Finset.range (j + 2)).sup m, fun i hi hP p hp ↦ hm i hP p ((hN _).anti ?_ hp)⟩
    exact Finset.le_sup (f := m) (Finset.mem_range.mpr (by lia))
  choose n hn using hn
  let c : ℕ → X × ℕ := fun j ↦ (x j, n j)
  have hcd (j : ℕ) : (c j).1 < d := hxd j
  have hc (y : X) (hy : y < d) : ∃ i, y ∈ N (c i).1 (c i).2 := by
    obtain ⟨j, rfl⟩ := hxs hy
    exact ⟨j, (hN _).mem _⟩
  have hpd {j : ℕ} {p : X} (hp : p ∈ piece N c j) : p < d := ((hN _).le hp.1).trans_lt (hcd j)
  have hcV {i j : ℕ} (hij : i ≤ j + 1) {p : X} (hp : p ∈ piece N c j) (hP : P p (V i)) :
      P (x j) (V i) := by
    by_contra h
    exact hn j i hij h p hp.1 hP
  have hfin {s : X} (hs : ∀ p, P p s → p < d) := hT.exists_forall_piece_disjoint hN hS hc hs
  have hbelow {s : X} (hs : lev s < lev d) (p : X) (hp : P p s) : p < d :=
    hT.lt_of_lev ((hT.lev_le hp).trans_lt hs)
  -- the sets are met by infinitely many pieces
  have hinf {b : X} {h : Set X} (hb : Cones P lev b h) (hbd : b ≤ d) (m : ℕ) :=
    exists_piece_inter hc hcd hSt hH hb (fun y hy ↦ (hHlt hb hy).trans_le hbd) m
  -- it is enough to choose the set of pieces
  suffices h : ∃ a : Set ℕ, (∀ b h, Cones P lev b h → b ≤ d → ∀ m,
      (∃ j ∈ a, m ≤ j ∧ (piece N c j ∩ h).Nonempty) ∧
        ∃ j ∉ a, m ≤ j ∧ (piece N c j ∩ h).Nonempty) ∧
      (IsSuccLimit (lev d) → ∀ m, ∃ e < lev d, ∀ p, P p d → p ≠ d → e ≤ lev p →
        ∃ j ∈ a, m ≤ j ∧ p ∈ piece N c j) ∧
      (∀ t, lev t = lev d → t ≠ d → ∃ k, ∀ j ∈ a, k ≤ j → ∀ p ∈ piece N c j, ¬ P p t) ∧
      (¬ IsSuccLimit (lev d) → ∀ z < d, (∀ m, ∃ j, m ≤ j ∧ (piece N c j ∩ E z).Nonempty) →
        ∀ m, ∃ j ∈ a, m ≤ j ∧ (piece N c j ∩ E z).Nonempty) by
    obtain ⟨a, ha, hat, has, haE⟩ := h
    refine ⟨splitRow N c a d, isStage_splitRow hN hc hcd ha, fun hd m ↦ ?_, fun {t} ht ↦ ?_,
      fun hd z hz hEz hzd ↦ ?_⟩
    · obtain ⟨e, he, h⟩ := hat hd m
      refine ⟨e, he, fun p hp hep ↦ ?_⟩
      by_cases hpe : p = d
      · exact Or.inl hpe
      · exact Or.inr (h p hp hpe hep)
    · obtain ⟨k, hk⟩ : ∃ k, ∀ j ∈ a, k ≤ j → ∀ p ∈ piece N c j, ¬ P p t := by
        rcases lt_or_ge (lev t) (lev d) with hlt | hle
        · obtain ⟨k, hk⟩ := hfin (hbelow hlt)
          exact ⟨k, fun j _ ↦ hk j⟩
        · obtain ⟨s, hs, hst⟩ := hT.exists_pred t hle
          obtain ⟨k, hk⟩ := has s hs fun he ↦ ht (he ▸ hst)
          exact ⟨k, fun j hj hkj p hp hpt ↦ hk j hj hkj p hp
            (hT.lin hpt hst (hs ▸ hT.lev_mono (hpd hp).le))⟩
      refine ⟨k, ?_⟩
      rintro p (rfl | ⟨j, hj, hkj, hp⟩)
      · exact ht
      · exact hk j hj hkj p hp
    · exact splitRow_acc hN hc hcd (haE hd z hz) hEz hzd
  rcases isMin_or_mem_range_succ_or_isSuccLimit (lev d) with hmin | hsucc | hlim
  rotate_right
  · -- a limit level: take the pieces which contain predecessors of the new node
    let a : Set ℕ := {j | ∃ q ∈ piece N c j, P q d}
    have hsep {i : ℕ} (hil : lev (V i) = lev d) (hid : V i ≠ d) :
        ∃ k, ∀ j ∈ a, k ≤ j → ∀ p ∈ piece N c j, ¬ P p (V i) := by
      obtain ⟨s, hsd, hsl, hsV⟩ : ∃ s, P s d ∧ lev s < lev d ∧ ¬ P s (V i) := by
        by_contra! h
        exact hid (hT.eq_of_limit hlim hil.symm h).symm
      obtain ⟨k, hk⟩ := hfin (hbelow hsl)
      refine ⟨max k i, ?_⟩
      rintro j ⟨q, hq, hqd⟩ hkj p hp hpV
      have hxd' : P (x j) d := hV0 ▸ hcV (Nat.zero_le _) hq (hV0.symm ▸ hqd)
      have hxV := hcV ((le_max_right k i).trans (hkj.trans (Nat.le_succ j))) hp hpV
      have hlt : lev (x j) < lev s := by
        by_contra hle
        exact hsV (hT.trans (hT.lin hsd hxd' (not_lt.mp hle)) hxV)
      exact hk j ((le_max_left k i).trans hkj) p hp (hT.trans
        (hT.lin hpV hxV (hT.lev_mono ((hN _).le hp.1))) (hT.lin hxd' hsd hlt.le))
    have hlow {b : X} {h : Set X} (hb : Cones P lev b h) (hbd : b ≤ d) : lev b < lev d := by
      refine (hT.lev_mono hbd).lt_of_ne fun he ↦ ?_
      obtain ⟨e, v, -, -, hbe, -⟩ := hb
      exact hlim.isSuccPrelimit e (by
        rw [← he, hbe]
        exact covBy_succ e)
    -- high predecessors of a node which is not yet treated give pieces meeting the listed sets
    have hhit {i : ℕ} (hi : i ≤ 1) (hil : lev (V i) = lev d) (hid : ¬ V i < d) {b : X} {h : Set X}
        (hb : Cones P lev b h) (hbd : b ≤ d) (m : ℕ) :
        ∃ q, P q (V i) ∧ ∃ j, m ≤ j ∧ q ∈ piece N c j ∧ (piece N c j ∩ h).Nonempty := by
      obtain ⟨e, he, hem⟩ := hT.exists_lev_bound (hil ▸ hlim) hN hcd hid
        (fun j ↦ hn j i (hi.trans (by lia))) m
      have hbl := hlow hb hbd
      have hlt : max e (succ (lev b)) < lev (V i) :=
        max_lt he (hil ▸ hlim.succ_lt hbl)
      obtain ⟨q, hql, hq⟩ := hT.exists_pred (V i) hlt.le
      have hqd : q < d := hT.lt_of_lev (hql ▸ hil ▸ hlt)
      obtain ⟨j, hj⟩ := exists_mem_piece hc hqd
      refine ⟨q, hq, j, hem q hq (hql ▸ le_max_left _ _) j hj, hj, ?_⟩
      obtain ⟨r, hr⟩ := (isCompact_piece (c := c) hN j).2 q hj
      have hbq : b < q := hT.lt_of_lev (hql ▸ lt_max_of_lt_right (lt_succ _))
      exact ((hSt q hqd).meets hb hbq.le r).mono (inter_subset_inter_left _ hr)
    refine ⟨a, fun b h hb hbd m ↦ ⟨?_, ?_⟩, fun _ m ↦ ?_, fun t ht htd ↦ ?_,
      fun h ↦ (h hlim).elim⟩
    · obtain ⟨q, hq, j, hmj, hj, h⟩ :=
        hhit zero_le_one (hV0.symm ▸ rfl) (hV0 ▸ lt_irrefl d) hb hbd m
      exact ⟨j, ⟨q, hj, hV0 ▸ hq⟩, hmj, h⟩
    · obtain ⟨k, hk⟩ := hsep (i := 1) (hV1.symm ▸ hwl) (hV1.symm ▸ (hw hlim).ne')
      obtain ⟨q, hq, j, hmj, hj, h⟩ := hhit le_rfl (hV1.symm ▸ hwl) (hV1.symm ▸ (hw hlim).not_gt)
        hb hbd (max m k)
      exact ⟨j, fun hja ↦ hk j hja ((le_max_right _ _).trans hmj) q hj hq,
        (le_max_left _ _).trans hmj, h⟩
    · obtain ⟨e, he, hem⟩ := hT.exists_lev_bound hlim hN hcd (lt_irrefl d)
        (fun j ↦ hV0 ▸ hn j 0 (Nat.zero_le _)) m
      refine ⟨e, he, fun p hp hpd hep ↦ ?_⟩
      obtain ⟨j, hj⟩ := exists_mem_piece hc (hT.lt_of_pred hp hpd)
      exact ⟨j, ⟨p, hj, hp⟩, hem p hp hep j hj, hj⟩
    · obtain ⟨i, rfl⟩ := hVs t ht
      exact hsep ht htd
  -- the other levels: split the listed sets
  all_goals
    have hnl : ¬ IsSuccLimit (lev d) := fun hlim ↦ by
      first
      | exact hlim.not_isMin hmin
      | exact hsucc.elim fun e he ↦ hlim.isSuccPrelimit e (he ▸ covBy_succ e)
    let I : Set (Set X) := {h | ∃ b ≤ d, Cones P lev b h} ∪
      {h | (∀ m, ∃ j, m ≤ j ∧ (piece N c j ∩ h).Nonempty) ∧ ∃ z < d, E z = h}
    have hI : Countable I := by
      refine Set.Countable.to_subtype (Set.Countable.union ?_
        (((hT.countable_Iio d).image E).mono fun h hh ↦ hh.2))
      refine (((hT.countable_Iio d).prod (hT.countable_Iio d)).image
        fun p ↦ {s | lev s = lev p.1 ∧ P p.2 s}).mono ?_
      rintro h ⟨b, hbd, hb⟩
      obtain ⟨z, hz⟩ := (hH _ _ hb).1
      have hzb := hHlt hb hz
      obtain ⟨e, v, -, hv, hbe, -, rfl⟩ := hb
      refine ⟨(z, v), ⟨hzb.trans_le hbd, ?_⟩, by simp only [hz.1]⟩
      exact (hT.lt_of_lev (hbe ▸ hv.trans (lt_succ e))).trans_le hbd
    obtain ⟨a, ha⟩ := exists_split (fun h : I ↦ {j | (piece N c j ∩ h.val).Nonempty}) fun h m ↦ by
      obtain ⟨j, hmj, hj⟩ : ∃ j, m ≤ j ∧ (piece N c j ∩ h.val).Nonempty := by
        rcases h.property with ⟨b, hbd, hb⟩ | hh
        · exact hinf hb hbd m
        · exact hh.1 m
      exact ⟨j, hj, hmj⟩
    refine ⟨a, fun b h hb hbd ↦ ha ⟨h, Or.inl ⟨b, hbd, hb⟩⟩, fun h ↦ (hnl h).elim, fun t ht htd ↦
      ?_,
      fun _ z hz h m ↦ (ha ⟨E z, Or.inr ⟨h, z, hz, rfl⟩⟩ m).1⟩
    by_cases hlt : t < d
    · obtain ⟨k, hk⟩ := hfin (s := t) fun p hp ↦ by
        by_cases hpt : p = t
        · exact hpt ▸ hlt
        · exact (hT.lt_of_pred hp hpt).trans hlt
      exact ⟨k, fun j _ ↦ hk j⟩
  · -- the lowest level
    refine ⟨0, fun j _ _ p hp hpt ↦ hlt ?_⟩
    rw [← hT.eq_of_lev hpt ((hT.lev_le hpt).antisymm (ht ▸ hmin (ht ▸ hT.lev_le hpt)))]
    exact hpd hp
  · -- a successor level
    obtain ⟨e, he⟩ := hsucc
    have hed : e < lev t := ht ▸ he ▸ lt_succ e
    obtain ⟨s, rfl, hst⟩ := hT.exists_pred t hed.le
    obtain ⟨k, hk⟩ := hfin (hbelow (ht ▸ hed))
    refine ⟨k, fun j _ hkj p hp hpt ↦ ?_⟩
    rcases (hT.lev_le hpt).lt_or_eq with h | h
    · exact hk j hkj p hp (hT.lin hpt hst (lt_succ_iff.mp (he.symm ▸ ht ▸ h)))
    · exact hlt (hT.eq_of_lev hpt h ▸ hpd hp)

/-- **Existence of a system.** The nodes of a tree carry a system of neighbourhoods which satisfies
the requirements at each node. -/
theorem exists_isSystem [NoMaxOrder L] (E : X → Set X) :
    ∃ N : X → ℕ → Set X, IsSystem N ∧ ∀ d, IsTreeStage P lev E N d (N d) := by
  classical
  -- the sets of the points below `d`, with isolated points above
  let G (d : X) (f : ∀ x < d, ℕ → Set X) (x : X) (n : ℕ) : Set X :=
    if h : x < d then f x h n else {x}
  let F (d : X) (f : ∀ x < d, ℕ → Set X) : ℕ → Set X :=
    if h : ∃ R, IsTreeStage P lev E (G d f) d R then h.choose else fun _ ↦ {d}
  let N : X → ℕ → Set X := wellFounded_lt.fix F
  have hNF (d : X) : N d = F d fun x _ ↦ N x := wellFounded_lt.fix_eq _ _
  have hE {d x : X} (hx : x < d) : G d (fun x _ ↦ N x) x = N x := by
    funext n
    simp [G, hx]
  have key (d : X) : IsTreeStage P lev E N d (N d) := by
    induction d using WellFoundedLT.induction with
    | ind d ih =>
      have hE' (x : X) (hx : x < d) : IsTreeStage P lev E (G d fun x _ ↦ N x) x
          (G d (fun x _ ↦ N x) x) := by
        rw [hE hx]
        refine ⟨(ih x hx).stage.congr fun y hy ↦ (hE (hy.trans hx)).symm, (ih x hx).tail,
          (ih x hx).sep, fun hd z hz hEz hzx ↦
            ((ih x hx).acc hd hz hEz hzx).imp_left ?_⟩
        rintro ⟨y, hy, h⟩
        exact ⟨y, hy, by rwa [hE (hy.trans hx)]⟩
      have hsys : IsSystem (G d fun x _ ↦ N x) := fun x ↦ by
        by_cases hx : x < d
        · exact (hE' x hx).stage.isRow
        · have hs (n : ℕ) : G d (fun x _ ↦ N x) x n = {x} := by simp [G, hx]
          refine ⟨fun n ↦ hs n ▸ rfl, fun {n b} hb ↦ ?_, fun {m n} _ ↦ by rw [hs, hs],
            fun {b} hb ↦ ⟨0, ?_⟩, fun m n ↦ ⟨∅, by simp, by simp [hs]⟩⟩
          · rw [hs] at hb
            exact (hb : b = x).le
          · rw [hs, disjoint_singleton_left]
            intro hxb
            by_cases hbd : b < d
            · exact ((hE' b hbd).stage.le hxb).not_gt hb
            · rw [show G d (fun x _ ↦ N x) b 0 = {b} by simp [G, hbd]] at hxb
              exact hb.ne' hxb
      have h := hT.exists_isTreeStage hsys hE'
      have hs : IsTreeStage P lev E (G d fun x _ ↦ N x) d (N d) := by
        rw [hNF d]
        simp only [F, dite_eq_left h]
        exact h.choose_spec
      refine ⟨hs.stage.congr fun y hy ↦ hE hy, hs.tail, hs.sep, fun hd z hz hEz hzd ↦
        (hs.acc hd hz hEz hzd).imp_left ?_⟩
      rintro ⟨y, hy, h⟩
      exact ⟨y, hy, by rwa [hE hy] at h⟩
  exact ⟨N, fun d ↦ (key d).stage.isRow, key⟩

/-- A set which has members below all nodes of a limit level above a given node, cofinally, is dense
from the next level on. -/
theorem exists_forall_inter_nonempty {N : X → ℕ → Set X} (hN : IsSystem N)
    (hS : ∀ d, IsTreeStage P lev E N d (N d)) {Y : Set X} {v : X} {a : L} (ha : IsSuccLimit a)
    (hv : lev v < a)
    (hY : ∀ s, lev s = a → P v s → ∀ e < a, ∃ y ∈ Y, P y s ∧ e ≤ lev y) :
    ∃ b, ∀ x, b < x → ∀ n, (N x n ∩ Y).Nonempty := by
  obtain ⟨b, hb, hbm⟩ : ∃ b, lev b = succ a ∧ ∀ x, lev x = succ a → b ≤ x := by
    obtain ⟨b₀, hb₀⟩ := hT.exists_lev (succ a)
    have hne : {x | lev x = succ a}.Nonempty := ⟨b₀, hb₀⟩
    exact ⟨wellFounded_lt.min _ hne, wellFounded_lt.min_mem _ hne,
      fun x hx ↦ not_lt.mp (wellFounded_lt.not_lt_min _ hx)⟩
  refine ⟨b, fun x hbx n ↦ ?_⟩
  obtain ⟨s, hsx, hsa, hvs⟩ := (hS x).stage.meets ⟨a, v, ha, hv, hb, hbm, rfl⟩ hbx.le n
  obtain ⟨m, hm⟩ := hN.isOpen x n s hsx
  obtain ⟨e, he, h⟩ := (hS s).tail (hsa ▸ ha) m
  obtain ⟨y, hy, hys, hey⟩ := hY s hsa hvs e (hsa ▸ he)
  exact ⟨y, hm (h y hys hey), hy⟩

end IsLevelTree

end TopologyByExample.NeighbourhoodSystem
