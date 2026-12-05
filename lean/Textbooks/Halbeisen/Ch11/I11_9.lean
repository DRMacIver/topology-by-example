/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.9: Q-points are exactly the ultrafilters that meet every interval partition in a thin set

The item characterises the Q-points among free ultrafilters by a condition on interval partitions of `ω`.
An interval partition is an indexed partition of `ω` whose pieces are all of the form `Set.Icc a b`. The
glossary's `IsQPointUltrafilter` asks for a set in the ultrafilter that meets each piece in at most one point,
for every partition into finite pieces; the item asks for the same conclusion only for interval partitions.
The thin-piece condition is rendered as `Set.Subsingleton`. The standing condition that the ultrafilter lies
in `[ω]^ω` is the glossary's `IsFreeUltrafilter`, and it appears as a hypothesis of the theorem, since the
equivalence is false for principal ultrafilters without it.

The partition is taken as a function `ℕ → Set ℕ`, following the glossary. The pieces of an interval partition
are allowed to be empty, which is the glossary's convention (no nonemptiness clause); this does not change the
truth of the statement, because an empty piece meets every set in at most one point.

No degenerate-case hypothesis is added and no hypothesis is removed. The item has no deferred parts.

The forward direction is immediate, since an interval is finite. For the converse, a finite-piece partition is
converted into an interval partition whose consecutive intervals are cut so that every piece of the given
partition meets at most two consecutive intervals. A thin set for the interval partition is then split into its
pieces with even and with odd index; one of the two lies in the ultrafilter, and it is thin for the original
partition.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Private helper for 11.9: for a partition of `ω` into finite pieces and a bound `t`, all the points of the
pieces that meet `[0, t]` are bounded by a single number. -/
private lemma exists_bound_of_meets (u : ℕ → Set ℕ) (hcov : (⋃ n, u n) = univ)
    (hdisj : ∀ m n, m ≠ n → u m ∩ u n = ∅) (hfin : ∀ n, (u n).Finite) (t : ℕ) :
    ∃ B : ℕ, ∀ m, (u m ∩ Iic t).Nonempty → ∀ x ∈ u m, x ≤ B := by
  have hcov' : ∀ n, ∃ j, n ∈ u j := fun n => by
    have h : n ∈ ⋃ j, u j := by
      rw [hcov]
      exact mem_univ n
    exact mem_iUnion.1 h
  choose pc hpc using hcov'
  have hW : (⋃ s ∈ Iic t, u (pc s)).Finite :=
    (finite_Iic t).biUnion fun s _ => hfin (pc s)
  obtain ⟨B, hB⟩ := hW.bddAbove
  refine ⟨B, fun m hm x hx => ?_⟩
  obtain ⟨n, hnm, hnt⟩ := hm
  have hpm : pc n = m := by
    by_contra h
    have hmem : n ∈ u (pc n) ∩ u m := ⟨hpc n, hnm⟩
    rw [hdisj (pc n) m h] at hmem
    exact hmem
  exact hB (mem_iUnion₂.2 ⟨n, hnt, by rw [hpm]; exact hx⟩)

/-- Private helper for 11.9: if a set `x` meets each `I k` in at most one point, and any two points of a piece `p`
lying in intervals `I k` and `I l` have indices differing by at most one, then the points of `x` lying in the
intervals whose indices satisfy a predicate `P` meet `p` in at most one point, provided `P` admits no two indices
differing by at most one with `k ≠ l`. -/
private lemma core_subsingleton (I : ℕ → Set ℕ) (x p : Set ℕ) (hsub : ∀ k, (x ∩ I k).Subsingleton)
    (hadj : ∀ k l a b, a ∈ I k → b ∈ I l → a ∈ p → b ∈ p → k ≤ l + 1 ∧ l ≤ k + 1)
    (P : ℕ → Prop) (hP : ∀ k l, P k → P l → k ≤ l + 1 → l ≤ k + 1 → k = l) :
    (x ∩ {n | ∃ k, P k ∧ n ∈ I k} ∩ p).Subsingleton := by
  rintro a ⟨⟨hax, k, hPk, hak⟩, hap⟩ b ⟨⟨hbx, l, hPl, hbl⟩, hbp⟩
  by_contra hne
  by_cases hkl : k = l
  · subst hkl
    exact hne (hsub k ⟨hax, hak⟩ ⟨hbx, hbl⟩)
  · obtain ⟨h1, h2⟩ := hadj k l a b hak hbl hap hbp
    exact hkl (hP k l hPk hPl h1 h2)

