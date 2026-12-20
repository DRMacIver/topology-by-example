/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpTightness
public import TopologyByExample.Theorems.GammaSelection
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Gerlits–Nagy characterisation of Fréchet–Urysohn function spaces

The indexed selection property lets us work with sequences of approximating
functions even when their sets of good approximation repeat.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Choose a sequence of labels whose sets eventually contain each point.
A member equal to the whole space can simply be repeated. -/
theorem SelectionPrinciples.OmegaGamma.eventually_mem {ι : Type*}
    (h : OmegaGamma X) (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ s : Finset X, ∃ i, (s : Set X) ⊆ U i) :
    ∃ u : ℕ → ι, ∀ x, ∀ᶠ n in atTop, x ∈ U (u n) := by
  by_cases he : univ ∈ range U
  · obtain ⟨i, hi⟩ := he
    exact ⟨fun _ ↦ i, fun x ↦ Eventually.of_forall fun _ ↦ hi.symm ▸ mem_univ x⟩
  have hw : range U ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset ?_ he fun F ↦ ?_
    · rintro _ ⟨i, rfl⟩
      exact ho i
    · obtain ⟨i, hi⟩ := hc F
      exact ⟨_, mem_range_self i, hi⟩
  obtain ⟨V, hs, hv⟩ := h _ hw
  obtain ⟨v, hm, hi⟩ := hv.2.exists_injective_seq
  choose u hu using fun n ↦ hs (hm n)
  exact ⟨u, fun x ↦ (hv.2.eventually_mem_of_injective hm hi x).mono
    fun n hn ↦ (hu n).symm ▸ hn⟩

namespace PointwiseFunctionSpace

/-- On a T₁ γ-space, pointwise convergence into a metrizable space is Fréchet–Urysohn. -/
theorem frechet_of_gerlitsNagy [T1Space X] [MetrizableSpace Y] (h : GerlitsNagy X) :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Y) := by
  let := metrizableSpaceMetric Y
  have hγ := omegaGamma_of_selectionS1 h
  constructor
  intro A f hf
  let r (n : ℕ) := 1 / ((n : ℝ) + 1)
  let U (n : ℕ) (g : A) := {x : X | dist (g.val.toFun x) (f.toFun x) < r n}
  have ho (n : ℕ) (g : A) : IsOpen (U n g) := isOpen_lt
    (g.val.toContinuousMap.continuous.dist f.toContinuousMap.continuous) continuous_const
  have hc (n : ℕ) (s : Finset X) : ∃ g : A, (s : Set X) ⊆ U n g := by
    have hr : 0 < r n := by unfold r; positivity
    obtain ⟨g, hg, hv⟩ := exists_mem_of_mem_closure hf s.finite_toSet
      (fun x ↦ Metric.ball (f.toFun x) (r n)) (fun _ ↦ Metric.isOpen_ball)
      (fun _ ↦ Metric.mem_ball_self hr)
    exact ⟨⟨g, hg⟩, fun x hx ↦ hv x hx⟩
  choose u hu using fun n ↦ hγ.eventually_mem (U n) (ho n) (hc n)
  obtain ⟨k, hk⟩ := isEventualSelectionSet_univ_of_omegaGamma hγ
    (fun n m ↦ U n (u n m)) (fun n m ↦ ho n _) fun x _ n ↦ hu n x
  refine ⟨fun n ↦ (u n (k n)).val, fun n ↦ (u n (k n)).property,
    isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)⟩
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  filter_upwards [hk x (mem_univ x),
    tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const hε] with n hn he
  exact lt_trans (show dist _ _ < r n from hn) he

/-- Fréchet–Urysohn pointwise convergence gives γ-subcovers on completely
regular domains if the T₁ target has a nonconstant path. -/
theorem omegaGamma_of_frechet [CompletelyRegularSpace X] [T1Space Y]
    (hp : ¬TotallyPathDisconnectedSpace Y)
    (h : FrechetUrysohnSpace (PointwiseFunctionSpace X Y)) : OmegaGamma X := by
  classical
  rw [totallyPathDisconnectedSpace_iff] at hp
  push Not at hp
  obtain ⟨a, b, ⟨p⟩, hab⟩ := hp
  intro U hu
  have hw : CoverGames.Legal .omega U := by
    refine ⟨hu.1.nonempty, hu.1.isOpen, fun _ ↦ hu.1.not_univ, fun s hs ↦ ?_⟩
    have hs' : s.Finite := hs
    simpa only [hs'.coe_toFinset] using hu.2.finite_subset hs'.toFinset
  obtain ⟨f, hf, ht⟩ := h.closure_subset_seqClosure _ (const_mem_closure_of_omega p hw)
  choose u hm he using hf
  refine ⟨range u, range_subset_iff.mpr hm, range_mem_gammaCovers_of_eventually _
    (fun n ↦ hu.1.isOpen _ (hm n)) (fun n heq ↦ hu.1.not_univ (heq ▸ hm n)) ?_⟩
  intro x
  have hev : ∀ᶠ n in atTop, (f n).toFun x ∈ ({b}ᶜ : Set Y) :=
    ((continuous_eval x).tendsto _ |>.comp ht).eventually
      (isClosed_singleton.isOpen_compl.mem_nhds hab)
  exact hev.mono fun n hn ↦ by_contra fun hx ↦ hn (he n x hx)

/-- The Gerlits–Nagy theorem for continuous real functions with pointwise convergence. -/
theorem frechet_iff_gerlitsNagy [CompletelyRegularSpace X] [T1Space X] :
    FrechetUrysohnSpace (PointwiseFunctionSpace X ℝ) ↔ GerlitsNagy X :=
  ⟨fun h ↦ selectionS1_of_omegaGamma (omegaGamma_of_frechet
    (fun ht ↦ zero_ne_one (ht.eq_of_joined 0 1 (PathConnectedSpace.joined 0 1))) h),
    frechet_of_gerlitsNagy⟩

end PointwiseFunctionSpace

end TopologyByExample
