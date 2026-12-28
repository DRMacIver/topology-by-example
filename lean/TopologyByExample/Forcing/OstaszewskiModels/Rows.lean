/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Prod.Lex.Basic
public import TopologyByExample.Theorems.SubOstaszewski.Stage

/-!
# Systems of neighbourhoods given by increasing sequences of finite sets

The points are the pairs of a member `γ` of a well-order and a natural number, in the
lexicographic order. They form levels, and every level is infinite. Let the neighbourhoods of the
points below the level `γ` be given, and let `J 0 ⊆ J 1 ⊆ …` be finite sets whose union consists of
all these points. The union of the first neighbourhoods of the members of `J n` is a compact open
set `K n`. Fix a function `a` which takes each value infinitely often. The point `(γ, l)` receives
the neighbourhoods which consist of the point and the sets `K (n + 1) \ K n` for all large `n` with
`a n = l`. If these sets meet every earlier level, then the new points belong to the closure of each
earlier level.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

universe u

namespace TopologyByExample.NeighbourhoodSystem

variable {W : Type u}

/-- The level of a point. -/
@[expose] def lev (x : W ×ₗ ℕ) : W := (ofLex x).1

/-- The place of a point in its level. -/
@[expose] def place (x : W ×ₗ ℕ) : ℕ := (ofLex x).2

/-- The union of the first neighbourhoods of the members of a finite set. -/
@[expose] def hull (N : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)) (s : Finset (W ×ₗ ℕ)) : Set (W ×ₗ ℕ) :=
  {x | ∃ y ∈ s, x ∈ N y 0}

/-- The neighbourhoods of a point `d` given by a sequence of finite sets. -/
@[expose] def seqRow (a : ℕ → ℕ) (N : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)) (J : ℕ → Finset (W ×ₗ ℕ))
    (d : W ×ₗ ℕ) (m : ℕ) : Set (W ×ₗ ℕ) :=
  {x | x = d ∨ ∃ n, m ≤ n ∧ a n = place d ∧ x ∈ hull N (J (n + 1)) ∧ x ∉ hull N (J n)}

variable [LinearOrder W]

/-- The sequence of finite sets exhausts the points below the level `γ`, and all differences of the
corresponding open sets with a given value of `a` meet each earlier level again and again. -/
structure Fits (a : ℕ → ℕ) (N : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)) (γ : W)
    (J : ℕ → Finset (W ×ₗ ℕ)) : Prop where
  /-- The sets increase. -/
  mono (n : ℕ) : J n ⊆ J (n + 1)
  /-- The members have lower levels. -/
  lev_lt {n : ℕ} {x : W ×ₗ ℕ} (hx : x ∈ J n) : lev x < γ
  /-- Every point of a lower level occurs. -/
  cover {x : W ×ₗ ℕ} (hx : lev x < γ) : ∃ n, x ∈ J n
  /-- Each earlier level is met. -/
  dense {β : W} (hβ : β < γ) (l m : ℕ) : ∃ n, m ≤ n ∧ a n = l ∧
    ∃ x, lev x = β ∧ x ∈ hull N (J (n + 1)) ∧ x ∉ hull N (J n)

/-- The levels, each considered from the first later point on. -/
@[expose] def Levels (b : W ×ₗ ℕ) (h : Set (W ×ₗ ℕ)) : Prop :=
  ∃ β, β < lev b ∧ (∀ x, β < lev x → b ≤ x) ∧ h = {x | lev x = β}

theorem lt_iff_lev {x y : W ×ₗ ℕ} : x < y ↔ lev x < lev y ∨ lev x = lev y ∧ place x < place y :=
  Prod.Lex.toLex_lt_toLex (x := ofLex x) (y := ofLex y)

theorem lt_of_lev_lt {x y : W ×ₗ ℕ} (h : lev x < lev y) : x < y := lt_iff_lev.mpr (.inl h)

theorem lev_mono {x y : W ×ₗ ℕ} (h : x ≤ y) : lev x ≤ lev y :=
  le_of_not_gt fun hlt ↦ (lt_of_lev_lt hlt).not_ge h

theorem levels_cofinal {b : W ×ₗ ℕ} {h : Set (W ×ₗ ℕ)} (hb : Levels b h) :
    h.Nonempty ∧ ∀ c < b, ∃ x ∈ h, c < x := by
  obtain ⟨β, -, hbf, rfl⟩ := hb
  refine ⟨⟨toLex (β, 0), rfl⟩, fun c hc ↦ ⟨toLex (β, place c + 1), rfl, ?_⟩⟩
  have hcb : lev c ≤ β := not_lt.mp fun h ↦ (hbf c h).not_gt hc
  rcases hcb.lt_or_eq with h | h
  · exact lt_of_lev_lt h
  · exact lt_iff_lev.mpr (.inr ⟨h, Nat.lt_succ_self _⟩)

