/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelSelectionDelta

/-!
# Strong measure zero and lower limits

A bound on the size of finite separated subsets gives a cover by a bounded
number of balls. Applying the finite test lemma to these bounds gives strong
measure zero for metrizable images of spaces with the δ property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Metric

namespace TopologyByExample.SelectionPrinciples

/-- A set has strong measure zero when it can be covered by open balls with
any prescribed sequence of positive radii. -/
@[expose] def StrongMeasureZero {M : Type*} [PseudoMetricSpace M] (S : Set M) : Prop :=
  ∀ ε : ℕ → ℝ, (∀ n, 0 < ε n) → ∃ c : ℕ → M, S ⊆ ⋃ n, ball (c n) (ε n)

/-- For a pseudometric space of strong measure zero the centres of countably
many covers at successively smaller constant radii form a countable dense set. -/
theorem StrongMeasureZero.separableSpace {M : Type*} [PseudoMetricSpace M]
    (h : StrongMeasureZero (univ : Set M)) : TopologicalSpace.SeparableSpace M := by
  have H (n : ℕ) := h (fun _ ↦ 1 / ((n : ℝ) + 1)) (fun _ ↦ by positivity)
  choose c hc using H
  refine ⟨⋃ n, range (c n), countable_iUnion (fun _ ↦ countable_range _),
    Metric.dense_iff.mpr fun x r hr ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hc n (mem_univ x))
  exact ⟨_, mem_ball'.mpr ((mem_ball.mp hk).trans hn), mem_iUnion.mpr ⟨n, mem_range_self k⟩⟩

namespace GerlitsNagyDelta

variable {X M : Type*} [PseudoMetricSpace M]

private def Small (f : X → M) (n : ℕ) (r : ℝ) (A : Set X) : Prop :=
  ∀ F : Finset X, (F : Set X) ⊆ A →
    (F : Set X).Pairwise (fun x y ↦ r ≤ dist (f x) (f y)) → F.card ≤ n + 1

private theorem small_iff (f : X → M) (n : ℕ) (r : ℝ) (A : Set X) :
    Small f n r A ↔ ∀ F : Finset X, (F : Set X) ⊆ A → Small f n r F :=
  ⟨fun h _ hs G hg ↦ h G (hg.trans hs), fun h F hs ↦ h F hs F Subset.rfl⟩

private theorem small_of_balls (f : X → M) (F : Finset X) (r : ℝ) :
    Small f F.card r (⋃ x ∈ F, f ⁻¹' ball (f x) (r / 2)) := by
  intro G hs h
  have ha (x : G) : ∃ y : F, dist (f x) (f y) < r / 2 := by
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs x.property)
    exact ⟨⟨y, hy⟩, hxy⟩
  choose a ha' using ha
  have hinj : Injective a := by
    intro x y hxy
    apply Subtype.ext
    by_contra hn
    have h₁ := ha' x
    rw [hxy] at h₁
    have h₂ := ha' y
    rw [dist_comm] at h₂
    have hlt := (dist_triangle _ _ _).trans_lt (add_lt_add h₁ h₂)
    rw [add_halves] at hlt
    exact hlt.not_ge (h x.property y.property hn)
  exact (Finset.card_le_card_of_injective hinj).trans (Nat.le_succ _)

