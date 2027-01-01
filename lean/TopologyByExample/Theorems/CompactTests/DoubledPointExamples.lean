/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Theorems.CompactTests.DoubledPoint

/-!
# Coincidence sets at a doubled limit and a doubled ultrafilter

The two examples differ over sequential domains. At the doubled limit of a convergent
sequence the sequence itself detects the failure of closedness. At the doubled ultrafilter
every coincidence set is sequentially closed, even though the two sheets agree on a proper
dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Filter Set Topology
open scoped OnePoint

universe u v w

namespace TopologyByExample.CondensedTopology.Charts

/-- The natural numbers witness failure of sequential closedness for the equalizer of
the sheets at infinity in the one-point compactification of the naturals. -/
theorem not_isSeqClosed_doubledLimit :
    ¬IsSeqClosed {x | sheet (∞ : OnePoint ℕ) false x = sheet ∞ true x} := by
  intro hc
  have ht : Tendsto (@OnePoint.some ℕ) atTop (𝓝 ∞) := by
    rw [← Nat.cofinite_eq_atTop, ← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
    exact OnePoint.tendsto_coe_infty
  have he := hc (fun n ↦ WithOrigins.mk_eq_mk_of_ne (OnePoint.coe_ne_infty n) false true) ht
  exact Bool.false_ne_true (WithOrigins.origin_injective he)

/-- Any two continuous maps into the doubled ultrafilter have sequentially closed equalizer. -/
theorem isSeqClosed_doubleUltrafilter {S : Type u} [TopologicalSpace S]
    (f g : C(S, DoubleUltrafilter.Space)) : IsSeqClosed {x | f x = g x} := by
  intro a x ha hax
  have he := DoubleUltrafilter.sequentiallyDiscreteSpace.eventually_eq_of_tendsto
  obtain ⟨n, hf, hg⟩ := ((he _ _ ((f.continuous.tendsto _).comp hax)).and
    (he _ _ ((g.continuous.tendsto _).comp hax))).exists
  exact hf.symm.trans ((show f (a n) = g (a n) from ha n).trans hg)

/-- Sequential domains cannot detect a nonclosed equalizer in the doubled ultrafilter. -/
theorem isClosed_doubleUltrafilter_of_sequentialSpace {S : Type u} [TopologicalSpace S]
    [SequentialSpace S] (f g : C(S, DoubleUltrafilter.Space)) : IsClosed {x | f x = g x} :=
  (isSeqClosed_doubleUltrafilter f g).isClosed

/-- The compact Hausdorff domain of the two sheets detects a nonclosed equalizer. -/
theorem not_isClosed_doubleUltrafilter :
    ¬IsClosed {x | sheet DoubleUltrafilter.point false x =
      sheet DoubleUltrafilter.point true x} := by
  have : (𝓝[≠] DoubleUltrafilter.point).NeBot := by
    apply mem_closure_iff_nhdsWithin_neBot.mp
    refine closure_mono ?_ (denseRange_pure DoubleUltrafilter.point)
    exact fun _ hx he ↦ DoubleUltrafilter.point_notMem_range_pure (he ▸ hx)
  exact not_isClosed_equalizer Bool.false_ne_true

/-- In a Hausdorff target the union of the images gives a common compact Hausdorff
subspace through which both probes factor. -/
theorem exists_common_factor_of_t2Space {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    [CompactSpace X] [CompactSpace Y] [T2Space Z] (f : C(X, Z)) (g : C(Y, Z)) :
    ∃ U : Set Z, CompactSpace U ∧ T2Space U ∧
      ∃ (a : C(X, U)) (b : C(Y, U)), (ContinuousMap.subtypeVal U).comp a = f ∧
        (ContinuousMap.subtypeVal U).comp b = g := by
  refine ⟨range f ∪ range g, isCompact_iff_compactSpace.mp ?_, inferInstance, ?_⟩
  · exact (isCompact_range f.continuous).union (isCompact_range g.continuous)
  · exact ⟨⟨fun x ↦ ⟨f x, Or.inl (mem_range_self x)⟩, f.continuous.subtype_mk _⟩,
      ⟨fun y ↦ ⟨g y, Or.inr (mem_range_self y)⟩, g.continuous.subtype_mk _⟩, rfl, rfl⟩

end TopologyByExample.CondensedTopology.Charts
