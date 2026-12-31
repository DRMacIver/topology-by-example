/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactificationTests.WeakSupport

/-!
# Four compactification questions of Tkachuk

A regular space admitting a σ-discrete network is perfect. Applying the
weak P-point obstruction to the pointwise function space on an arbitrary
Hausdorff compactification gives a single countable counterexample to all
four questions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompactificationTests

open QagtPartQ2 SpecialPoints

theorem perfect_of_network {X : Type} [TopologicalSpace X] [RegularSpace X]
    (h : HasSigmaDiscreteNetwork X) : IsPerfectTopSpace X := by
  obtain ⟨ι, N, hd, hn⟩ := h
  intro F hf
  let J (n : ℕ) := {i : ι n // closure (N n i) ⊆ Fᶜ}
  let C (n : ℕ) := ⋃ i : J n, closure (N n i.val)
  have hc (n : ℕ) : IsClosed (C n) := by
    have hl : LocallyFinite fun i : J n ↦ N n i.val := by
      intro x
      obtain ⟨U, hu, hx, hU⟩ := hd n x
      refine ⟨U, hu.mem_nhds hx, Set.Subsingleton.finite ?_⟩
      rintro i ⟨y, hy, hy'⟩ j ⟨z, hz, hz'⟩
      exact Subtype.ext (hU _ _ ⟨y, hy', hy⟩ ⟨z, hz', hz⟩)
    exact hl.closure.isClosed_iUnion fun i ↦ isClosed_closure
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ (C n)ᶜ, fun n ↦ (hc n).isOpen_compl, ?_⟩
  ext x
  constructor
  · intro hx
    refine mem_iInter.mpr fun n hn ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp hn
    exact i.property hi hx
  · intro hx
    by_contra hxF
    obtain ⟨U, hu, hc, hs⟩ := exists_mem_nhds_isClosed_subset
      (hf.isOpen_compl.mem_nhds hxF)
    obtain ⟨B, hb, hxB, hB⟩ := hn _ isOpen_interior x (mem_interior_iff_mem_nhds.mpr hu)
    obtain ⟨n, i, rfl⟩ := mem_iUnion.mp hb
    have hsub : closure (N n i) ⊆ Fᶜ :=
      (closure_minimal (hB.trans interior_subset) hc).trans hs
    exact (mem_iInter.mp hx n) (mem_iUnion.mpr ⟨⟨i, hsub⟩, subset_closure hxB⟩)

/-- The countable version of the perfectness question fails. -/
theorem not_countable_perfect : ¬ TkachukCountableCompactificationCpPerfect := by
  intro h
  obtain ⟨K, t, ι, hc, ht, hi, hd, hp⟩ :=
    h (domain weakNonPPoint) inferInstance (countable_domain _)
  exact no_perfect hi hd weakNonPPoint_isWeakPPoint hp

/-- The separable version of the perfectness question fails. -/
theorem not_separable_perfect : ¬ TkachukSeparableCompactificationCpPerfect := by
  intro h
  apply not_countable_perfect
  intro X t ht hX
  exact h X ht inferInstance

/-- The countable version of the network question fails. -/
theorem not_countable_network : ¬ TkachukCountableCompactificationCpSigmaDiscreteNetwork := by
  intro h
  apply not_countable_perfect
  intro X t ht hX
  obtain ⟨K, t, ι, hc, ht, hi, hd, hn⟩ := h X ht hX
  have : RegularSpace (CpSpace K) := inferInstanceAs (RegularSpace {f : K → ℝ // Continuous f})
  exact ⟨K, t, ι, hc, ht, hi, hd, perfect_of_network hn⟩

/-- The separable version of the network question fails. -/
theorem not_separable_network : ¬ TkachukSeparableCompactificationCpSigmaDiscreteNetwork := by
  intro h
  apply not_countable_network
  intro X t ht hX
  exact h X ht inferInstance

end TopologyByExample.OpenProblems.Resolved.CompactificationTests