private theorem Small.balls [Nonempty M] {f : X → M} {n : ℕ} {r : ℝ} {A : Set X}
    (h : Small f n r A) (hr : 0 < r) :
    ∃ c : ℕ → M, ∀ x ∈ A, ∃ j ≤ n, dist (f x) (c j) < r := by
  classical
  let Q (m : ℕ) := ∃ F : Finset X, F.card = m ∧ (F : Set X) ⊆ A ∧
    (F : Set X).Pairwise (fun x y ↦ r ≤ dist (f x) (f y))
  have hq : Q 0 := ⟨∅, by simp⟩
  obtain ⟨F, he, hs, hp⟩ := Nat.findGreatest_spec (Nat.zero_le (n + 1)) hq
  have hF (x : X) (hx : x ∈ A) : ∃ y : F, dist (f x) (f y) < r := by
    by_contra! hn
    have hn' : x ∉ F := fun e ↦
      hr.not_ge (by simpa using hn ⟨x, e⟩)
    have hs' : (↑(insert x F : Finset X) : Set X) ⊆ A := by
      rw [Finset.coe_insert]
      exact insert_subset hx hs
    have hp' : (↑(insert x F : Finset X) : Set X).Pairwise
        (fun x y ↦ r ≤ dist (f x) (f y)) := by
      rw [Finset.coe_insert]
      exact hp.insert fun y hy _ ↦ ⟨hn ⟨y, hy⟩, by rw [dist_comm]; exact hn ⟨y, hy⟩⟩
    have hle := Nat.le_findGreatest (P := Q) (h _ hs' hp') ⟨_, rfl, hs', hp'⟩
    rw [Finset.card_insert_of_notMem hn', ← he] at hle
    exact (Nat.not_succ_le_self _) hle
  let a (y : F) := (Fintype.equivFin F y).val
  have ha : Injective a := Fin.val_injective.comp (Fintype.equivFin F).injective
  let c := extend a (fun y : F ↦ f y) (fun _ ↦ Classical.arbitrary M)
  refine ⟨c, fun x hx ↦ ?_⟩
  obtain ⟨y, hy⟩ := hF x hx
  have hlt : a y < F.card := by simpa only [Fintype.card_coe] using (Fintype.equivFin F y).isLt
  refine ⟨a y, Nat.le_of_lt_succ (hlt.trans_le (h F hs hp)), ?_⟩
  simpa only [c, ha.extend_apply] using hy

/-- Continuous images of a δ space in a nonempty pseudometric space
have strong measure zero. -/
theorem strongMeasureZero_range [TopologicalSpace X] [Nonempty M]
    (h : GerlitsNagyDelta X) {f : X → M} (hf : Continuous f) :
    StrongMeasureZero (range f) := by
  intro ε hε
  have H (n : ℕ) : ∃ r : ℝ, 0 < r ∧ ∀ j ≤ n, r ≤ ε (Nat.pair n j) := by
    obtain ⟨i, _, hi⟩ := Finset.exists_min_image (Finset.range (n + 1))
      (fun j ↦ ε (Nat.pair n j)) (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero _))
    exact ⟨_, hε (Nat.pair n i), fun j hj ↦ hi j (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))⟩
  choose r hr hle using H
  let P (n : ℕ) := Small f n (r n)
  have he (n : ℕ) : P n ∅ := by
    intro F hs _
    have : F = ∅ := Finset.coe_eq_empty.mp (subset_empty_iff.mp hs)
    simp [this]
  have ho (F : Finset X) :
      ∃ U : Set X, IsOpen U ∧ (F : Set X) ⊆ U ∧ ∃ n, P n U := by
    refine ⟨_, isOpen_biUnion fun _ _ ↦ isOpen_ball.preimage hf, ?_,
      F.card, small_of_balls f F (r F.card)⟩
    exact fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, mem_ball_self (half_pos (hr _))⟩
  obtain ⟨A, ha, hc⟩ := h.cover_of_finite_tests P he (fun n ↦ small_iff f n (r n)) ho
  choose c hcov using fun n ↦ Small.balls (ha n) (hr n)
  refine ⟨fun k ↦ c (Nat.unpair k).1 (Nat.unpair k).2, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hc x
  obtain ⟨j, hj, hdist⟩ := hcov n x hn
  refine mem_iUnion.mpr ⟨Nat.pair n j, ?_⟩
  simp only [Nat.unpair_pair]
  exact hdist.trans_le (hle _ _ hj)

end GerlitsNagyDelta

variable {X M : Type*} [TopologicalSpace X] [PseudoMetricSpace M] [Nonempty M]

/-- Selecting from covers by balls gives strong measure zero in every
nonempty pseudometric target. -/
theorem Rothberger.strongMeasureZero_range (h : Rothberger X) {f : X → M}
    (hf : Continuous f) : StrongMeasureZero (range f) := by
  intro ε hε
  let U (n : ℕ) (y : M) := f ⁻¹' ball y (ε n)
  by_cases hu : ∃ n, univ ∈ range (U n)
  · obtain ⟨n, y, hy⟩ := hu
    refine ⟨fun _ ↦ y, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact mem_iUnion.mpr ⟨n, hy.symm.subset (mem_univ x)⟩
  have hU (n) : range (U n) ∈ openCovers X := by
    refine ⟨⟨range_nonempty _, fun x ↦ ⟨_, mem_range_self (f x), mem_ball_self (hε n)⟩,
      fun e ↦ hu ⟨n, e⟩⟩, ?_⟩
    rintro _ ⟨y, rfl⟩
    exact isOpen_ball.preimage hf
  obtain ⟨V, hv, hcov⟩ := h _ hU
  choose c hc using hv
  refine ⟨c, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨_, ⟨n, rfl⟩, hx⟩ := hcov.covers x
  exact mem_iUnion.mpr ⟨n, (hc n).symm.subset hx⟩

/-- The γ property implies strong measure zero of all pseudometric images. -/
theorem GerlitsNagy.strongMeasureZero_range (h : GerlitsNagy X) {f : X → M}
    (hf : Continuous f) : StrongMeasureZero (range f) :=
  (omegaGamma_of_selectionS1 h).delta.strongMeasureZero_range hf

end TopologyByExample.SelectionPrinciples
