/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Theorems.CountableExtent

/-!
# Particular point topologies

The *particular point topology* on a set with a chosen point `p` has as open sets the empty set
and the sets containing `p`. Writing `X` for the set of the other points, it is the open extension
`TopologyByExample.OpenExtension X` of the discrete space `X`: the new point is `p`, and a set is
open exactly when it is empty or contains `p`, since every trace on `X` is open.

This file proves what the family of particular point topologies needs, for `X` discrete and under
conditions on its size:

* the counting instances `Finite`, `Countable`, `Infinite` and `Uncountable` of the open extension
  (it has one point more than `X`);
* the open extension of an Alexandrov space is Alexandrov
  (`TopologyByExample.OpenExtension.instAlexandrovDiscrete`);
* if `X` is discrete with two points, the open extension is not ultraconnected
  (`TopologyByExample.OpenExtension.not_ultraconnectedSpace_of_discreteTopology`);
* if `X` is discrete and infinite, the open extension is not limit point compact
  (`TopologyByExample.OpenExtension.not_limitPointCompact_of_discreteTopology`);
* if `X` is discrete and uncountable, the open extension is not Lindelöf
  (`TopologyByExample.OpenExtension.not_lindelofSpace_of_discreteTopology`);
* two results about the family: the open extension of a discrete space is compact if and only if
  `X` is finite, and each of its closed sets other than the whole space is a discrete subspace.

Hyperconnectedness and scatteredness need nothing new: they are instances of
`TopologyByExample.Operators.OpenExtension`, for any `X` and for scattered `X` respectively.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

open Set Filter Topology

namespace OpenExtension

/-! ### Counting the points -/

section Counting

variable {X : Type*}

/-- The open extension of a finite set is finite. -/
instance instFinite [Finite X] : Finite (OpenExtension X) :=
  inferInstanceAs (Finite (Option X))

/-- The open extension of a countable set is countable. -/
instance instCountable [Countable X] : Countable (OpenExtension X) :=
  inferInstanceAs (Countable (Option X))

/-- The open extension of an infinite set is infinite. -/
instance instInfinite [Infinite X] : Infinite (OpenExtension X) :=
  inferInstanceAs (Infinite (Option X))

/-- The open extension of an uncountable set is uncountable. -/
instance instUncountable [Uncountable X] : Uncountable (OpenExtension X) :=
  inferInstanceAs (Uncountable (Option X))

end Counting

variable {X : Type*} [TopologicalSpace X]

/-! ### Alexandrov spaces -/

/-- The open extension of an Alexandrov space is Alexandrov: an intersection of open sets has an
open trace on `X`, and if it is nonempty, each of the sets is nonempty and so contains the new
point. -/
instance instAlexandrovDiscrete [AlexandrovDiscrete X] : AlexandrovDiscrete (OpenExtension X) where
  isOpen_sInter S hS := by
    refine ⟨?_, fun ⟨z, hz⟩ s hs ↦ point_mem_of_isOpen (hS s hs) ⟨z, hz s hs⟩⟩
    rw [preimage_sInter]
    exact isOpen_iInter₂ fun s hs ↦ (hS s hs).1

/-! ### Particular point topologies: the open extension of a discrete space -/

section Discrete

variable [DiscreteTopology X]

/-- If `X` is discrete with at least two points, its open extension is not ultraconnected: two
distinct points `a`, `b` of `X` are closed in `X`, so their closures there are the disjoint sets
`{a}` and `{b}`. -/
theorem not_ultraconnectedSpace_of_discreteTopology [Nontrivial X] :
    ¬UltraconnectedSpace (OpenExtension X) := by
  rw [ultraconnectedSpace_iff]
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨z, ha, hb⟩ := h.closure_inter_closure_nonempty a b
  rw [(isClosed_discrete ({a} : Set X)).closure_eq, mem_singleton_iff] at ha
  rw [(isClosed_discrete ({b} : Set X)).closure_eq, mem_singleton_iff] at hb
  exact hab (ha.symm.trans hb)

/-- In the open extension of a discrete space, the set of points of `X` has no accumulation point:
the new point is isolated, and a point `x` of `X` has the neighbourhood `{x, p}`, whose only point
of `X` is `x`. -/
theorem not_accPt_range_some (z : OpenExtension X) :
    ¬AccPt z (𝓟 (range (some : X → OpenExtension X))) := by
  rw [accPt_iff_nhds]
  intro h
  cases z with
  | point =>
    obtain ⟨y, ⟨hy, -⟩, hne⟩ := h {point} (isOpen_singleton_point.mem_nhds rfl)
    exact hne hy
  | coe x =>
    have hU : IsOpen (insert point (some '' {x}) : Set (OpenExtension X)) :=
      isOpen_insert_point_image (isOpen_discrete _)
    obtain ⟨y, ⟨hyU, x', rfl⟩, hne⟩ := h _ (hU.mem_nhds (mem_insert_of_mem _ ⟨x, rfl, rfl⟩))
    rcases hyU with hy | ⟨x'', rfl, hx⟩
    · exact some_ne_point x' hy
    · exact hne hx.symm

/-- If `X` is discrete and infinite, its open extension is not limit point compact: the points of
`X` form an infinite set with no accumulation point. -/
theorem not_limitPointCompact_of_discreteTopology [Infinite X] :
    ¬∀ s : Set (OpenExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s) := fun h ↦ by
  obtain ⟨z, hz⟩ := h _ (infinite_range_of_injective some_injective)
  exact not_accPt_range_some z hz

/-- If `X` is discrete and uncountable, its open extension is not Lindelöf: it would make `X`
Lindelöf, and an uncountable discrete space is not. -/
theorem not_lindelofSpace_of_discreteTopology [Uncountable X] :
    ¬LindelofSpace (OpenExtension X) := by
  rw [lindelofSpace_iff]
  intro _
  exact not_countable (countable_of_countableExtent (X := X) countableExtent_of_lindelofSpace)

/-- The open extension of a discrete space is compact if and only if the space is finite. -/
theorem compactSpace_iff_finite : CompactSpace (OpenExtension X) ↔ Finite X := by
  rw [compactSpace_iff]
  exact ⟨fun _ ↦ finite_of_compact_of_discrete, fun _ ↦ inferInstance⟩

/-- In the open extension of a discrete space, every closed set other than the whole space is a
discrete subspace: it misses the new point, and each of its points `x` is cut out of it by the open
set `{x, p}`. -/
theorem discreteTopology_of_isClosed {s : Set (OpenExtension X)} (hs : IsClosed s)
    (hne : s ≠ univ) : DiscreteTopology s := by
  have hp : point ∉ s := fun h ↦ hne (eq_univ_of_isClosed_of_point_mem hs h)
  refine discreteTopology_iff_isOpen_singleton.2 fun ⟨z, hz⟩ ↦ ?_
  cases z with
  | point => exact (hp hz).elim
  | coe x =>
    refine ⟨insert point (some '' {x}), isOpen_insert_point_image (isOpen_discrete _), ?_⟩
    ext ⟨w, hw⟩
    simp only [image_singleton, mem_preimage, mem_insert_iff, mem_singleton_iff, Subtype.mk.injEq]
    constructor
    · rintro (rfl | rfl)
      · exact (hp hw).elim
      · rfl
    · intro h
      exact Or.inr h

end Discrete

end OpenExtension

end TopologyByExample
