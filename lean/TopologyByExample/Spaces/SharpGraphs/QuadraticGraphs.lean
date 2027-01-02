/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SharpGraphs.RowCompactOpen
public import TopologyByExample.Spaces.SharpGraphs.TrivialField
import TopologyByExample.Spaces.SharpGraphs.NoCut
import TopologyByExample.Spaces.SharpGraphs.ZeroModels
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Uniquely homogeneous graphs over a discontinuous quadratic function

We name the spaces that the diagonal construction gives for the coordinatewise product of two
finitely supported families indexed by `ℕ × L`. Besides the coordinate carrying the quadratic
function there is one reflected coordinate for every element of `J`. The properties of the space
depend only on the characteristic of the field, on whether `D` and `L` are finite, and on whether
`J` is empty.

The method goes back to J. van Mill, *A topological group having no homeomorphisms other than
translations*, Trans. Amer. Math. Soc. 280 (1983), 491–498.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SharpGraphs

variable (F D L J : Type) [NormedField F] [TrivialNorm F] [CompleteSpace F] [Countable F]
  [TopologicalSpace D] [DiscreteTopology D] [Countable D]
  [TopologicalSpace L] [DiscreteTopology L] [Countable L] [Nonempty L] [Countable J]

/-- A chosen outcome of the diagonal construction for the product of the members of a pair, with
one further visible coordinate for every element of `J`. -/
noncomputable def quadraticSkeleton : RowSkeleton F D L (Option J) none :=
  Classical.choice (nonempty_rowSkeleton F D L (Option J) none)

/-- The graph of the sum of the quadratic function and an additive function, in which a translate
is added in every coordinate belonging to an element of `J`. -/
def QuadraticGraph : Type := Sharp (quadraticSkeleton F D L J) (· ≠ none)

namespace QuadraticGraph

instance : TopologicalSpace (QuadraticGraph F D L J) :=
  inferInstanceAs (TopologicalSpace (Sharp (quadraticSkeleton F D L J) (· ≠ none)))

instance : Nonempty (QuadraticGraph F D L J) :=
  ⟨(origin : Sharp (quadraticSkeleton F D L J) (· ≠ none))⟩

private theorem metrizableSpace_countable_pi {K V : Type} [Countable K] [TopologicalSpace V]
    [MetrizableSpace V] : MetrizableSpace (K → V) :=
  let := Encodable.ofCountable K
  let := metrizableSpaceMetric V
  let := PiCountable.metricSpace (F := fun _ : K ↦ V)
  inferInstance

instance : MetrizableSpace (QuadraticGraph F D L J) :=
  have : MetrizableSpace (Option J → Visible F (finPairs F D L)) := metrizableSpace_countable_pi
  have : MetrizableSpace (Ambient F (finPairs F D L) (Option J) (finSupp F (ℕ × L))) :=
    metrizableSpace_prod
  inferInstanceAs (MetrizableSpace (Sharp (quadraticSkeleton F D L J) (· ≠ none)))

omit [CompleteSpace F] [Countable F] [DiscreteTopology D] [Countable D] [Countable L]
  [Nonempty L] [Countable J] in
private theorem hc : Compatible (rowQuadratic F D L) (· ≠ (none : Option J)) none :=
  compatible_row fun h ↦ h rfl

omit [CompleteSpace F] [DiscreteTopology D] in
private theorem ha : Anchored (quadraticSkeleton F D L J) (· ≠ none) :=
  anchored_row _ fun _ h ↦ h

omit [Countable J] in
private theorem hr [IsEmpty J] (k : Option J) : ¬ k ≠ none :=
  not_not.mpr (Subsingleton.elim k none)

/-- The space is uniquely homogeneous. -/
instance uniquelyHomogeneous : UniquelyHomogeneousSpace (QuadraticGraph F D L J) :=
  SharpGraphs.uniquelyHomogeneous (hc F D L J) (ha F D L J)

/-- The space is uncountable. -/
instance uncountable : Uncountable (QuadraticGraph F D L J) :=
  uncountable_sharp (quadraticSkeleton F D L J) _

omit [DiscreteTopology D] [Nonempty L] in
/-- The space is not compact. -/
theorem not_compactSpace : ¬ CompactSpace (QuadraticGraph F D L J) :=
  SharpGraphs.not_compactSpace (quadraticSkeleton F D L J) _

omit [CompleteSpace F] [DiscreteTopology D] [Nonempty L] in
/-- The homeomorphism group is uncountable. -/
theorem not_countableHomeo : ¬ CountableHomeomorphismGroup (QuadraticGraph F D L J) :=
  SharpGraphs.not_countableHomeo (S := quadraticSkeleton F D L J) (hc F D L J)

