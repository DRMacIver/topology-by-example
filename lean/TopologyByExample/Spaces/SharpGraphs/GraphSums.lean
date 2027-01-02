/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SharpGraphs.PrimePieces
public import TopologyByExample.Spaces.SharpGraphs.ReflectedPieces
public import TopologyByExample.Theorems.HomeomorphismPieces.SumGroups
import TopologyByExample.Theorems.HomeomorphismPieces.SumOrbits
import TopologyByExample.Spaces.SharpGraphs.SharpAlgebra
import Mathlib.Topology.MetricSpace.Gluing

/-!
# Two sums of uniquely homogeneous graphs

The first space is the topological sum of the uniquely homogeneous graphs of exponent `p`, one for
each prime number `p`. The second one is the sum of the uniquely homogeneous graphs with `n`
reflected coordinates over the field with three elements, one for each natural number `n`. In both
cases the pieces are connected and pairwise not homeomorphic, so the homeomorphism group is the
product of the groups of the pieces, and the orbits are the pieces. In the first case the group is
abelian and not periodic, and in the second case it is not abelian and has exponent six. The rows
in the construction are indexed by a countable set `L`, which is infinite if and only if the
compact-open topology does not make the homeomorphism group a topological group.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.SharpGraphs

open SumPieces

variable (L : Type) [TopologicalSpace L] [DiscreteTopology L] [Countable L] [Nonempty L]

/-- The sum of the uniquely homogeneous graphs of all prime exponents. -/
abbrev PrimeGraphSum : Type := Σ p : Nat.Primes, PrimeGraph p L

/-- The sum of the uniquely homogeneous graphs with any finite number of reflected coordinates. -/
abbrev ReflectedGraphSum : Type := Σ n : ℕ, ReflectedGraph n L

private theorem metrizable_sigma {ι : Type} {A : ι → Type} [∀ i, TopologicalSpace (A i)]
    [∀ i, MetrizableSpace (A i)] : MetrizableSpace (Σ i, A i) :=
  let (i : ι) : MetricSpace (A i) := metrizableSpaceMetric (A i)
  let : MetricSpace (Σ i, A i) := Metric.Sigma.metricSpace
  inferInstance

private theorem homogeneous {A : Type} [TopologicalSpace A] [h : UniquelyHomogeneousSpace A] :
    HomogeneousSpace A := ⟨fun x y ↦ (h.out x y).exists⟩

namespace PrimeGraphSum

omit [Nonempty L] in
/-- The space is metrizable. -/
theorem metrizableSpace : MetrizableSpace (PrimeGraphSum L) := metrizable_sigma

private theorem distinct (p q : Nat.Primes) (h : Nonempty (PrimeGraph p L ≃ₜ PrimeGraph q L)) :
    p = q := PrimeGraph.eq_of_homeomorph L h.some

/-- Every homeomorphism is a sum of homeomorphisms of the pieces. -/
theorem splits : Splits fun p : Nat.Primes ↦ PrimeGraph p L := exists_restrict (distinct L)

/-- The pieces are connected, have more than one point and are pairwise not homeomorphic. If a
homeomorphism of the piece for `p` is not the identity, then the first `p` iterates of a point are
different and the next one is the point itself. The homeomorphisms of the sum map every piece onto
itself, and they are exactly the unions of homeomorphisms of the pieces. -/
theorem homeomorphisms :
    (∀ p : Nat.Primes, ConnectedSpace (PrimeGraph p L) ∧ Nontrivial (PrimeGraph p L)) ∧
    (∀ p q : Nat.Primes, Nonempty (PrimeGraph p L ≃ₜ PrimeGraph q L) → p = q) ∧
    (∀ (p : Nat.Primes) (f : PrimeGraph p L ≃ₜ PrimeGraph p L), f ≠ .refl _ → ∀ x,
      InjOn (fun n ↦ f^[n] x) (Iio (p : ℕ)) ∧ f^[p] x = x) ∧
    (∀ (f : PrimeGraphSum L ≃ₜ PrimeGraphSum L) (p : Nat.Primes),
      f '' range (Sigma.mk p) = range (Sigma.mk p)) ∧
    (∀ f : PrimeGraphSum L ≃ₜ PrimeGraphSum L,
      ∃ r : ∀ p : Nat.Primes, PrimeGraph p L ≃ₜ PrimeGraph p L, ∀ p x, f ⟨p, x⟩ = ⟨p, r p x⟩) ∧
    ∀ r : ∀ p : Nat.Primes, PrimeGraph p L ≃ₜ PrimeGraph p L,
      ∃ f : PrimeGraphSum L ≃ₜ PrimeGraphSum L, ∀ p x, f ⟨p, x⟩ = ⟨p, r p x⟩ := by
  refine ⟨fun p ↦ ⟨inferInstance, inferInstance⟩, distinct L, fun p f hf x ↦ ?_, fun f p ↦ ?_,
    splits L, fun r ↦ ⟨sumMap r, sumMap_apply r⟩⟩
  · have h1 : IsPeriodicPt f p x := congrFun (PrimeGraph.exponent p L f) x
    have h2 : ¬IsFixedPt f x := fun h ↦ hf
      (((QuadraticGraph.uniquelyHomogeneous (Triv (ZMod p)) Unit L Empty).out x x).unique h rfl)
    refine ⟨?_, h1⟩
    have h3 := iterate_injOn_Iio_minimalPeriod (f := f) (x := x)
    exact h3.mono (Iio_subset_Iio (minimalPeriod_eq_prime h1 h2).ge)
  · obtain ⟨r, hr⟩ := splits L f
    exact image_range hr p

