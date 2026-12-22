/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Norm
import TopologyByExample.Forcing.FiniteNorm.Ramsey
import Mathlib.Combinatorics.Pigeonhole
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Nat.Find
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Merging good sets of finite sets

If `Z` is a good set of finite sets, then the unions `z ∪ z'` of members of `Z`, where `z'` lies
beyond `z` and beyond a bound depending on `z`, form a good set. The proof uses systems: sequences
of finite families with bases increasing so fast that the number of all members of the earlier
families is at most the next base. The unions of members of two families of a large system have a
large norm, by induction on the rank of the system, using Ramsey's theorem.

It follows that good sets can be merged: if every member of `Z` contains a member of `F`, and for
every `x ∈ F` all late members of `Z` contain a member of `Q x`, then the sets containing a member
of `Z`, some `x ∈ F` and a later member of `Q x` form a good set. The singletons form a good set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.FiniteNorm

open CreatureQSet

variable {r b : ℕ} {β : ℕ → ℕ} {I J : Finset ℕ} {V W : ℕ → Finset (Finset ℕ)}

/-- The unions of members of two different families with indices in `I`. -/
def pairs (I : Finset ℕ) (V : ℕ → Finset (Finset ℕ)) : Finset (Finset ℕ) :=
  ((I ×ˢ I).filter fun q ↦ q.1 < q.2).biUnion fun q ↦
    (V q.1 ×ˢ V q.2).image fun w ↦ w.1 ∪ w.2

/-- Membership in the family of unions. -/
theorem mem_pairs {z : Finset ℕ} : z ∈ pairs I V ↔
    ∃ l ∈ I, ∃ l' ∈ I, l < l' ∧ ∃ x ∈ V l, ∃ y ∈ V l', x ∪ y = z := by
  simp only [pairs, Finset.mem_biUnion, Finset.mem_filter, Finset.mem_product, Finset.mem_image,
    Prod.exists]
  constructor
  · rintro ⟨l, l', ⟨⟨hl, hl'⟩, h⟩, x, y, ⟨hx, hy⟩, rfl⟩
    exact ⟨l, hl, l', hl', h, x, hx, y, hy, rfl⟩
  · rintro ⟨l, hl, l', hl', h, x, hx, y, hy, rfl⟩
    exact ⟨l, l', ⟨⟨hl, hl'⟩, h⟩, x, y, ⟨hx, hy⟩, rfl⟩

/-- Families `V l` with bases `β l`, for `l ∈ I`, such that the number of families and the number of
members of earlier families are at most the base. -/
structure System (r b : ℕ) (β : ℕ → ℕ) (I : Finset ℕ) (V : ℕ → Finset (Finset ℕ)) : Prop where
  nor : ∀ l ∈ I, Nor (2 * r + 6) (β l) (V l)
  le : ∀ l ∈ I, b ≤ β l
  card : ∀ l ∈ I, I.card ≤ β l
  early : ∀ l ∈ I, ((I.filter (· < l)).biUnion V).card ≤ β l

private theorem exists_root (M j : ℕ) :
    ∃ w, w ^ (M + 1) ≤ Num.P j ∧ ∀ x, x ^ (M + 1) ≤ Num.P j → x ≤ w := by
  classical
  exact ⟨Nat.findGreatest (fun x ↦ x ^ (M + 1) ≤ Num.P j) (Num.P j),
    Nat.findGreatest_spec (P := fun x ↦ x ^ (M + 1) ≤ Num.P j) (Nat.zero_le _) (by simp),
    fun x hx ↦ Nat.le_findGreatest ((Nat.le_self_pow (by omega) x).trans hx) hx⟩

