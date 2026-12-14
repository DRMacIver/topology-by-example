/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Solutions.UncountableIncidence
import TopologyByExample.Spaces.CountableSpectrum
import TopologyByExample.Theorems.CompactComponentSums
import TopologyByExample.Theorems.IsolatedComponent
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.SharpOrbits
import TopologyByExample.Theorems.TriageBatch9Theorems
import TopologyByExample.Theorems.CdhOrbits
import TopologyByExample.Theorems.Compactness

/-!
# Separating the open orbits of incidence spaces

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

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.IncidenceSums

open HomeoGroups HomeomorphismProfiles Spaces.Incidence

private def Base (ab cog cdh : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), UniquelyHomogeneousSpace X ∧
    ¬ CompactSpace X ∧ ¬ T2Space X ∧ T1Space X ∧ ¬ CountableHomeomorphismGroup X ∧
    (AbelianHomeomorphismGroup X ↔ ab) ∧ TorsionHomeomorphismGroup X ∧
    (CompactOpenHomeoGroup X ↔ cog) ∧ (CountableDenseHomogeneousSpace X ↔ cdh)

private def Result (ab cog cdh few fixed : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), T1Space X ∧ ¬ T2Space X ∧ ¬ CompactSpace X ∧
    ¬ MetrizableSpace X ∧ ¬ CountableHomeomorphismGroup X ∧
    (AbelianHomeomorphismGroup X ↔ ab) ∧ TorsionHomeomorphismGroup X ∧
    (CompactOpenHomeoGroup X ↔ cog) ∧ ¬ HomogeneousSpace X ∧
    (FinitelyManyOrbitsSpace X ↔ few) ∧ OpenOrbitsSpace X ∧
    (HomeomorphismFixedPointProperty X ↔ fixed) ∧ ¬ StronglyLocallyHomogeneousSpace X ∧
    (CountableDenseHomogeneousSpace X ↔ cdh)

variable {ab cog cdh few fixed : Prop}

private theorem combine (base : Base ab cog cdh)
    (Y : Type) [TopologicalSpace Y] [T1Space Y] [Nonempty Y] [Countable Y]
    [AbelianHomeomorphismGroup Y] [TorsionHomeomorphismGroup Y]
    [CompactOpenHomeoGroup Y] [OpenOrbitsSpace Y]
    (hc : ∀ y : Y, IsCompact (connectedComponent y))
    (hf : FinitelyManyOrbitsSpace Y ↔ few) (hp : HomeomorphismFixedPointProperty Y ↔ fixed) :
    Result ab cog cdh few fixed := by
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

private theorem withPoint (base : Base ab cog cdh) : Result ab cog cdh True True := by
  have : AbelianHomeomorphismGroup Unit := subsingleton_abelianHomeomorphismGroup
  have : TorsionHomeomorphismGroup Unit := subsingleton_torsionHomeomorphismGroup
  have : CompactOpenHomeoGroup Unit := discrete_compactOpenHomeoGroup
  have : OpenOrbitsSpace Unit := subsingleton_openOrbitsSpace
  have hp : HomeomorphismFixedPointProperty Unit := ⟨fun e ↦ ⟨(), Subsingleton.elim _ _⟩⟩
  exact combine base Unit (fun _ ↦ (Set.toFinite _).isCompact)
    (iff_true_intro finite_finitelyManyOrbits) (iff_true_intro hp)

private theorem withPair (base : Base ab cog cdh) : Result ab cog cdh True False := by
  have := bool_abelian
  have := bool_uniquelyHomogeneous
  have : HomogeneousSpace Bool := uniquelyHomogeneous_homogeneous
  have : OpenOrbitsSpace Bool := homogeneous_openOrbits
  have : FiniteHomeomorphismGroup Bool := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup Bool := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : CompactOpenHomeoGroup Bool := discrete_compactOpenHomeoGroup
  have hp : ¬ HomeomorphismFixedPointProperty Bool := fun _ ↦
    not_subsingleton Bool discrete_hfpp_subsingleton
  exact combine base Bool (fun _ ↦ (Set.toFinite _).isCompact)
    (iff_true_intro finite_finitelyManyOrbits) (iff_false_intro hp)

