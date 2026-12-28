/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.GroupCoordinates
import Mathlib.Topology.Compactness.Lindelof

/-!
# Coding by lower cuts

Continuous operations in finitely many real inputs preserve coded
coordinates. We can also take a continuous supremum: by Lindelöfness
a countable collection of minorants suffices, and their successive
finite maxima converge continuously on the product with the convergent
sequence.

Thus to code a continuous nonnegative function u it suffices to separate
each point x from each lower cut {u ≤ r}, r < u(x), by a coded function.
When the cut projects into a compact set avoiding the projection of x,
a finite minimum of previously available coordinates achieves this.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CodedGroups

variable {X : Type} [TopologicalSpace X]

theorem Coded.continuous {f : X → ℝ} (h : Coded f) : Continuous f := by
  cases h with
  | finite _ hc _ => exact hc
  | limit _ hc _ => exact hc.comp (continuous_id.prodMk continuous_const)

theorem Coded.const (r : ℝ) : Coded (fun _ : X ↦ r) :=
  .finite _ continuous_const ((finite_singleton r).subset range_const_subset)

private theorem finite_zip {u : X → ℝ} (hc : Continuous u) (hf : (range u).Finite)
    {v : X → ℝ} (hv : Coded v) {p : ℝ × ℝ → ℝ} (hp : Continuous p) :
    Coded (fun x ↦ p (u x, v x)) := by
  induction hv with
  | finite f hcont hfin =>
    refine .finite _ (hp.comp (hc.prodMk hcont)) (((hf.prod hfin).image p).subset ?_)
    rintro _ ⟨x, rfl⟩
    exact ⟨_, ⟨mem_range_self x, mem_range_self x⟩, rfl⟩
  | limit f hcont _ ih =>
    exact .limit (fun z ↦ p (u z.1, f z))
      (hp.comp ((hc.comp continuous_fst).prodMk hcont)) ih

theorem Coded.zip {u v : X → ℝ} (hu : Coded u) (hv : Coded v)
    {p : ℝ × ℝ → ℝ} (hp : Continuous p) : Coded (fun x ↦ p (u x, v x)) := by
  induction hu with
  | finite _ hc hf => exact finite_zip hc hf hv hp
  | limit f hc _ ih =>
    exact .limit (fun z ↦ p (f z, v z.1))
      (hp.comp (hc.prodMk (hv.continuous.comp continuous_fst))) ih

theorem Coded.map {u : X → ℝ} (hu : Coded u) {p : ℝ → ℝ} (hp : Continuous p) :
    Coded (fun x ↦ p (u x)) :=
  hu.zip hu (hp.comp continuous_fst)

theorem Coded.minimum {u v : X → ℝ} (hu : Coded u) (hv : Coded v) :
    Coded (fun x ↦ min (u x) (v x)) :=
  hu.zip hv (continuous_fst.min continuous_snd)

theorem Coded.maximum {u v : X → ℝ} (hu : Coded u) (hv : Coded v) :
    Coded (fun x ↦ max (u x) (v x)) :=
  hu.zip hv (continuous_fst.max continuous_snd)