/-- Halbeisen 11.9. For a free ultrafilter `U` on `ω`: `U` is a Q-point exactly when every interval partition of
`ω` admits a member of `U` that contains at most one element of each piece. -/
theorem isQPointUltrafilter_iff_forall_interval_partition (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsQPointUltrafilter U ↔
      ∀ u : ℕ → Set ℕ, IsIntervalPartition u → ∃ x ∈ U, ∀ n, (x ∩ u n).Subsingleton := by
  constructor
  · rintro ⟨-, h⟩ u hu
    refine h u hu.1 fun n => ?_
    obtain ⟨a, b, hab⟩ := hu.2 n
    rw [hab]
    exact Set.finite_Icc a b
  · intro h
    refine ⟨hU, fun u hu hfin => ?_⟩
    obtain ⟨hcov, hdisj⟩ := hu
    have hbd : ∀ t, ∃ B : ℕ, ∀ m, (u m ∩ Iic t).Nonempty → ∀ x ∈ u m, x ≤ B :=
      fun t => exists_bound_of_meets u hcov hdisj hfin t
    choose B hB using hbd
    -- The cut points: `a 0 = 0`, and `a (j+1)` is at least the bound for the pieces meeting `[0, a j]`.
    obtain ⟨a, ha0, haS⟩ : ∃ a : ℕ → ℕ, a 0 = 0 ∧ ∀ j, a (j + 1) = max (B (a j)) (a j + 1) :=
      ⟨fun k => Nat.rec (motive := fun _ => ℕ) 0 (fun j aj => max (B aj) (aj + 1)) k, rfl, fun j => rfl⟩
    have hstep : ∀ j, a j + 1 ≤ a (j + 1) := fun j => by
      rw [haS j]
      exact le_max_right _ _
    have hmono : Monotone a := monotone_nat_of_le_succ fun j => by
      have := hstep j
      omega
    have hid : ∀ j, j ≤ a j := by
      intro j
      induction j with
      | zero => omega
      | succ j ih =>
        have := hstep j
        omega
    have hbnd : ∀ k m, (u m ∩ Iic (a k)).Nonempty → ∀ x ∈ u m, x ≤ a (k + 1) := by
      intro k m hne x hx
      rw [haS k]
      exact le_trans (hB (a k) m hne x hx) (le_max_left _ _)
    -- The interval partition: `I 0 = [0, a 0]` and `I (j+1) = [a j + 1, a (j+1)]`.
    obtain ⟨I, hI0, hIs⟩ : ∃ I : ℕ → Set ℕ, I 0 = Icc 0 (a 0) ∧
        ∀ j, I (j + 1) = Icc (a j + 1) (a (j + 1)) :=
      ⟨fun k => Nat.rec (motive := fun _ => Set ℕ) (Icc 0 (a 0)) (fun j _ => Icc (a j + 1) (a (j + 1))) k,
        rfl, fun j => rfl⟩
    have hup : ∀ k, ∀ x ∈ I k, x ≤ a k := by
      intro k
      cases k with
      | zero =>
        intro x hx
        rw [hI0] at hx
        exact hx.2
      | succ j =>
        intro x hx
        rw [hIs j] at hx
        exact hx.2
    have hlow : ∀ j, ∀ y ∈ I (j + 1), a j < y := by
      intro j y hy
      rw [hIs j] at hy
      have := hy.1
      omega
    have hlt : ∀ k l, k < l → ∀ x ∈ I k, ∀ y ∈ I l, x < y := by
      intro k l hkl x hx y hy
      obtain ⟨j, rfl⟩ : ∃ j, l = j + 1 := ⟨l - 1, by omega⟩
      have h1 := hup k x hx
      have h2 := hlow j y hy
      have h3 : a k ≤ a j := hmono (by omega)
      omega
    have hcovI : ∀ n, ∃ k, n ∈ I k := by
      intro n
      have hex : ∃ k, n ≤ a k := ⟨n, hid n⟩
      obtain ⟨k, hk, hmin⟩ : ∃ k, n ≤ a k ∧ ∀ j < k, ¬ n ≤ a j :=
        ⟨Nat.find hex, Nat.find_spec hex, fun j hj => Nat.find_min hex hj⟩
      cases k with
      | zero => exact ⟨0, by rw [hI0]; exact ⟨Nat.zero_le n, hk⟩⟩
      | succ j =>
        refine ⟨j + 1, ?_⟩
        rw [hIs j]
        have := hmin j (Nat.lt_succ_self j)
        exact ⟨by omega, hk⟩
    have hIpart : IsIntervalPartition I := by
      refine ⟨⟨?_, ?_⟩, fun k => ?_⟩
      · exact eq_univ_of_forall fun n => mem_iUnion.2 (hcovI n)
      · intro m n hmn
        rw [eq_empty_iff_forall_notMem]
        rintro y ⟨hym, hyn⟩
        rcases Nat.lt_or_gt_of_ne hmn with h' | h'
        · have := hlt m n h' y hym y hyn
          omega
        · have := hlt n m h' y hyn y hym
          omega
      · cases k with
        | zero => exact ⟨0, a 0, hI0⟩
        | succ j => exact ⟨a j + 1, a (j + 1), hIs j⟩
    -- Two points of one piece lie in intervals whose indices differ by at most one.
    have hfar : ∀ k l, k + 2 ≤ l → ∀ x ∈ I k, ∀ y ∈ I l, ∀ m, x ∈ u m → y ∈ u m → False := by
      intro k l hkl x hx y hy m hxm hym
      obtain ⟨j, rfl⟩ : ∃ j, l = j + 1 := ⟨l - 1, by omega⟩
      have h1 := hbnd k m ⟨x, hxm, hup k x hx⟩ y hym
      have h2 := hlow j y hy
      have h3 : a (k + 1) ≤ a j := hmono (by omega)
      omega
    have hadj : ∀ k l x y m, x ∈ I k → y ∈ I l → x ∈ u m → y ∈ u m → k ≤ l + 1 ∧ l ≤ k + 1 := by
      intro k l x y m hx hy hxm hym
      constructor
      · by_contra h'
        exact hfar l k (by omega) y hy x hx m hym hxm
      · by_contra h'
        exact hfar k l (by omega) x hx y hy m hxm hym
    obtain ⟨x, hxU, hsub⟩ := h I hIpart
    by_cases hEv : {n | ∃ k, Even k ∧ n ∈ I k} ∈ U
    · refine ⟨x ∩ {n | ∃ k, Even k ∧ n ∈ I k}, Filter.inter_mem hxU hEv, fun n => ?_⟩
      exact core_subsingleton I x (u n) hsub
        (fun k l s t hs ht hsu htu => hadj k l s t n hs ht hsu htu) Even
        (fun k l hk hl h1 h2 => by
          rw [Nat.even_iff] at hk hl
          omega)
    · have hEvc : {n | ∃ k, Even k ∧ n ∈ I k}ᶜ ∈ U := (U.mem_or_compl_mem _).resolve_left hEv
      have hOd : {n | ∃ k, Odd k ∧ n ∈ I k} ∈ U := by
        refine Filter.mem_of_superset hEvc fun n hn => ?_
        obtain ⟨k, hk⟩ := hcovI n
        rcases Nat.even_or_odd k with he | ho
        · exact absurd ⟨k, he, hk⟩ hn
        · exact ⟨k, ho, hk⟩
      refine ⟨x ∩ {n | ∃ k, Odd k ∧ n ∈ I k}, Filter.inter_mem hxU hOd, fun n => ?_⟩
      exact core_subsingleton I x (u n) hsub
        (fun k l s t hs ht hsu htu => hadj k l s t n hs ht hsu htu) Odd
        (fun k l hk hl h1 h2 => by
          rw [Nat.odd_iff] at hk hl
          omega)

end Halbeisen
