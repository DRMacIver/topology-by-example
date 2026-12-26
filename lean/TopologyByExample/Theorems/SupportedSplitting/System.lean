/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubOstaszewski.Stage

/-!
# Systems of neighbourhoods given by a rule

For each point `a` of a well-order let `e a` enumerate the smaller points. The first neighbourhoods
of the smaller points, made disjoint along this enumeration, are the pieces at `a`. A rule which
assigns to `a` a set of natural numbers, depending on the earlier neighbourhoods, gives a system of
neighbourhoods by recursion: those of `a` consist of `a` and the pieces whose indices are in the
set and large.

A set of points is spread below `a` if it is not covered by the first neighbourhoods of finitely
many points below `a`. Such a set meets infinitely many pieces. If the set given by the rule splits
the set of their indices, then all neighbourhoods of `a` contain infinitely many points of the set,
and the set is spread above `a` too.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

universe u

namespace TopologyByExample.NeighbourhoodSystem

variable {X : Type u} [LinearOrder X]

/-- The sequence of the first neighbourhoods of the points `e i`. -/
@[expose] def firstSets (e : ℕ → X) (i : ℕ) : X × ℕ := (e i, 0)

/-- The indices of the pieces which meet `E`. -/
@[expose] def meetSet (N : X → ℕ → Set X) (e : ℕ → X) (E : Set X) : Set ℕ :=
  {j | (piece N (firstSets e) j ∩ E).Nonempty}

/-- The set `E` is not covered by the first neighbourhoods of finitely many points below `a`. -/
@[expose] def Spread (N : X → ℕ → Set X) (a : X) (E : Set X) : Prop :=
  ∀ s : Finset X, (∀ p ∈ s, p < a) → ∃ x ∈ E, ∀ p ∈ s, x ∉ N p 0

