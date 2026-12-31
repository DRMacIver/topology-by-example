/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiProfiles
public import TopologyByExample.Theorems.MengerNotHurewicz
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic

/-!
# Rows and partial graphs for the bounded extension problem

Under CH enumerate the bounded real sequences along an increasing dominating
scale. Thin each graph to a subsequence along which all bounded sequences
listed up to its index converge. Its intersection with any row or any other graph
is finite. Use the rows and thinned graphs as the traces of a Ψ-space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Function Topology

namespace TopologyByExample.OpenProblems.Resolved.BoundedTraces

open CardinalCharacteristics PsiPartitions

/-- A dominating scale with a thinning at each level. -/
structure Family where
  /-- The height on each row. -/
  g : BoundingIndex → ℕ → ℕ
  /-- The graphs eventually increase strictly. -/
  lt : ∀ i j, i < j → ∀ᶠ n in atTop, g i n < g j n
  /-- Every prescribed row threshold is exceeded on some graph. -/
  dom : ∀ h : ℕ → ℕ, ∃ i, ∀ᶠ n in atTop, h n ≤ g i n
  /-- The rows retained on each graph. -/
  r : BoundingIndex → ℕ → ℕ
  /-- Each row occurs at most once on an individual graph. -/
  mono : ∀ i, StrictMono (r i)
  /-- Every bounded sequence converges along the rows of all sufficiently late graphs. -/
  conv : ∀ b : ℕ → ℝ, (∃ M : ℝ, ∀ n, |b n| ≤ M) →
    ∃ j, ∀ i ≥ j, ∃ c, Tendsto (b ∘ r i) atTop (𝓝 c)

theorem of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : Nonempty Family := by
  classical
  obtain ⟨hb, hd⟩ := bounding_dominating_eq_of_ch h
  obtain ⟨g, -, hg, hdom⟩ := exists_increasing_dominating_scale (hb.trans hd.symm)
  let B := {b : ℕ → ℝ // ∃ M : ℝ, ∀ n, |b n| ≤ M}
  have : Nonempty B := ⟨⟨fun _ ↦ 0, 0, by simp⟩⟩
  have hc : #B ≤ #BoundingIndex := by
    refine (mk_le_of_injective (Subtype.val_injective (p := fun b : ℕ → ℝ ↦
      ∃ M : ℝ, ∀ n, |b n| ≤ M))).trans ?_
    simp [hb, mk_real]
  obtain ⟨e⟩ := hc
  let a : BoundingIndex → B := invFun e
  have ha : Surjective a := invFun_surjective e.injective
  choose M hM using fun i ↦ (a i).property
  have aux (i : BoundingIndex) : ∃ r : ℕ → ℕ, StrictMono r ∧
      ∀ j ≤ i, ∃ c, Tendsto ((a j).val ∘ r) atTop (𝓝 c) := by
    have hi : (Iio i).Countable := by
      apply le_aleph0_iff_set_countable.mp
      exact lt_aleph_one_iff.mp ((cardinal_initial_boundingIndex i).trans_eq (hb.trans h))
    have : Countable (Iic i) := (show (Iic i).Countable by
      rw [← Iio_union_right]
      exact hi.union (countable_singleton _)).to_subtype
    let v (n : ℕ) (j : Iic i) : ℝ := (a j.val).val n
    have k : IsCompact (pi univ fun j : Iic i ↦ Icc (-M j.val) (M j.val)) :=
      isCompact_univ_pi fun _ ↦ isCompact_Icc
    obtain ⟨x, -, r, hr, hx⟩ :=
      k.tendsto_subseq (x := v) fun n j _ ↦ abs_le.mp (hM j.val n)
    exact ⟨r, hr, fun j hj ↦ ⟨_, tendsto_pi_nhds.mp hx ⟨j, hj⟩⟩⟩
  choose r hr hr' using aux
  refine ⟨g, hg, ?_, r, hr, ?_⟩
  · intro f
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hdom f
    exact ⟨i, hi⟩
  · intro b hb'
    obtain ⟨j, hj⟩ := ha ⟨b, hb'⟩
    refine ⟨j, fun i hi ↦ ?_⟩
    simpa only [hj] using hr' i j hi

namespace Family

variable (s : Family)

/-- An inl index labels a row and an inr index a partial graph. -/
def seq : ℕ ⊕ BoundingIndex → ℕ → ℕ
  | .inl n, k => Nat.pair n k
  | .inr i, k => Nat.pair (s.r i k) (s.g i (s.r i k))

theorem inj (a) : Injective (s.seq a) := by
  cases a with
  | inl n => exact fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2
  | inr i => exact fun _ _ h ↦ (s.mono i).injective (Nat.pair_eq_pair.mp h).1

private theorem late {a b} (h : a ≠ b) : ∀ᶠ n in atTop, s.seq a n ∉ range (s.seq b) := by
  cases a with
  | inl i =>
    cases b with
    | inl j =>
      exact Eventually.of_forall fun _ ⟨_, e⟩ ↦ h (congrArg Sum.inl (Nat.pair_eq_pair.mp e).1.symm)
    | inr j =>
      filter_upwards [eventually_gt_atTop (s.g j i)] with n hn
      rintro ⟨k, e⟩
      obtain ⟨h₁, h₂⟩ := Nat.pair_eq_pair.mp e
      exact hn.ne (by rw [← h₁]; exact h₂)
  | inr i =>
    cases b with
    | inl j =>
      filter_upwards [(s.mono i).tendsto_atTop.eventually (eventually_gt_atTop j)] with n hn
      rintro ⟨_, e⟩
      exact hn.ne (Nat.pair_eq_pair.mp e).1
    | inr j =>
      have hn : ∀ᶠ n in atTop, s.g i n ≠ s.g j n := by
        rcases (show i ≠ j from fun he ↦ h (congrArg Sum.inr he)).lt_or_gt with l | l
        · exact (s.lt _ _ l).mono fun _ u ↦ u.ne
        exact (s.lt _ _ l).mono fun _ u ↦ u.ne'
      filter_upwards [(s.mono i).tendsto_atTop.eventually hn] with n hne
      rintro ⟨_, e⟩
      obtain ⟨h₁, h₂⟩ := Nat.pair_eq_pair.mp e
      rw [h₁] at h₂
      exact hne h₂.symm

/-- The almost disjoint family for the construction. -/
def data : Data (ℕ ⊕ BoundingIndex) where
  trace i := range (s.seq i)
  infinite i := infinite_range_of_injective (s.inj i)
  finite i j h := by
    obtain ⟨k, hk⟩ := eventually_atTop.mp (s.late h)
    apply ((finite_Iio k).image (s.seq i)).subset
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, lt_of_not_ge fun hnk ↦ hk n hnk hn, rfl⟩

end Family

end TopologyByExample.OpenProblems.Resolved.BoundedTraces
