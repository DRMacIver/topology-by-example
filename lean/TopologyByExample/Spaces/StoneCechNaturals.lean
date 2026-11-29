/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Sequences

/-!
# The Stone–Čech compactification of the natural numbers

The space of ultrafilters on `ℕ` (`Ultrafilter ℕ`, with the topology whose basic open sets are
the sets `{u | A ∈ u}`) is the Stone–Čech compactification of the discrete space `ℕ`. Mathlib
shows that it is compact and Hausdorff, and that the principal ultrafilters are dense.

## Main statements

* `TopologyByExample.StoneCechNaturals.separableSpace`: the space is separable;
* `TopologyByExample.StoneCechNaturals.not_seqCompactSpace`: the sequence of principal
  ultrafilters `pure n` has no convergent subsequence, so the space is not sequentially compact;
* `TopologyByExample.StoneCechNaturals.existsUnique_continuous_comp_pure_eq`: the universal
  property: every map from `ℕ` to a compact Hausdorff space extends uniquely to a continuous map
  on the space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StoneCechNaturals

/-- The principal ultrafilters form a countable dense set. -/
theorem separableSpace : SeparableSpace (Ultrafilter ℕ) :=
  denseRange_pure.separableSpace continuous_of_discreteTopology

/-- The space of ultrafilters on `ℕ` is not sequentially compact: if `pure (φ n)` converged to
`p` along a strictly increasing `φ`, then the clopen set given by `{φ (2 k)}` or by its complement
would be a neighbourhood of `p` that the subsequence keeps leaving. -/
theorem not_seqCompactSpace : ¬SeqCompactSpace (Ultrafilter ℕ) := by
  intro h
  obtain ⟨p, -, φ, hφ, hp⟩ :=
    h.isSeqCompact_univ (x := fun n ↦ (pure n : Ultrafilter ℕ)) fun _ ↦ mem_univ _
  let A : Set ℕ := range fun k ↦ φ (2 * k)
  by_cases hA : A ∈ p
  · obtain ⟨N, hN⟩ := eventually_atTop.1 (hp.eventually ((ultrafilter_isOpen_basic A).mem_nhds hA))
    obtain ⟨k, hk⟩ : φ (2 * N + 1) ∈ A := by simpa using hN (2 * N + 1) (by omega)
    have := hφ.injective hk
    omega
  · have hAc : Aᶜ ∈ p := Ultrafilter.compl_mem_iff_notMem.2 hA
    obtain ⟨N, hN⟩ :=
      eventually_atTop.1 (hp.eventually ((ultrafilter_isOpen_basic Aᶜ).mem_nhds hAc))
    have h1 : φ (2 * N) ∉ A := by simpa using hN (2 * N) (by omega)
    exact h1 ⟨N, rfl⟩

/-- The universal property of the Stone–Čech compactification of `ℕ`: every map `f` from `ℕ` to a
compact Hausdorff space has exactly one continuous extension `g` to the space of ultrafilters,
in the sense that `g (pure n) = f n` for every `n`. -/
theorem existsUnique_continuous_comp_pure_eq {γ : Type*} [TopologicalSpace γ] [T2Space γ]
    [CompactSpace γ] (f : ℕ → γ) : ∃! g : Ultrafilter ℕ → γ, Continuous g ∧ g ∘ pure = f :=
  ⟨Ultrafilter.extend f, ⟨continuous_ultrafilter_extend f, ultrafilter_extend_extends f⟩,
    fun _ hg ↦ denseRange_pure.equalizer hg.1 (continuous_ultrafilter_extend f)
      (hg.2.trans (ultrafilter_extend_extends f).symm)⟩

end TopologyByExample.StoneCechNaturals
