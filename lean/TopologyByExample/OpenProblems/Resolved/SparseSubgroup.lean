/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals

/-!
# An unbounded strong measure zero subgroup failing the Menger property

Under CH build the subgroup one generator at a time. Keep each prefix cover valid for
all finite perturbations of the subgroup constructed so far. Thus each requirement on
a new generator can be met by taking its next nonzero entry sufficiently far out. The
entries there are large enough to prevent cancellation against the earlier subgroup.

We arrange that every nonzero member has infinite support, and that the generators
have arbitrarily sparse support. On the clopen part with nonzero first entry, the
positions of the successive nonzero entries then give an obstruction to Menger.

The consistency of such a subgroup is due to T. Weiss, *A note on unbounded strongly measure
zero subgroups of the Baer–Specker group*, Topology Appl. 156 (2008), 138–141.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal Set Function
open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Resolved.SparseSubgroup

private abbrev Word := ℕ → ℤ

private def FiniteWord (x : Word) : Prop := ∃ N, ∀ k ≥ N, x k = 0

private theorem countable_finite : {x | FiniteWord x}.Countable := by
  let w (n : ℕ) (v : Fin n → ℤ) (k : ℕ) := if h : k < n then v ⟨k, h⟩ else 0
  refine (countable_iUnion fun n ↦ countable_range (w n)).mono ?_
  rintro x ⟨n, hn⟩
  refine mem_iUnion.mpr ⟨n, fun i ↦ x i, funext fun k ↦ ?_⟩
  dsimp [w]
  split
  · rfl
  exact (hn k (by omega)).symm

private def Many (n k : ℕ) (x : Word) : Prop :=
  ∃ s : Finset ℕ, n + 1 < s.card ∧ ∀ i ∈ s, i < k ∧ x i ≠ 0

private def Sparse (f : ℕ → ℕ) (x : Word) : Prop :=
  x 0 ≠ 0 ∧ ∀ n, ¬ Many n (f n) x

