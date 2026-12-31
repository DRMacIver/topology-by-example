/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointBumps
public import TopologyByExample.Theorems.DiscreteCovers
import TopologyByExample.Theorems.QuotientPseudoNormal

/-!
# Closed-point bumps in σ-discrete pseudonormal spaces

A discrete subspace meets each class of indistinguishable points at most once.
Thus σ-discreteness makes the fibres of the Kolmogorov quotient countable,
so pseudonormality passes to the quotient. Normality and the bump functions
constructed there pull back to the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Each class of indistinguishable points in a σ-discrete space is countable. -/
theorem SigmaDiscreteSpace.countable_fibre [SigmaDiscreteSpace X] (x : X) :
    {y : X | Inseparable y x}.Countable := by
  obtain ⟨D, hd, hi⟩ := SigmaDiscreteSpace.out (X := X)
  have hs (n : ℕ) : (D n ∩ {y : X | Inseparable y x}).Subsingleton := by
    intro y hy z hz
    obtain ⟨U, ho, hu⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hi n) y hy.1
    have h : y ∈ U := (singleton_subset_iff.mp hu.ge).1
    have hzU := ((hy.2.trans hz.2.symm).mem_open_iff ho).mp h
    exact (show z = y from hu.le ⟨hzU, hz.1⟩).symm
  refine (countable_iUnion fun n ↦ (hs n).countable).mono fun y hy ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hd.symm ▸ mem_univ y : y ∈ ⋃ n, D n)
  exact mem_iUnion.mpr ⟨n, hn, hy⟩

namespace PseudonormalSpace

variable [PseudonormalSpace X] [SigmaDiscreteSpace X]

/-- Pseudonormality passes to the Kolmogorov quotient of a σ-discrete space. -/
theorem quotient_of_sigmaDiscrete : PseudonormalSpace (SeparationQuotient X) :=
  KolmogorovQuotient.pseudonormal_of_countable_fibres SigmaDiscreteSpace.countable_fibre

/-- A compact σ-discrete pseudonormal space is normal. -/
theorem normal_of_compact_sigmaDiscrete [CompactSpace X] : NormalSpace X := by
  have := quotient_of_sigmaDiscrete (X := X)
  exact KolmogorovQuotient.normalSpace_iff.mp normal_of_compact_t0

/-- A closed point with a compact closed neighbourhood admits a nonnegative
bump inside each open neighbourhood in a σ-discrete pseudonormal space. -/
theorem bump_of_compact_closed_nhds_sigmaDiscrete {x : X} (hx : IsClosed ({x} : Set X))
    {K : Set X} (hc : IsCompact K) (hk : IsClosed K) (hn : K ∈ 𝓝 x)
    {U : Set X} (ho : IsOpen U) (hu : x ∈ U) :
    ∃ f : C(X, ℝ), (∀ y, 0 ≤ f y) ∧ Function.support f ⊆ U ∧ f x = 1 := by
  have := quotient_of_sigmaDiscrete (X := X)
  let q : X → SeparationQuotient X := SeparationQuotient.mk
  have hx' : IsClosed ({q x} : Set (SeparationQuotient X)) := by
    simpa only [image_singleton] using isClosedMap_mk _ hx
  obtain ⟨g, hg, hs, he⟩ := bump_of_compact_closed_nhds hx' (hc.image continuous_mk)
    (isClosedMap_mk _ hk) (isOpenMap_mk.image_mem_nhds hn) (isOpenMap_mk _ ho)
    (mem_image_of_mem q hu)
  refine ⟨⟨g ∘ q, g.continuous.comp continuous_mk⟩, fun y ↦ hg (q y), ?_, he⟩
  exact fun y hy ↦ (preimage_image_mk_open ho).le (hs (show q y ∈ Function.support g from hy))

end PseudonormalSpace

end TopologyByExample