/-- The space is connected. -/
instance preconnectedSpace : PreconnectedSpace (QuadraticGraph F D L J) :=
  preconnectedSpace_of_compatible (S := quadraticSkeleton F D L J) (hc F D L J)

/-- Without reflected coordinates the homeomorphism group is abelian. -/
theorem abelian [IsEmpty J] : AbelianHomeomorphismGroup (QuadraticGraph F D L J) :=
  SharpGraphs.abelian (hc F D L J) (ha F D L J) (hr J)

variable {F}

omit [CompleteSpace F] [DiscreteTopology D] [Nonempty L] in
/-- A reflected coordinate makes the homeomorphism group nonabelian, unless the characteristic is
two. -/
theorem not_abelian (h2 : (2 : F) ≠ 0) [Nonempty J] :
    ¬ AbelianHomeomorphismGroup (QuadraticGraph F D L J) :=
  SharpGraphs.not_abelian (S := quadraticSkeleton F D L J) (hc F D L J)
    (k := some (Classical.arbitrary J)) (Option.some_ne_none _) h2

/-- In positive characteristic the homeomorphism group is periodic. -/
theorem torsion (h : ∃ n : ℕ, 0 < n ∧ (n : F) = 0) :
    TorsionHomeomorphismGroup (QuadraticGraph F D L J) := by
  obtain ⟨n, hn, h⟩ := h
  exact SharpGraphs.torsion (hc F D L J) (ha F D L J) hn h

omit [CompleteSpace F] [DiscreteTopology D] [Nonempty L] in
/-- In characteristic two without reflected coordinates any two points are interchanged by a
homeomorphism. -/
theorem bihomogeneous [IsEmpty J] (h2 : (2 : F) = 0) :
    BihomogeneousSpace (QuadraticGraph F D L J) :=
  SharpGraphs.bihomogeneous (S := quadraticSkeleton F D L J) (hc F D L J) (hr J) h2

/-- If the characteristic is not two, then the space is not bihomogeneous. -/
theorem not_bihomogeneous (h2 : (2 : F) ≠ 0) :
    ¬ BihomogeneousSpace (QuadraticGraph F D L J) :=
  SharpGraphs.not_bihomogeneous (hc F D L J) (ha F D L J) h2

variable (F)

omit [CompleteSpace F] [DiscreteTopology D] [Nonempty L] in
/-- In characteristic zero the homeomorphism group is not periodic. -/
theorem not_torsion [CharZero F] : ¬ TorsionHomeomorphismGroup (QuadraticGraph F D L J) :=
  SharpGraphs.not_torsion (S := quadraticSkeleton F D L J) (hc F D L J)

/-- If the rows are finite and there is no reflected coordinate, then the homeomorphism group is a
topological group in the compact-open topology. -/
theorem compactOpen [Finite L] [IsEmpty J] : CompactOpenHomeoGroup (QuadraticGraph F D L J) :=
  compactOpen_row (quadraticSkeleton F D L J) (hc F D L J) (ha F D L J) (hr J)

omit [CompleteSpace F] [DiscreteTopology D] [Nonempty L] in
/-- If the rows are infinite, then the homeomorphism group is not a topological group in the
compact-open topology. -/
theorem not_compactOpen [Infinite L] : ¬ CompactOpenHomeoGroup (QuadraticGraph F D L J) :=
  not_compactOpen_row (quadraticSkeleton F D L J) (hc F D L J)

/-- For a finite index set `D` the space is separable. -/
instance separableSpace [Finite D] : SeparableSpace (QuadraticGraph F D L J) :=
  have := separableSpace_finPairs (F := F) (D := D) (L := L)
  separable_graph (graph (quadraticSkeleton F D L J) (· ≠ none))

omit [Nonempty L] in
/-- For an infinite index set `D` the space is not separable. -/
theorem not_separableSpace [Infinite D] : ¬ SeparableSpace (QuadraticGraph F D L J) :=
  SharpGraphs.not_separableSpace (quadraticSkeleton F D L J) _
    (not_separableSpace_finPairs not_separableSpace_grid)

/-- Without reflected coordinates the space carries no topological group structure. -/
theorem not_admitsTopologicalGroup [IsEmpty J] :
    ¬ AdmitsTopologicalGroupStructure (QuadraticGraph F D L J) :=
  not_admits_row (quadraticSkeleton F D L J) (hc F D L J) (ha F D L J) (hr J)

end QuadraticGraph

end TopologyByExample.SharpGraphs