private theorem increasing {f : X → ℝ} (hf : Continuous f)
    (g : ℕ → X → ℝ) (hg : ∀ n, Coded (g n)) (hm : Monotone g)
    (hb : ∀ n, g n ≤ f) (ha : ∀ x r, r < f x → ∃ n, r < g n x) : Coded f := by
  let F : X × OnePoint ℕ → ℝ := fun z ↦ z.2.elim (f z.1) (fun n ↦ g n z.1)
  suffices Continuous F from Coded.limit F this hg
  refine continuous_iff_continuousAt.mpr ?_
  rintro ⟨x, t⟩
  cases t using OnePoint.rec with
  | coe n =>
    have ht : ∀ᶠ z in 𝓝 (x, (n : OnePoint ℕ)), z.2 = (n : OnePoint ℕ) := by
      have hh : ∀ᶠ t in 𝓝 (n : OnePoint ℕ), t = (n : OnePoint ℕ) := by
        rw [OnePoint.nhds_coe_eq, nhds_discrete, map_pure]
        exact eventually_pure.mpr rfl
      exact (continuous_snd.tendsto (x, (n : OnePoint ℕ))).eventually hh
    refine ((hg n).continuous.comp continuous_fst).continuousAt.congr ?_
    filter_upwards [ht] with z hz
    change g n z.1 = z.2.elim (f z.1) (fun i ↦ g i z.1)
    rw [hz]
    rfl
  | infty =>
    refine tendsto_order.mpr ⟨fun a ha' ↦ ?_, fun b hb' ↦ ?_⟩
    · obtain ⟨n, hn⟩ := ha x a ha'
      have ht : ((↑) '' (Iio n)ᶜ ∪ {∞} : Set (OnePoint ℕ)) ∈ 𝓝 ∞ :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem
          ⟨isClosed_discrete _, (finite_Iio n).isCompact⟩
      have h1 : ∀ᶠ z in 𝓝 (x, (∞ : OnePoint ℕ)), a < g n z.1 :=
        ((hg n).continuous.comp continuous_fst).continuousAt.eventually (lt_mem_nhds hn)
      filter_upwards [h1, (continuous_snd.tendsto (x, (∞ : OnePoint ℕ))) ht] with z hz hzt
      change z.2 ∈ ((↑) '' (Iio n)ᶜ ∪ {∞} : Set (OnePoint ℕ)) at hzt
      rcases z with ⟨y, t⟩
      rcases hzt with ⟨m, hm', rfl⟩ | (rfl : t = ∞)
      · exact hz.trans_le (hm (le_of_not_gt hm') y)
      exact hz.trans_le (hb n y)
    · have h1 : ∀ᶠ z in 𝓝 (x, (∞ : OnePoint ℕ)), f z.1 < b :=
        (hf.comp continuous_fst).continuousAt.eventually (gt_mem_nhds hb')
      filter_upwards [h1] with z hz
      rcases z with ⟨y, t⟩
      cases t using OnePoint.rec with
      | coe n => exact (hb n y).trans_lt hz
      | infty => exact hz

variable [SecondCountableTopology X]

private theorem minorants {f : X → ℝ} (hf : Continuous f) (hn : ∀ x, 0 ≤ f x)
    (ha : ∀ x r, r < f x → ∃ g, Coded g ∧ g ≤ f ∧ r < g x) : Coded f := by
  let I := {g : X → ℝ // Coded g ∧ g ≤ f}
  have : Nonempty I := ⟨⟨_, Coded.const 0, hn⟩⟩
  let U (i : I) := {p : X × ℝ | p.2 < i.val p.1}
  let S := {p : X × ℝ | p.2 < f p.1}
  have hu (i : I) : IsOpen (U i) :=
    isOpen_lt continuous_snd (i.property.1.continuous.comp continuous_fst)
  have hs : S ⊆ ⋃ i, U i := by
    rintro ⟨x, r⟩ h
    obtain ⟨g, hg, hl, hgt⟩ := ha x r h
    exact mem_iUnion.mpr ⟨⟨g, hg, hl⟩, hgt⟩
  obtain ⟨J, hj, hjs⟩ :=
    (HereditarilyLindelofSpace.isLindelof S).elim_countable_subcover U hu hs
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp hj
  let G : ℕ → X → ℝ := Nat.rec (fun _ ↦ 0) (fun n g x ↦ max (g x) ((e n).val x))
  have hG (n : ℕ) : Coded (G n) ∧ G n ≤ f := by
    induction n with
    | zero => exact ⟨Coded.const _, hn⟩
    | succ n ih => exact ⟨ih.1.maximum (e n).property.1,
        fun x ↦ max_le (ih.2 x) ((e n).property.2 x)⟩
  refine increasing hf G (fun n ↦ (hG n).1)
    (monotone_nat_of_le_succ fun n x ↦ le_max_left _ _) (fun n ↦ (hG n).2) ?_
  intro x r hr
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hjs (show (x, r) ∈ S from hr))
  obtain ⟨n, rfl⟩ := he hi
  exact ⟨n + 1, lt_max_of_lt_right h⟩

/-- Recover a continuous nonnegative function by separating points from its
strictly lower sublevel sets with previously coded coordinates. -/
theorem Coded.of_cuts {f : X → ℝ} (hf : Continuous f) (hn : ∀ x, 0 ≤ f x)
    (ha : ∀ x r, 0 ≤ r → r < f x →
      ∃ g, Coded g ∧ 0 < g x ∧ ∀ y, f y ≤ r → g y ≤ 0) : Coded f := by
  apply minorants hf hn
  intro x r hr
  by_cases hr' : r < 0
  · exact ⟨_, Coded.const 0, hn, hr'⟩
  obtain ⟨s, hs, hs'⟩ := exists_between hr
  have hs0 := (le_of_not_gt hr').trans hs.le
  obtain ⟨g, hg, hx, hy⟩ := ha x s hs0 hs'
  let p (t : ℝ) := min s (s * (t / g x))
  have hp : Continuous p :=
    continuous_const.min (continuous_const.mul (continuous_id.div_const _))
  refine ⟨_, hg.map hp, fun y ↦ ?_, ?_⟩
  · rcases le_total (f y) s with h | h
    · exact min_le_of_right_le ((mul_nonpos_of_nonneg_of_nonpos hs0
        (div_nonpos_of_nonpos_of_nonneg (hy y h) hx.le)).trans (hn y))
    exact min_le_of_left_le h
  · simpa only [p, div_self hx.ne', mul_one, min_self] using hs

omit [SecondCountableTopology X] in
/-- If each point of a compact set admits a test that is negative there
and positive at a fixed x, finitely many tests suffice uniformly. -/
theorem compact_test {K : Type} [TopologicalSpace K] {S : Set K} (hc : IsCompact S)
    (p : X → K) (x : X)
    (h : ∀ z ∈ S, ∃ g : K → ℝ, Continuous g ∧ Coded (g ∘ p) ∧
      0 < g (p x) ∧ g z < 0) :
    ∃ g : K → ℝ, Continuous g ∧ Coded (g ∘ p) ∧
      0 < g (p x) ∧ ∀ z ∈ S, g z ≤ 0 := by
  refine hc.induction_on ?_ ?_ ?_ ?_
  · exact ⟨fun _ ↦ 1, continuous_const, Coded.const 1, zero_lt_one, by simp⟩
  · rintro _ _ hs ⟨g, hg, hgc, hx, ht⟩
    exact ⟨g, hg, hgc, hx, fun z hz ↦ ht z (hs hz)⟩
  · rintro _ _ ⟨g, hg, hgc, hx, ht⟩ ⟨k, hk, hkc, hx', ht'⟩
    refine ⟨fun z ↦ min (g z) (k z), hg.min hk, hgc.minimum hkc, lt_min hx hx', ?_⟩
    exact fun z hz ↦ hz.elim (fun ha ↦ min_le_of_left_le (ht z ha))
      (fun hb ↦ min_le_of_right_le (ht' z hb))
  · intro z hz
    obtain ⟨g, hg, hgc, hx, ht⟩ := h z hz
    exact ⟨{w | g w < 0}, mem_nhdsWithin_of_mem_nhds
      ((isOpen_lt hg continuous_const).mem_nhds ht), g, hg, hgc, hx, fun _ h' ↦ le_of_lt h'⟩

end TopologyByExample.OpenProblems.Resolved.CodedGroups
