/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0306.Structure

/-!
# Countable tests and oscillation

One continuous function of a real variable can take both values zero and
one on every member of a countable collection of sets unbounded above.
We apply this observation to a countable list of tests for a family of
continuous maps defined on Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.AnalyticHost

private theorem closed_range {f : ℕ → ℝ} (hf : ∀ n : ℕ, (n : ℝ) ≤ f n) :
    IsClosed (range f) := by
  refine isClosed_iff_frequently.mpr fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_gt x
  have hp : ∃ᶠ y in 𝓝 x, y ∈ f '' Iio n := by
    apply (hx.and_eventually (gt_mem_nhds hn)).mono
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    exact ⟨i, show i < n by exact_mod_cast ((hf i).trans_lt hi), rfl⟩
  exact image_subset_range _ _ (isClosed_iff_frequently.mp
    ((finite_Iio n).image f).isClosed _ hp)

/-- Simultaneous oscillation on a sequence of subsets unbounded above. -/
private theorem oscillate_seq (D : ℕ → Set ℝ) (h : ∀ n, ¬ BddAbove (D n)) :
    ∃ g : C(ℝ, ℝ), ∀ n, (∃ x ∈ D n, g x = 0) ∧ ∃ y ∈ D n, g y = 1 := by
  have step (n : ℕ) (l : ℝ) :
      ∃ x ∈ D n, ∃ y ∈ D n, (n : ℝ) ≤ x ∧ l < x ∧ x < y := by
    obtain ⟨x, hx, h₁⟩ := not_bddAbove_iff.mp (h n) (max (n : ℝ) l)
    obtain ⟨y, hy, h₂⟩ := not_bddAbove_iff.mp (h n) x
    exact ⟨x, hx, y, hy, (max_lt_iff.mp h₁).1.le, (max_lt_iff.mp h₁).2, h₂⟩
  choose x hx y hy h₀ h₁ h₂ using step
  let a : ℕ → ℝ := Nat.rec (motive := fun _ ↦ ℝ) 0 y
  let p := fun n ↦ x n (a n)
  let q := fun n ↦ y n (a n)
  have hap (n : ℕ) : a n < p n := h₁ n _
  have hpq (n : ℕ) : p n < q n := h₂ n _
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ (hap n).trans (hpq n)
  have disj : Disjoint (range p) (range q) := by
    rw [disjoint_left]
    rintro _ ⟨n, rfl⟩ ⟨m, hm⟩
    rcases lt_or_ge m n with hmn | hnm
    · exact ((ha.monotone hmn).trans_lt (hap n)).ne hm
    · exact ((hpq n).trans_le (ha.monotone (Nat.succ_le_succ hnm))).ne hm.symm
  obtain ⟨g, hg, hg', -⟩ := exists_continuous_zero_one_of_isClosed
    (closed_range (f := p) fun n ↦ h₀ n _) (closed_range (f := q) fun n ↦
      (h₀ n _).trans (hpq n).le) disj
  exact ⟨g, fun n ↦ ⟨⟨p n, hx n _, hg (mem_range_self _)⟩, q n, hy n _, hg' (mem_range_self _)⟩⟩

/-- Use the same scalar function for all the unbounded tests. -/
public theorem oscillate {I X : Type} [Countable I] (D : I → Set X) (h : X → ℝ) :
    ∃ g : C(ℝ, ℝ), ∀ i, ¬ BddAbove (h '' D i) →
      (∃ x ∈ D i, g (h x) = 0) ∧ ∃ y ∈ D i, g (h y) = 1 := by
  let J := {i : I // ¬ BddAbove (h '' D i)}
  cases isEmpty_or_nonempty J with
  | inl he => exact ⟨0, fun i hi ↦ (he.false ⟨i, hi⟩).elim⟩
  | inr hn =>
    obtain ⟨f, hf⟩ := exists_surjective_nat J
    obtain ⟨g, hg⟩ := oscillate_seq (fun n ↦ h '' D (f n).val) fun n ↦ (f n).property
    refine ⟨g, fun i hi ↦ ?_⟩
    obtain ⟨n, hn'⟩ := hf ⟨i, hi⟩
    have hs := hg n
    rw [hn'] at hs
    obtain ⟨⟨_, ⟨x, hx, rfl⟩, h₀⟩, _, ⟨y, hy, rfl⟩, h₁⟩ := hs
    exact ⟨⟨x, hx, h₀⟩, y, hy, h₁⟩

/-- A test is a finite list of basic opens marked low or high. -/
public abbrev Test := Finset (countableBasis (ℕ → ℕ) × Bool)

/-- Only countably many tests are needed. -/
public theorem countable_test : Countable Test := by
  have := (countable_countableBasis (ℕ → ℕ)).to_subtype
  infer_instance

/-- The low and high sets overlap, but neither contains both 0 and a number above 3/4. -/
@[expose] public def mark (d : Bool) (x : ℝ) : Prop := if d then x < 3 / 4 else 1 / 4 < x

/-- All points in a basic open of the test have values with the indicated mark. -/
@[expose] public def passes (u : (ℕ → ℕ) → ℝ) (T : Test) : Prop :=
  ∀ t ∈ T, ∀ p ∈ t.1.val, mark t.2 (u p)

/-- The test covers the compact box below a given parameter. -/
@[expose] public def covers (T : Test) (a : ℕ → ℕ) : Prop :=
  ∀ p ≤ a, ∃ t ∈ T, p ∈ t.1.val

/-- For any compact box, some test covers the box and is passed by the given function. -/
public theorem exists_test {u : (ℕ → ℕ) → ℝ} (hu : Continuous u) (a : ℕ → ℕ) :
    ∃ T : Test, covers T a ∧ passes u T := by
  let J := {t : countableBasis (ℕ → ℕ) × Bool // ∀ p ∈ t.1.val, mark t.2 (u p)}
  have hc : IsCompact (Iic a) := isCompact_pi_infinite fun i ↦ (finite_Iic (a i)).isCompact
  have hsub : Iic a ⊆ ⋃ t : J, t.val.1.val := by
    intro p _
    have hm : ∃ d, IsOpen {p | mark d (u p)} ∧ mark d (u p) := by
      by_cases h : u p < 3 / 4
      · exact ⟨true, isOpen_lt hu continuous_const, h⟩
      · exact ⟨false, isOpen_lt continuous_const hu, show 1 / 4 < u p by linarith⟩
    obtain ⟨d, ho, hd⟩ := hm
    obtain ⟨B, hb, hp, hs⟩ :=
      (isBasis_countableBasis _).exists_subset_of_mem_open (a := p) hd ho
    exact mem_iUnion.mpr ⟨⟨(⟨B, hb⟩, d), fun _ h ↦ hs h⟩, hp⟩
  obtain ⟨L, hl⟩ := hc.elim_finite_subcover (fun t : J ↦ t.val.1.val)
    (fun t ↦ (isBasis_countableBasis _).isOpen t.val.1.property) hsub
  classical
  refine ⟨L.image Subtype.val, fun p hp ↦ ?_, fun t ht ↦ ?_⟩
  · obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hl hp)
    exact ⟨i.val, Finset.mem_image_of_mem _ hi, hm⟩
  · obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp ht
    exact i.property

end TopologyByExample.OpenProblems.AnalyticHost
