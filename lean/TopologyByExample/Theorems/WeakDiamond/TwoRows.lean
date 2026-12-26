/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubOstaszewski.TreeStage

/-!
# Systems of neighbourhoods which depend on one bit at each point

Let a point `d`, not of limit level, be added to a system of neighbourhoods on a tree. If `R` is a
possible sequence of neighbourhoods of `d`, then the points below `d` outside `R 0` give another
one. Each infinite set of points below `d` which has no accumulation point there accumulates at `d`
for one of the two sequences. So a function `g` from the points to `Bool` determines a system, in
which `g d` chooses between the two sequences at `d`. The neighbourhoods of `d` depend only on the
values of `g` at the points up to `d`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order Topology

universe u v

namespace TopologyByExample.NeighbourhoodSystem

variable {X : Type u} [LinearOrder X]

/-! ### The complementary row -/

/-- The point `d` with the earlier points outside `R 0` and outside finitely many of the sets given
by `c`. -/
private def coRow (N : X → ℕ → Set X) (c : ℕ → X × ℕ) (R : ℕ → Set X) (d : X) (n : ℕ) : Set X :=
  {x | x = d ∨ x < d ∧ x ∉ R 0 ∧ ∀ i < n, x ∉ N (c i).1 (c i).2}

variable {N : X → ℕ → Set X} {H : X → Set X → Prop} {d : X} {R : ℕ → Set X} {c : ℕ → X × ℕ}

section Stage

variable [WellFoundedLT X]

/-- The row at `d` is separated from each earlier set of the system. -/
private theorem exists_disjoint_row (hN : IsSystem N) (hR : IsStage N H d R) {b : X} (hb : b < d)
    (n : ℕ) : ∃ k, Disjoint (R k) (N b n) := by
  let _ := topology N hN
  refine (hN.isCompact b n).induction_on (p := fun s ↦ ∃ k, Disjoint (R k) s)
    ⟨0, disjoint_empty _⟩ (fun s t hst ⟨k, hk⟩ ↦ ⟨k, hk.mono_right hst⟩) ?_ fun x hx ↦ ?_
  · rintro s t ⟨k, hk⟩ ⟨l, hl⟩
    exact ⟨max k l, disjoint_union_right.mpr ⟨hk.mono_left (hR.anti (le_max_left _ _)),
      hl.mono_left (hR.anti (le_max_right _ _))⟩⟩
  · obtain ⟨k, hk⟩ := hR.disjoint (((hN b).le hx).trans_lt hb)
    exact ⟨N x k, mem_nhdsWithin_of_mem_nhds ((hN.hasBasis x).mem_of_mem trivial), k, hk⟩

private theorem isCompact_isOpen_sdiff (hN : IsSystem N) (hR : IsStage N H d R) (n : ℕ) :
    @IsCompact X (topology N hN) (R 0 \ R n) ∧ IsOpen[topology N hN] (R 0 \ R n) := by
  let _ := topology N hN
  obtain ⟨s, -, hs⟩ := hR.sdiff 0 n
  rw [hs]
  exact ⟨s.isCompact_biUnion fun p _ ↦ hN.isCompact _ _,
    isOpen_biUnion fun p _ ↦ hN.isOpen _ _⟩

/-- The earlier points in `R 0` form an open set, and so do the other earlier points. -/
private theorem isOpen_sides (hN : IsSystem N) (hR : IsStage N H d R) :
    IsOpen[topology N hN] (Iio d ∩ R 0) ∧ IsOpen[topology N hN] (Iio d \ R 0) := by
  let _ := topology N hN
  have := hN.t2Space
  constructor
  · refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨k, hk⟩ := hR.disjoint hx.1
    refine Filter.mem_of_superset ((isCompact_isOpen_sdiff hN hR k).2.mem_nhds
      ⟨hx.2, fun h ↦ disjoint_left.mp hk h ((hN x).mem k)⟩) fun y hy ↦ ⟨?_, hy.1⟩
    exact (hR.le hy.1).lt_of_ne fun h ↦ hy.2 (h ▸ hR.mem k)
  · refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨k, hk⟩ := hR.disjoint hx.1
    refine Filter.mem_of_superset (((hN.isOpen x k).sdiff
      (isCompact_isOpen_sdiff hN hR k).1.isClosed).mem_nhds ⟨(hN x).mem k, fun h ↦ hx.2 h.1⟩)
      fun y hy ↦ ⟨((hN x).le hy.1).trans_lt hx.1, fun h ↦ hy.2 ⟨h, fun h' ↦ ?_⟩⟩
    exact disjoint_left.mp hk h' hy.1

