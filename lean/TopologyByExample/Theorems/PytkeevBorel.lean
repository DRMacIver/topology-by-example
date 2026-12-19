/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PytkeevTests
public import TopologyByExample.Theorems.DeltaPytkeevProperty
public import TopologyByExample.Theorems.BorelSelection
import all TopologyByExample.Theorems.BorelSelectionDelta
import Mathlib.Data.Nat.Pairing

/-!
# Strong measure zero from the Pytkeev property of the real function space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Metric Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

open GerlitsNagyDelta

private theorem cover_tests (hp : PytkeevSpace (PointwiseFunctionSpace X ℝ))
    {P : ℕ → Set X → Prop} (he : ∀ n, P n ∅)
    (A : ℕ → Set (PointwiseFunctionSpace X ℝ)) (ha : ∀ n, (A n).Finite)
    (hz : ∀ F : Finset X, ∃ n, ∃ g ∈ A n, ∀ x ∈ F, g.toFun x = 0)
    (hs : ∀ n, ∀ g ∈ A n, P n {x | g.toFun x < 1}) :
    ∃ S : ℕ → Set X, (∀ n, P n (S n)) ∧ ⋃ n, S n = univ := by
  classical
  let z : PointwiseFunctionSpace X ℝ := ⟨ContinuousMap.const X 0⟩
  by_cases h : z ∈ ⋃ n, A n
  · obtain ⟨n, hn⟩ := mem_iUnion.mp h
    have hu : {x | z.toFun x < 1} = univ :=
      eq_univ_of_forall fun _ ↦ (zero_lt_one : (0 : ℝ) < 1)
    have hP := hs n z hn
    rw [hu] at hP
    refine ⟨fun k ↦ if k = n then univ else ∅,
      fun k ↦ ?_, iUnion_eq_univ_iff.mpr fun x ↦ ⟨n, by simp⟩⟩
    by_cases hk : k = n
    · subst k
      simpa using hP
    simpa [hk] using he k
  have hc : z ∈ closure (⋃ n, A n) := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨F, V, hV, hF⟩ := exists_finset_nhds (ho.mem_nhds hu)
    obtain ⟨n, g, hg, hzero⟩ := hz F
    exact ⟨g, hF g (fun x hx ↦ by rw [hzero x hx]; exact mem_of_mem_nhds (hV x)),
      mem_iUnion.mpr ⟨n, hg⟩⟩
  obtain ⟨B, hb, hu⟩ := hp.out _ _ hc h
  have H (i j : ℕ) : ∃ g ∈ B i, ∃ n ≥ j, g ∈ A n := by
    obtain ⟨g, hg, hn⟩ := ((hb i).2.sdiff
      ((Finset.range j).finite_toSet.biUnion fun n _ ↦ ha n)).nonempty
    obtain ⟨n, ha'⟩ := mem_iUnion.mp ((hb i).1 hg)
    exact ⟨g, hg, n, le_of_not_gt fun hlt ↦ hn (mem_iUnion₂.mpr
      ⟨n, Finset.mem_range.mpr hlt, ha'⟩), ha'⟩
  choose g hg n hn ha' using H
  apply Approximated.cover he
  refine ⟨fun i j ↦ {x | (g i j).toFun x < 1},
    fun i j ↦ ⟨_, hn i j, hs _ _ (ha' i j)⟩, fun x _ ↦ ?_⟩
  obtain ⟨i, hi⟩ := hu _ (isOpen_lt (continuous_eval x) (continuous_const (y := (1 : ℝ))))
    (show z.toFun x < 1 from zero_lt_one)
  exact ⟨i, Eventually.of_forall fun j ↦ hi (hg i j)⟩

/-- If the real pointwise function space is Pytkeev, every continuous
real image of its domain has strong measure zero. -/
theorem strongMeasureZero_of_pytkeev (hp : PytkeevSpace (PointwiseFunctionSpace X ℝ))
    {f : X → ℝ} (hf : Continuous f) : StrongMeasureZero (range f) := by
  intro ε hε
  have H (n : ℕ) : ∃ r : ℝ, 0 < r ∧ ∀ j ≤ n, r ≤ ε (Nat.pair n j) := by
    obtain ⟨i, _, hi⟩ := Finset.exists_min_image (Finset.range (n + 1))
      (fun j ↦ ε (Nat.pair n j)) (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero _))
    exact ⟨_, hε (Nat.pair n i), fun j hj ↦ hi j (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))⟩
  choose r hr hle using H
  choose A ha hz hs using fun n ↦ finite_tests hf n (hr n)
  let P (n : ℕ) (S : Set X) := ∃ c : ℕ → ℝ, ∀ x ∈ S, ∃ j ≤ n, dist (f x) (c j) < r n
  have he (n : ℕ) : P n ∅ := ⟨0, fun _ h ↦ h.elim⟩
  have hb (F : Finset X) : ∃ n, ∃ g ∈ A n, ∀ x ∈ F, g.toFun x = 0 := by
    have ht : ∀ᶠ n : ℕ in atTop, ∀ x ∈ F, |f x| ≤ n :=
      (eventually_all_finset F).mpr fun x _ ↦ tendsto_natCast_atTop_atTop.eventually
        (eventually_ge_atTop _)
    obtain ⟨n, hn, hm⟩ := ((eventually_ge_atTop F.card).and ht).exists
    exact ⟨n, hz n F hn hm⟩
  obtain ⟨S, hS, hc⟩ := cover_tests hp he A ha hb hs
  choose c hcov using hS
  refine ⟨fun k ↦ c (Nat.unpair k).1 (Nat.unpair k).2, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hc x
  obtain ⟨j, hj, hdist⟩ := hcov n x hn
  refine mem_iUnion.mpr ⟨Nat.pair n j, ?_⟩
  simp only [Nat.unpair_pair]
  exact mem_ball.mpr (hdist.trans_le (hle _ _ hj))

/-- Under Borel's conjecture every Pytkeev real function space on a
Tychonoff domain is Fréchet–Urysohn. -/
theorem frechet_of_pytkeev_of_borelConjecture [T35Space X]
    (hp : PytkeevSpace (PointwiseFunctionSpace X ℝ)) (h : BorelConjecture) :
    FrechetUrysohnSpace (PointwiseFunctionSpace X ℝ) := by
  apply frechet_iff_gerlitsNagy.mpr
  apply selectionS1_of_omegaGamma
  have hw := omega_of_countablyTight (Y := ℝ)
    (fun ht ↦ zero_ne_one (ht.eq_of_joined 0 1 (PathConnectedSpace.joined 0 1))) hp.countablyTight
  apply omegaGamma_of_projective hw
  intro Y _ _ _ f hf hs
  have := countable_of_real_images (X := Y) fun g hg ↦ by
    simpa only [range_comp, hs.range_eq, image_univ] using
      h _ (strongMeasureZero_of_pytkeev hp (hg.comp hf))
  exact omegaGamma_of_selectionS1 (GammaPair.gerlitsNagy_of_countable Y)

end TopologyByExample.PointwiseFunctionSpace
