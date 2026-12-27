/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceProfiles

/-!
# Concrete specializations of integer extensions

The discrete remainder automatically supplies the separating families.
Two different kinds of fan give the conditional examples at the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Cardinal TopologicalSpace Topology Cardinals Data.Space

variable {X : Type} [TopologicalSpace X] (M : Data X)

instance : Infinite M.Space :=
  Infinite.of_injective (added (M := M)) fun _ _ h ↦ added.inj h

instance : Nonempty M.Space := ⟨added 0⟩

theorem Data.discrete_clopen [DiscreteTopology X] :
    IsTopologicalBasis {U ∈ M.base | IsClosed U} :=
  IsTopologicalBasis.of_isOpen_of_subset (fun _ h ↦ M.basis.isOpen h.1) M.basis
    (fun _ h ↦ ⟨h, isClosed_discrete _⟩)

theorem Data.discrete_nested [DiscreteTopology X] : M.Nested Cuts := by
  intro x i hx
  refine ⟨fun _ ↦ i, fun _ ↦ ⟨hx, Subset.rfl⟩, fun _ _ _ ↦ ?_⟩
  exact (isClosed_discrete i.val).closure_eq.subset

theorem Data.not_first (h : ¬ FirstCountableTopology X) : ¬ FirstCountableTopology M.Space :=
  mt M.first_iff.mp h

theorem Data.not_weakly_local (h : ¬ WeaklyLocallyCompactSpace X) :
    ¬ WeaklyLocallyCompactSpace M.Space :=
  mt M.weakly_locally_compact_iff.mp h

theorem Data.not_lindelof (h : ¬ LindelofSpace X) : ¬ LindelofSpace M.Space :=
  mt M.lindelof_iff.mp h

theorem not_lindelof_large (h : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ℵ₁ ≤ #D) :
    ¬ LindelofSpace X := by
  intro hl
  obtain ⟨D, hd, hi, hs⟩ := h
  exact aleph0_lt_aleph_one.not_ge
    (hs.trans (hd.isLindelof.countable_of_isDiscrete hi).le_aleph0)

theorem weight_c_of_first (h : weight X ≤ ℵ₁) : WeightAtMostContinuum X :=
  ⟨(weight_le_iff aleph0_le_continuum).mp (h.trans aleph_one_le_continuum)⟩

theorem discrete_gdelta : GDeltaSpace Atoms :=
  ⟨fun S _ ↦ (isOpen_discrete S).isGδ⟩

theorem split_local : LocallyCompactSpace Split :=
  SplitSequences.Data.cantor_local mk_real.le

theorem split_not_submetrizable : ¬ SubmetrizableSpace Split :=
  SplitSequences.Data.compactReal.not_submetrizable

theorem split_discrete : ∃ D : Set Split, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D :=
  SplitSequences.Data.compactReal.large_discrete

theorem transversal_discrete :
    ∃ D : Set Transversal, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D :=
  (TransversalFans.Data.allCountable ℝ).large_discrete

theorem transversal_moore : Develop.Moore Transversal :=
  (TransversalFans.Data.allCountable ℝ).moore

theorem transversal_scattered : ScatteredSpace Transversal :=
  (TransversalFans.Data.allCountable ℝ).scattered

theorem Data.reflection :
    (FirstCountableTopology M.Space ↔ FirstCountableTopology X) ∧
    (SecondCountableTopology M.Space ↔ SecondCountableTopology X) ∧
    (WeaklyLocallyCompactSpace M.Space ↔ WeaklyLocallyCompactSpace X) ∧
    (LocallyCompactSpace M.Space ↔ LocallyCompactSpace X) ∧
    (LindelofSpace M.Space ↔ LindelofSpace X) ∧
    (SigmaCompactSpace M.Space ↔ SigmaCompactSpace X) ∧
    (GDeltaSpace M.Space ↔ GDeltaSpace X) ∧
    (ScatteredSpace M.Space ↔ ScatteredSpace X) :=
  ⟨M.first_iff, M.second_iff, M.weakly_locally_compact_iff, M.locally_compact_iff,
    M.lindelof_iff, M.sigma_compact_iff, M.gdelta_space_iff, M.scattered_iff⟩

/-- Under CH no extra covering or separation condition is needed on the Moore space. -/
theorem ch_embedding (hc : continuum.{0} = ℵ₁) {X : Type} [TopologicalSpace X]
    [Develop.Moore X] [h : WeightAtMostContinuum X] :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      Develop.Moore Y ∧ SeparableSpace Y ∧ IsClosedEmbedding e := by
  obtain ⟨B, hb, hs⟩ := h.out
  exact moore_extension inferInstance hb (hs.trans_eq hc)

theorem Data.discrete_obstruction (hc : continuum.{0} = ℵ₁)
    (h : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ℵ₁ ≤ #D) :
    ¬ NormalSpace M.Space ∧ ¬ CountablyParacompactSpace M.Space :=
  ⟨M.not_normal (normality_obstruction hc h),
    M.not_countably_paracompact (normality_obstruction hc h)⟩

end TopologyByExample.MooreTraces
