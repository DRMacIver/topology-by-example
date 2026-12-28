/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import Mathlib.Order.PiLex
public import Mathlib.Topology.Order.IntermediateValue

/-!
# A compact space all of whose infinite retracts have weight greater than the continuum

Let Λ be the initial ordinal of the successor of 𝔠, and order the sequences in Λ lexicographically.
Every nonempty set of sequences has a greatest lower bound, whose terms are chosen one after the
other as least possible terms, and between any two sequences there are more than 𝔠 disjoint
nonempty open intervals. So a closed interval of this order is a connected compact Hausdorff space,
and each of its connected subsets with at least two points has weight greater than 𝔠. Since
retracts of connected spaces are connected, every infinite retract has weight greater than 𝔠.

This answers Question 17 in Chapter 52 (Koszmider) of *Open Problems in Topology II*, in ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LexicographicContinuum

/-- The sequences in an ordered set. -/
@[expose] def Seq (A : Type) : Type := ℕ → A

variable {A : Type} [LinearOrder A]

/-- The lexicographic order. -/
noncomputable instance : LinearOrder (Seq A) := inferInstanceAs (LinearOrder (Lex (ℕ → A)))

theorem lt_iff {x y : Seq A} : x < y ↔ ∃ i, (∀ j < i, x j = y j) ∧ x i < y i := Iff.rfl

section WellOrdered

variable [WellFoundedLT A]

