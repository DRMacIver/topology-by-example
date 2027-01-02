/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Offers
public import TopologyByExample.Theorems.AlphaTestBase
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaCountableTests

/-!
# Markov strategies in the choice game

A Markov strategy reads the inning and the current offer. Its response
range in each inning is a sequential neighbourhood. To force convergence
of the range of a play these sequential neighbourhoods must refine
actual neighbourhoods modulo finite. To force convergence of the play
itself they must refine them exactly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Choice

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- Win using only the inning and the current offer. -/
def Markov (x : X) : Prop :=
  ∃ σ : ℕ → Offer x → X, (∀ n A, σ n A ∈ A.val) ∧
    ∀ a : ℕ → Offer x, Tendsto (fun n ↦ σ n (a n)) atTop (𝓝 x)

/-- The weaker payoff only tests convergence of the set of replies. -/
def RangeMarkov (x : X) : Prop :=
  ∃ σ : ℕ → Offer x → X, (∀ n A, σ n A ∈ A.val) ∧
    ∀ a : ℕ → Offer x, Converges x (range fun n ↦ σ n (a n))

/-- The first n + 1 demands of a list of sequential neighbourhoods can
be met simultaneously. -/
theorem meet_initial {V : ℕ → Set X} (hv : ∀ i, Meets x (V i)) (n : ℕ) (A : Offer x) :
    ∃ z ∈ A.val, ∀ i ≤ n, z ∈ V i := by
  obtain ⟨u, hu, ht⟩ := A.property
  have he : ∀ᶠ k in atTop, ∀ i ∈ Iic n, u k ∈ V i :=
    (eventually_all_finite (finite_Iic n)).mpr fun i _ ↦ meets_iff.mp (hv i) _ ht
  obtain ⟨k, hk⟩ := he.exists
  exact ⟨_, hu k, hk⟩

/-- The Markov criterion with no separation or closure assumption. -/
theorem markov_iff :
    Markov x ↔ ∃ V : ℕ → Set X, (∀ n, Meets x (V n)) ∧ ∀ U ∈ 𝓝 x, ∃ n, V n ⊆ U := by
  constructor
  · rintro ⟨σ, hs, hw⟩
    refine ⟨fun n ↦ range (σ n), fun n A ↦ ⟨_, hs n A, mem_range_self A⟩, fun U hu ↦ ?_⟩
    by_contra! hn
    have he (n) : ∃ A, σ n A ∉ U := not_forall.mp (mt range_subset_iff.mpr (hn n))
    choose a ha using he
    obtain ⟨n, hn⟩ := ((hw a).eventually hu).exists
    exact ha n hn
  rintro ⟨V, hv, he⟩
  choose σ hs hm using meet_initial hv
  refine ⟨σ, hs, fun a ↦ tendsto_def.mpr fun U hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := he U hu
  exact (eventually_ge_atTop n).mono fun i hi ↦ hn (hm i (a i) n hi)

/-- In a Fréchet–Urysohn space the Markov criterion is countable character. -/
theorem markov_iff_first [FrechetUrysohnSpace X] :
    Markov x ↔ (𝓝 x).IsCountablyGenerated := by
  rw [markov_iff]
  constructor
  · rintro ⟨V, hv, hh⟩
    suffices (𝓝 x).HasBasis (fun _ ↦ True) V from this.isCountablyGenerated
    refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
    · obtain ⟨i, hi⟩ := hh U hu
      exact ⟨i, trivial, hi⟩
    rintro ⟨i, -, hi⟩
    exact mem_of_superset (hv i).mem_nhds hi
  intro h
  obtain ⟨V, hv⟩ := (𝓝 x).exists_antitone_basis
  exact ⟨V, fun i ↦ meets_of_mem_nhds (hv.mem i), fun _ hu ↦ hv.mem_iff.mp hu⟩

/-- Refinement modulo finite suffices to detect set convergence. -/
theorem controlled_of_near {V : ℕ → Set X}
    (hv : ∀ n A, Converges x A → (A \ V n).Finite)
    (hu : ∀ U ∈ 𝓝 x, ∃ n, (V n \ U).Finite) :
    CountablyTested x univ := by
  refine ⟨fun n ↦ (V n)ᶜ, fun A _ ↦ ⟨fun ha n ↦ hv n A ha, fun ha U hU ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := hu U hU
  exact ((ha n).union hn).subset fun _ hz ↦ or_iff_not_imp_left.mpr fun he ↦
    ⟨by_contra fun hm ↦ he ⟨hz.1, hm⟩, hz.2⟩

/-- If the range must converge, each neighbourhood must contain
some response range modulo finite. -/
theorem RangeMarkov.near (h : RangeMarkov x) :
    ∃ V : ℕ → Set X, (∀ n, Meets x (V n)) ∧ ∀ U ∈ 𝓝 x, ∃ n, (V n \ U).Finite := by
  obtain ⟨σ, hs, hw⟩ := h
  have hm (n) : Meets x (range (σ n)) := fun A ↦ ⟨_, hs n A, mem_range_self _⟩
  refine ⟨_, hm, fun U hu ↦ ?_⟩
  by_contra! hn
  obtain ⟨u, hi, he⟩ := choose_distinct (fun n ↦ range (σ n) \ U) hn
  choose a ha using fun i ↦ (he i).1
  apply infinite_range_of_injective hi
  refine (hw a U hu).subset ?_
  rintro _ ⟨i, rfl⟩
  exact ⟨⟨i, ha i⟩, (he i).2⟩

/-- The complements of the response ranges test set convergence. -/
theorem RangeMarkov.tested (h : RangeMarkov x) : CountablyTested x univ := by
  obtain ⟨V, hv, he⟩ := h.near
  exact controlled_of_near (fun n _ ha ↦ (hv n).cofinite ha) he

/-- A Markov strategy for the set of replies is exactly countable control. -/
theorem rangeMarkov_iff : RangeMarkov x ↔ CountablyTested x univ := by
  refine ⟨RangeMarkov.tested, ?_⟩
  rintro ⟨E, he⟩
  let V i := (E i)ᶜ ∪ {z | z ⤳ x}
  have hv (i) : Meets x (V i) := by
    refine meets_of_cofinite (fun A ha ↦ ?_) fun _ hz ↦ .inr hz
    exact ((he A (subset_univ _)).mp ha i).subset fun _ hz ↦
      ⟨hz.1, by_contra fun h ↦ hz.2 (.inl h)⟩
  choose σ hs hm using meet_initial hv
  refine ⟨σ, hs, fun a ↦ ?_⟩
  let B := range (fun n ↦ σ n (a n)) \ {z | z ⤳ x}
  have hb : Converges x B := by
    apply (he _ (subset_univ _)).mpr
    intro i
    refine ((finite_Iio i).image (fun n ↦ σ n (a n))).subset ?_
    rintro _ ⟨⟨⟨n, rfl⟩, hk⟩, hn⟩
    exact ⟨n, lt_of_not_ge fun h ↦ (hm n (a n) i h).elim (fun h' ↦ h' hn) hk, rfl⟩
  intro U hu
  exact (hb U hu).subset fun z hz ↦ ⟨⟨hz.1, fun h ↦
    hz.2 ((show z ⤳ x from h).pure_le_nhds hu)⟩, hz.2⟩

/-- Success for sequences gives success for ranges. -/
theorem Markov.rangeMarkov (h : Markov x) : RangeMarkov x := by
  obtain ⟨σ, hs, hw⟩ := h
  exact ⟨σ, hs, fun a ↦ converges_range_of_tendsto (hw a)⟩

end TopologyByExample.Alpha.Choice