/-- The homeomorphism group is abelian. -/
theorem abelian : AbelianHomeomorphismGroup (PrimeGraphSum L) :=
  abelian_sigma (splits L) fun _ ↦ QuadraticGraph.abelian _ _ _ _

/-- The homeomorphism group is not periodic. -/
theorem not_torsion : ¬TorsionHomeomorphismGroup (PrimeGraphSum L) := by
  intro h
  choose x y hxy using fun p : Nat.Primes ↦ exists_pair_ne (PrimeGraph p L)
  choose g hg using fun p : Nat.Primes ↦
    ((QuadraticGraph.uniquelyHomogeneous (Triv (ZMod p)) Unit L Empty).out (x p) (y p)).exists
  obtain ⟨n, hn, h⟩ := h.out (sumMap g)
  obtain ⟨p, hnp, hp⟩ := Nat.exists_infinite_primes (n + 1)
  let p' : Nat.Primes := ⟨p, hp⟩
  refine PrimeGraph.not_isPeriodicPt p' L (f := g p') (x := x p') ((hg p').trans_ne (hxy p').symm)
    (Nat.not_dvd_of_pos_of_lt hn hnp) ?_
  have := congrFun h ⟨p', x p'⟩
  rw [iterate_sigma (sumMap_apply g)] at this
  exact sigma_mk_injective (β := fun p : Nat.Primes ↦ PrimeGraph p L) this

/-- There are infinitely many orbits. -/
theorem not_finitelyManyOrbits : ¬FinitelyManyOrbitsSpace (PrimeGraphSum L) :=
  SumPieces.not_finitelyManyOrbits (distinct L) fun _ ↦ homogeneous

/-- The orbits are open. -/
theorem openOrbits : OpenOrbitsSpace (PrimeGraphSum L) :=
  SumPieces.openOrbits (distinct L) fun _ ↦ homogeneous

/-- Some homeomorphism has no fixed points. -/
theorem not_fixedPoint : ¬HomeomorphismFixedPointProperty (PrimeGraphSum L) :=
  not_fixedPoint_sigma fun _ ↦ not_fixedPoint_of_uniquelyHomogeneous

/-- The space is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace (PrimeGraphSum L) :=
  not_cdh_sigma (⟨2, Nat.prime_two⟩ : Nat.Primes)
    (not_cdh_of_uniquelyHomogeneous inferInstance inferInstance) (splits L)

/-- If the rows are finite, then the homeomorphism group is a topological group in the compact-open
topology. -/
theorem compactOpen [Finite L] : CompactOpenHomeoGroup (PrimeGraphSum L) :=
  (compactOpen_sigma_iff (splits L)).2 fun _ ↦ QuadraticGraph.compactOpen _ _ _ _

/-- If the rows are infinite, then the homeomorphism group is not a topological group in the
compact-open topology. -/
theorem not_compactOpen [Infinite L] : ¬CompactOpenHomeoGroup (PrimeGraphSum L) := fun h ↦
  QuadraticGraph.not_compactOpen _ _ _ _
    ((compactOpen_sigma_iff (splits L)).1 h ⟨2, Nat.prime_two⟩)

end PrimeGraphSum

namespace ReflectedGraphSum

omit [Nonempty L] in
/-- The space is metrizable. -/
theorem metrizableSpace : MetrizableSpace (ReflectedGraphSum L) := metrizable_sigma

private theorem distinct (m n : ℕ) (h : Nonempty (ReflectedGraph m L ≃ₜ ReflectedGraph n L)) :
    m = n := ReflectedGraph.eq_of_homeomorph L h.some

/-- Every homeomorphism is a sum of homeomorphisms of the pieces. -/
theorem splits : Splits fun n : ℕ ↦ ReflectedGraph n L := exists_restrict (distinct L)

/-- The homeomorphisms of the pieces have exponent six, and the pieces are pairwise not
homeomorphic. The homeomorphisms of the sum map every piece onto itself, and they are exactly the
unions of homeomorphisms of the pieces. -/
theorem homeomorphisms :
    (∀ (n : ℕ) (f : ReflectedGraph n L ≃ₜ ReflectedGraph n L), f^[6] = id) ∧
    (∀ m n : ℕ, Nonempty (ReflectedGraph m L ≃ₜ ReflectedGraph n L) → m = n) ∧
    (∀ (f : ReflectedGraphSum L ≃ₜ ReflectedGraphSum L) (n : ℕ),
      f '' range (Sigma.mk n) = range (Sigma.mk n)) ∧
    (∀ f : ReflectedGraphSum L ≃ₜ ReflectedGraphSum L,
      ∃ r : ∀ n : ℕ, ReflectedGraph n L ≃ₜ ReflectedGraph n L, ∀ n x, f ⟨n, x⟩ = ⟨n, r n x⟩) ∧
    ∀ r : ∀ n : ℕ, ReflectedGraph n L ≃ₜ ReflectedGraph n L,
      ∃ f : ReflectedGraphSum L ≃ₜ ReflectedGraphSum L, ∀ n x, f ⟨n, x⟩ = ⟨n, r n x⟩ := by
  refine ⟨fun n f ↦ ReflectedGraph.exponent (L := L) (n := n) f, distinct L, fun f n ↦ ?_, splits L,
    fun r ↦ ⟨sumMap r, sumMap_apply r⟩⟩
  obtain ⟨r, hr⟩ := splits L f
  exact image_range hr n

omit [Nonempty L] in
/-- The homeomorphism group is not abelian. -/
theorem not_abelian : ¬AbelianHomeomorphismGroup (ReflectedGraphSum L) :=
  not_abelian_sigma (A := fun n : ℕ ↦ ReflectedGraph n L) 1
    (QuadraticGraph.not_abelian _ _ _ F₃.two_ne_zero)

/-- The homeomorphism group is periodic. -/
theorem torsion : TorsionHomeomorphismGroup (ReflectedGraphSum L) := by
  refine ⟨fun f ↦ ⟨6, by norm_num, funext fun ⟨n, x⟩ ↦ ?_⟩⟩
  obtain ⟨r, hr⟩ := splits L f
  rw [iterate_sigma hr, ReflectedGraph.exponent]
  rfl

/-- There are infinitely many orbits. -/
theorem not_finitelyManyOrbits : ¬FinitelyManyOrbitsSpace (ReflectedGraphSum L) :=
  SumPieces.not_finitelyManyOrbits (distinct L) fun _ ↦ homogeneous

/-- The orbits are open. -/
theorem openOrbits : OpenOrbitsSpace (ReflectedGraphSum L) :=
  SumPieces.openOrbits (distinct L) fun _ ↦ homogeneous

/-- Some homeomorphism has no fixed points. -/
theorem not_fixedPoint : ¬HomeomorphismFixedPointProperty (ReflectedGraphSum L) :=
  not_fixedPoint_sigma fun _ ↦ not_fixedPoint_of_uniquelyHomogeneous

/-- The space is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace (ReflectedGraphSum L) :=
  not_cdh_sigma (A := fun n : ℕ ↦ ReflectedGraph n L) 0
    (not_cdh_of_uniquelyHomogeneous inferInstance inferInstance) (splits L)

/-- If the rows are infinite, then the homeomorphism group is not a topological group in the
compact-open topology. -/
theorem not_compactOpen [Infinite L] : ¬CompactOpenHomeoGroup (ReflectedGraphSum L) := fun h ↦
  QuadraticGraph.not_compactOpen _ _ _ _ ((compactOpen_sigma_iff (splits L)).1 h 0)

end ReflectedGraphSum

end TopologyByExample.SharpGraphs