/-- Every nonempty set of sequences has a greatest lower bound. -/
theorem exists_isGLB {S : Set (Seq A)} (hS : S.Nonempty) : ∃ z, IsGLB S z := by
  let T (n : ℕ) : Set (Seq A) := Nat.rec S (fun n U => {y ∈ U | ∀ x ∈ U, y n ≤ x n}) n
  have hT (n : ℕ) : T (n + 1) = {y ∈ T n | ∀ x ∈ T n, y n ≤ x n} := rfl
  have hne (n : ℕ) : (T n).Nonempty := by
    induction n with
    | zero => exact hS
    | succ n ih =>
      obtain ⟨y, hy, hy'⟩ := exists_minimal_of_wellFoundedLT (· ∈ (fun x : Seq A => x n) '' T n)
        (ih.image _)
      obtain ⟨y, hy, rfl⟩ := hy
      exact ⟨y, hy, fun x hx => (le_total (y n) (x n)).elim id fun h => hy' ⟨x, hx, rfl⟩ h⟩
  choose w hw using fun n => hne (n + 1)
  let z : Seq A := fun n => w n n
  have hz {n : ℕ} {y : Seq A} (hy : y ∈ T (n + 1)) : y n = z n :=
    le_antisymm (hy.2 (w n) (hw n).1) ((hw n).2 y hy.1)
  have hz' {n : ℕ} {y : Seq A} (hy : y ∈ T n) : ∀ j < n, y j = z j := by
    induction n with
    | zero => exact fun j hj => (Nat.not_lt_zero j hj).elim
    | succ n ih =>
      intro j hj
      rcases (Nat.lt_succ_iff.mp hj).lt_or_eq with h | rfl
      · exact ih hy.1 j h
      · exact hz hy
  have hzero {n : ℕ} {y : Seq A} (hy : y ∈ T n) : y ∈ S := by
    induction n with
    | zero => exact hy
    | succ n ih => exact ih hy.1
  refine ⟨z, fun y hy => ?_, fun x hx => ?_⟩
  · classical
    rcases Classical.em (∃ n : ℕ, y ∉ T n) with h | h
    swap
    · push Not at h
      have he : z = y := funext fun n => (hz (h (n + 1))).symm
      exact he.le
    · obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero (n := Nat.find h) fun h0 => by
        have := Nat.find_spec h
        rw [h0] at this
        exact this hy
      have h1 := Nat.find_spec h
      rw [hm] at h1
      have h2 : y ∈ T m := not_not.mp (Nat.find_min h (by lia))
      refine (lt_iff.mpr ⟨m, fun j hj => (hz' h2 j hj).symm, ?_⟩).le
      refine lt_of_not_ge fun h3 => h1 ⟨h2, fun x hx => h3.trans ((hw m).2 x hx)⟩
  · by_contra! h
    obtain ⟨i, h1, h2⟩ := lt_iff.mp h
    have h3 : w i ∈ S := hzero (n := i + 1) (hw i)
    refine absurd (hx h3) (not_le.mpr (lt_iff.mpr ⟨i, fun j hj => ?_, h2⟩))
    exact (hz' (n := i + 1) (y := w i) (hw i) j (hj.trans i.lt_succ_self)).trans (h1 j hj)

variable [OrderBot A]

/-- The sequence with least terms is the least sequence. -/
noncomputable instance : OrderBot (Seq A) where
  bot _ := ⊥
  bot_le x := by
    refine le_of_not_gt fun h => ?_
    obtain ⟨i, -, h⟩ := lt_iff.mp h
    exact not_lt_bot h

open Classical in
/-- Every nonempty set of sequences has a greatest lower bound, so the order is conditionally
complete. -/
noncomputable instance : ConditionallyCompleteLinearOrder (Seq A) where
  __ := (inferInstance : LinearOrder (Seq A))
  __ := LinearOrder.toLattice
  __ :=
    let : InfSet (Seq A) := ⟨fun s => if h : s.Nonempty then (exists_isGLB h).choose else ⊥⟩
    conditionallyCompleteLatticeOfLatticeOfsInf _ fun s _ hn => by
      simp only [dite_eq_left hn]
      exact (exists_isGLB hn).choose_spec
  csSup_of_not_bddAbove s H := by
    rw [BddAbove] at H
    have h : (univ : Set (Seq A)).Nonempty := univ_nonempty
    simp only [sSup, H, dite_false, upperBounds_empty, h, dite_true]
    exact (bot_unique ((exists_isGLB h).choose_spec.1 (mem_univ _))).symm
  csInf_of_not_bddBelow s H := (H (OrderBot.bddBelow s)).elim

end WellOrdered

/-! ### Many disjoint intervals -/

variable [NoMaxOrder A]

/-- Between two sequences there is a strictly monotone family of sequences indexed by the set of
terms. -/
theorem exists_strictMono {x y : Seq A} (h : x < y) :
    ∃ p : A → Seq A, StrictMono p ∧ ∀ a, x < p a ∧ p a < y := by
  obtain ⟨i, h1, h2⟩ := lt_iff.mp h
  obtain ⟨b, hb⟩ := exists_gt (x (i + 1))
  refine ⟨fun a n => if n ≤ i then x n else if n = i + 1 then b else a, fun a a' ha => ?_,
    fun a => ⟨?_, ?_⟩⟩
  · refine lt_iff.mpr ⟨i + 2, fun j hj => ?_, ?_⟩
    · rcases (Nat.lt_succ_iff.mp hj).lt_or_eq with h | rfl
      · simp [Nat.lt_succ_iff.mp h]
      · simp
    · simpa using ha
  · refine lt_iff.mpr ⟨i + 1, fun j hj => ?_, ?_⟩
    · simp [Nat.lt_succ_iff.mp hj]
    · simpa using hb
  · refine lt_iff.mpr ⟨i, fun j hj => ?_, ?_⟩
    · simpa [hj.le] using h1 j hj
    · simpa using h2

instance : DenselyOrdered (Seq A) :=
  ⟨fun x _ h => (exists_strictMono h).elim fun p hp => ⟨p (x 0), hp.2 _⟩⟩

/-! ### The space -/

/-- The order topology. -/
noncomputable instance : TopologicalSpace (Seq A) := Preorder.topology _

instance : OrderTopology (Seq A) := ⟨rfl⟩

/-- A space which contains a copy of an interval has at least as many open sets in each basis as
there are terms. -/
theorem mk_le_topWeight [WellFoundedLT A] {L : Type} [TopologicalSpace L] {f : L → Seq A}
    (hf : Continuous f) {x y : Seq A} (h : x < y) (hL : Icc x y ⊆ range f) : #A ≤ topWeight L := by
  obtain ⟨p, hp, hp'⟩ := exists_strictMono h
  choose s hs using fun a : A => exists_minimal_of_wellFoundedLT (a < ·) (exists_gt a)
  choose q hq hq' using fun a => exists_between (hp (hs a).1)
  choose l hl using fun a => hL ⟨((hp' a).1.trans (hq a)).le, ((hq' a).trans (hp' (s a)).2).le⟩
  refine le_csInf ⟨_, {U | IsOpen U}, isTopologicalBasis_opens, rfl⟩ ?_
  rintro _ ⟨B, hB, rfl⟩
  have h1 (a : A) : ∃ U ∈ B, l a ∈ U ∧ U ⊆ f ⁻¹' Ioo (p a) (p (s a)) :=
    hB.isOpen_iff.mp (isOpen_Ioo.preimage hf) _ (by rw [mem_preimage, hl]; exact ⟨hq a, hq' a⟩)
  choose U hU hU' hU'' using h1
  have h2 {a b : A} (hab : a < b) : U a ≠ U b := fun he => by
    have h3 : l b ∈ U a := he ▸ hU' b
    have h4 := (hU'' a h3).2
    rw [hl] at h4
    have h5 : s a ≤ b := (le_total (s a) b).elim id fun h => (hs a).2 hab h
    exact lt_asymm (h4.trans_le (hp.monotone h5)) (hq b)
  refine mk_le_of_injective (f := fun a => (⟨U a, hU a⟩ : B)) fun a b hab => ?_
  have hab : U a = U b := congrArg Subtype.val hab
  rcases lt_trichotomy a b with h | h | h
  · exact (h2 h hab).elim
  · exact h
  · exact (h2 h hab.symm).elim

open CompactaAndHomogeneity

/-- There is an infinite compact Hausdorff space all of whose infinite retracts have weight greater
than 𝔠. -/
theorem op3040 : KoszmiderZfcCompactumNoInfiniteRetractWeightLeC := by
  let c : Cardinal.{0} := Order.succ 𝔠
  let A : Type := c.ord.ToType
  have hc : ℵ₀ ≤ c := aleph0_le_continuum.trans (Order.le_succ _)
  have : NoMaxOrder A := Cardinal.noMaxOrder hc
  have : Nonempty A := mk_ne_zero_iff.mp (by simpa [A] using (aleph0_pos.trans_le hc).ne')
  let : OrderBot A := WellFoundedLT.toOrderBot A
  have hA : 𝔠 < #A := (Order.lt_succ 𝔠).trans_eq (mk_ord_toType c).symm
  obtain ⟨a, ha⟩ := exists_gt (⊥ : A)
  let t : Seq A := fun _ => a
  have ht : (⊥ : Seq A) < t := lt_iff.mpr ⟨0, fun _ hj => (Nat.not_lt_zero _ hj).elim, ha⟩
  let K : Set (Seq A) := Icc ⊥ t
  have hK : IsPreconnected K := isPreconnected_Icc
  have : PreconnectedSpace K := isPreconnected_iff_preconnectedSpace.mp hK
  refine ⟨K, inferInstance, isCompact_iff_compactSpace.mp isCompact_Icc, inferInstance,
    (Icc_infinite ht).to_subtype, fun L hL ⟨r, hr, hr'⟩ => ?_⟩
  refine hA.trans_le ?_
  let f : L → Seq A := fun x => x.val.val
  have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
  have hf' : IsPreconnected (range f) := by
    have h : range f = range fun x : K => f (r x) := by
      refine subset_antisymm ?_ (range_comp_subset_range r f)
      rintro _ ⟨x, rfl⟩
      exact ⟨x.val, congrArg f (hr' x)⟩
    rw [h]
    exact isPreconnected_range (hf.comp hr)
  obtain ⟨x, hx, y, hy, hxy⟩ := hL.nontrivial
  have hxy' : f ⟨x, hx⟩ ≠ f ⟨y, hy⟩ := fun h => hxy (Subtype.ext h)
  rcases hxy'.lt_or_gt with h | h
  · exact mk_le_topWeight hf h (hf'.Icc_subset ⟨_, rfl⟩ ⟨_, rfl⟩)
  · exact mk_le_topWeight hf h (hf'.Icc_subset ⟨_, rfl⟩ ⟨_, rfl⟩)

end TopologyByExample.OpenProblems.Resolved.LexicographicContinuum
