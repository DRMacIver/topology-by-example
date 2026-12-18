/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBounds
import TopologyByExample.Spaces.LeafBundle002
import TopologyByExample.Spaces.OrbitPairs
import TopologyByExample.Spaces.SorgenfreyPlane
import TopologyByExample.Spaces.TinyBundle004
import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.DiscreteKernels
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.TinyBundle017
import TopologyByExample.Theorems.TinyBundle060
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Six minimal forbidden patterns

For each of three triples and three quadruples, deleting any one requirement
leaves a pattern realised by a topological space. All indices are zero-based.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.IndependentProjection

/-- A predicate on profiles is satisfied by the profile of some space. -/
@[expose] def Possible (f : (Fin 32 → Prop) → Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), f (property X)

/-- The three requirements are inconsistent and every pair is realised. -/
@[expose] def SharpTriple (a b c : (Fin 32 → Prop) → Prop) : Prop :=
  ¬ Possible (fun p ↦ a p ∧ b p ∧ c p) ∧
    Possible (fun p ↦ b p ∧ c p) ∧ Possible (fun p ↦ a p ∧ c p) ∧ Possible (fun p ↦ a p ∧ b p)

/-- The four requirements are inconsistent and every triple is realised. -/
@[expose] def SharpQuadruple (a b c d : (Fin 32 → Prop) → Prop) : Prop :=
  ¬ Possible (fun p ↦ a p ∧ b p ∧ c p ∧ d p) ∧
    Possible (fun p ↦ b p ∧ c p ∧ d p) ∧ Possible (fun p ↦ a p ∧ c p ∧ d p) ∧
    Possible (fun p ↦ a p ∧ b p ∧ d p) ∧ Possible (fun p ↦ a p ∧ b p ∧ c p)

/-- The Sorgenfrey plane, the discrete real line and the empty space witness the
three deletions from the extent obstruction. -/
theorem sharp_smallExtent : SharpTriple (· 0) (· 15) (· 25) := by
  let : TopologicalSpace Empty := ⊥
  refine ⟨?_, ?_, ⟨Empty, inferInstance, collectionwiseNormalSpace_of_paracompactSpace,
    WeaklyLindelofSpace.of_lindelof⟩, ⟨WithDiscreteTopology ℝ, inferInstance, ?_,
    SizeTwoGapResolutions.discreteReals_closedDiscreteContinuum⟩⟩
  · rintro ⟨X, t, h, d, w⟩
    exact (restrictions X).smallExtent h d w
  · obtain ⟨s, hc, hd⟩ := exists_countable_dense (ℝₗ × ℝₗ)
    exact ⟨ℝₗ × ℝₗ, inferInstance, SorgenfreyLine.exists_closed_discrete_continuum_le_prod,
      WeaklyLindelofSpace.of_dense hd hc.isLindelof⟩
  · exact ⟨fun S _ hd ↦ ⟨Subtype.val, fun _ ↦ isOpen_discrete _, fun _ ↦ Subset.rfl,
      hd.pairwiseDisjoint⟩⟩

-- Rows of distinct finite sizes yield infinitely many orbits despite strong
-- local homogeneity. The space with an attached cylinder supplies the other
-- deletion involving infinitely many orbits.
private theorem sharp_orbits (i : Fin 32) (hi : i = 12 ∨ i = 29) :
    SharpTriple (· i) (· 17) (fun p ↦ ¬ p 23) := by
  let : TopologicalSpace Empty := ⊥
  have := OrbitArray.partition
  refine ⟨?_, ⟨OrbitArray.Point false, inferInstance, PartitionTopologySpace.stronglyLocal,
    OrbitArray.infinite_orbits⟩, ⟨Wild.WTube, inferInstance, ?_, Wild.WTube.orbits⟩,
    ⟨Empty, inferInstance, ?_, HomeoGroups.discrete_slh⟩⟩
  · rintro ⟨X, t, h, s, n⟩
    rcases hi with rfl | rfl
    · exact n ((restrictions X).eulerOrbits h s)
    · exact n ((restrictions X).homologyOrbits s h)
  · rcases hi with rfl | rfl
    · exact Wild.WTube.euler
    have := Wild.WTube.cw
    have := Wild.WTube.compact
    exact CWComplexes.cw_compact_finitelyGeneratedHomology
  · rcases hi with rfl | rfl
    · refine CWComplexes.subsingleton_not_contractible_eulerCharacteristicZero fun h ↦ ?_
      exact isEmptyElim (Classical.arbitrary Empty)
    exact CWComplexes.subsingleton_finitelyGeneratedHomology

/-- Vanishing Euler characteristic, strong local homogeneity and infinitely many orbits. -/
theorem sharp_eulerOrbits : SharpTriple (· 12) (· 17) (fun p ↦ ¬ p 23) :=
  sharp_orbits 12 (.inl rfl)

/-- Finitely generated homology, strong local homogeneity and infinitely many orbits. -/
theorem sharp_homologyOrbits : SharpTriple (· 29) (· 17) (fun p ↦ ¬ p 23) :=
  sharp_orbits 29 (.inr rfl)