/-- The first point after a level. -/
theorem exists_levels [WellFoundedLT W] {β : W} {d : W ×ₗ ℕ} (h : β < lev d) :
    ∃ b ≤ d, Levels b {x | lev x = β} := by
  have hwf : WellFoundedLT (W ×ₗ ℕ) := inferInstance
  obtain ⟨b, hb, hm⟩ := hwf.has_min {x : W ×ₗ ℕ | β < lev x} ⟨d, h⟩
  have hm (x : W ×ₗ ℕ) (hx : β < lev x) : b ≤ x := not_lt.mp (hm x hx)
  exact ⟨b, hm d h, β, hb, hm, rfl⟩

section Congr

variable {a : ℕ → ℕ} {N N' : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)} {γ : W} {J : ℕ → Finset (W ×ₗ ℕ)}

theorem hull_congr (hN : ∀ x, lev x < γ → N x = N' x) {s : Finset (W ×ₗ ℕ)}
    (hs : ∀ x ∈ s, lev x < γ) : hull N s = hull N' s :=
  Set.ext fun _ ↦ exists_congr fun y ↦ and_congr_right fun hy ↦ by rw [hN y (hs y hy)]

theorem Fits.congr (hN : ∀ x, lev x < γ → N x = N' x) (h : Fits a N γ J) : Fits a N' γ J := by
  have hh (n : ℕ) : hull N (J n) = hull N' (J n) := hull_congr hN fun _ hx ↦ h.lev_lt hx
  refine ⟨h.mono, h.lev_lt, h.cover, fun hβ l m ↦ ?_⟩
  simpa only [hh] using h.dense hβ l m

theorem seqRow_congr (hN : ∀ x, lev x < γ → N x = N' x) (hJ : ∀ n, ∀ x ∈ J n, lev x < γ)
    (d : W ×ₗ ℕ) : seqRow a N J d = seqRow a N' J d := by
  have hh (n : ℕ) : hull N (J n) = hull N' (J n) := hull_congr hN (hJ n)
  funext m
  simp only [seqRow, hh]

end Congr

section Stage

variable [WellFoundedLT W] {a : ℕ → ℕ} {N : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)} {γ : W}
  {J : ℕ → Finset (W ×ₗ ℕ)}

omit [LinearOrder W] [WellFoundedLT W] in
private theorem hull_mono {s t : Finset (W ×ₗ ℕ)} (h : s ⊆ t) : hull N s ⊆ hull N t :=
  fun _ ⟨y, hy, hx⟩ ↦ ⟨y, h hy, hx⟩

/-- **The rows of a level.** The neighbourhoods given by a fitting sequence satisfy the
requirements of a stage. -/
theorem isStage_seqRow (hN : ∀ x, lev x < γ → IsRow N x) (hJ : Fits a N γ J)
    (hγ : ∀ x, lev x = γ → N x = seqRow a N J x) {d : W ×ₗ ℕ} (hd : lev d = γ) :
    IsStage N Levels d (seqRow a N J d) := by
  classical
  -- the system in which the later points are isolated
  let N₀ : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ) := fun x ↦ if lev x < γ then N x else fun _ ↦ {x}
  have h₀ {x : W ×ₗ ℕ} (hx : lev x < γ) : N₀ x = N x := ite_eq_left hx
  have hN₀ : IsSystem N₀ := fun x ↦ by
    by_cases hx : lev x < γ
    · have hlt {y : W ×ₗ ℕ} (hy : y < x) : N₀ y = N y := h₀ ((lev_mono hy.le).trans_lt hx)
      have h := hN x hx
      refine ⟨h₀ hx ▸ h.mem, fun hb ↦ h.le (h₀ hx ▸ hb), h₀ hx ▸ h.anti, fun hb ↦ ?_,
        fun m n ↦ ?_⟩
      · rw [h₀ hx, hlt hb]
        exact h.disjoint hb
      · obtain ⟨s, hs, he⟩ := h.sdiff m n
        refine ⟨s, hs, ?_⟩
        rw [h₀ hx, he]
        exact iUnion₂_congr fun p hp ↦ by rw [hlt (hs p hp)]
    · have hx' : N₀ x = fun _ ↦ {x} := ite_eq_right hx
      rw [show IsRow N₀ x ↔ _ from Iff.rfl]
      refine ⟨fun n ↦ hx' ▸ rfl, fun {n b} hb ↦ ?_, fun {m n} _ ↦ hx' ▸ subset_rfl,
        fun {b} hb ↦ ⟨0, ?_⟩, fun m n ↦ ⟨∅, by simp, by simp [hx']⟩⟩
      · rw [hx'] at hb
        exact (hb : b = x).le
      · rw [hx', disjoint_singleton_left]
        intro hxb
        by_cases hb' : lev b < γ
        · exact ((hN b hb').le (h₀ hb' ▸ hxb)).not_gt hb
        · have hb'' : N₀ b = fun _ ↦ {b} := ite_eq_right hb'
          rw [hb''] at hxb
          exact hb.ne' hxb
  let _ := topology N₀ hN₀
  have := hN₀.t2Space
  have hh (n : ℕ) : hull N (J n) = hull N₀ (J n) := hull_congr (fun x hx ↦ (h₀ hx).symm)
    fun _ hx ↦ hJ.lev_lt hx
  have hU (n : ℕ) : hull N₀ (J n) = ⋃ y ∈ J n, N₀ y 0 := by
    ext x
    simp [hull]
  have hKc (n : ℕ) : IsCompact (hull N (J n)) := by
    rw [hh, hU]
    exact (J n).isCompact_biUnion fun y _ ↦ hN₀.isCompact y 0
  have hKo (n : ℕ) : IsOpen (hull N (J n)) := by
    rw [hh, hU]
    exact isOpen_biUnion fun y _ ↦ hN₀.isOpen y 0
  have hJm : Monotone J := monotone_nat_of_le_succ hJ.mono
  have hKm {m n : ℕ} (h : m ≤ n) : hull N (J m) ⊆ hull N (J n) := hull_mono (hJm h)
  have hKl {n : ℕ} {x : W ×ₗ ℕ} (hx : x ∈ hull N (J n)) : lev x < γ := by
    obtain ⟨y, hy, hx⟩ := hx
    exact (lev_mono ((hN y (hJ.lev_lt hy)).le hx)).trans_lt (hJ.lev_lt hy)
  -- each earlier neighbourhood is contained in one of the sets
  have hcov {b : W ×ₗ ℕ} (hb : lev b < γ) : ∃ k, N b 0 ⊆ hull N (J k) := by
    obtain ⟨k, hk⟩ := (h₀ hb ▸ hN₀.isCompact b 0 : IsCompact (N b 0)).elim_directed_cover
      (fun n ↦ hull N (J n)) hKo (fun x hx ↦ by
        have hx' := (lev_mono ((hN b hb).le hx)).trans_lt hb
        obtain ⟨n, hn⟩ := hJ.cover hx'
        exact mem_iUnion.mpr ⟨n, x, hn, (hN x hx').mem 0⟩)
      (directed_of_isDirected_le fun _ _ h ↦ hKm h)
    exact ⟨k, hk⟩
  have huniq {m n : ℕ} {x : W ×ₗ ℕ} (h1 : x ∈ hull N (J (m + 1))) (h2 : x ∉ hull N (J m))
      (h3 : x ∈ hull N (J (n + 1))) (h4 : x ∉ hull N (J n)) : m = n := by
    rcases lt_trichotomy m n with h | h | h
    exacts [(h4 (hKm h h1)).elim, h, (h2 (hKm h h3)).elim]
  refine ⟨fun n ↦ .inl rfl, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro n b (rfl | ⟨j, -, -, hj, -⟩)
    · exact le_rfl
    · exact (lt_of_lev_lt (hd ▸ hKl hj)).le
  · rintro m n hmn x (rfl | ⟨j, hj, h⟩)
    · exact .inl rfl
    · exact .inr ⟨j, hmn.trans hj, h⟩
  · intro b hb
    rcases lt_iff_lev.mp hb with hlt | ⟨he, hp⟩
    · obtain ⟨k, hk⟩ := hcov (hd ▸ hlt)
      refine ⟨k, disjoint_left.mpr ?_⟩
      rintro x (rfl | ⟨j, hkj, -, -, hx⟩) hxb
      · exact ((hN b (hd ▸ hlt)).le hxb).not_gt hb
      · exact hx (hKm hkj (hk ((hN b (hd ▸ hlt)).anti (Nat.zero_le _) hxb)))
    · refine ⟨0, disjoint_left.mpr ?_⟩
      rw [hγ b (he.trans hd)]
      rintro x (rfl | ⟨j, -, hj, h1, h2⟩) (hx | ⟨i, -, hi, h3, h4⟩)
      · exact hb.ne' hx
      · exact (hKl h3).ne hd
      · exact (hKl h1).ne (hx ▸ he.trans hd)
      · exact hp.ne (hi.symm.trans (huniq h3 h4 h1 h2 ▸ hj))
  · intro m n
    let t := (Finset.range n).filter fun j ↦ m ≤ j ∧ a j = place d
    have he : seqRow a N J d m \ seqRow a N J d n =
        ⋃ j ∈ t, hull N (J (j + 1)) \ hull N (J j) := by
      ext x
      simp only [seqRow, mem_sdiff, mem_ofPred_eq, not_or, not_exists, mem_iUnion, t,
        Finset.mem_filter, Finset.mem_range, exists_prop]
      constructor
      · rintro ⟨rfl | ⟨j, hj, h1, h2⟩, hxd, hx⟩
        · exact (hxd rfl).elim
        · exact ⟨j, ⟨not_le.mp fun h ↦ hx j ⟨h, h1, h2⟩, hj, h1⟩, h2⟩
      · rintro ⟨j, ⟨hjn, hj, h1⟩, h2⟩
        refine ⟨.inr ⟨j, hj, h1, h2⟩, fun h ↦ (hKl h2.1).ne (h ▸ hd), ?_⟩
        rintro i ⟨hi, -, h3, h4⟩
        exact (huniq h3 h4 h2.1 h2.2 ▸ hi).not_gt hjn
    rw [he]
    obtain ⟨s, hs, hse⟩ := hN₀.exists_finset_of_isCompact
      (t.isCompact_biUnion fun j _ ↦ (hKc (j + 1)).diff (hKo j))
      (isOpen_biUnion fun j _ ↦ (hKo (j + 1)).sdiff (hKc j).isClosed)
    have hsl (p) (hp : p ∈ s) : lev p.1 < γ := by
      obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp (hs p hp)
      exact hKl hj.1
    refine ⟨s, fun p hp ↦ lt_of_lev_lt (hd ▸ hsl p hp), hse.trans ?_⟩
    exact iUnion₂_congr fun p hp ↦ by rw [h₀ (hsl p hp)]
  · rintro b _ ⟨β, hβ, -, rfl⟩ hb n
    obtain ⟨j, hj, h1, x, hx, h2⟩ := hJ.dense (hd ▸ hβ.trans_le (lev_mono hb)) (place d) n
    exact ⟨x, .inr ⟨j, hj, h1, h2⟩, hx⟩
  · rintro b _ ⟨β, hβ, -, rfl⟩ hb s hs
    have hβγ : β < γ := hd ▸ hβ.trans_le (lev_mono hb)
    choose! k hk using fun x (hx : lev x < γ) ↦ hcov hx
    obtain ⟨j, hj, h1, x, hx, h2, h3⟩ := hJ.dense hβγ (place d + 1) (s.sup fun p ↦ k p.1)
    refine ⟨x, hx, ?_, fun p hp hxp ↦ ?_⟩
    · rintro (rfl | ⟨i, -, hi, h4, h5⟩)
      · exact hβγ.ne (hx.symm.trans hd)
      · have := huniq h4 h5 h2 h3 ▸ hi
        lia
    · rcases lt_iff_lev.mp (hs p hp) with hlt | ⟨he, hpl⟩
      · have hlt := hd ▸ hlt
        exact h3 (hKm ((Finset.le_sup (f := fun p ↦ k p.1) hp).trans hj)
          (hk _ hlt ((hN _ hlt).anti (Nat.zero_le _) hxp)))
      · rw [hγ _ (he.trans hd)] at hxp
        rcases hxp with rfl | ⟨i, -, hi, h4, h5⟩
        · exact hβγ.ne (hx.symm.trans (he.trans hd))
        · have := huniq h4 h5 h2 h3 ▸ hi
          lia

/-- No level is covered by finitely many earlier neighbourhoods. -/
theorem exists_notMem_hull (hN : ∀ x, lev x < γ → IsStage N Levels x (N x)) {β : W} (hβ : β < γ)
    {s : Finset (W ×ₗ ℕ)} (hs : ∀ x ∈ s, lev x < γ) : ∃ x, lev x = β ∧ x ∉ hull N s := by
  classical
  obtain ⟨b, -, hb⟩ := exists_levels (d := toLex (γ, 0)) (β := β) hβ
  obtain ⟨x, hx, h⟩ := exists_notMem_of_stages (d := toLex (γ, 0)) (N := N) (H := Levels)
    (fun x hx ↦ hN x (by
      rcases lt_iff_lev.mp hx with h | ⟨-, h⟩
      exacts [h, (Nat.not_lt_zero _ h).elim])) (fun _ _ h ↦ levels_cofinal h) hb
        (s.image fun y ↦ (y, 0)) (by
          simp only [Finset.mem_image]
          rintro p ⟨y, hy, rfl⟩
          exact lt_of_lev_lt (hs y hy))
  refine ⟨x, hx, ?_⟩
  rintro ⟨y, hy, hxy⟩
  exact h (y, 0) (Finset.mem_image_of_mem _ hy) hxy

/-- There is a fitting sequence at each level. -/
theorem exists_fits (ha : ∀ l m, ∃ n, m ≤ n ∧ a n = l) (hc : (Iio γ).Countable)
    (hN : ∀ x, lev x < γ → IsStage N Levels x (N x)) : ∃ J, Fits a N γ J := by
  classical
  have hYc : {x : W ×ₗ ℕ | lev x < γ}.Countable := by
    refine ((hc.prod (countable_univ (α := ℕ))).image toLex).mono fun x hx ↦ ?_
    exact ⟨ofLex x, ⟨hx, mem_univ _⟩, rfl⟩
  rcases {x : W ×ₗ ℕ | lev x < γ}.eq_empty_or_nonempty with he | hne
  · have hno {x : W ×ₗ ℕ} (hx : lev x < γ) : False := (he ▸ hx : x ∈ (∅ : Set (W ×ₗ ℕ)))
    exact ⟨fun _ ↦ ∅, fun _ ↦ subset_rfl, by simp, fun hx ↦ (hno hx).elim,
      fun {β} hβ ↦ (hno (x := toLex (β, 0)) hβ).elim⟩
  obtain ⟨x, hx⟩ := hYc.exists_eq_range hne
  have hxl (n : ℕ) : lev (x n) < γ := (hx ▸ mem_range_self n : x n ∈ {x | lev x < γ})
  choose! p hpl hp using fun (s : Finset (W ×ₗ ℕ)) (β : W)
    (h : β < γ ∧ ∀ x ∈ s, lev x < γ) ↦ exists_notMem_hull hN h.1 h.2
  let J : ℕ → Finset (W ×ₗ ℕ) := fun n ↦ n.rec ∅ fun n s ↦
    insert (x n) (s ∪ (Finset.range (n + 1)).image fun i ↦ p s (lev (x i)))
  have hJs (n : ℕ) : J (n + 1) = insert (x n) (J n ∪
    (Finset.range (n + 1)).image fun i ↦ p (J n) (lev (x i))) := rfl
  have hJl (n : ℕ) : ∀ y ∈ J n, lev y < γ := by
    induction n with
    | zero => exact fun y hy ↦ (Finset.notMem_empty y hy).elim
    | succ n ih =>
      intro y hy
      rw [hJs, Finset.mem_insert, Finset.mem_union, Finset.mem_image] at hy
      rcases hy with rfl | hy | ⟨i, -, rfl⟩
      · exact hxl n
      · exact ih y hy
      · rw [hpl _ _ ⟨hxl i, ih⟩]
        exact hxl i
  refine ⟨J, fun n ↦ ?_, fun {n y} hy ↦ hJl n y hy, fun {y} hy ↦ ?_, fun {β} hβ l m ↦ ?_⟩
  · rw [hJs]
    exact Finset.subset_union_left.trans (Finset.subset_insert _ _)
  · obtain ⟨n, rfl⟩ := (hx ▸ hy : y ∈ range x)
    exact ⟨n + 1, hJs n ▸ Finset.mem_insert_self _ _⟩
  · obtain ⟨i, hi⟩ := (hx ▸ hβ : toLex (β, 0) ∈ range x)
    have hi : lev (x i) = β := hi ▸ rfl
    obtain ⟨n, hn, hal⟩ := ha l (max m i)
    have hm : p (J n) β ∈ J (n + 1) := by
      rw [hJs, Finset.mem_insert, Finset.mem_union, Finset.mem_image]
      refine .inr (.inr ⟨i, Finset.mem_range.mpr ?_, by rw [hi]⟩)
      exact Nat.lt_succ_of_le ((le_max_right m i).trans hn)
    exact ⟨n, (le_max_left m i).trans hn, hal, p (J n) β, hpl _ _ ⟨hβ, hJl n⟩,
      ⟨_, hm, (hN _ (hJl (n + 1) _ hm)).mem 0⟩, hp _ _ ⟨hβ, hJl n⟩⟩

end Stage

end TopologyByExample.NeighbourhoodSystem
