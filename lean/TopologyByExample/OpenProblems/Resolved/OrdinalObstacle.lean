/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Topology.Sequences

/-!
# An obstruction to condensation onto first-countable ordinal subspaces

For an injection into a well-order, the points attaining the minimum
on their own final segment are cofinal. At a point of uncountable
cofinality where these points accumulate from below, the image cannot
be first-countable.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OrdinalTests

/-- If every unbounded set accumulates from below at a point of uncountable
cofinality, then a continuous injection into a first-countable subspace
of an ordinal is impossible. -/
public theorem impossible {K : Type} [LinearOrder K] [NoMaxOrder K] [TopologicalSpace K]
    (ho : ∀ x : K, IsOpen (Set.Ioi x))
    (h : ∀ A : Set K, (∀ a : K, ∃ b ∈ A, a < b) →
      ∃ d : K, d ∈ closure (A ∩ Iio d) ∧
        ∀ C : Set K, C.Countable → C ⊆ Iio d → ∃ b < d, ∀ c ∈ C, c < b) :
    ¬ ∃ (Z : Type) (_ : TopologicalSpace Z) (g : K → Z),
      QagtPartQ3.IsSubspaceOfOrdinal Z ∧ FirstCountableTopology Z ∧
      Continuous g ∧ Function.Bijective g := by
  rintro ⟨Z, t, g, ⟨α, o, wf, u, e, ord, he⟩, hZ, hg, hi⟩
  let f := e ∘ g
  have hinj : Function.Injective f := he.injective.comp hi.1
  let A := {a : K | ∀ y : K, a < y → f a < f y}
  have hA (x : K) : ∃ a ∈ A, x < a := by
    let S := f '' Ioi x
    have hS : S.Nonempty := by
      obtain ⟨y, hy⟩ := exists_gt x
      exact ⟨f y, y, hy, rfl⟩
    obtain ⟨a, ha, heq⟩ := wellFounded_lt.min_mem S hS
    refine ⟨a, fun y hy ↦ ?_, ha⟩
    have hm : f a ≤ f y := by
      rw [heq]
      exact not_lt.mp (wellFounded_lt.not_lt_min S ⟨y, lt_trans ha hy, rfl⟩)
    exact lt_of_le_of_ne hm (hinj.ne hy.ne)
  obtain ⟨d, hd, hb⟩ := h A hA
  obtain ⟨z, hz, ht⟩ := mem_closure_iff_seq_limit.mp (mem_closure_image hg.continuousAt hd)
  choose c hc heq using hz
  obtain ⟨b, hbd, hb'⟩ := hb (range c) (countable_range c)
    (by rintro _ ⟨n, rfl⟩; exact (hc n).2)
  obtain ⟨a, h₁, h₂⟩ := mem_closure_iff.mp hd (Ioi b) (ho b) hbd
  have ha : g d ∈ e ⁻¹' Ioi (f a) := h₂.1 d h₂.2
  have hv : IsOpen (e ⁻¹' Ioi (f a)) := isOpen_Ioi.preimage he.continuous
  obtain ⟨n, hn⟩ := (ht.eventually (hv.mem_nhds ha)).exists
  rw [← heq n] at hn
  exact ((hc n).1 a (lt_trans (hb' (c n) (mem_range_self n)) h₁)).not_gt hn

end TopologyByExample.OpenProblems.Resolved.OrdinalTests
