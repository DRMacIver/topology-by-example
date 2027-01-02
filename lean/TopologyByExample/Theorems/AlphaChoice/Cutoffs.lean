/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Uniform
public import TopologyByExample.Theorems.AlphaChoice.Static
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# One diagonal and a cone of diagonals

At any point, α₂ asks for a single converging diagonal in every array.
At the same point, α₁ asks for a bound above which *all* diagonals
converge. Equivalently, the last visits outside neighbourhoods are
eventually bounded, with one bound for all neighbourhoods.
The two tests allow arbitrary sequences throughout.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

open Choice

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → ℕ → X}

/-- Under α₁ there are cutoffs for every sequence of convergent sequences. -/
theorem Selects.uniform (h : Selects .one x) (hs : ∀ i, Tendsto (s i) atTop (𝓝 x)) :
    ∃ d : ℕ → ℕ, ∀ U ∈ 𝓝 x, ∀ᶠ i in atTop, ∀ j ≥ d i, s i j ∈ U := by
  classical
  have hc : univ ∈ rowIdeal .cofinite x (range ∘ s) := by
    by_cases he : ∃ i, (range (s i)).Infinite
    · obtain ⟨k, hk⟩ := he
      let r i := if (range (s i)).Infinite then i else k
      have hi (i) : (range (s (r i))).Infinite := by
        unfold r
        split <;> assumption
      obtain ⟨A, -, -, -, ha, ht⟩ := h (fun i ↦ range (s (r i)))
        (fun i ↦ ⟨countable_range _, hi i, converges_range_of_tendsto (hs _)⟩) nofun
      refine ⟨A, ha, fun i _ ↦ ?_⟩
      change (range (s i) \ A).Finite
      by_cases hf : (range (s i)).Infinite
      · have he : r i = i := ite_eq_left hf
        simpa only [he] using ht i
      exact (not_not.mp hf).sdiff
    exact ⟨∅, fun _ _ ↦ finite_empty.subset sdiff_subset, fun i _ ↦
      (show (range (s i)).Finite from by_contra fun hi ↦ he ⟨i, hi⟩).sdiff⟩
  obtain ⟨d, hd⟩ := rowIdeal.uniformTails hs hc
  exact ⟨d, fun U hu ↦ (hd U hu).mono fun _ hi ↦ hi trivial⟩

/-- Uniform tails on all arrays characterize α₁. -/
theorem one_iff_uniform :
    Selects .one x ↔ ∀ s : ℕ → ℕ → X, (∀ i, Tendsto (s i) atTop (𝓝 x)) →
      ∃ d : ℕ → ℕ, ∀ U ∈ 𝓝 x, ∀ᶠ i in atTop, ∀ j ≥ d i, s i j ∈ U := by
  refine ⟨fun h _ ↦ h.uniform, fun h ↦ selects_iff_disjoint.mpr ?_⟩
  intro t ht _
  choose a he using fun i ↦ stream_of_row (ht i).1 (ht i).2.1 (ht i).2.2
  let s (i) := (a i).val
  have hs (i) : Tendsto (s i) atTop (𝓝 x) := (a i).property.2
  obtain ⟨d, hd⟩ := h s hs
  have hu : UniformTails x s univ :=
    ⟨d, fun U hv ↦ (hd U hv).mono fun _ hi _ ↦ hi⟩
  obtain ⟨A, ha, hc⟩ := hu.capture hs
  rw [show range ∘ s = t from funext he] at hc
  exact ⟨A, ha, fun i ↦ hc i trivial⟩

/-- The selected rows may be arbitrary. All choices from the allowed
sets of positions work if and only if the corresponding parts of the
rows eventually lie in each neighbourhood. -/
theorem all_diagonals_iff {Y : Type*} [Nonempty Y] {s : ℕ → Y → X}
    {I : Set ℕ} {D : ℕ → Set Y} (hne : ∀ i ∈ I, (D i).Nonempty) :
    (∀ g : ℕ → Y, (∀ i ∈ I, g i ∈ D i) →
      ∀ U ∈ 𝓝 x, ∀ᶠ i in atTop, i ∈ I → s i (g i) ∈ U) ↔
      ∀ U ∈ 𝓝 x, ∀ᶠ i in atTop, i ∈ I → ∀ j ∈ D i, s i j ∈ U := by
  classical
  refine ⟨fun h U hu ↦ ?_, fun h g hg U hu ↦
    (h U hu).mono fun i hi hm ↦ hi hm _ (hg i hm)⟩
  have aux (i) : ∃ k, i ∈ I → k ∈ D i ∧ (s i k ∈ U → ∀ j ∈ D i, s i j ∈ U) := by
    by_cases hi : i ∈ I
    · by_cases h : ∀ j ∈ D i, s i j ∈ U
      · obtain ⟨k, hk⟩ := hne i hi
        exact ⟨k, fun _ ↦ ⟨hk, fun _ ↦ h⟩⟩
      push Not at h
      obtain ⟨k, hk, he⟩ := h
      exact ⟨k, fun _ ↦ ⟨hk, fun he' ↦ (he he').elim⟩⟩
    exact ⟨Classical.arbitrary _, fun h ↦ (hi h).elim⟩
  choose g hg using aux
  exact (h g (fun i hi ↦ (hg i hi).1) U hu).mono fun i hi hm ↦ (hg i hm).2 (hi hm)

/-- The family of good diagonals contains an upper cone in eventual domination. -/
theorem one_iff_cone :
    Selects .one x ↔ ∀ s : ℕ → ℕ → X, (∀ i, Tendsto (s i) atTop (𝓝 x)) →
      ∃ d : ℕ → ℕ, ∀ g : ℕ → ℕ, d ≤ᶠ[atTop] g →
        Tendsto (fun i ↦ s i (g i)) atTop (𝓝 x) := by
  rw [one_iff_uniform]
  refine ⟨fun h s hs ↦ ?_, fun h s hs ↦ ?_⟩
  · obtain ⟨d, hd⟩ := h s hs
    refine ⟨d, fun g hg ↦ tendsto_def.mpr fun U hu ↦ ?_⟩
    filter_upwards [hd U hu, hg] with i hi hi'
    exact hi _ hi'
  obtain ⟨d, hd⟩ := h s hs
  have ht := (all_diagonals_iff (x := x) (s := s) (D := fun i ↦ Ici (d i)) (I := univ)
    (fun _ _ ↦ nonempty_Ici)).mp fun g hg U hu ↦
      ((hd g (.of_forall fun i ↦ hg i trivial)).eventually hu).mono fun _ h _ ↦ h
  exact ⟨d, fun U hu ↦ (ht U hu).mono fun _ hi ↦ hi trivial⟩

/-- A single diagonal in each array characterizes α₂. -/
theorem two_iff_diagonal :
    Selects .two x ↔ ∀ s : ℕ → ℕ → X, (∀ i, Tendsto (s i) atTop (𝓝 x)) →
      ∃ g : ℕ → ℕ, Tendsto (fun i ↦ s i (g i)) atTop (𝓝 x) := by
  rw [← every_iff]
  constructor
  · intro h s hs
    obtain ⟨u, ht, hu⟩ := h fun i ↦ ⟨range (s i), s i, fun j ↦ mem_range_self _, hs i⟩
    choose g hg using hu
    exact ⟨g, (funext hg).symm ▸ ht⟩
  intro h a
  choose s hm hs using fun i ↦ (a i).property
  obtain ⟨g, hg⟩ := h s hs
  exact ⟨_, hg, fun i ↦ hm i _⟩

end TopologyByExample.Alpha