/-- Meet countably many requirements stable on some neighbourhood of each finitely
supported sequence. We can simultaneously bound the support from above in each prefix
and prescribe a large amplitude on arbitrarily late coordinates. -/
private theorem sparse_choice {ι : Type} [Countable ι] [Nonempty ι] (R : ι → Word → Prop)
    (hr : ∀ i x, FiniteWord x → ∃ N, ∀ y : Word, (∀ k < N, y k = x k) → R i y)
    (f b : ℕ → ℕ) :
    ∃ x : Word, Sparse f x ∧ (∀ N, ∃ k ≥ N, b k < (x k).natAbs) ∧ ∀ i, R i x := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  let w (s : Finset ℕ) (k : ℕ) : ℤ := if k ∈ s then (b k : ℤ) + 1 else 0
  have hw (s : Finset ℕ) : FiniteWord (w s) := by
    refine ⟨s.sup id + 1, fun k hk ↦ ite_eq_right (fun h ↦ ?_)⟩
    exact (Nat.not_succ_le_self _ (hk.trans (Finset.le_sup (f := id) h)))
  choose N hN using fun n s ↦ hr (e n) (w s) (hw s)
  let next (n : ℕ) (s : Finset ℕ) :=
    max (s.sup id + 1) (max (N n s) ((Finset.range (n + 1)).sup f))
  let S : ℕ → Finset ℕ := Nat.rec {0} (fun n s ↦ insert (next n s) s)
  let p (n : ℕ) := next n (S n)
  have hs (n : ℕ) : S (n + 1) = insert (p n) (S n) := rfl
  have hlt (n k : ℕ) (hk : k ∈ S n) : k < p n := by
    have h : k ≤ (S n).sup id := Finset.le_sup (f := id) hk
    exact (Nat.lt_succ_of_le h).trans_le (le_max_left _ _)
  have hp : StrictMono p := strictMono_nat_of_lt_succ fun n ↦
    hlt (n + 1) (p n) (by rw [hs]; exact Finset.mem_insert_self ..)
  have hc (n : ℕ) : (S n).card = n + 1 := by
    induction n with
    | zero => exact Finset.card_singleton _
    | succ n ih =>
      rw [hs, Finset.card_insert_of_notMem (fun h ↦ lt_irrefl _ (hlt n _ h)), ih]
  have hm : Monotone S := monotone_nat_of_le_succ fun n ↦ by
    rw [hs]
    exact Finset.subset_insert ..
  let x (k : ℕ) : ℤ :=
    @ite ℤ (∃ n : ℕ, k ∈ S n) (Classical.propDecidable _) ((b k : ℤ) + 1) 0
  have agrees (n k : ℕ) (hk : k < p n) : x k = w (S n) k := by
    have h : (∃ m, k ∈ S m) ↔ k ∈ S n := by
      refine ⟨?_, fun h ↦ ⟨n, h⟩⟩
      rintro ⟨m, hm'⟩
      rcases le_or_gt m n with h | h
      · exact hm h hm'
      have hle : n ≤ m := h.le
      clear h
      induction m, hle using Nat.le_induction with
      | base => exact hm'
      | succ m h ih =>
        rw [hs] at hm'
        rcases Finset.mem_insert.mp hm' with heq | hmem
        · exact (hk.not_ge ((hp.monotone h).trans heq.ge)).elim
        exact ih hmem
    rcases Classical.em (k ∈ S n) with hm | hm
    · simp [x, w, hm, h.mpr hm]
    simp [x, w, hm, mt h.mp hm]
  refine ⟨x, ⟨?_, ?_⟩, ?_, ?_⟩
  · have h : ∃ n, 0 ∈ S n := ⟨0, Finset.mem_singleton_self _⟩
    simp [x, h]
    omega
  · rintro n ⟨s, hcard, hmem⟩
    have hfp : f n ≤ p n := (Finset.le_sup (f := f) (Finset.mem_range.mpr
      (Nat.lt_succ_self n))).trans ((le_max_right _ _).trans (le_max_right _ _))
    have hsub : s ⊆ S n := by
      intro i hi
      obtain ⟨hik, hxi⟩ := hmem i hi
      rw [agrees n i (hik.trans_le hfp)] at hxi
      exact by_contra fun h ↦ hxi (ite_eq_right h)
    exact hcard.not_ge ((Finset.card_le_card hsub).trans (hc n).le)
  · intro n
    have h : ∃ m, p n ∈ S m := ⟨n + 1, by rw [hs]; exact Finset.mem_insert_self ..⟩
    refine ⟨p n, hp.id_le n, ?_⟩
    simp [x, h]
    omega
  · intro i
    obtain ⟨n, rfl⟩ := he i
    exact hN n (S n) x fun k hk ↦ agrees n k
      (hk.trans_le ((le_max_left _ _).trans (le_max_right _ _)))

private structure GroupData (H : Set Word) : Prop where
  zero : 0 ∈ H
  add : ∀ x ∈ H, ∀ y ∈ H, x + y ∈ H
  neg : ∀ x ∈ H, -x ∈ H
  clean : ∀ x ∈ H, FiniteWord x → x = 0

private def Hit (m : ℕ → ℕ) (c : ℕ → Word) (x : Word) : Prop :=
  ∃ n, ∀ k < m n, x k = c n k

private def Covers (m : ℕ → ℕ) (c : ℕ → Word) (H : Set Word) : Prop :=
  ∀ h ∈ H, ∀ u, FiniteWord u → Hit m c (h + u)

private theorem cover_countable {H : Set Word} (h0 : 0 ∈ H) (hc : H.Countable) (m : ℕ → ℕ) :
    ∃ c, Covers m c H := by
  let P := (fun p : Word × Word ↦ p.1 + p.2) '' (H ×ˢ {x | FiniteWord x})
  have hp : P.Countable := (hc.prod countable_finite).image _
  obtain ⟨c, he⟩ := hp.exists_eq_range ⟨_, (0, 0), ⟨h0, 0, fun _ _ ↦ rfl⟩, rfl⟩
  refine ⟨c, fun h hh u hu ↦ ?_⟩
  have hm : h + u ∈ P := ⟨(h, u), ⟨hh, hu⟩, rfl⟩
  rw [he] at hm
  obtain ⟨n, hn⟩ := hm
  exact ⟨n, fun k _ ↦ congrFun hn.symm k⟩