variable {N N' : X → ℕ → Set X} {a : X} {e : ℕ → X} {E : Set X}

omit [LinearOrder X] in
/-- The pieces depend only on the neighbourhoods of the enumerated points. -/
theorem piece_congr (h : ∀ i, N (e i) = N' (e i)) (j : ℕ) :
    piece N (firstSets e) j = piece N' (firstSets e) j := by
  ext x
  simp only [piece, firstSets, h, mem_ofPred_eq]

omit [LinearOrder X] in
private theorem splitRow_congr (h : ∀ i, N (e i) = N' (e i)) (r : Set ℕ) (n : ℕ) :
    splitRow N (firstSets e) r a n = splitRow N' (firstSets e) r a n := by
  ext x
  simp only [splitRow, piece_congr h]

/-- One step of the recursion. -/
private theorem isRow_splitRow [WellFoundedLT X] (hN : ∀ b < a, IsRow N b)
    (he : ∀ i, e i < a) (hs : ∀ x < a, ∃ i, e i = x) {r : Set ℕ}
    (h : N a = splitRow N (firstSets e) r a) : IsRow N a := by
  classical
  let N' (b : X) (n : ℕ) : Set X := if b < a then N b n else {b}
  have hlt {b : X} (hb : b < a) : N' b = N b := funext fun n ↦ ite_eq_left hb
  have hge {b : X} (hb : ¬ b < a) (n : ℕ) : N' b n = {b} := ite_eq_right hb
  have hle {b x : X} {n : ℕ} (hx : x ∈ N' b n) : x ≤ b := by
    by_cases hb : b < a
    · rw [hlt hb] at hx
      exact (hN b hb).le hx
    · rw [hge hb] at hx
      exact (mem_singleton_iff.mp hx).le
  have hN' : IsSystem N' := by
    intro b
    by_cases hb : b < a
    · refine ⟨fun n ↦ ?_, hle, fun h ↦ ?_, fun {c} hc ↦ ?_, fun m n ↦ ?_⟩
      · rw [hlt hb]; exact (hN b hb).mem n
      · rw [hlt hb]; exact (hN b hb).anti h
      · rw [hlt hb, hlt (hc.trans hb)]; exact (hN b hb).disjoint hc
      · obtain ⟨s, hs, he⟩ := (hN b hb).sdiff m n
        refine ⟨s, hs, ?_⟩
        rw [hlt hb, he]
        exact iUnion₂_congr fun p hp ↦ by rw [hlt ((hs p hp).trans hb)]
    · refine ⟨fun n ↦ hge hb n ▸ rfl, hle, fun _ ↦ (hge hb _).trans_subset (hge hb _).ge,
        fun {c} hc ↦ ⟨0, ?_⟩, fun m n ↦ ⟨∅, by simp, by simp [hge hb]⟩⟩
      rw [hge hb, disjoint_singleton_left]
      exact fun hx ↦ (hle hx).not_gt hc
  have hst := isStage_splitRow (N := N') (H := fun _ _ ↦ False) (c := firstSets e) (a := r) hN'
    (fun x hx ↦ (hs x hx).imp fun i hi ↦ by
      change x ∈ N' (e i) 0
      rw [hi]
      exact (hN' x).mem 0) he fun _ _ h ↦ h.elim
  have hr : splitRow N' (firstSets e) r a = N a := by
    rw [h]
    exact funext fun n ↦ splitRow_congr (fun i ↦ hlt (he i)) r n
  rw [hr] at hst
  exact (hst.congr fun b hb ↦ hlt hb).isRow

/-- **Recursion.** Each rule gives a system of neighbourhoods. -/
theorem exists_system_of_rule [WellFoundedLT X] {e : X → ℕ → X}
    (he : ∀ a, (Iio a).Nonempty → ∀ i, e a i < a) (hs : ∀ a, ∀ x < a, ∃ i, e a i = x)
    (R : (X → ℕ → Set X) → X → Set ℕ)
    (hR : ∀ N N' a, (∀ b < a, N b = N' b) → R N a = R N' a) :
    ∃ N : X → ℕ → Set X, IsSystem N ∧
      ∀ a, (Iio a).Nonempty → N a = splitRow N (firstSets (e a)) (R N a) a := by
  classical
  let ext (a : X) (f : ∀ b < a, ℕ → Set X) (b : X) : ℕ → Set X :=
    if h : b < a then f b h else fun _ ↦ ∅
  let step (a : X) (f : ∀ b < a, ℕ → Set X) : ℕ → Set X :=
    if (Iio a).Nonempty then splitRow (ext a f) (firstSets (e a)) (R (ext a f) a) a
    else fun _ ↦ {a}
  let N : X → ℕ → Set X := wellFounded_lt.fix step
  have hN (a : X) : N a = step a fun b _ ↦ N b := wellFounded_lt.fix_eq step a
  have hrow (a : X) (ha : (Iio a).Nonempty) :
      N a = splitRow N (firstSets (e a)) (R N a) a := by
    have hx (b : X) (hb : b < a) : ext a (fun b _ ↦ N b) b = N b := dite_eq_left hb
    refine (hN a).trans ((ite_eq_left ha).trans ?_)
    rw [hR _ N a hx]
    exact funext fun n ↦ splitRow_congr (fun i ↦ hx _ (he a ha i)) _ n
  refine ⟨N, fun a ↦ ?_, hrow⟩
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    by_cases ha : (Iio a).Nonempty
    · exact isRow_splitRow ih (he a ha) (hs a) (hrow a ha)
    · have h (n : ℕ) : N a n = {a} := congrFun ((hN a).trans (ite_eq_right ha)) n
      refine ⟨fun n ↦ h n ▸ rfl, fun {n b} hb ↦ ?_, fun _ ↦ (h _).trans_subset (h _).ge,
        fun {b} hb ↦ (ha ⟨b, hb⟩).elim, fun m n ↦ ⟨∅, by simp, by simp [h]⟩⟩
      rw [h] at hb
      exact (mem_singleton_iff.mp hb).le

/-- A spread set meets infinitely many pieces. -/
theorem Spread.infinite_meetSet (h : Spread N a E) (hN : IsSystem N) (hE : ∀ x ∈ E, x < a)
    (he : ∀ i, e i < a) (hs : ∀ x < a, ∃ i, e i = x) : (meetSet N e E).Infinite := by
  classical
  refine infinite_of_not_bddAbove fun ⟨m, hm⟩ ↦ ?_
  obtain ⟨x, hx, hxs⟩ := h ((Finset.range (m + 1)).image e) fun p hp ↦ by
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hp
    exact he i
  obtain ⟨j, hj⟩ := exists_mem_piece (N := N) (c := firstSets e) (fun y hy ↦
    (hs y hy).imp fun i hi ↦ by
      change y ∈ N (e i) 0
      rw [hi]
      exact (hN y).mem 0) (hE x hx)
  exact hxs (e j) (Finset.mem_image_of_mem e (Finset.mem_range.mpr
    (Nat.lt_succ_of_le (hm ⟨x, hj, hx⟩)))) hj.1

/-- If the set of the rule splits the set of the indices of the pieces which meet `E`, then `E`
accumulates at the point and is not covered by the first neighbourhoods of finitely many points up
to it. -/
theorem accumulates_of_splits [WellFoundedLT X] (hN : IsSystem N) (he : ∀ i, e i < a)
    (hs : ∀ x < a, ∃ i, e i = x) {r : Set ℕ} (hr : N a = splitRow N (firstSets e) r a)
    (h₁ : (meetSet N e E ∩ r).Infinite) (h₂ : (meetSet N e E \ r).Infinite) :
    (∀ n, (N a n ∩ E).Infinite) ∧
      ∀ s : Finset X, (∀ p ∈ s, p ≤ a) → ∃ x ∈ E, ∀ p ∈ s, x ∉ N p 0 := by
  classical
  constructor
  · intro n
    have h : ((meetSet N e E ∩ r) \ Iio n).Infinite := h₁.sdiff (finite_Iio n)
    have : Nonempty X := ⟨a⟩
    choose! x hx using fun j (hj : j ∈ meetSet N e E) ↦ hj
    refine (h.image (f := x) fun i hi j hj hij ↦ ?_).mono ?_
    · exact piece_unique (hx i hi.1.1).1 (hij ▸ (hx j hj.1.1).1)
    · rintro _ ⟨j, hj, rfl⟩
      refine ⟨?_, (hx j hj.1.1).2⟩
      rw [hr]
      exact Or.inr ⟨j, hj.1.2, not_lt.mp hj.2, (hx j hj.1.1).1⟩
  · intro s hsa
    choose! k hk using fun p (hp : p < a) ↦ exists_cover (c := firstSets e) hN (fun y hy ↦
      (hs y hy).imp fun i hi ↦ by
        change y ∈ N (e i) 0
        rw [hi]
        exact (hN y).mem 0) hp 0
    obtain ⟨j, ⟨⟨x, hx, hxE⟩, hjr⟩, hj⟩ := h₂.exists_gt (s.sup k)
    have hxa : x < a := ((hN _).le hx.1).trans_lt (he j)
    refine ⟨x, hxE, fun p hp hxp ↦ ?_⟩
    rcases (hsa p hp).lt_or_eq with hpa | rfl
    · obtain ⟨i, hi, hxi⟩ := hk p hpa x hxp
      exact hx.2 i ((hi.trans_le (Finset.le_sup hp)).trans hj) hxi
    · rw [hr] at hxp
      rcases hxp with rfl | ⟨i, hir, -, hi⟩
      · exact hxa.false
      · exact hjr (piece_unique hx hi ▸ hir)

/-- A spread set stays spread, and accumulates at all later points, if it accumulates at each point
below which it is spread. -/
theorem Spread.accumulates [WellFoundedLT X] {b : X} (h : Spread N b E)
    (hacc : ∀ a, b ≤ a → Spread N a E → (∀ n, (N a n ∩ E).Infinite) ∧
      ∀ s : Finset X, (∀ p ∈ s, p ≤ a) → ∃ x ∈ E, ∀ p ∈ s, x ∉ N p 0) (hba : b ≤ a) (n : ℕ) :
    (N a n ∩ E).Infinite := by
  suffices hS : Spread N a E from (hacc a hba hS).1 n
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    intro s hs
    by_cases hb : ∀ p ∈ s, p < b
    · exact h s hb
    push Not at hb
    obtain ⟨p, hp, hbp⟩ := hb
    obtain ⟨q, hq, hmax⟩ := s.exists_max_image id ⟨p, hp⟩
    have hbq : b ≤ q := hbp.trans (hmax p hp)
    exact (hacc q hbq (ih q (hs q hq) hbq)).2 s hmax

/-- An infinite set covered by the first neighbourhoods of finitely many points accumulates at some
point. -/
theorem exists_accumulation [WellFoundedLT X] (hN : IsSystem N) (hE : E.Infinite)
    {s : Finset X} (hs : ∀ x ∈ E, ∃ p ∈ s, x ∈ N p 0) : ∃ a, ∀ n, (N a n ∩ E).Infinite := by
  have h : ∃ p, (N p 0 ∩ E).Infinite := by
    by_contra! hc
    refine hE ((s.finite_toSet.biUnion fun p _ ↦ hc p).subset fun x hx ↦ ?_)
    obtain ⟨p, hp, hxp⟩ := hs x hx
    exact mem_iUnion₂.mpr ⟨p, hp, hxp, hx⟩
  let P : Set X := {p | (N p 0 ∩ E).Infinite}
  let a := wellFounded_lt.min P h
  have ha : (N a 0 ∩ E).Infinite := wellFounded_lt.min_mem P h
  have hmin (q : X) (hq : q < a) : (N q 0 ∩ E).Finite :=
    not_infinite.mp fun hc ↦ wellFounded_lt.not_lt_min P hc hq
  refine ⟨a, fun n hfin ↦ ha ?_⟩
  obtain ⟨t, ht, he⟩ := (hN a).sdiff 0 n
  refine (hfin.union (t.finite_toSet.biUnion fun p hp ↦ hmin p.1 (ht p hp))).subset ?_
  rintro x ⟨hx, hxE⟩
  by_cases hxn : x ∈ N a n
  · exact .inl ⟨hxn, hxE⟩
  · have hx' : x ∈ ⋃ p ∈ t, N p.1 p.2 := he ▸ ⟨hx, hxn⟩
    obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp hx'
    exact .inr (mem_iUnion₂.mpr ⟨p, hp, (hN _).anti (Nat.zero_le _) hxp, hxE⟩)

end TopologyByExample.NeighbourhoodSystem
