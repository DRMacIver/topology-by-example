/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.CountableSpectrum
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.CompactComponentSums
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.IsolatedComponent
public import TopologyByExample.Theorems.SparseTwin037
public import TopologyByExample.Theorems.TriageBatch9Theorems

/-!
# Separating open orbits by sums with compact components

A noncompact uniquely homogeneous non-Hausdorff space is connected. In its
sum with a countable space having compact connected components, the first
summand is therefore intrinsic. Homeomorphisms act independently on the
two summands.

Use one or two isolated points to get two open orbits, with or without a
common fixed point. For infinitely many open orbits take countably many
compact, pairwise nonhomeomorphic incidence spaces, optionally with an
isolated point. In both cases the second summand has an abelian torsion
homeomorphism group with continuous operations.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.HomeoGroups

/-- There is a noncompact, non-Hausdorff, uniquely homogeneous T₁ space with uncountably many
homeomorphisms forming a torsion group, which is abelian exactly when `ab`, has continuous
operations in the compact-open topology exactly when `cog`, and is countable dense homogeneous
exactly when `cdh`. -/
def NoncompactUniquelyHomogeneousProfile (ab cog cdh : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), UniquelyHomogeneousSpace X ∧
    ¬ CompactSpace X ∧ ¬ T2Space X ∧ T1Space X ∧ ¬ CountableHomeomorphismGroup X ∧
    (AbelianHomeomorphismGroup X ↔ ab) ∧ TorsionHomeomorphismGroup X ∧
    (CompactOpenHomeoGroup X ↔ cog) ∧ (CountableDenseHomogeneousSpace X ↔ cdh)

/-- There is a non-homogeneous, noncompact, non-Hausdorff T₁ space with open orbits, uncountably
many homeomorphisms forming a torsion group, and no strong local homogeneity, whose
homeomorphism group is abelian exactly when `ab` and has continuous operations exactly when
`cog`, which is countable dense homogeneous exactly when `cdh`, has finitely many orbits
exactly when `few`, and has the fixed point property for homeomorphisms exactly when
`fixed`. -/
def CompactComponentSumProfile (ab cog cdh few fixed : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), T1Space X ∧ ¬ T2Space X ∧ ¬ CompactSpace X ∧
    ¬ MetrizableSpace X ∧ ¬ CountableHomeomorphismGroup X ∧
    (AbelianHomeomorphismGroup X ↔ ab) ∧ TorsionHomeomorphismGroup X ∧
    (CompactOpenHomeoGroup X ↔ cog) ∧ ¬ HomogeneousSpace X ∧
    (FinitelyManyOrbitsSpace X ↔ few) ∧ OpenOrbitsSpace X ∧
    (HomeomorphismFixedPointProperty X ↔ fixed) ∧ ¬ StronglyLocallyHomogeneousSpace X ∧
    (CountableDenseHomogeneousSpace X ↔ cdh)

variable {ab cog cdh few fixed : Prop}

/-- The sum of a noncompact uniquely homogeneous non-Hausdorff space with a countable T₁ space
whose components are compact, whose homeomorphism group is abelian, torsion and continuous in
the compact-open topology, and whose orbits are open, separates the two summands. -/
theorem compactComponentSumProfile_of_sum (base : NoncompactUniquelyHomogeneousProfile ab cog cdh)
    (Y : Type) [TopologicalSpace Y] [T1Space Y] [Nonempty Y] [Countable Y]
    [AbelianHomeomorphismGroup Y] [TorsionHomeomorphismGroup Y]
    [CompactOpenHomeoGroup Y] [OpenOrbitsSpace Y]
    (hc : ∀ y : Y, IsCompact (connectedComponent y))
    (hf : FinitelyManyOrbitsSpace Y ↔ few) (hp : HomeomorphismFixedPointProperty Y ↔ fixed) :
    CompactComponentSumProfile ab cog cdh few fixed := by
  obtain ⟨X, tx, hu, hn, ht, t₁, hg, ha, htor, hk, hd⟩ := base
  have : Nonempty X := not_isEmpty_iff.mp fun _ ↦ hn inferInstance
  have : HomogeneousSpace X := uniquelyHomogeneous_homogeneous
  have : OpenOrbitsSpace X := homogeneous_openOrbits
  have : FinitelyManyOrbitsSpace X := homogeneous_finitelyManyOrbits
  have nd : ¬ DiscreteTopology X := fun _ ↦ ht inferInstance
  have : PreconnectedSpace X := by_contra fun h ↦ nd (uniquelyHomogeneous_disconnected_discrete h)
  have : ConnectedSpace X := { toNonempty := inferInstance }
  have inv := sum_invariant_of_compact_components hn hc
  have nt : ¬ T2Space (X ⊕ Y) := fun h ↦ ht (t2Space_sum_iff.mp h).1
  have nofix : ¬ HomeomorphismFixedPointProperty X := by
    intro h
    have : Subsingleton X := uniquelyHomogeneous_hfpp_subsingleton
    exact ht inferInstance
  refine ⟨X ⊕ Y, inferInstance, inferInstance, nt, fun h ↦ hn (compactSpace_sum_iff.mp h).1,
    fun _ ↦ nt inferInstance, fun _ ↦ hg (sum_countableHomeo_reflects (Y := Y)).1,
    Iff.trans ?_ ha, sum_torsion_of_inv inv, Iff.trans ?_ hk, sum_not_homogeneous_of_inv inv,
    Iff.trans ?_ hf, sum_openOrbits, Iff.trans ?_ hp, ?_, Iff.trans ?_ hd⟩
  · exact ⟨fun _ ↦ (sum_abelian_reflects (X := X) (Y := Y)).1,
      fun _ ↦ sum_abelian_of_inv inv⟩
  · exact ⟨fun _ ↦ sum_compactOpenHomeoGroup_reflects_left (Y := Y),
      fun _ ↦ sum_compactOpenHomeoGroup_of_inv inv⟩
  · exact ⟨fun _ ↦ (sum_finitelyManyOrbits_reflects_of_inv inv).2,
      fun _ ↦ sum_finitelyManyOrbits⟩
  · exact ⟨fun h ↦ by_contra fun hy ↦ sum_not_hfpp_of_both nofix hy h,
      fun _ ↦ sum_hfpp_of_right_of_inv inv⟩
  · intro h
    have := (sum_slh_iff.mp h).1
    exact nd slh_uniquelyHomogeneous_t0_discrete
  · refine ⟨sum_cdh_left_of_inv_countable inv, fun h ↦ ?_⟩
    constructor
    intro D _ hd₁ hd₂ _ _
    have hs : SeparableSpace (X ⊕ Y) := ⟨D, hd₁, hd₂⟩
    have : SeparableSpace X := (separableSpace_sum_iff.mp hs).1
    exact (nd separable_cdh_uniquelyHomogeneous_discrete).elim