/-- The complementary row satisfies the requirements of a stage. -/
private theorem isStage_coRow (hN : IsSystem N) (hR : IsStage N H d R)
    (hc : ∀ x < d, ∃ i, x ∈ N (c i).1 (c i).2) (hcd : ∀ i, (c i).1 < d)
    (hH : ∀ b h, H b h → ∀ x ∈ h, x < b) : IsStage N H d (coRow N c R d) := by
  classical
  refine ⟨fun n ↦ Or.inl rfl, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro n b (rfl | hb)
    exacts [le_rfl, hb.1.le]
  · rintro m n hmn x (rfl | ⟨h, h0, hx⟩)
    exacts [Or.inl rfl, Or.inr ⟨h, h0, fun i hi ↦ hx i (hi.trans_le hmn)⟩]
  · intro b hb
    obtain ⟨k, hk⟩ := exists_cover hN hc hb 0
    refine ⟨k, disjoint_left.mpr ?_⟩
    rintro x (rfl | ⟨-, -, hx⟩) hxb
    · exact ((hN b).le hxb).not_gt hb
    · obtain ⟨i, hi, hxi⟩ := hk _ ((hN b).anti (Nat.zero_le _) hxb)
      exact hx i hi hxi
  · intro m n
    let _ := topology N hN
    have := hN.t2Space
    let K (k : ℕ) : Set X := ⋃ i ∈ Finset.range k, N (c i).1 (c i).2
    have hK (k : ℕ) : IsCompact (K k) :=
      (Finset.range k).isCompact_biUnion fun i _ ↦ hN.isCompact _ _
    have hKo (k : ℕ) : IsOpen (K k) := isOpen_biUnion fun i _ ↦ hN.isOpen _ _
    have hKd {k : ℕ} {x : X} (hx : x ∈ K k) : x < d := by
      obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hx
      exact ((hN _).le hi).trans_lt (hcd i)
    have hKm {k : ℕ} {x : X} : x ∈ K k ↔ ∃ i < k, x ∈ N (c i).1 (c i).2 := by simp [K]
    have he : coRow N c R d m \ coRow N c R d n = (K n \ K m) \ (Iio d ∩ R 0) := by
      ext x
      constructor
      · rintro ⟨rfl | ⟨hxd, h0, hx⟩, h⟩
        · exact (h (Or.inl rfl)).elim
        · refine ⟨⟨?_, fun hm ↦ ?_⟩, fun h' ↦ h0 h'.2⟩
          · by_contra hn
            exact h (Or.inr ⟨hxd, h0, fun i hi hxi ↦ hn (hKm.mpr ⟨i, hi, hxi⟩)⟩)
          · obtain ⟨i, hi, hxi⟩ := hKm.mp hm
            exact hx i hi hxi
      · rintro ⟨⟨hn, hm⟩, h0⟩
        have hxd := hKd hn
        refine ⟨Or.inr ⟨hxd, fun h ↦ h0 ⟨hxd, h⟩, fun i hi hxi ↦ hm (hKm.mpr ⟨i, hi, hxi⟩)⟩, ?_⟩
        rintro (rfl | ⟨-, -, hx⟩)
        · exact lt_irrefl _ hxd
        · obtain ⟨i, hi, hxi⟩ := hKm.mp hn
          exact hx i hi hxi
    have he' : (K n \ K m) \ (Iio d ∩ R 0) = (K n \ K m) ∩ (Iio d \ R 0) := by
      ext x
      constructor
      · rintro ⟨h, h0⟩
        exact ⟨h, hKd h.1, fun h' ↦ h0 ⟨hKd h.1, h'⟩⟩
      · rintro ⟨h, h0⟩
        exact ⟨h, fun h' ↦ h0.2 h'.2⟩
    obtain ⟨s, hs, hse⟩ := hN.exists_finset_of_isCompact
      (K := (K n \ K m) \ (Iio d ∩ R 0)) (((hK n).diff (hKo m)).diff (isOpen_sides hN hR).1)
      (he' ▸ ((hKo n).sdiff (hK m).isClosed).inter (isOpen_sides hN hR).2)
    exact ⟨s, fun p hp ↦ hKd (hs p hp).1.1, he.trans hse⟩
  · intro b h hb hbd n
    obtain ⟨x, hx, h0, hxs⟩ := hR.avoids hb hbd ((Finset.range n).image c) (by
      simp only [Finset.mem_image]
      rintro p ⟨i, -, rfl⟩
      exact hcd i)
    exact ⟨x, Or.inr ⟨(hH b h hb x hx).trans_le hbd, h0, fun i hi ↦
      hxs _ (Finset.mem_image_of_mem c (Finset.mem_range.mpr hi))⟩, hx⟩
  · intro b h hb hbd s hs
    choose! k hk using fun (p : X × ℕ) (hp : p.1 < d) ↦ exists_disjoint_row hN hR hp p.2
    obtain ⟨x, hx, hxh⟩ := hR.meets hb hbd (s.sup k)
    refine ⟨x, hxh, ?_, fun p hp hxp ↦ ?_⟩
    · rintro (rfl | ⟨-, h0, -⟩)
      · exact ((hH b h hb _ hxh).trans_le hbd).false
      · exact h0 (hR.anti (Nat.zero_le _) hx)
    · exact disjoint_left.mp (hk p (hs p hp)) (hR.anti (Finset.le_sup hp) hx) hxp

/-- An infinite set of earlier points has an accumulation point below `d`, or it accumulates at `d`
for one of the two rows. -/
private theorem acc_or_acc (hN : IsSystem N) (hR : IsStage N H d R) (hcd : ∀ i, (c i).1 < d)
    {B : Set X} (hBd : B ⊆ Iio d) (hB : B.Infinite) :
    (∃ x < d, ∀ n, (N x n ∩ B).Infinite) ∨ (∀ n, (R n ∩ B).Infinite) ∨
      ∀ n, (coRow N c R d n ∩ B).Infinite := by
  refine or_iff_not_imp_left.mpr fun hno ↦ ?_
  push Not at hno
  have hfin {b : X} (hb : b < d) (n : ℕ) : (N b n ∩ B).Finite := by
    let _ := topology N hN
    refine (hN.isCompact b n).induction_on (p := fun s ↦ (s ∩ B).Finite) (by simp)
      (fun s t hst ht ↦ ht.subset (inter_subset_inter_left _ hst))
      (fun s t hs ht ↦ union_inter_distrib_right s t _ ▸ hs.union ht) fun x hx ↦ ?_
    obtain ⟨k, hk⟩ := hno x (((hN b).le hx).trans_lt hb)
    exact ⟨N x k, mem_nhdsWithin_of_mem_nhds ((hN.hasBasis x).mem_of_mem trivial), hk⟩
  by_cases h0 : (R 0 ∩ B).Infinite
  · refine Or.inl fun n hn ↦ h0 ?_
    obtain ⟨s, hs, he⟩ := hR.sdiff 0 n
    refine ((s.finite_toSet.biUnion fun p hp ↦ hfin (hs p hp) p.2).union hn).subset ?_
    rintro x ⟨hx, hxB⟩
    by_cases hxn : x ∈ R n
    · exact Or.inr ⟨hxn, hxB⟩
    · obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp (he ▸ ⟨hx, hxn⟩ : x ∈ ⋃ p ∈ s, N p.1 p.2)
      exact Or.inl (mem_iUnion₂.mpr ⟨p, hp, hxp, hxB⟩)
  · refine Or.inr fun n hn ↦ hB ?_
    refine (((finite_lt_nat n).biUnion fun i _ ↦ hfin (hcd i) (c i).2).union
      ((not_infinite.mp h0).union hn)).subset fun x hx ↦ ?_
    by_cases h : ∃ i < n, x ∈ N (c i).1 (c i).2
    · obtain ⟨i, hi, hxi⟩ := h
      exact Or.inl (mem_iUnion₂.mpr ⟨i, hi, hxi, hx⟩)
    · by_cases hx0 : x ∈ R 0
      · exact Or.inr (Or.inl ⟨hx0, hx⟩)
      · push Not at h
        exact Or.inr (Or.inr ⟨Or.inr ⟨hBd hx, hx0, h⟩, hx⟩)

end Stage

/-! ### Two rows at a node of a tree -/

variable {L : Type v} [LinearOrder L] [SuccOrder L] {P : X → X → Prop} {lev : X → L}

/-- Two rows at a point `d`, equal to `R true` and `R false`. Both satisfy the requirements at `d`.
If `d` is not of limit level, then each infinite set of earlier points accumulates below `d` or, for
one of the two rows, at `d`. -/
structure IsTwoRows (P : X → X → Prop) (lev : X → L) (N : X → ℕ → Set X) (d : X)
    (R : Bool → ℕ → Set X) : Prop where
  /-- Both rows satisfy the requirements. -/
  stage (i : Bool) : IsTreeStage P lev (fun _ ↦ ∅) N d (R i)
  /-- Infinite sets accumulate for one of the rows. -/
  acc (hd : ¬ IsSuccLimit (lev d)) {B : Set X} (hBd : B ⊆ Iio d) (hB : B.Infinite) :
    (∃ x < d, ∀ n, (N x n ∩ B).Infinite) ∨ ∃ i, ∀ n, (R i n ∩ B).Infinite

/-- The requirements on a row concern only the earlier rows. -/
private theorem IsTreeStage.congr {N' : X → ℕ → Set X}
    (h : IsTreeStage P lev (fun _ ↦ ∅) N d R) (hN : ∀ a < d, N a = N' a) :
    IsTreeStage P lev (fun _ ↦ ∅) N' d R :=
  ⟨h.stage.congr hN, h.tail, h.sep, fun _ _ _ hE ↦ (hE finite_empty).elim⟩

private theorem IsTwoRows.congr {N' : X → ℕ → Set X} {R : Bool → ℕ → Set X}
    (h : IsTwoRows P lev N d R) (hN : ∀ a < d, N a = N' a) : IsTwoRows P lev N' d R := by
  refine ⟨fun i ↦ (h.stage i).congr hN, fun hd B hBd hB ↦ (h.acc hd hBd hB).imp_left ?_⟩
  rintro ⟨x, hx, hxB⟩
  exact ⟨x, hx, hN x hx ▸ hxB⟩

namespace IsLevelTree

variable (hT : IsLevelTree P lev)

include hT

/-- If `d` is not of limit level, then the predecessors of a node which come before `d` are covered
by finitely many sets of the system. -/
private theorem exists_cover_pred [NoMaxOrder L] [WellFoundedLT X] (hN : IsSystem N)
    (hS : ∀ x < d, IsTreeStage P lev (fun _ ↦ ∅) N x (N x))
    (hc : ∀ x < d, ∃ i, x ∈ N (c i).1 (c i).2) (hd : ¬ IsSuccLimit (lev d)) (t : X) :
    ∃ n, ∀ p < d, P p t → ∃ i < n, p ∈ N (c i).1 (c i).2 := by
  by_cases hno : ∃ p < d, P p t
  swap
  · exact ⟨0, fun p hp hpt ↦ (hno ⟨p, hp, hpt⟩).elim⟩
  -- it is enough to consider the predecessors of one earlier node
  obtain ⟨s, hsd, hs⟩ : ∃ s < d, ∀ p < d, P p t → P p s := by
    by_cases heq : ∃ p < d, P p t ∧ lev p = lev d
    · obtain ⟨p, hp, hpt, hpl⟩ := heq
      exact ⟨p, hp, fun q hq hqt ↦ hT.lin hqt hpt (hpl ▸ hT.lev_mono hq.le)⟩
    have hlt {p : X} (hp : p < d) (hpt : P p t) : lev p < lev d :=
      (hT.lev_mono hp.le).lt_of_ne fun h ↦ heq ⟨p, hp, hpt, h⟩
    obtain ⟨p, hp, hpt⟩ := hno
    rcases isMin_or_mem_range_succ_or_isSuccLimit (lev d) with hmin | ⟨e, he⟩ | hlim
    · exact (hmin.not_lt (hlt hp hpt)).elim
    · have hed : e < lev d := he ▸ lt_succ e
      rcases le_total (lev t) e with h | h
      · exact ⟨t, hT.lt_of_lev (h.trans_lt hed), fun q _ hq ↦ hq⟩
      · obtain ⟨s, rfl, hst⟩ := hT.exists_pred t h
        exact ⟨s, hT.lt_of_lev hed, fun q hq hqt ↦
          hT.lin hqt hst (lt_succ_iff.mp (he.symm ▸ hlt hq hqt))⟩
    · exact (hd hlim).elim
  obtain ⟨F, hF, hFs⟩ := hT.exists_finset_pred (s := s) hS (fun p ↦ N p 0) (fun p hp ↦ by
    by_cases h : p = s
    · exact h ▸ hsd
    · exact (hT.lt_of_pred hp h).trans hsd) fun p _ ↦ ⟨0, subset_rfl⟩
  have hFd {p : X} (hp : p ∈ F) : p < d := by
    by_cases h : p = s
    · exact h ▸ hsd
    · exact (hT.lt_of_pred (hF p hp) h).trans hsd
  choose! k hk using fun (p : X) (hp : p < d) ↦ exists_cover hN hc hp 0
  refine ⟨F.sup k, fun p hp hpt ↦ ?_⟩
  obtain ⟨q, hq, hpq⟩ := hFs p (hs p hp hpt)
  obtain ⟨i, hi, hpi⟩ := hk q (hFd hq) p hpq
  exact ⟨i, hi.trans_le (Finset.le_sup hq), hpi⟩

/-- A row at `d` which satisfies the requirements and its complementary row are two rows at `d`. -/
private theorem isTwoRows_coRow [NoMaxOrder L] [WellFoundedLT X] {x : ℕ → X} (hN : IsSystem N)
    (hS : ∀ x < d, IsTreeStage P lev (fun _ ↦ ∅) N x (N x)) (hd : ¬ IsSuccLimit (lev d))
    (hR : IsTreeStage P lev (fun _ ↦ ∅) N d R) (hx : range x = Iio d) :
    IsTwoRows P lev N d fun i ↦ bif i then R else coRow N (fun j ↦ (x j, 0)) R d := by
  let c : ℕ → X × ℕ := fun j ↦ (x j, 0)
  have hcd (j : ℕ) : (c j).1 < d := (hx ▸ mem_range_self j : x j ∈ Iio d)
  have hc (y : X) (hy : y < d) : ∃ i, y ∈ N (c i).1 (c i).2 := by
    obtain ⟨j, rfl⟩ := (hx.symm ▸ hy : y ∈ range x)
    exact ⟨j, (hN _).mem _⟩
  have hH (b : X) (h : Set X) (hb : Cones P lev b h) (y : X) (hy : y ∈ h) : y < b := by
    obtain ⟨a, v, -, -, hba, -, rfl⟩ := hb
    exact hT.lt_of_lev (hy.1 ▸ hba ▸ lt_succ a)
  have hR' : IsTreeStage P lev (fun _ ↦ ∅) N d (coRow N c R d) := by
    refine ⟨isStage_coRow hN hR.stage hc hcd hH, fun h ↦ (hd h).elim, fun {t} ht ↦ ?_,
      fun _ _ _ hE ↦ (hE finite_empty).elim⟩
    obtain ⟨n, hn⟩ := hT.exists_cover_pred hN hS hc hd t
    refine ⟨n, ?_⟩
    rintro p (rfl | ⟨hp, -, hpn⟩) hpt
    · exact ht hpt
    · obtain ⟨i, hi, hpi⟩ := hn p hp hpt
      exact hpn i hi hpi
  refine ⟨fun i ↦ ?_, fun _ B hBd hB ↦ ?_⟩
  · cases i
    exacts [hR', hR]
  · rcases acc_or_acc hN hR.stage hcd hBd hB with h | h | h
    exacts [Or.inl h, Or.inr ⟨true, h⟩, Or.inr ⟨false, h⟩]

/-- **The step of the construction.** -/
theorem exists_isTwoRows [NoMaxOrder L] [WellFoundedLT X] (hN : IsSystem N)
    (hS : ∀ x < d, IsTreeStage P lev (fun _ ↦ ∅) N x (N x)) : ∃ R, IsTwoRows P lev N d R := by
  obtain ⟨R, hR⟩ := hT.exists_isTreeStage hN hS
  by_cases hd : IsSuccLimit (lev d)
  · exact ⟨fun _ ↦ R, fun _ ↦ hR, fun h ↦ (h hd).elim⟩
  rcases (Iio d).eq_empty_or_nonempty with he | hne
  · exact ⟨fun _ ↦ R, fun _ ↦ hR, fun _ B hBd hB ↦
      (hB (finite_empty.subset (he ▸ hBd))).elim⟩
  obtain ⟨x, hx⟩ := (hT.countable_Iio d).exists_eq_range hne
  exact ⟨_, hT.isTwoRows_coRow hN hS hd hR hx.symm⟩

omit hT in
/-- **Systems given by a function to `Bool`.** Each function `g` from the points to `Bool` gives a
system which satisfies the requirements at each node, if a step `S` of the construction is given.
The row at `d` depends only on the values of `g` up to `d`, and it is the row which the step gives
for the earlier rows. If `d` is not of limit level, then each infinite set of earlier points
accumulates below `d` or, for one of the two possible values of `g d`, at `d`. -/
theorem exists_isSystem_bool_of_step [WellFoundedLT X]
    (S : X → (X → ℕ → Set X) → Bool → ℕ → Set X)
    (hS : ∀ d N, IsSystem N → (∀ x < d, IsTreeStage P lev (fun _ ↦ ∅) N x (N x)) →
      IsTwoRows P lev N d (S d N)) :
    ∃ N : (X → Bool) → X → ℕ → Set X, (∀ g, IsSystem (N g)) ∧
      (∀ g d, IsTreeStage P lev (fun _ ↦ ∅) (N g) d (N g d)) ∧
      (∀ g g' d, (∀ x ≤ d, g x = g' x) → N g d = N g' d) ∧
      (∀ g d, ¬ IsSuccLimit (lev d) → ∀ B ⊆ Iio d, B.Infinite →
        (∃ x < d, ∀ n, (N g x n ∩ B).Infinite) ∨
          ∃ i, ∀ n, (N (Function.update g d i) d n ∩ B).Infinite) ∧
      ∀ g d, N g d = S d (fun x n ↦ {y | y ∈ N g x n ∧ x < d ∨ y = x ∧ ¬ x < d}) (g d) := by
  classical
  -- the sets of the points below `d`, with isolated points above
  let G (d : X) (f : ∀ x < d, ℕ → Set X) (x : X) (n : ℕ) : Set X :=
    {y | (∃ h : x < d, y ∈ f x h n) ∨ y = x ∧ ¬ x < d}
  let F (g : X → Bool) (d : X) (f : ∀ x < d, ℕ → Set X) : ℕ → Set X :=
    S d (G d f) (g d)
  let N (g : X → Bool) : X → ℕ → Set X := wellFounded_lt.fix (F g)
  have hNF (g : X → Bool) (d : X) : N g d = F g d fun x _ ↦ N g x := wellFounded_lt.fix_eq _ _
  have hE {g : X → Bool} {d x : X} (hx : x < d) : G d (fun x _ ↦ N g x) x = N g x := by
    funext n
    ext y
    simp [G, hx, hx.not_ge]
  have hG {d x : X} {f : ∀ x < d, ℕ → Set X} (hx : ¬ x < d) (n : ℕ) : G d f x n = {x} := by
    ext y
    simp [G, hx, not_lt.mp hx]
  have hloc (g g' : X → Bool) (d : X) (h : ∀ x ≤ d, g x = g' x) : N g d = N g' d := by
    induction d using WellFoundedLT.induction with
    | ind d ih =>
      have he : (fun x (_ : x < d) ↦ N g x) = fun x _ ↦ N g' x :=
        funext fun x ↦ funext fun hx ↦ ih x hx fun y hy ↦ h y (hy.trans hx.le)
      rw [hNF, hNF, he]
      simp only [F, h d le_rfl]
  -- the two rows at `d` are the rows for the two values of `g d`
  have hrows (g : X → Bool) (d : X)
      (h : IsTwoRows P lev (G d fun x _ ↦ N g x) d (S d (G d fun x _ ↦ N g x))) :
      IsTwoRows P lev (N g) d fun i ↦ N (Function.update g d i) d := by
    have he (i : Bool) : N (Function.update g d i) d = S d (G d fun x _ ↦ N g x) i := by
      have hb : (fun x (_ : x < d) ↦ N (Function.update g d i) x) = fun x _ ↦ N g x :=
        funext fun x ↦ funext fun hx ↦ hloc _ _ x fun y hy ↦
          Function.update_of_ne (hy.trans_lt hx).ne _ _
      rw [hNF, hb]
      simp only [F, Function.update_self]
    simp only [he]
    exact h.congr fun x hx ↦ hE hx
  have key (g : X → Bool) (d : X) :
      IsTwoRows P lev (N g) d fun i ↦ N (Function.update g d i) d := by
    induction d using WellFoundedLT.induction with
    | ind d ih =>
      refine hrows g d ?_
      have hE' (x : X) (hx : x < d) : IsTreeStage P lev (fun _ ↦ ∅) (G d fun x _ ↦ N g x) x
          (G d (fun x _ ↦ N g x) x) := by
        rw [hE hx]
        have h := (ih x hx).stage (g x)
        rw [Function.update_eq_self] at h
        exact h.congr fun y hy ↦ (hE (hy.trans hx)).symm
      have hsys : IsSystem (G d fun x _ ↦ N g x) := fun x ↦ by
        by_cases hx : x < d
        · exact (hE' x hx).stage.isRow
        · have hs (n : ℕ) : G d (fun x _ ↦ N g x) x n = {x} :=
            hG (f := fun x _ ↦ N g x) hx n
          refine ⟨fun n ↦ hs n ▸ rfl, fun {n b} hb ↦ ?_, fun {m n} _ ↦ by rw [hs, hs],
            fun {b} hb ↦ ⟨0, ?_⟩, fun m n ↦ ⟨∅, by simp, by simp [hs]⟩⟩
          · rw [hs] at hb
            exact (hb : b = x).le
          · rw [hs, disjoint_singleton_left]
            intro hxb
            by_cases hbd : b < d
            · exact ((hE' b hbd).stage.le hxb).not_gt hb
            · rw [hG (f := fun x _ ↦ N g x) hbd] at hxb
              exact hb.ne' hxb
      exact hS d _ hsys hE'
  have hst (g : X → Bool) (d : X) : IsTreeStage P lev (fun _ ↦ ∅) (N g) d (N g d) := by
    have h := (key g d).stage (g d)
    rwa [Function.update_eq_self] at h
  refine ⟨N, fun g d ↦ (hst g d).stage.isRow, hst, hloc,
    fun g d hd B hBd hB ↦ (key g d).acc hd hBd hB, fun g d ↦ (hNF g d).trans ?_⟩
  simp only [F, G, exists_prop, and_comm]

/-- **Systems given by a function to `Bool`.** Each function `g` from the points to `Bool` gives a
system which satisfies the requirements at each node, as in `exists_isSystem_bool_of_step`. -/
theorem exists_isSystem_bool [NoMaxOrder L] [WellFoundedLT X] :
    ∃ N : (X → Bool) → X → ℕ → Set X, (∀ g, IsSystem (N g)) ∧
      (∀ g d, IsTreeStage P lev (fun _ ↦ ∅) (N g) d (N g d)) ∧
      (∀ g g' d, (∀ x ≤ d, g x = g' x) → N g d = N g' d) ∧
      ∀ g d, ¬ IsSuccLimit (lev d) → ∀ B ⊆ Iio d, B.Infinite →
        (∃ x < d, ∀ n, (N g x n ∩ B).Infinite) ∨
          ∃ i, ∀ n, (N (Function.update g d i) d n ∩ B).Infinite := by
  choose! S hS using fun (d : X) (N : X → ℕ → Set X)
    (h : IsSystem N ∧ ∀ x < d, IsTreeStage P lev (fun _ ↦ ∅) N x (N x)) ↦
      hT.exists_isTwoRows h.1 h.2
  obtain ⟨N, h₁, h₂, h₃, h₄, -⟩ :=
    exists_isSystem_bool_of_step S fun d N hN h ↦ hS d N ⟨hN, h⟩
  exact ⟨N, h₁, h₂, h₃, h₄⟩

end IsLevelTree

end TopologyByExample.NeighbourhoodSystem
