/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Markov
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaTestBase

/-!
# The extra condition for repeated replies

If countably many sequential neighbourhoods have intersection contained
in every actual neighbourhood, a Markov strategy can prevent any point
outside that intersection from recurring infinitely often. This accounts
for the entire difference between the two payoffs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Choice

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- Countably many sequential neighbourhoods isolate exactly the points
belonging to every neighbourhood. -/
def Separates (x : X) : Prop :=
  ∃ V : ℕ → Set X, (∀ i, Meets x (V i)) ∧ ∀ U ∈ 𝓝 x, (⋂ i, V i) ⊆ U

/-- Countable pseudocharacter, or its version without separation, suffices. -/
theorem separates_of_intersection (h : CountableIntersectionAt x) : Separates x := by
  obtain ⟨V, hv, he⟩ := h
  exact ⟨V, fun i ↦ meets_of_mem_nhds (hv i), he⟩

/-- Removing points that every converging sequence eventually avoids
still leaves an offer. -/
theorem Offer.restrict (A : Offer x) {V : Set X} (hv : Meets x V) :
    x ∈ seqClosure (A.val ∩ V) := by
  obtain ⟨u, hu, ht⟩ := A.property
  obtain ⟨N, hn⟩ := eventually_atTop.mp (meets_iff.mp hv _ ht)
  exact ⟨fun n ↦ u (n + N), fun n ↦ ⟨hu _, hn _ (Nat.le_add_left _ _)⟩,
    ht.comp (tendsto_add_atTop_nat N)⟩

/-- Once the range converges, convergence of the sequence only requires
control of the returns to individual avoidable points. -/
theorem tendsto_of_range {u : ℕ → X} (hr : Converges x (range u))
    (hv : ∀ z, ¬ z ⤳ x → ∀ᶠ n in atTop, u n ≠ z) : Tendsto u atTop (𝓝 x) := by
  refine tendsto_def.mpr fun U hu ↦ ?_
  have he : ∀ᶠ n in atTop, ∀ z ∈ range u \ U, u n ≠ z :=
    (eventually_all_finite (hr U hu)).mpr fun z hz ↦ hv z fun h ↦ hz.2 (h.pure_le_nhds hu)
  exact he.mono fun n hn ↦ by_contra fun h ↦ hn _ ⟨mem_range_self n, h⟩ rfl

/-- Intersections of finitely many sequential neighbourhoods are sequential
neighbourhoods. -/
theorem meets_biInter {ι : Type*} {V : ι → Set X} {F : Set ι} (hf : F.Finite)
    (hv : ∀ i ∈ F, Meets x (V i)) : Meets x (⋂ i ∈ F, V i) := by
  apply meets_iff.mpr
  intro u hu
  simp only [mem_iInter]
  exact (eventually_all_finite hf).mpr fun i hi ↦ meets_iff.mp (hv i hi) _ hu

/-- First restrict the offer, then play the strategy that controls only
the range. -/
theorem RangeMarkov.markov (h : RangeMarkov x) (hp : Separates x) : Markov x := by
  obtain ⟨V, hv, he⟩ := hp
  obtain ⟨σ, hs, hw⟩ := h
  let b (i : ℕ) (A : Offer x) : Offer x :=
    ⟨_, A.restrict (meets_biInter (finite_Iic i) (fun j _ ↦ hv j))⟩
  refine ⟨fun i A ↦ σ i (b i A), fun i A ↦ (hs i (b i A)).1, fun a ↦
    tendsto_of_range (hw fun i ↦ b i (a i)) fun z hz ↦ ?_⟩
  have hn : z ∉ ⋂ i, V i := fun hm ↦ hz (specializes_iff_pure.mpr fun U hu ↦ he U hu hm)
  obtain ⟨j, hj⟩ := not_forall.mp (mt mem_iInter.mpr hn)
  filter_upwards [eventually_ge_atTop j] with i hi
  exact fun h ↦ hj (h ▸ mem_iInter₂.mp (hs i (b i (a i))).2 j hi)

/-- Exact criterion for Markov selection in the sequence game. -/
theorem markov_iff_tested : Markov x ↔ CountablyTested x univ ∧ Separates x := by
  refine ⟨fun h ↦ ⟨h.rangeMarkov.tested, ?_⟩,
    fun h ↦ (rangeMarkov_iff.mpr h.1).markov h.2⟩
  obtain ⟨V, hv, he⟩ := markov_iff.mp h
  refine ⟨V, hv, fun U hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := he U hu
  exact (iInter_subset _ n).trans hn

/-- On a countable space, countable control characterizes both payoffs. -/
theorem markov_countable [Countable X] : Markov x ↔ CountablyTested x univ :=
  markov_iff_tested.trans (and_iff_left
    (separates_of_intersection (countableIntersectionAt_of_countable x)))

end TopologyByExample.Alpha.Choice
