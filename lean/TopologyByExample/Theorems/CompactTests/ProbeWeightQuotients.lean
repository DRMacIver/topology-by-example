/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactTests.ProbeWeightSpectrum

/-!
# Least probe weights of compact Hausdorff quotients

Closed quotient maps between compact Hausdorff spaces can change the minimum in
either direction across the entire interval from countable weight to continuum
weight. In fact every minimum of a Hausdorff target occurs on a common quotient
of βℕ and the product of βℕ with a convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.CondensedTopology.Weight

universe u

/-- Extending a dense sequence in a compact Hausdorff target gives a quotient
of βℕ, even when the target lives in a larger universe. -/
theorem isQuotientMap_extend {K : Type u} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : ℕ → K} (hf : DenseRange f) : IsQuotientMap (Ultrafilter.extend f) := by
  refine .of_surjective_continuous ?_ (continuous_ultrafilter_extend f)
  have hs : range f ⊆ range (Ultrafilter.extend f) := by
    rintro _ ⟨n, rfl⟩
    exact ⟨pure n, ultrafilter_extend_pure f n⟩
  exact fun x ↦ closure_minimal hs (isCompact_range (continuous_ultrafilter_extend f)).isClosed
    (hf x)

/-- The convergent sequence is itself a countable-weight probe. -/
theorem hasProbeAtMost_onePoint_nat : HasProbeAtMost (OnePoint ℕ) ℵ₀ :=
  hasProbeAtMost_aleph0_iff.mpr ⟨OnePoint.some, OnePoint.infty, OnePoint.coe_injective,
    (OnePoint.continuous_iff_from_nat id).mp continuous_id⟩

/-- A compact Hausdorff quotient can decrease the minimum from the continuum
to countable weight. The quotient restricts to the identity on the dense naturals. -/
theorem quotient_decreases_leastWeight :
    ∃ q : Ultrafilter ℕ → OnePoint ℕ, IsQuotientMap q ∧
      (∀ n : ℕ, q (pure n) = OnePoint.some n) ∧
      ∃ h : HasProbe (OnePoint ℕ), leastWeight h = ℵ₀ ∧ leastWeight hasProbe_betaNat = 𝔠 := by
  have h : HasProbe (OnePoint ℕ) := ⟨_, hasProbeAtMost_onePoint_nat⟩
  exact ⟨_, isQuotientMap_extend OnePoint.denseRange_coe, ultrafilter_extend_pure _, h,
    (leastWeight_eq_aleph0_iff h).mpr (hasProbeAtMost_aleph0_iff.mp hasProbeAtMost_onePoint_nat),
    leastWeight_betaNat⟩

/-- Even the projection of a compact Hausdorff product can increase the minimum
from countable weight to the continuum. -/
theorem quotient_increases_leastWeight :
    IsQuotientMap (Prod.fst : Ultrafilter ℕ × OnePoint ℕ → Ultrafilter ℕ) ∧
      ∃ h : HasProbe (Ultrafilter ℕ × OnePoint ℕ),
        leastWeight h = ℵ₀ ∧ leastWeight hasProbe_betaNat = 𝔠 := by
  have hw : HasProbeAtMost (Ultrafilter ℕ × OnePoint ℕ) ℵ₀ :=
    hasProbeAtMost_prod_iff.mpr (.inr hasProbeAtMost_onePoint_nat)
  have h : HasProbe (Ultrafilter ℕ × OnePoint ℕ) := ⟨_, hw⟩
  exact ⟨isQuotientMap_fst, h, (leastWeight_eq_aleph0_iff h).mpr
    (hasProbeAtMost_aleph0_iff.mp hw), leastWeight_betaNat⟩

/-- Every minimum of a Hausdorff space occurs on a common compact Hausdorff
quotient of the preceding two domains. -/
theorem exists_leastWeight_iff_quotient {κ : Cardinal.{u}} :
    (∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : T2Space Y) (h : HasProbe Y),
      leastWeight h = κ) ↔
    ∃ (K : Type u) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : T2Space K)
      (h : HasProbe K), leastWeight h = κ ∧
      (∃ f : Ultrafilter ℕ → K, IsQuotientMap f) ∧
      ∃ g : Ultrafilter ℕ × OnePoint ℕ → K, IsQuotientMap g := by
  constructor
  · intro h
    obtain ⟨K, _, _, _, ⟨a, he, hd⟩, hw, hs⟩ := exists_leastWeight_iff.mp h
    have : Infinite K := Infinite.of_injective a he.injective
    have hp : HasProbe K := ⟨_, hasProbeAtMost_weight _⟩
    have hq := isQuotientMap_extend hd
    exact ⟨K, inferInstance, inferInstance, inferInstance, hp,
      ((leastWeight_eq_weight_iff hp).mpr hs).trans hw, ⟨_, hq⟩, ⟨_, hq.comp isQuotientMap_fst⟩⟩
  · rintro ⟨K, _, _, _, h, hw, -⟩
    exact ⟨K, inferInstance, inferInstance, h, hw⟩

end TopologyByExample.CondensedTopology.Weight