/-- Adjoin a generator while preserving the covers of all finite perturbations. -/
private theorem adjoin {H : Set Word} (hH : GroupData H) (hc : H.Countable)
    {ι : Type} [Countable ι] [Nonempty ι] (m : ι → ℕ → ℕ) (c : ι → ℕ → Word)
    (hcov : ∀ i, Covers (m i) (c i) H) (f : ℕ → ℕ) :
    ∃ K : Set Word, K.Countable ∧ GroupData K ∧ H ⊆ K ∧
      (∀ i, Covers (m i) (c i) K) ∧
      ∃ x ∈ K, Sparse f x ∧ ¬ EventuallyLeNat (fun k ↦ (x k).natAbs) f := by
  classical
  obtain ⟨a, ha⟩ := hc.exists_eq_range ⟨_, hH.zero⟩
  let b (k : ℕ) := max (f k) ((Finset.range (k + 1)).sup fun j ↦ (a j k).natAbs)
  let A := ι × H × ℤ × {u : Word // FiniteWord u}
  have : Countable H := hc.to_subtype
  have : Countable {u : Word // FiniteWord u} := countable_finite.to_subtype
  have : Nonempty H := ⟨⟨0, hH.zero⟩⟩
  have : Nonempty {u : Word // FiniteWord u} := ⟨⟨0, 0, fun _ _ ↦ rfl⟩⟩
  let R (p : A) (x : Word) := Hit (m p.1) (c p.1)
    (p.2.1.val + p.2.2.1 • x + p.2.2.2.val)
  have hr : ∀ p x, FiniteWord x → ∃ N, ∀ y : Word, (∀ k < N, y k = x k) → R p y := by
    rintro ⟨i, h, t, u⟩ x ⟨n, hn⟩
    have hfin : FiniteWord (t • x + u.val) := by
      obtain ⟨l, hl⟩ := u.property
      exact ⟨max n l, fun k hk ↦ by
        simp [hn k (le_of_max_le_left hk), hl k (le_of_max_le_right hk)]⟩
    obtain ⟨j, hj⟩ := hcov i h.val h.property _ hfin
    refine ⟨m i j, fun y hy ↦ ⟨j, fun k hk ↦ ?_⟩⟩
    simpa [add_assoc, hy k hk] using hj k hk
  obtain ⟨x, hx, hbig, hr⟩ := sparse_choice R hr f b
  let K := range fun p : H × ℤ ↦ p.1.val + p.2 • x
  have hs : H ⊆ K := fun h hh ↦ ⟨(⟨h, hh⟩, 0), by simp⟩
  refine ⟨K, countable_range _, ⟨hs hH.zero, ?_, ?_, ?_⟩, hs, ?_,
    x, ⟨(⟨0, hH.zero⟩, 1), by simp⟩, hx, ?_⟩
  · rintro _ ⟨⟨h, t⟩, rfl⟩ _ ⟨⟨g, r⟩, rfl⟩
    refine ⟨(⟨_, hH.add _ h.property _ g.property⟩, t + r), ?_⟩
    simp only [add_smul]
    abel
  · rintro _ ⟨⟨h, t⟩, rfl⟩
    exact ⟨(⟨_, hH.neg _ h.property⟩, -t), by simp [add_comm]⟩
  · rintro _ ⟨⟨h, t⟩, rfl⟩ hfin
    by_cases ht : t = 0
    · simpa [ht] using hH.clean _ h.property (by simpa [ht] using hfin)
    obtain ⟨N, hN⟩ := hfin
    obtain ⟨j, hj⟩ := show h.val ∈ range a from ha ▸ h.property
    obtain ⟨k, hk, hbigk⟩ := hbig (max j N)
    have he : t * x k = -h.val k := by
      have hzero : h.val k + t * x k = 0 := by
        simpa [zsmul_eq_mul] using hN k (le_of_max_le_right hk)
      exact eq_neg_of_add_eq_zero_right hzero
    have hle : (h.val k).natAbs ≤ b k := by
      rw [← hj]
      exact (Finset.le_sup (f := fun i ↦ (a i k).natAbs) (Finset.mem_range.mpr
        (Nat.lt_succ_of_le (le_of_max_le_left hk)))).trans (le_max_right _ _)
    have hbound : (x k).natAbs ≤ (h.val k).natAbs := by
      rw [← Int.natAbs_neg (h.val k), ← he, Int.natAbs_mul]
      exact Nat.le_mul_of_pos_left _ (Int.natAbs_pos.mpr ht)
    exact (hbigk.not_ge (hbound.trans hle)).elim
  · rintro i _ ⟨⟨h, t⟩, rfl⟩ u hu
    exact hr (i, h, t, ⟨u, hu⟩)
  rintro ⟨N, hN⟩
  obtain ⟨k, hk, hbigk⟩ := hbig N
  exact hbigk.not_ge ((hN k hk).trans (le_max_left _ _))

private abbrev Stage := Set Word × (ℕ → Word)

private def Valid (m : ℕ → ℕ) (s : Stage) : Prop :=
  s.1.Countable ∧ GroupData s.1 ∧ Covers m s.2 s.1 ∧
  ∃ x ∈ s.1, Sparse m x ∧ ¬ EventuallyLeNat (fun k ↦ (x k).natAbs) m

private def Extends (m : ℕ → ℕ) (s t : Stage) : Prop :=
  s.1 ⊆ t.1 ∧ Covers m s.2 t.1

private def join {A : Type} (s : A → Stage) : Set Word :=
  insert 0 (⋃ i, (s i).1)

private theorem join_sub {A : Type} (s : A → Stage) (i : A) : (s i).1 ⊆ join s :=
  fun _ h ↦ Or.inr (mem_iUnion.mpr ⟨i, h⟩)

private theorem join_valid {A : Type} [LinearOrder A] (m : A → ℕ → ℕ) (s : A → Stage)
    (hs : ∀ i, Valid (m i) (s i))
    (he : ∀ i j, i < j → Extends (m i) (s i) (s j)) :
    GroupData (join s) ∧ ∀ i, Covers (m i) (s i).2 (join s) := by
  have h0 : 0 ∈ join s := mem_insert ..
  have hm (i j : A) (h : i ≤ j) : Extends (m i) (s i) (s j) := by
    rcases h.eq_or_lt with rfl | h
    · exact ⟨subset_rfl, (hs i).2.2.1⟩
    exact he i j h
  refine ⟨⟨h0, ?_, ?_, ?_⟩, ?_⟩
  · intro x hx y hy
    rcases hx with h | h
    · simpa [h] using hy
    rcases hy with h' | h'
    · simpa [h'] using (show x ∈ join s from Or.inr h)
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    obtain ⟨j, hj⟩ := mem_iUnion.mp h'
    exact join_sub s (max i j) ((hs _).2.1.add _ ((hm i _ (le_max_left _ _)).1 hi)
      _ ((hm j _ (le_max_right _ _)).1 hj))
  · intro x hx
    rcases hx with h | h
    · simpa [h] using h0
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact join_sub s i ((hs i).2.1.neg _ hi)
  · intro x hx hfin
    rcases hx with h | h
    · exact h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact (hs i).2.1.clean _ hi hfin
  intro i x hx
  rcases hx with h | h
  · rw [h]
    exact (hs i).2.2.1 _ (hs i).2.1.zero
  obtain ⟨j, hj⟩ := mem_iUnion.mp h
  exact (hm i (max i j) (le_max_left _ _)).2 _ ((hm j _ (le_max_right _ _)).1 hj)

private theorem extend {A : Type} [LinearOrder A] [Countable A]
    (m : A → ℕ → ℕ) (s : A → Stage)
    (hs : ∀ i, Valid (m i) (s i)) (he : ∀ i j, i < j → Extends (m i) (s i) (s j))
    (f : ℕ → ℕ) :
    ∃ t, Valid f t ∧ ∀ i, Extends (m i) (s i) t := by
  obtain ⟨hH, hcov⟩ := join_valid m s hs he
  have hc : (join s).Countable := (countable_iUnion fun i ↦ (hs i).1).insert _
  obtain ⟨c, hc'⟩ := cover_countable hH.zero hc f
  let m' : Option A → ℕ → ℕ := fun j ↦ j.elim f m
  let c' : Option A → ℕ → Word := fun j ↦ j.elim c fun i ↦ (s i).2
  have hold : ∀ j, Covers (m' j) (c' j) (join s) := by
    rintro (_ | i)
    · exact hc'
    exact hcov i
  obtain ⟨K, hk, hg, hle, hkeep, hx⟩ := adjoin hH hc m' c' hold f
  exact ⟨(K, c), ⟨hk, hg, hkeep none, hx⟩, fun i ↦ ⟨(join_sub s i).trans hle,
    hkeep (some i)⟩⟩

private theorem construct {A : Type} (m : A → ℕ → ℕ) (hc : #A ≤ ℵ₁) :
    ∃ G : Set Word, GroupData G ∧ (∀ i, ∃ c, Covers (m i) c G) ∧
      ∀ i, ∃ x ∈ G, Sparse (m i) x ∧ ¬ EventuallyLeNat (fun k ↦ (x k).natAbs) (m i) := by
  classical
  obtain ⟨_, _, ho⟩ := exists_ord_eq_type_lt A
  have hct (i : A) : Countable (Iio i) :=
    mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp ((mk_Iio_lt i ho).trans_le hc))
  have step (i : A) (s : Iio i → Stage)
      (hs : ∀ j, Valid (m j.val) (s j))
      (he : ∀ j k, j < k → Extends (m j.val) (s j) (s k)) :
      ∃ t, Valid (m i) t ∧ ∀ j, Extends (m j.val) (s j) t :=
    extend (fun j : Iio i ↦ m j.val) s hs he (m i)
  choose! next hnext using step
  let make (i : A) (s : ∀ j, j < i → Stage) := next i fun j ↦ s j j.property
  let t : A → Stage := wellFounded_lt.fix make
  have ht (i) : Valid (m i) (t i) ∧ ∀ j, j < i → Extends (m j) (t j) (t i) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have h := hnext i (fun j ↦ t j) (fun j ↦ (ih j j.property).1)
        (fun j k hjk ↦ (ih k k.property).2 _ hjk)
      have he : t i = make i (fun j _ ↦ t j) := wellFounded_lt.fix_eq make i
      rw [he]
      exact ⟨h.1, fun j hj ↦ h.2 ⟨j, hj⟩⟩
  obtain ⟨hg, hcov⟩ := join_valid m t (fun i ↦ (ht i).1) (fun _ j hij ↦ (ht j).2 _ hij)
  refine ⟨join t, hg, fun i ↦ ⟨_, hcov i⟩, fun i ↦ ?_⟩
  obtain ⟨x, hx, h⟩ := (ht i).1.2.2.2
  exact ⟨x, join_sub t i hx, h⟩

private theorem many_eventually {x : Word} (hx : ¬ FiniteWord x) (n : ℕ) :
    ∃ k, Many n k x := by
  have h (m : ℕ) : ∃ s : Finset ℕ, s.card = m ∧ ∀ i ∈ s, x i ≠ 0 := by
    induction m with
    | zero => exact ⟨∅, by simp⟩
    | succ m ih =>
      obtain ⟨s, hs, hs'⟩ := ih
      obtain ⟨i, hi, hxi⟩ : ∃ i ≥ s.sup id + 1, x i ≠ 0 := by
        by_contra! h
        exact hx ⟨_, h⟩
      have hin : i ∉ s := fun h ↦ Nat.not_succ_le_self _ (hi.trans (Finset.le_sup (f := id) h))
      refine ⟨insert i s, by rw [Finset.card_insert_of_notMem hin, hs], ?_⟩
      intro j hj
      rcases Finset.mem_insert.mp hj with rfl | h
      · exact hxi
      exact hs' j h
  obtain ⟨s, hs, hs'⟩ := h (n + 2)
  exact ⟨s.sup id + 1, s, by omega, fun i hi ↦
    ⟨Nat.lt_succ_of_le (Finset.le_sup (f := id) hi), hs' _ hi⟩⟩

private theorem not_menger {G : Set Word} (hg : GroupData G)
    (h : ∀ f, ∃ x ∈ G, Sparse f x) : ¬ IsMengerSpace G := by
  classical
  let U (n k : ℕ) := {x : G | x.val 0 = 0 ∨ Many n k x.val}
  have hproj (i : ℕ) : Continuous (fun y : G ↦ y.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  have ho (n k : ℕ) : IsOpen (U n k) := by
    refine isOpen_iff_forall_mem_open.mpr ?_
    intro x hx
    rcases hx with hx | ⟨s, hs, hs'⟩
    · exact ⟨{x : G | x.val 0 = 0}, fun _ h ↦ Or.inl h,
        (isOpen_discrete {0}).preimage (hproj 0), hx⟩
    refine ⟨⋂ i ∈ s, {y : G | y.val i ≠ 0}, ?_, isOpen_biInter_finset fun i _ ↦
      (isOpen_discrete {z : ℤ | z ≠ 0}).preimage (hproj i), ?_⟩
    · intro y hy
      exact Or.inr ⟨s, hs, fun i hi ↦ ⟨(hs' i hi).1, mem_iInter₂.mp hy i hi⟩⟩
    exact mem_iInter₂.mpr fun i hi ↦ (hs' i hi).2
  have hcov (n) : range (U n) ∈ openCovers G := by
    refine ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩
    · intro x
      by_cases hx : x.val 0 = 0
      · exact ⟨_, mem_range_self 0, Or.inl hx⟩
      obtain ⟨k, hk⟩ := many_eventually (x := x.val) (fun hfin ↦
        hx (congrFun (hg.clean _ x.property hfin) 0)) n
      exact ⟨_, mem_range_self k, Or.inr hk⟩
    · rintro ⟨k, hk⟩
      obtain ⟨x, hx, hx0, hx'⟩ := h (fun _ ↦ k)
      have hm : (⟨x, hx⟩ : G) ∈ U n k := hk.symm ▸ mem_univ _
      exact hm.elim hx0 (hx' n)
    · rintro _ ⟨k, rfl⟩
      exact ho n k
  intro hm
  obtain ⟨F, hF, hcover⟩ := hm (fun n ↦ range (U n)) hcov
  choose! k hk using fun n V hV ↦ mem_range.mp ((hF n).2 (show V ∈ F n from hV))
  let f (n : ℕ) := (hF n).1.toFinset.sup (k n)
  obtain ⟨x, hx, hx0, hx'⟩ := h f
  obtain ⟨V, hV, hmem⟩ := hcover.covers ⟨x, hx⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hV
  rw [← hk n V hn] at hmem
  have hle : k n V ≤ f n := Finset.le_sup (f := k n) ((hF n).1.mem_toFinset.mpr hn)
  obtain ⟨s, hs, hs'⟩ := hmem.resolve_left hx0
  exact hx' n ⟨s, hs, fun i hi ↦ ⟨(hs' i hi).1.trans_le hle, (hs' i hi).2⟩⟩

/-- TBE-OP-4092. Under CH there is an unbounded strong measure zero subgroup of the
Baer–Specker group which fails Menger. -/
public theorem exists_subgroup (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SelectionAndReals.SMZUnboundedNonMengerSubgroupOfIntPowNat := by
  have hc : #(ℕ → ℕ) ≤ ℵ₁ := by
    rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0, hch]
  obtain ⟨G, hG, hcov, hs⟩ := construct id hc
  refine ⟨G, ⟨hG.zero, hG.add, hG.neg⟩, ?_, ?_, not_menger hG ?_⟩
  · intro m
    obtain ⟨c, hc⟩ := hcov m
    refine ⟨c, fun g hg ↦ ?_⟩
    simpa only [Hit, id, add_zero] using hc g hg 0 ⟨0, fun _ _ ↦ rfl⟩
  · intro b
    obtain ⟨x, hx, -, h⟩ := hs b
    exact ⟨x, hx, h⟩
  intro f
  obtain ⟨x, hx, h, -⟩ := hs f
  exact ⟨x, hx, h⟩

end TopologyByExample.OpenProblems.Resolved.SparseSubgroup