private theorem cocountable_kernel : VanDouwenDSpace (CocountableTopology ℝ) := by
  intro N hn
  let p := Classical.arbitrary (CocountableTopology ℝ)
  let D := insert p (N p)ᶜ
  have hc : D.Countable :=
    (CocountableTopology.isOpen_iff.mp (hn p).2 ⟨p, (hn p).1⟩).insert p
  refine ⟨D, CocountableTopology.isClosed_iff.mpr (.inr hc), ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · rw [isDiscrete_iff_forall_mem_exists_isOpen]
    intro x hx
    have hs := CocountableTopology.isClosed_iff.mpr (.inr (hc.mono (sdiff_subset (t := {x}))))
    refine ⟨_, hs.isOpen_compl, ?_⟩
    ext y
    simp only [mem_inter_iff, mem_compl_iff, mem_sdiff, mem_singleton_iff]
    grind
  · by_cases h : x ∈ N p
    · exact mem_iUnion₂.mpr ⟨p, mem_insert _ _, h⟩
    exact mem_iUnion₂.mpr ⟨x, Or.inr h, (hn x).1⟩

private theorem cover_answer (i : Fin 32) (hi : i = 0 ∨ i = 9 ∨ i = 26)
    (X : Type) [TopologicalSpace X] [Finite X] [CompletelyNormalSpace X] : property X i := by
  have : CountableSpread X := ⟨fun s _ ↦ to_countable s⟩
  rcases hi with rfl | rfl | rfl
  · exact collectionwiseNormal_of_countableSpread
  · exact shrinking_of_normal_paracompact
  · exact (inferInstance : CompletelyNormalSpace X)

private theorem sierpinski_chain : HereditarilyConnectedSpace Prop := by
  apply hereditarilyConnectedSpace_iff_isChain_isOpen.mpr
  intro U hu V hv _
  by_contra h
  simp only [not_or, not_subset] at h
  obtain ⟨⟨p, hp, hp'⟩, ⟨q, hq, hq'⟩⟩ := h
  have hpt := (Sierpinski.true_specializes p).mem_open hu hp
  have hqt := (Sierpinski.true_specializes q).mem_open hv hq
  rcases Classical.propComplete p with rfl | rfl
  · exact hp' hqt
  rcases Classical.propComplete q with rfl | rfl
  · exact hq' hpt
  exact hq' hp

-- In each case omit the covering property, closed-retract failure, the D
-- property or local homogeneity, respectively.
private theorem sharp_retracts (i : Fin 32) (hi : i = 0 ∨ i = 9 ∨ i = 26) :
    SharpQuadruple (· i) (fun p ↦ ¬ p 4) (· 6) (· 17) := by
  let : TopologicalSpace Empty := ⊥
  refine ⟨?_, ⟨CocountableTopology ℝ, inferInstance, CocountableTopology.not_closedRetracts,
    cocountable_kernel, HomeoGroups.cocountableReal_slh⟩,
    ⟨Empty, inferInstance, cover_answer i hi Empty, VanDouwenDSpace.of_compact_t0,
      HomeoGroups.discrete_slh⟩, ?_, ?_⟩
  · rintro ⟨X, t, a, n, d, s⟩
    rcases hi with rfl | rfl | rfl
    · exact n ((restrictions X).collectionwiseRetracts a d s)
    · exact n ((restrictions X).shrinkingRetracts d a s)
    · exact n ((restrictions X).completelyNormalRetracts d s a)
  · let Y := WithTopology Bool ⊤
    refine ⟨Y, inferInstance, cover_answer i hi Y, fun h ↦ ?_,
      indiscrete_stronglyLocallyHomogeneous⟩
    have := @t1_of_closedRetracts Y _ h
    exact IndiscreteTopology.not_t0Space (X := Y) inferInstance
  · have := sierpinski_chain
    exact ⟨Prop, inferInstance, cover_answer i hi Prop,
      fun h ↦ Sierpinski.not_t1Space (@t1_of_closedRetracts Prop _ h),
      VanDouwenDSpace.of_compact_t0⟩

/-- The collectionwise normality obstruction to a nonclosed retract is minimal. -/
theorem sharp_collectionwiseRetracts : SharpQuadruple (· 0) (fun p ↦ ¬ p 4) (· 6) (· 17) :=
  sharp_retracts 0 (.inl rfl)

/-- The shrinking obstruction to a nonclosed retract is minimal. -/
theorem sharp_shrinkingRetracts : SharpQuadruple (· 9) (fun p ↦ ¬ p 4) (· 6) (· 17) :=
  sharp_retracts 9 (.inr (.inl rfl))

/-- The complete normality obstruction to a nonclosed retract is minimal. -/
theorem sharp_completelyNormalRetracts : SharpQuadruple (· 26) (fun p ↦ ¬ p 4) (· 6) (· 17) :=
  sharp_retracts 26 (.inr (.inr rfl))

end TopologyByExample.IndependentProjection