/-- Adding one isolated point gives two open orbits and a common fixed point. -/
theorem compactComponentSumProfile_unit (base : NoncompactUniquelyHomogeneousProfile ab cog cdh) :
    CompactComponentSumProfile ab cog cdh True True := by
  have : AbelianHomeomorphismGroup Unit := subsingleton_abelianHomeomorphismGroup
  have : TorsionHomeomorphismGroup Unit := subsingleton_torsionHomeomorphismGroup
  have : CompactOpenHomeoGroup Unit := discrete_compactOpenHomeoGroup
  have : OpenOrbitsSpace Unit := subsingleton_openOrbitsSpace
  have hp : HomeomorphismFixedPointProperty Unit := ⟨fun e ↦ ⟨(), Subsingleton.elim _ _⟩⟩
  exact compactComponentSumProfile_of_sum base Unit (fun _ ↦ (Set.toFinite _).isCompact)
    (iff_true_intro finite_finitelyManyOrbits) (iff_true_intro hp)

/-- Adding two isolated points gives two open orbits and no common fixed point. -/
theorem compactComponentSumProfile_bool (base : NoncompactUniquelyHomogeneousProfile ab cog cdh) :
    CompactComponentSumProfile ab cog cdh True False := by
  have := bool_abelian
  have := bool_uniquelyHomogeneous
  have : HomogeneousSpace Bool := uniquelyHomogeneous_homogeneous
  have : OpenOrbitsSpace Bool := homogeneous_openOrbits
  have : FiniteHomeomorphismGroup Bool := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup Bool := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : CompactOpenHomeoGroup Bool := discrete_compactOpenHomeoGroup
  have hp : ¬ HomeomorphismFixedPointProperty Bool := fun _ ↦
    not_subsingleton Bool discrete_hfpp_subsingleton
  exact compactComponentSumProfile_of_sum base Bool (fun _ ↦ (Set.toFinite _).isCompact)
    (iff_true_intro finite_finitelyManyOrbits) (iff_false_intro hp)

open Spaces.Incidence CountSpec in
/-- Adding countably many compact, pairwise nonhomeomorphic incidence spaces gives infinitely
many open orbits, either with no common fixed point or, with an extra isolated point, with
one. -/
theorem compactComponentSumProfile_spectrum
    (base : NoncompactUniquelyHomogeneousProfile ab cog cdh) :
    CompactComponentSumProfile ab cog cdh False False ∧
      CompactComponentSumProfile ab cog cdh False True := by
  have := S.inhabitedSum
  have := S.separated
  have := small
  have := S.commutative
  have := S.periodic
  have := S.orbits
  have := S.compactOpenGroup
  refine ⟨compactComponentSumProfile_of_sum base X compact_component (iff_false_intro S.many)
    (iff_false_intro S.moves), ?_⟩
  obtain ⟨a, t, o', n, c⟩ := sum_unit_components S.crowded S.many compact_component
  have inv := sum_preserves_inl_of_noIso_discrete (Y := Unit) S.crowded
  have : CompactOpenHomeoGroup Unit := discrete_compactOpenHomeoGroup
  have : CompactOpenHomeoGroup (X ⊕ Unit) := sum_compactOpenHomeoGroup_of_inv inv
  have : HomeomorphismFixedPointProperty Unit := ⟨fun e ↦ ⟨(), Subsingleton.elim _ _⟩⟩
  exact compactComponentSumProfile_of_sum base (X ⊕ Unit) c (iff_false_intro n)
    (iff_true_intro (sum_hfpp_of_right_of_inv inv))

end TopologyByExample.HomeoGroups
