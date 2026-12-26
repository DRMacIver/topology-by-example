/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PinchedCylinders
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.StripDimension
import TopologyByExample.Theorems.TinyBundle041

/-!
# Dimension of a pinched cylinder

Separate the two sets of representatives of the nontrivial pinches by disjoint
open sets. The two complements give a closed cover on each piece of which
the quotient map is an embedding. The countable sum theorem bounds the
dimension of the quotient by that of the product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.PinchedCylinder

variable {X : Type*} [TopologicalSpace X] [T1Space X] (d : ℕ → X)

private theorem closed_ends (e : ℕ → X) (he : ∀ n, (e n, (n : ℝ)) ∈ pair d n) :
    IsClosed (⋃ n : ℕ, {p : X × ℝ | p = (e n, (n : ℝ)) ∧ d n ≠ d (n + 1)}) := by
  have h (n : ℕ) : {p : X × ℝ | p = (e n, (n : ℝ)) ∧ d n ≠ d (n + 1)} ⊆ pair d n :=
    fun p hp ↦ hp.1.symm ▸ he n
  apply ((locallyFinite_pair d).subset h).isClosed_iUnion
  intro n
  apply Set.Finite.isClosed
  exact (finite_singleton (e n, (n : ℝ))).subset fun _ hp ↦ hp.1

variable [NormalSpace X] [CountablyParacompactSpace X]

/-- Two closed pieces suffice to cover the cylinder so that the projection embeds each. -/
theorem closed_cover :
    ∃ F : ℕ → Set (X × ℝ), (⋃ i, F i) = univ ∧ (∀ i, IsClosed (F i)) ∧
      ∀ i, IsClosedEmbedding (fun p : F i ↦ mk d p.val) := by
  have : NormalSpace (X × ℝ) := normalSpace_prod_real_of_countablyParacompactSpace
  have hA := closed_ends d d fun _ ↦ .inl rfl
  have hB := closed_ends d (fun n ↦ d (n + 1)) fun _ ↦ .inr rfl
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := normal_separation hA hB (by
    apply disjoint_left.mpr
    intro z hz hz'
    obtain ⟨n, rfl, hn⟩ := mem_iUnion.mp hz
    obtain ⟨m, hm, _⟩ := mem_iUnion.mp hz'
    have he : n = m := Nat.cast_injective (R := ℝ) (congrArg Prod.snd hm)
    subst m
    exact hn (congrArg Prod.fst hm))
  let F : ℕ → Set (X × ℝ) := fun i ↦ if i = 0 then Uᶜ else Vᶜ
  have hF (i : ℕ) : IsClosed (F i) := by
    unfold F
    split
    · exact hu.isClosed_compl
    exact hv.isClosed_compl
  have sep (i n : ℕ) (h : d n ≠ d (n + 1)) :
      (d n, (n : ℝ)) ∉ F i ∨ (d (n + 1), (n : ℝ)) ∉ F i := by
    unfold F
    split
    · exact .inl fun hh ↦ hh (ha (mem_iUnion.mpr ⟨n, rfl, h⟩))
    exact .inr fun hh ↦ hh (hb (mem_iUnion.mpr ⟨n, rfl, h⟩))
  refine ⟨F, eq_univ_of_forall fun p ↦ mem_iUnion.mpr ?_, hF, fun i ↦ ?_⟩
  · by_cases hp : p ∈ U
    · exact ⟨1, by simpa [F] using disjoint_left.mp hd hp⟩
    exact ⟨0, by simpa [F] using hp⟩
  refine .of_continuous_injective_isClosedMap
    ((continuous_mk d).comp continuous_subtypeVal) ?_
    ((isClosedMap_mk d).comp (hF i).isClosedEmbedding_subtypeVal.isClosedMap)
  rintro ⟨p, hp⟩ ⟨q, hq⟩ he
  apply Subtype.ext
  change p = q
  rcases (mk_eq_mk d).mp he with h | ⟨n, h1, h2⟩
  · exact h
  change p = (d n, (n : ℝ)) ∨ p = (d (n + 1), (n : ℝ)) at h1
  change q = (d n, (n : ℝ)) ∨ q = (d (n + 1), (n : ℝ)) at h2
  rcases h1 with rfl | rfl <;> rcases h2 with rfl | rfl
  · rfl
  · by_cases e : d n = d (n + 1)
    · rw [e]
    exact ((sep i n e).elim (fun h ↦ h hp) (fun h ↦ h hq)).elim
  · by_cases e : d n = d (n + 1)
    · rw [e]
    exact ((sep i n e).elim (fun h ↦ h hq) (fun h ↦ h hp)).elim
  rfl

/-- Pinching does not raise the covering dimension of a normal cylinder. -/
theorem coveringDimLe {n : ℕ} (h : CoveringDimLe (X × ℝ) n) : CoveringDimLe (Space d) n := by
  obtain ⟨F, hF, hc, he⟩ := closed_cover d
  have := normalSpace d
  apply PolishSpaces.coveringDimLe_of_iUnion_isClosed
    (fun i ↦ range (fun p : F i ↦ mk d p.val)) (fun i ↦ (he i).isClosed_range)
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨p, rfl⟩ := surjective_mk d y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hF.symm ▸ mem_univ p : p ∈ ⋃ i, F i)
    exact mem_iUnion.mpr ⟨i, ⟨p, hi⟩, rfl⟩
  intro i
  exact PolishSpaces.coveringDimLe_range (he i).isEmbedding
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding (hc i).isClosedEmbedding_subtypeVal h)

/-- A zero-dimensional second countable base gives covering dimension at most one. -/
theorem dimAtMostOne [ZeroDimensionalSpace X] [SecondCountableTopology X] :
    DimAtMostOneSpace (Space d) := by
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  have : MetrizableSpace X := inferInstance
  exact ⟨coveringDimLe d PolishSpaces.dimAtMostOne_prod_realEmbedding.out⟩

/-- A countable-dimensional base gives a countable-dimensional quotient. -/
theorem countableDimensional [CountableDimensionalSpace X] :
    CountableDimensionalSpace (Space d) := by
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  have : CountableDimensionalSpace ℝ := PolishSpaces.embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (X × ℝ) := PolishSpaces.prod_countableDimensional
  obtain ⟨F, hF, _, he⟩ := closed_cover d
  have h (i : ℕ) : CountableDimensionalSpace (F i) :=
    PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal
  choose Z hZ hz using fun i ↦ (h i).out
  let A (i j : ℕ) := (fun p : F i ↦ mk d p.val) '' Z i j
  refine ⟨fun k ↦ A (Nat.unpair k).1 (Nat.unpair k).2, eq_univ_of_forall fun y ↦ ?_, ?_⟩
  · obtain ⟨p, rfl⟩ := surjective_mk d y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hF.symm ▸ mem_univ p : p ∈ ⋃ i, F i)
    obtain ⟨j, hj⟩ := mem_iUnion.mp ((hZ i).symm ▸ mem_univ (⟨p, hi⟩ : F i) :
      (⟨p, hi⟩ : F i) ∈ ⋃ j, Z i j)
    exact mem_iUnion.mpr ⟨Nat.pair i j, by
      rw [Nat.unpair_pair]
      exact ⟨⟨p, hi⟩, hj, rfl⟩⟩
  intro k
  have := hz (Nat.unpair k).1 (Nat.unpair k).2
  exact PolishSpaces.zeroDimensionalSpace_image_of_isEmbedding (he _).isEmbedding

end TopologyByExample.PinchedCylinder