/-- **The norm of the unions.** In a system of rank `r` whose size is at least `size r b`, and not
too large, the unions of members of two families have the norm `r`. -/
theorem System.nor_pairs {R K : ℕ} (hK : ∀ j, b ≤ j → (K ^ 2 * (j + 1)) ^ (2 * R + 2) ≤ Num.P j)
    (r : ℕ) (hr : r ≤ R) (I : Finset ℕ) (V : ℕ → Finset (Finset ℕ)) (h : System r b β I V)
    (hI : size r b ≤ I.card) (hIK : I.card ≤ K) : Nor r b (pairs I V) := by
  classical
  induction r generalizing I V with
  | zero =>
    obtain ⟨l, hl, l', hl', hne⟩ := Finset.one_lt_card.mp (show 1 < I.card from hI)
    obtain ⟨x, hx⟩ := (h.nor l hl).nonempty
    obtain ⟨y, hy⟩ := (h.nor l' hl').nonempty
    rcases Nat.lt_or_gt_of_ne hne with hlt | hlt
    · exact ⟨_, mem_pairs.mpr ⟨l, hl, l', hl', hlt, x, hx, y, hy, rfl⟩⟩
    · exact ⟨_, mem_pairs.mpr ⟨l', hl', l, hl, hlt, y, hy, x, hx, rfl⟩⟩
  | succ r ih =>
    intro c p f hc hp hf
    have hB (l : ℕ) (hl : l ∈ I) : base r b ≤ base r (β l) := base_mono r (h.le l hl)
    -- first step: the colours do not depend on the later set
    have h1 (l : ℕ) : ∃ V₁, l ∈ I → V₁ ⊆ V l ∧ Nor (2 * r + 7) (β l) V₁ ∧
        (∃ a, ∀ z ∈ V₁, ∀ x ∈ z, c x = a) ∧
        (∀ u ∈ (I.filter (· < l)).biUnion V, ∀ z ∈ V₁, ∀ z' ∈ V₁, p (z ∪ u) = p (z' ∪ u)) ∧
        (∀ u ∈ (I.filter (· < l)).biUnion V, ∀ j < β l, ∀ z ∈ V₁, ∀ z' ∈ V₁,
          f j (z ∪ u) = f j (z' ∪ u)) ∧
        ∀ u ∈ (I.filter (· < l)).biUnion V, ∀ j, β l ≤ j →
          (V₁.image fun z ↦ f j (z ∪ u)).card ^ (2 * r + 7 + 1) ≤ Num.P j := by
      by_cases hl : l ∈ I
      · obtain ⟨V₁, h1⟩ := (h.nor l hl : Nor (2 * r + 7 + 1) _ _).unions (r := r) (by omega)
          (h.early l hl) (fun x ↦ (hc x).trans_le (hB l hl)) (fun z ↦ (hp z).trans_le (hB l hl)) hf
        exact ⟨V₁, fun _ ↦ h1⟩
      · exact ⟨∅, fun h ↦ absurd h hl⟩
    choose V₁ h1 using h1
    have hy₁ (l : ℕ) : ∃ y, l ∈ I → y ∈ V₁ l := by
      by_cases hl : l ∈ I
      · exact ⟨_, fun _ ↦ (h1 l hl).2.1.nonempty.choose_spec⟩
      · exact ⟨∅, fun h ↦ absurd h hl⟩
    choose y₁ hy₁ using hy₁
    -- second step: the colours do not depend on the earlier set
    have h2 (l : ℕ) : ∃ V₂, l ∈ I → V₂ ⊆ V₁ l ∧ Nor (2 * r + 6) (β l) V₂ ∧
        (∃ a, ∀ z ∈ V₂, ∀ x ∈ z, c x = a) ∧
        (∀ u ∈ I.image y₁, ∀ z ∈ V₂, ∀ z' ∈ V₂, p (z ∪ u) = p (z' ∪ u)) ∧
        (∀ u ∈ I.image y₁, ∀ j < β l, ∀ z ∈ V₂, ∀ z' ∈ V₂, f j (z ∪ u) = f j (z' ∪ u)) ∧
        ∀ u ∈ I.image y₁, ∀ j, β l ≤ j →
          (V₂.image fun z ↦ f j (z ∪ u)).card ^ (2 * r + 6 + 1) ≤ Num.P j := by
      by_cases hl : l ∈ I
      · obtain ⟨V₂, h2⟩ := ((h1 l hl).2.1 : Nor (2 * r + 6 + 1) _ _).unions (r := r) (by omega)
          (Finset.card_image_le.trans (h.card l hl)) (fun x ↦ (hc x).trans_le (hB l hl))
          (fun z ↦ (hp z).trans_le (hB l hl)) hf
        exact ⟨V₂, fun _ ↦ h2⟩
      · exact ⟨∅, fun h ↦ absurd h hl⟩
    choose V₂ h2 using h2
    have hy₂ (l : ℕ) : ∃ y, l ∈ I → y ∈ V₂ l := by
      by_cases hl : l ∈ I
      · exact ⟨_, fun _ ↦ (h2 l hl).2.1.nonempty.choose_spec⟩
      · exact ⟨∅, fun h ↦ absurd h hl⟩
    choose y₂ hy₂ using hy₂
    have ha (l : ℕ) : ∃ a, l ∈ I → a < base r b ∧ ∀ z ∈ V₂ l, ∀ x ∈ z, c x = a := by
      by_cases hl : l ∈ I
      · obtain ⟨a, ha⟩ := (h2 l hl).2.2.1
        by_cases hab : a < base r b
        · exact ⟨a, fun _ ↦ ⟨hab, ha⟩⟩
        · exact ⟨0, fun _ ↦ ⟨(Nat.zero_le b).trans_lt (lt_base r b), fun z hz x hx ↦
            absurd (ha z hz x hx ▸ hc x) hab⟩⟩
      · exact ⟨0, fun h ↦ absurd h hl⟩
    choose a ha using ha
    have hsub {l : ℕ} (hl : l ∈ I) : V₂ l ⊆ V l := (h2 l hl).1.trans (h1 l hl).1
    have hmem {l l' : ℕ} (hl : l ∈ I) (hlt : l < l') {x : Finset ℕ} (hx : x ∈ V₂ l) :
        x ∈ (I.filter (· < l')).biUnion V :=
      Finset.mem_biUnion.mpr ⟨l, Finset.mem_filter.mpr ⟨hl, hlt⟩, hsub hl hx⟩
    have hpc {l l' : ℕ} (hl : l ∈ I) (hl' : l' ∈ I) (hlt : l < l') {x y : Finset ℕ}
        (hx : x ∈ V₂ l) (hy : y ∈ V₂ l') : p (x ∪ y) = p (y₂ l ∪ y₁ l') := by
      rw [Finset.union_comm x, (h1 l' hl').2.2.2.1 x (hmem hl hlt hx) y ((h2 l' hl').1 hy) (y₁ l')
        (hy₁ l' hl'), Finset.union_comm]
      exact (h2 l hl).2.2.2.1 _ (Finset.mem_image_of_mem y₁ hl') x hx _ (hy₂ l hl)
    have hpos : 0 < base r b := (Nat.zero_le b).trans_lt (lt_base r b)
    have hne : (Finset.range (base r b)).Nonempty := Finset.nonempty_range_iff.mpr hpos.ne'
    -- Ramsey's theorem
    obtain ⟨J, hJ, hJc, e, a', haJ, heJ⟩ := exists_homogeneous_subset (Finset.range (base r b))
      (Finset.range (base r b)) hne hne (fun l l' ↦ p (y₂ l ∪ y₁ l')) a (size r b) I
      (fun _ _ _ _ _ ↦ Finset.mem_range.mpr (hp _)) (fun l hl ↦ Finset.mem_range.mpr (ha l hl).1)
      (by rw [Finset.card_range]; exact hI)
    have hJI := Finset.card_le_card hJ
    have hsys : System r b β J V₂ := by
      refine ⟨fun l hl ↦ (h2 l (hJ hl)).2.1, fun l hl ↦ h.le l (hJ hl),
        fun l hl ↦ hJI.trans (h.card l (hJ hl)), fun l hl ↦
          (Finset.card_le_card fun z hz ↦ ?_).trans (h.early l (hJ hl))⟩
      obtain ⟨i, hi, hz⟩ := Finset.mem_biUnion.mp hz
      obtain ⟨hi, hil⟩ := Finset.mem_filter.mp hi
      exact hmem (hJ hi) hil hz
    refine ⟨pairs J V₂, fun z hz ↦ ?_, ih (by omega) J V₂ hsys hJc (hJI.trans hIK),
      ⟨a', fun z hz x hx ↦ ?_⟩, ⟨e, fun z hz ↦ ?_⟩, fun j hj ↦ ?_⟩
    · obtain ⟨l, hl, l', hl', hlt, x, hx, y, hy, rfl⟩ := mem_pairs.mp hz
      exact mem_pairs.mpr
        ⟨l, hJ hl, l', hJ hl', hlt, x, hsub (hJ hl) hx, y, hsub (hJ hl') hy, rfl⟩
    · obtain ⟨l, hl, l', hl', hlt, u, hu, v, hv, rfl⟩ := mem_pairs.mp hz
      rcases Finset.mem_union.mp hx with hx | hx
      · exact ((ha l (hJ hl)).2 u hu x hx).trans (haJ l hl)
      · exact ((ha l' (hJ hl')).2 v hv x hx).trans (haJ l' hl')
    · obtain ⟨l, hl, l', hl', hlt, x, hx, y, hy, rfl⟩ := mem_pairs.mp hz
      exact (hpc (hJ hl) (hJ hl') hlt hx hy).trans (heJ l hl l' hl' hlt)
    -- the number of values
    obtain ⟨w, hw, hmax⟩ := exists_root (2 * r + 6) j
    have hP : 1 ≤ Num.P j := Nat.two_pow_pos _
    have hw1 : 1 ≤ w := hmax 1 (by simpa using hP)
    have hpair (l : ℕ) (hl : l ∈ J) (l' : ℕ) (hl' : l' ∈ J) (hlt : l < l') :
        ((V₂ l ×ˢ V₂ l').image fun q ↦ f j (q.1 ∪ q.2)).card ≤ (j + 1) * w := by
      have hl := hJ hl
      have hl' := hJ hl'
      rcases Nat.lt_or_ge j (β l') with hjl | hjl
      · have hu := Finset.mem_image_of_mem y₁ hl'
        have h3 : ((V₂ l ×ˢ V₂ l').image fun q ↦ f j (q.1 ∪ q.2)) ⊆
            (V₂ l).image fun z ↦ f j (z ∪ y₁ l') := by
          intro v hv
          obtain ⟨⟨x, y⟩, hxy, rfl⟩ := Finset.mem_image.mp hv
          obtain ⟨hx, hy⟩ := Finset.mem_product.mp hxy
          refine Finset.mem_image.mpr ⟨x, hx, ?_⟩
          dsimp only
          rw [Finset.union_comm x y, (h1 l' hl').2.2.2.2.1 x (hmem hl hlt hx) j hjl y
            ((h2 l' hl').1 hy) (y₁ l') (hy₁ l' hl'), Finset.union_comm]
        refine ((Finset.card_le_card h3).trans ?_).trans (Nat.le_mul_of_pos_left w (by omega))
        rcases Nat.lt_or_ge j (β l) with hjl' | hjl'
        · refine le_trans (Finset.card_le_one.mpr fun v hv v' hv' ↦ ?_) hw1
          obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hv
          obtain ⟨x', hx', rfl⟩ := Finset.mem_image.mp hv'
          exact (h2 l hl).2.2.2.2.1 _ hu j hjl' x hx x' hx'
        · exact hmax _ ((h2 l hl).2.2.2.2.2 _ hu j hjl')
      · have h3 : ((V₂ l ×ˢ V₂ l').image fun q ↦ f j (q.1 ∪ q.2)) ⊆
            ((I.filter (· < l')).biUnion V).biUnion fun u ↦
              (V₁ l').image fun z ↦ f j (z ∪ u) := by
          intro v hv
          obtain ⟨⟨x, y⟩, hxy, rfl⟩ := Finset.mem_image.mp hv
          obtain ⟨hx, hy⟩ := Finset.mem_product.mp hxy
          exact Finset.mem_biUnion.mpr ⟨x, hmem hl hlt hx, Finset.mem_image.mpr
            ⟨y, (h2 l' hl').1 hy, by rw [Finset.union_comm]⟩⟩
        refine (Finset.card_le_card h3).trans ((Finset.card_biUnion_le_card_mul _ _ w
          fun u hu ↦ ?_).trans (Nat.mul_le_mul_right w ((h.early l' hl').trans (by omega))))
        have h4 := (h1 l' hl').2.2.2.2.2 u hu j hjl
        rcases Nat.eq_zero_or_pos ((V₁ l').image fun z ↦ f j (z ∪ u)).card with h0 | h0
        · omega
        · exact hmax _ ((Nat.pow_le_pow_right h0 (by omega)).trans h4)
    have htotal : ((pairs J V₂).image (f j)).card ≤ K ^ 2 * (j + 1) * w := by
      have h3 : (pairs J V₂).image (f j) ⊆
          ((J ×ˢ J).filter fun q ↦ q.1 < q.2).biUnion fun q ↦
            (V₂ q.1 ×ˢ V₂ q.2).image fun w ↦ f j (w.1 ∪ w.2) := by
        intro v hv
        obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hv
        obtain ⟨l, hl, l', hl', hlt, x, hx, y, hy, rfl⟩ := mem_pairs.mp hz
        exact Finset.mem_biUnion.mpr ⟨(l, l'),
          Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨hl, hl'⟩, hlt⟩,
          Finset.mem_image.mpr ⟨(x, y), Finset.mem_product.mpr ⟨hx, hy⟩, rfl⟩⟩
      refine (Finset.card_le_card h3).trans ((Finset.card_biUnion_le_card_mul _ _ ((j + 1) * w)
        fun q hq ↦ ?_).trans ?_)
      · obtain ⟨hq, hlt⟩ := Finset.mem_filter.mp hq
        exact hpair q.1 (Finset.mem_product.mp hq).1 q.2 (Finset.mem_product.mp hq).2 hlt
      · rw [mul_assoc]
        refine Nat.mul_le_mul_right _ ((Finset.card_filter_le _ _).trans ?_)
        rw [Finset.card_product, sq]
        exact Nat.mul_le_mul (hJI.trans hIK) (hJI.trans hIK)
    refine (Nat.pow_le_pow_left htotal _).trans ?_
    rcases Nat.le_total (K ^ 2 * (j + 1)) w with hle | hle
    · calc _ ≤ (w * w) ^ (r + 1) := Nat.pow_le_pow_left (Nat.mul_le_mul_right w hle) _
        _ = w ^ (2 * (r + 1)) := by rw [← sq, ← pow_mul]
        _ ≤ w ^ (2 * r + 6 + 1) := Nat.pow_le_pow_right hw1 (by omega)
        _ ≤ _ := hw
    · calc _ ≤ (K ^ 2 * (j + 1) * (K ^ 2 * (j + 1))) ^ (r + 1) :=
            Nat.pow_le_pow_left (Nat.mul_le_mul_left _ hle) _
        _ = (K ^ 2 * (j + 1)) ^ (2 * (r + 1)) := by rw [← sq, ← pow_mul]
        _ ≤ (K ^ 2 * (j + 1)) ^ (2 * R + 2) := Nat.pow_le_pow_right (hw1.trans hle) (by omega)
        _ ≤ _ := hK j hj

/-- **Unions of members of a good set.** The unions of two members of a good set, the second beyond
the first and beyond a bound given by the first, form a good set. -/
theorem Good.unions {Z : Set (Finset ℕ)} (hZ : Good Z) (g : Finset ℕ → ℕ) :
    Good {z | ∃ x ∈ Z, ∃ y ∈ Z, x.Nonempty ∧ y.Nonempty ∧ (∀ i ∈ x, ∀ j ∈ y, i < j) ∧
      (∀ j ∈ y, g x ≤ j) ∧ x ∪ y = z} := by
  classical
  intro m b₀
  let b := max b₀ (6 * m + 6)
  choose B hB F hF using fun s ↦ hZ (2 * m + 6) s
  -- the bound for the next base
  let next (s : ℕ) : ℕ := s + (F s).card + ((F s).sup fun z ↦ z.sup id + g z) + 1
  let s (l : ℕ) : ℕ := l.rec (max b (size m b)) fun _ s ↦ next s
  have hsucc (l : ℕ) : s (l + 1) =
      s l + (F (s l)).card + ((F (s l)).sup fun z ↦ z.sup id + g z) + 1 := rfl
  have hs : Monotone s := monotone_nat_of_le_succ fun l ↦ by rw [hsucc]; omega
  have hs0 (l : ℕ) : max b (size m b) ≤ s l := hs (Nat.zero_le l)
  have hsB (l : ℕ) : s l ≤ B (s l) := hB (s l)
  have hlate {l l' : ℕ} (h : l < l') {z : Finset ℕ} (hz : z ∈ F (s l)) :
      z.sup id + g z < s l' := by
    have h1 : z.sup id + g z ≤ (F (s l)).sup fun z ↦ z.sup id + g z :=
      Finset.le_sup (f := fun z : Finset ℕ ↦ z.sup id + g z) hz
    have h2 := hs (Nat.succ_le_of_lt h)
    rw [Nat.succ_eq_add_one, hsucc] at h2
    omega
  have hcard (l : ℕ) : ((Finset.range l).biUnion fun i ↦ F (s i)).card ≤ s l := by
    induction l with
    | zero => simp
    | succ l ih =>
      rw [Finset.range_add_one, Finset.biUnion_insert, hsucc]
      have := Finset.card_union_le (F (s l)) ((Finset.range l).biUnion fun i ↦ F (s i))
      omega
  let I := Finset.range (size m b)
  have hI : I.card = size m b := Finset.card_range _
  have hsys : System m b (fun l ↦ B (s l)) I fun l ↦ F (s l) := by
    refine ⟨fun l _ ↦ (hF (s l)).2.2, fun l _ ↦ ?_, fun l _ ↦ ?_, fun l _ ↦ ?_⟩
    · exact ((le_max_left _ _).trans (hs0 l)).trans (hsB l)
    · rw [hI]
      exact ((le_max_right _ _).trans (hs0 l)).trans (hsB l)
    · refine (Finset.card_le_card (Finset.biUnion_subset_biUnion_of_subset_left _ fun i hi ↦
        Finset.mem_range.mpr (Finset.mem_filter.mp hi).2)).trans ((hcard l).trans (hsB l))
  refine ⟨b, le_max_left _ _, pairs I fun l ↦ F (s l), fun z hz ↦ ?_, fun z hz ↦ ?_,
    hsys.nor_pairs (R := m) (K := size m b) (fun j hj ↦ size_pow_le (le_max_right _ _) hj) m le_rfl
      I _ hI.ge hI.le⟩
  · obtain ⟨l, -, l', -, hlt, x, hx, y, hy, rfl⟩ := mem_pairs.mp hz
    have h1 := hlate hlt hx
    have h2 (j : ℕ) (hj : j ∈ y) : s l' ≤ j := (hsB l').trans (((hF (s l')).2.1 y hy).2 j hj)
    refine ⟨x, (hF (s l)).1 x hx, y, (hF (s l')).1 y hy, ((hF (s l)).2.1 x hx).1,
      ((hF (s l')).2.1 y hy).1, fun i hi j hj ↦ ?_, fun j hj ↦ ?_, rfl⟩
    · have h3 : i ≤ x.sup id := Finset.le_sup (f := id) hi
      have := h2 j hj
      omega
    · have := h2 j hj
      omega
  · obtain ⟨l, -, l', -, -, x, hx, y, hy, rfl⟩ := mem_pairs.mp hz
    have h1 (l : ℕ) : b ≤ B (s l) := ((le_max_left _ _).trans (hs0 l)).trans (hsB l)
    obtain ⟨hne, hx⟩ := (hF (s l)).2.1 x hx
    refine ⟨hne.mono Finset.subset_union_left, fun i hi ↦ ?_⟩
    rcases Finset.mem_union.mp hi with hi | hi
    · exact (h1 l).trans (hx i hi)
    · exact (h1 l').trans (((hF (s l')).2.1 y hy).2 i hi)

private theorem size_step (r b : ℕ) : base r b * base r b * size r b ≤ size (r + 1) b :=
  (Nat.lt_pow_self (by have := lt_base r b; omega)).le

private theorem size_mono (b : ℕ) : Monotone fun r ↦ size r b := monotone_nat_of_le_succ fun r ↦ by
  have := lt_base r b
  exact (Nat.le_mul_of_pos_left _ (Nat.mul_pos (by omega) (by omega))).trans (size_step r b)

private theorem nor_singletons {R : ℕ} (hb : 6 * R + 6 ≤ b) (r : ℕ) (hr : r ≤ R) (s : Finset ℕ)
    (hs : size r b ≤ s.card) : Nor r b (s.image fun x ↦ {x}) := by
  classical
  induction r generalizing s with
  | zero =>
    exact (Finset.card_pos.mp (two_pos.trans_le (show 2 ≤ s.card from hs))).image _
  | succ r ih =>
    intro c p f hc hp _
    have hpos : 0 < base r b := (Nat.zero_le b).trans_lt (lt_base r b)
    have hne : (Finset.range (base r b)).Nonempty := Finset.nonempty_range_iff.mpr hpos.ne'
    obtain ⟨⟨a, a'⟩, -, ht⟩ := Finset.exists_le_card_fiber_of_mul_le_card_of_maps_to
      (s := s) (t := Finset.range (base r b) ×ˢ Finset.range (base r b))
      (f := fun x ↦ (c x, p {x})) (n := size r b)
      (fun x _ ↦ Finset.mem_product.mpr ⟨Finset.mem_range.mpr (hc x), Finset.mem_range.mpr (hp _)⟩)
      (hne.product hne) (by
        rw [Finset.card_product, Finset.card_range]
        exact (size_step r b).trans hs)
    obtain ⟨t, hts, htc⟩ := Finset.exists_subset_card_eq ht
    have hmem (x : ℕ) (hx : x ∈ t) := Prod.ext_iff.mp (Finset.mem_filter.mp (hts hx)).2
    refine ⟨t.image fun x ↦ {x}, Finset.image_subset_image (hts.trans (Finset.filter_subset _ _)),
      ih (by omega) t htc.ge, ⟨a, fun z hz x hx ↦ ?_⟩, ⟨a', fun z hz ↦ ?_⟩, fun j hj ↦ ?_⟩
    · obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hz
      obtain rfl := Finset.mem_singleton.mp hx
      exact (hmem x hy).1
    · obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hz
      exact (hmem y hy).2
    · have h1 : ((t.image fun x ↦ ({x} : Finset ℕ)).image (f j)).card ≤ size R b :=
        (Finset.card_image_le.trans Finset.card_image_le).trans
          (htc.le.trans (size_mono b (by omega)))
      have h2 := two_le_size R b
      have h3 : size R b ≤ size R b ^ 2 * (j + 1) :=
        (Nat.le_self_pow (by omega) _).trans (Nat.le_mul_of_pos_right _ (by omega))
      calc _ ≤ (size R b ^ 2 * (j + 1)) ^ (r + 1) := Nat.pow_le_pow_left (h1.trans h3) _
        _ ≤ (size R b ^ 2 * (j + 1)) ^ (2 * R + 2) := Nat.pow_le_pow_right (by omega) (by omega)
        _ ≤ _ := size_pow_le hb hj

/-- The singletons form a good set. -/
theorem good_singletons : Good {z | ∃ x, z = {x}} := by
  classical
  intro m b₀
  let b := max b₀ (6 * m + 6)
  refine ⟨b, le_max_left _ _, ((Finset.range (size m b)).image (b + ·)).image fun x ↦ {x},
    fun z hz ↦ ?_, fun z hz ↦ ?_, nor_singletons (le_max_right _ _) m le_rfl _ ?_⟩
  · obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hz
    exact ⟨x, rfl⟩
  · obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx
    exact ⟨Finset.singleton_nonempty _, fun y hy ↦
      Finset.mem_singleton.mp hy ▸ Nat.le_add_right b i⟩
  · rw [Finset.card_image_of_injective _ (add_right_injective b), Finset.card_range]

/-- **Merging lemma.** Let `Z` be good, let every member of `Z` contain a member of `F`, and for
`x ∈ F` let every member of `Z` beyond `β x` contain a member of `Q x`. Then the sets which contain
a member of `Z`, some `x ∈ F` and a member of `Q x` beyond `x` form a good set. -/
theorem Good.merge {Z F : Set (Finset ℕ)} (hZ : Good Z) (hF : ∀ z ∈ Z, ∃ x ∈ F, x ⊆ z)
    (Q : Finset ℕ → Set (Finset ℕ)) (β : Finset ℕ → ℕ)
    (hQ : ∀ x ∈ F, ∀ z ∈ Z, (∀ i ∈ z, β x ≤ i) → ∃ y ∈ Q x, y ⊆ z) :
    Good {z | (∃ z' ∈ Z, z' ⊆ z) ∧
      ∃ x ∈ F, ∃ y ∈ Q x, x ⊆ z ∧ y ⊆ z ∧ ∀ i ∈ x, ∀ j ∈ y, i < j} := by
  classical
  choose! e he hez using hF
  refine (hZ.unions fun z ↦ β (e z)).mono ?_
  rintro _ ⟨x, hx, y, hy, -, -, hlt, hβ, rfl⟩
  obtain ⟨y', hy', hyy⟩ := hQ (e x) (he x hx) y hy hβ
  exact ⟨⟨x, hx, Finset.subset_union_left⟩, e x, he x hx, y', hy',
    (hez x hx).trans Finset.subset_union_left, hyy.trans Finset.subset_union_right,
    fun i hi j hj ↦ hlt i (hez x hx hi) j (hyy hj)⟩

end TopologyByExample.Forcing.FiniteNorm