open CountSpec in
private theorem withSpectrum (base : Base ab cog cdh) :
    Result ab cog cdh False False ∧ Result ab cog cdh False True := by
  have := S.inhabitedSum
  have := S.separated
  have := small
  have := S.commutative
  have := S.periodic
  have := S.orbits
  have := S.compactOpenGroup
  refine ⟨combine base X compact_component (iff_false_intro S.many)
    (iff_false_intro S.moves), ?_⟩
  obtain ⟨a, t, o', n, c⟩ := sum_unit_components S.crowded S.many compact_component
  have inv := sum_preserves_inl_of_noIso_discrete (Y := Unit) S.crowded
  have : CompactOpenHomeoGroup Unit := discrete_compactOpenHomeoGroup
  have : CompactOpenHomeoGroup (X ⊕ Unit) := sum_compactOpenHomeoGroup_of_inv inv
  have : HomeomorphismFixedPointProperty Unit := ⟨fun e ↦ ⟨(), Subsingleton.elim _ _⟩⟩
  exact combine base (X ⊕ Unit) c (iff_false_intro n)
    (iff_true_intro (sum_hfpp_of_right_of_inv inv))

private theorem base6184 : Base False False False := by
  obtain ⟨X, tx, hu, hn, ht, t₁, hg, ha, htor, hk, hd⟩ :=
    UncountableIncidence.op6184
  exact ⟨X, tx, hu, hn, ht, t₁, hg, iff_false_intro ha, htor,
    iff_false_intro hk, iff_false_intro hd⟩

/-- TBE-OP-6579. Add two isolated points to the witness for 6184. -/
theorem op6579 : HomeomorphismProfile00001000001100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPair base6184
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mp, nh,
    f.mpr trivial, o', h.mp, s, d.mp⟩

/-- TBE-OP-6587. Add one isolated point to the witness for 6184. -/
theorem op6587 : HomeomorphismProfile00001000001110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPoint base6184
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mp, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mp⟩

private theorem base6188 : Base False False True := by
  obtain ⟨X, tx, hu, hn, ht, t₁, hg, ha, htor, hk, hd⟩ :=
    UncountableIncidence.op6188
  exact ⟨X, tx, hu, hn, ht, t₁, hg, iff_false_intro ha, htor,
    iff_false_intro hk, iff_true_intro hd⟩

/-- TBE-OP-6581. Add two isolated points to the witness for 6188. -/
theorem op6581 : HomeomorphismProfile00001000001100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPair base6188
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mp, nh,
    f.mpr trivial, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6589. Add one isolated point to the witness for 6188. -/
theorem op6589 : HomeomorphismProfile00001000001110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPoint base6188
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mp, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mpr trivial⟩

private theorem base6192 : Base False True False := by
  obtain ⟨X, tx, hu, hn, ht, t₁, hg, ha, htor, hk, hd⟩ :=
    UncountableIncidence.op6192
  exact ⟨X, tx, hu, hn, ht, t₁, hg, iff_false_intro ha, htor,
    iff_true_intro hk, iff_false_intro hd⟩

/-- TBE-OP-6607. Add two isolated points to the witness for 6192. -/
theorem op6607 : HomeomorphismProfile00001100001100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPair base6192
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mp, s, d.mp⟩

/-- TBE-OP-6615. Add one isolated point to the witness for 6192. -/
theorem op6615 : HomeomorphismProfile00001100001110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPoint base6192
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mp⟩

private theorem base6197 : Base False True True := by
  obtain ⟨X, tx, hu, hn, ht, t₁, hg, ha, htor, hk, hd⟩ :=
    UncountableIncidence.op6197
  exact ⟨X, tx, hu, hn, ht, t₁, hg, iff_false_intro ha, htor,
    iff_true_intro hk, iff_true_intro hd⟩

