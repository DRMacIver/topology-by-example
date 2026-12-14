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
# Nonabelian torsion groups with infinitely many open orbits

Use the noncompact incidence spaces from 6184 and 6188 as the unique
noncompact connected component. The countable summand supplies infinitely
many open orbits. Adding a single isolated point to it forces every
homeomorphism to have a fixed point. In either case restriction detects
the noncommuting homeomorphisms and failure of the compact-open group
condition on the first summand.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.NonabelianSpectrum

open HomeoGroups HomeomorphismProfiles Spaces.Incidence

private def Profile (cdh fixed : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), T1Space X ∧ ¬ T2Space X ∧ ¬ CompactSpace X ∧
    ¬ MetrizableSpace X ∧ ¬ CountableHomeomorphismGroup X ∧
    ¬ AbelianHomeomorphismGroup X ∧ TorsionHomeomorphismGroup X ∧
    ¬ CompactOpenHomeoGroup X ∧ ¬ HomogeneousSpace X ∧
    ¬ FinitelyManyOrbitsSpace X ∧ OpenOrbitsSpace X ∧
    (HomeomorphismFixedPointProperty X ↔ fixed) ∧ ¬ StronglyLocallyHomogeneousSpace X ∧
    (CountableDenseHomogeneousSpace X ↔ cdh)

variable {X : Type} [TopologicalSpace X] [T1Space X] [UniquelyHomogeneousSpace X]
  [TorsionHomeomorphismGroup X] {cdh fixed : Prop}

private theorem attach (hn : ¬ CompactSpace X) (ht : ¬ T2Space X)
    (hg : ¬ CountableHomeomorphismGroup X) (ha : ¬ AbelianHomeomorphismGroup X)
    (hk : ¬ CompactOpenHomeoGroup X) (hd : CountableDenseHomogeneousSpace X ↔ cdh)
    (Y : Type) [TopologicalSpace Y] [T1Space Y] [Nonempty Y] [Countable Y]
    [TorsionHomeomorphismGroup Y] [OpenOrbitsSpace Y]
    (hc : ∀ y : Y, IsCompact (connectedComponent y)) (hf : ¬ FinitelyManyOrbitsSpace Y)
    (hp : HomeomorphismFixedPointProperty Y ↔ fixed) : Profile cdh fixed := by
  have : Nonempty X := not_isEmpty_iff.mp fun _ ↦ hn inferInstance
  have : HomogeneousSpace X := uniquelyHomogeneous_homogeneous
  have : OpenOrbitsSpace X := homogeneous_openOrbits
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
    fun _ ↦ ha (sum_abelian_reflects (Y := Y)).1, sum_torsion_of_inv inv,
    fun _ ↦ hk (sum_compactOpenHomeoGroup_reflects_left (Y := Y)),
    sum_not_homogeneous_of_inv inv, fun _ ↦ hf (sum_finitelyManyOrbits_reflects_of_inv inv).2,
    sum_openOrbits, Iff.trans ?_ hp, ?_, Iff.trans ?_ hd⟩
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

private theorem both (hn : ¬ CompactSpace X) (ht : ¬ T2Space X)
    (hg : ¬ CountableHomeomorphismGroup X) (ha : ¬ AbelianHomeomorphismGroup X)
    (hk : ¬ CompactOpenHomeoGroup X) (hd : CountableDenseHomogeneousSpace X ↔ cdh) :
    Profile cdh False ∧ Profile cdh True := by
  have := CountSpec.S.inhabitedSum
  have := CountSpec.S.separated
  have := CountSpec.small
  have := CountSpec.S.commutative
  have := CountSpec.S.periodic
  have := CountSpec.S.orbits
  refine ⟨attach hn ht hg ha hk hd CountSpec.X CountSpec.compact_component
    CountSpec.S.many (iff_false_intro CountSpec.S.moves), ?_⟩
  obtain ⟨_, t, o', n, c⟩ := sum_unit_components CountSpec.S.crowded CountSpec.S.many
    CountSpec.compact_component
  have inv := sum_preserves_inl_of_noIso_discrete (Y := Unit) CountSpec.S.crowded
  have : HomeomorphismFixedPointProperty Unit := ⟨fun e ↦ ⟨(), Subsingleton.elim _ _⟩⟩
  exact attach hn ht hg ha hk hd (CountSpec.X ⊕ Unit) c n
    (iff_true_intro (sum_hfpp_of_right_of_inv inv))

private theorem withoutCDH : Profile False False ∧ Profile False True := by
  obtain ⟨X, tx, hu, hn, ht, t₁, hg, ha, htor, hk, hd⟩ := UncountableIncidence.op6184
  exact both hn ht hg ha hk (iff_false_intro hd)

private theorem withCDH : Profile True False ∧ Profile True True := by
  obtain ⟨X, tx, hu, hn, ht, t₁, hg, ha, htor, hk, hd⟩ := UncountableIncidence.op6188
  exact both hn ht hg ha hk (iff_true_intro hd)

/-- TBE-OP-6563. Add countably many compact components to the witness for 6184. -/
theorem op6563 : HomeomorphismProfile00001000000100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withoutCDH.1
  exact ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o',
    h.mp, s, d.mp⟩

/-- TBE-OP-6565. Add countably many compact components to the witness for 6188. -/
theorem op6565 : HomeomorphismProfile00001000000100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withCDH.1
  exact ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o',
    h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6571. Add compact components and a fixed point to the witness for 6184. -/
theorem op6571 : HomeomorphismProfile00001000000110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withoutCDH.2
  exact ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o',
    h.mpr trivial, s, d.mp⟩

/-- TBE-OP-6573. Add compact components and a fixed point to the witness for 6188. -/
theorem op6573 : HomeomorphismProfile00001000000110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ := withCDH.2
  exact ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o',
    h.mpr trivial, s, d.mpr trivial⟩

end TopologyByExample.OpenProblems.Solutions.NonabelianSpectrum
