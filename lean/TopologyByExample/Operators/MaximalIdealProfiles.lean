/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WidelyConnectedRefinements
import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Collected properties of refinements by maximal codense ideals

This module collects the results on refinements by maximal codense ideals in three statements: the
existence of the ideals, the transfer of properties to the refinement, and the connected subsets of
the refinement. It also computes the cardinalities of the separable and the metacompact refinement.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

universe u

open IdealRefinement (Codense)

variable {X : Type u} [TopologicalSpace X]

/-- Every codense ideal is contained in a maximal one, and maximal codense ideals contain the
nowhere dense sets. -/
theorem maximalCodenseIdeals :
    (∀ I : Order.Ideal (Set X), Codense I → ∃ M : Order.Ideal (Set X), I ≤ M ∧ IsMaxCodense M) ∧
      ∀ M : Order.Ideal (Set X), IsMaxCodense M → ∀ N : Set X, IsNowhereDense N → N ∈ M :=
  ⟨fun _ hI ↦ exists_isMaxCodense hI, fun _ hM _ hN ↦ hM.mem_of_isNowhereDense hN⟩

namespace LocalRefinement.IsLocal

variable {J : X → Order.Ideal (Set X)} {M : Order.Ideal (Set X)} {T : Set X}

/-- Properties that pass from a space to its refinement, and properties that follow from the
members of the ideal. -/
theorem properties [Nonempty X] (h : IsLocal J M T) :
    (PreconnectedSpace X → PreconnectedSpace (LocalRefinement J)) ∧
    (PseudocompactSpace (LocalRefinement J) ↔ PseudocompactSpace X) ∧
    ((∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable) → ∀ S : Set (Set (LocalRefinement J)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
        S.PairwiseDisjoint id → S.Countable) ∧
    ((∃ D : Set X, D.Countable ∧ Dᶜ ∈ M) → SeparableSpace (LocalRefinement J)) ∧
    ((∃ E ∈ M, Dense E) → ¬SemiregularSpace (LocalRefinement J)) ∧
    ((∃ E : ℕ → Set X, (∀ n, E n ∈ M) ∧ ⋃ n, E n = univ) →
      IsMeagre (univ : Set (LocalRefinement J))) :=
  ⟨fun _ ↦ h.preconnectedSpace,
    ⟨fun hp ↦ by_contra fun hX ↦ not_pseudocompactSpace hX hp, fun _ ↦ h.pseudocompactSpace⟩,
    h.countableChainCondition, fun ⟨_, hD, hDM⟩ ↦ h.separableSpace hD hDM,
    fun ⟨_, hE, hd⟩ ↦ h.not_semiregularSpace hE hd, fun ⟨_, hE, hc⟩ ↦ h.isMeagre_univ hE hc⟩

/-- If the connected subsets of a connected space are dense or nowhere dense, then the refinement
is widely connected and biconnected without a dispersion point. -/
theorem connected_properties [T1Space X] [PreconnectedSpace X] [Nontrivial X]
    [ConnectedDichotomySpace X] (h : IsLocal J M T) (hT : IsTotallyDisconnected T) :
    (∀ A : Set (LocalRefinement J), IsPreconnected A → ¬A.Subsingleton →
      Dense A ∧ (toBase '' A)ᶜ ∈ M) ∧
    BiconnectedSpace (LocalRefinement J) ∧ ¬HasDispersionPoint (LocalRefinement J) ∧
    ((∃ D : Set X, D.Countable ∧ Dᶜ ∈ M) → HasCountableDispersionSet (LocalRefinement J)) :=
  have hX := ConnectedDichotomySpace.isNowhereDense_or_dense (X := X)
  ⟨fun _ hA hn ↦ ⟨(h.widelyConnectedSpace hX hT).dense_of_preconnected _ hA hn,
      h.compl_mem_of_isPreconnected hX hT hA hn⟩,
    h.biconnectedSpace hX hT, h.not_hasDispersionPoint hX hT,
    fun ⟨_, hD, hDM⟩ ↦ h.hasCountableDispersionSet hX hT hD hDM⟩

end LocalRefinement.IsLocal

section Cardinality

variable (X) [T35Space X] [PreconnectedSpace X] [Nontrivial X]

/-- A connected Tychonoff space with two points has at least as many points as the continuum. -/
theorem continuum_le_mk_of_t35Space : 𝔠 ≤ #X :=
  mk_univ (α := X) ▸ continuum_le_mk_of_isOpen isOpen_univ univ_nonempty

/-- The separable refinement of a connected Tychonoff space with two points is not Lindelöf. -/
theorem SeparableRefinement.not_lindelofSpace_of_t35Space [SeparableSpace X] :
    ¬LindelofSpace (SeparableRefinement X) :=
  have : Uncountable X :=
    aleph0_lt_mk_iff.1 (aleph0_lt_continuum.trans_le (continuum_le_mk_of_t35Space X))
  SeparableRefinement.not_lindelofSpace

/-- The metacompact refinement has the power of the continuum. -/
theorem MetacompactRefinement.mk_eq [SecondCountableTopology X] :
    #(MetacompactRefinement X) = 𝔠 :=
  (mk_congr LocalRefinement.toBase).trans
    (cardinal_mk_le_continuum_of_secondCountable_t0.antisymm (continuum_le_mk_of_t35Space X))

end Cardinality

end TopologyByExample