/-- TBE-OP-6609. Add two isolated points to the witness for 6197. -/
theorem op6609 : HomeomorphismProfile00001100001100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPair base6197
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6617. Add one isolated point to the witness for 6197. -/
theorem op6617 : HomeomorphismProfile00001100001110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPoint base6197
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mpr trivial⟩

private theorem base6221 : Base True False False := by
  obtain ⟨X, tx, hu, hn, ht, t₁, hg, ha, htor, _, hk, hd⟩ :=
    UncountableIncidence.op6221
  exact ⟨X, tx, hu, hn, ht, t₁, hg, iff_true_intro ha, htor,
    iff_false_intro hk, iff_false_intro hd⟩

/-- TBE-OP-6631. Add two isolated points to the witness for 6221. -/
theorem op6631 : HomeomorphismProfile00011000001100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPair base6221
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mpr trivial, o', h.mp, s, d.mp⟩

/-- TBE-OP-6635. Add one isolated point to the witness for 6221. -/
theorem op6635 : HomeomorphismProfile00011000001110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPoint base6221
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mp⟩

/-- TBE-OP-6623. Add countably many compact components to the witness for 6221. -/
theorem op6623 : HomeomorphismProfile00011000000100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := (withSpectrum base6221).1
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mp, o', h.mp, s, d.mp⟩

/-- TBE-OP-6627. Add compact components and a fixed point to the witness for 6221. -/
theorem op6627 : HomeomorphismProfile00011000000110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := (withSpectrum base6221).2
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mp, o', h.mpr trivial, s, d.mp⟩

private theorem base6224 : Base True False True := by
  obtain ⟨X, tx, hu, hn, ht, t₁, hg, ha, htor, _, hk, hd⟩ :=
    UncountableIncidence.op6224
  exact ⟨X, tx, hu, hn, ht, t₁, hg, iff_true_intro ha, htor,
    iff_false_intro hk, iff_true_intro hd⟩

/-- TBE-OP-6633. Add two isolated points to the witness for 6224. -/
theorem op6633 : HomeomorphismProfile00011000001100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPair base6224
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mpr trivial, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6637. Add one isolated point to the witness for 6224. -/
theorem op6637 : HomeomorphismProfile00011000001110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPoint base6224
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mpr trivial⟩

/-- TBE-OP-6625. Add countably many compact components to the witness for 6224. -/
theorem op6625 : HomeomorphismProfile00011000000100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := (withSpectrum base6224).1
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mp, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6629. Add compact components and a fixed point to the witness for 6224. -/
theorem op6629 : HomeomorphismProfile00011000000110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := (withSpectrum base6224).2
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mp, o', h.mpr trivial, s, d.mpr trivial⟩

private theorem base6236 : Base True True False := by
  obtain ⟨X, tx, hu, hn, ht, t₁, hg, ha, htor, _, hk, hd⟩ :=
    UncountableIncidence.op6236
  exact ⟨X, tx, hu, hn, ht, t₁, hg, iff_true_intro ha, htor,
    iff_true_intro hk, iff_false_intro hd⟩

/-- TBE-OP-6643. Add two isolated points to the witness for 6236. -/
theorem op6643 : HomeomorphismProfile00011100001100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPair base6236
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mp, s, d.mp⟩

/-- TBE-OP-6647. Add one isolated point to the witness for 6236. -/
theorem op6647 : HomeomorphismProfile00011100001110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPoint base6236
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mp⟩

private theorem base6240 : Base True True True := by
  obtain ⟨X, tx, hu, hn, ht, t₁, hg, ha, htor, _, hk, hd⟩ :=
    UncountableIncidence.op6240
  exact ⟨X, tx, hu, hn, ht, t₁, hg, iff_true_intro ha, htor,
    iff_true_intro hk, iff_true_intro hd⟩

/-- TBE-OP-6645. Add two isolated points to the witness for 6240. -/
theorem op6645 : HomeomorphismProfile00011100001100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPair base6240
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6649. Add one isolated point to the witness for 6240. -/
theorem op6649 : HomeomorphismProfile00011100001110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withPoint base6240
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mpr trivial⟩

end TopologyByExample.OpenProblems.Solutions.IncidenceSums
