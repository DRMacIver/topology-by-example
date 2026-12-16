/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.DiscreteSubset
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Separation.Basic
import Mathlib.Topology.WithTopology
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.SparseTwin046`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CocountableTopology
section _Consolidated_001

/-!
# The cocountable topology

`TopologyByExample.CocountableTopology X` is the type `X` with the *cocountable topology*: a set
is open if it is empty or its complement is countable. Its closed sets are the countable sets and
the whole space. It is defined after Mathlib's `CofiniteTopology`, as `WithTopology X` for the
topology `TopologyByExample.cocountableTopology X`.

If `X` is countable, every subset is closed and the topology is discrete. For every `X` the
space is T₁ (singletons are countable), Lindelöf (one open set of a cover leaves out only countably
many points) and anticompact (an infinite set contains a countably infinite set `t`, and the open
sets omitting all of `t` but one point cover the space with no finite subcover of `t`); so its
compact sets are exactly its finite sets and its convergent sequences are eventually constant. If
`X` is uncountable, any two nonempty open sets meet (the space is hyperconnected), a countable set
is closed and not dense (the space is not separable), and a nowhere dense set is countable (the
space is of second category).

## Main definitions

* `TopologyByExample.cocountableTopology X`: the cocountable topology on `X`.
* `TopologyByExample.CocountableTopology X`: the type `X` with this topology.
* `TopologyByExample.CocountableTopology.of`: the identity equivalence `X ≃ CocountableTopology X`.

## Main statements

* `TopologyByExample.CocountableTopology.isOpen_iff`, `.isClosed_iff`: the open and closed sets.
* `TopologyByExample.CocountableTopology.discreteTopology`: for countable `X`, discreteness.
* `TopologyByExample.CocountableTopology.t1Space`, `.lindelofSpace`, `.anticompactSpace`: for every
  `X`, the space is T₁, Lindelöf and anticompact.
* `TopologyByExample.CocountableTopology.isCompact_iff_finite`,
  `TopologyByExample.CocountableTopology.tendsto_nhds_iff`: compact sets are the finite sets, and a
  sequence converges to `x` if and only if it is eventually equal to `x`.
* `TopologyByExample.CocountableTopology.nonempty`, `.preirreducibleSpace`, `.not_separableSpace`,
  `.not_isMeagre_univ`: for uncountable `X`, the space is nonempty, hyperconnected, not separable
  and of second category.

## Tags

cocountable topology, countable complement topology, Lindelöf, not separable, anticompact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The *cocountable topology* on `X`: a set is open if it is empty or its complement is
countable. -/
@[instance_reducible]
def cocountableTopology (X : Type*) : TopologicalSpace X where
  IsOpen s := s.Nonempty → sᶜ.Countable
  isOpen_univ := by simp
  isOpen_inter s t := by
    rintro hs ht ⟨x, hxs, hxt⟩
    rw [compl_inter]
    exact (hs ⟨x, hxs⟩).union (ht ⟨x, hxt⟩)
  isOpen_sUnion := by
    rintro s h ⟨x, t, hts, hzt⟩
    rw [compl_sUnion]
    exact (h t hts ⟨x, hzt⟩).mono (sInter_subset_of_mem (mem_image_of_mem _ hts))

/-- The type `X` with the cocountable topology, whose open sets are the empty set and the sets
with countable complement. -/
abbrev CocountableTopology (X : Type*) :=
  WithTopology X (cocountableTopology X)

namespace CocountableTopology

variable {X : Type*}

/-- The identity equivalence between `X` and `CocountableTopology X`. -/
def of : X ≃ CocountableTopology X :=
  (WithTopology.equiv _ _).symm

/-- A set is open in the cocountable topology if and only if it is empty or its complement is
countable. -/
theorem isOpen_iff {s : Set (CocountableTopology X)} : IsOpen s ↔ s.Nonempty → sᶜ.Countable := by
  rw [WithTopology.isOpen_iff]
  change (_ : Set X).Nonempty → _ ↔ _
  rw [← preimage_compl]
  constructor
  · rintro h ⟨x, hx⟩
    exact (h ⟨x.ofTopology, hx⟩).preimage (WithTopology.ofTopology_injective _)
  · rintro h ⟨x, hx⟩
    exact (h ⟨_, hx⟩).preimage (WithTopology.toTopology_injective _)

/-- A set is open in the cocountable topology if and only if it is empty or its complement is
countable. -/
theorem isOpen_iff' {s : Set (CocountableTopology X)} : IsOpen s ↔ s = ∅ ∨ sᶜ.Countable := by
  simp only [isOpen_iff, ← ne_empty_iff_nonempty, or_iff_not_imp_left]

/-- A set is closed in the cocountable topology if and only if it is the whole space or it is
countable. -/
theorem isClosed_iff {s : Set (CocountableTopology X)} : IsClosed s ↔ s = univ ∨ s.Countable := by
  simp only [← isOpen_compl_iff, isOpen_iff', compl_compl, compl_empty_iff]

/-- A countable set is closed in the cocountable topology. -/
theorem _root_.Set.Countable.isClosed_cocountableTopology {s : Set (CocountableTopology X)}
    (hs : s.Countable) : IsClosed s :=
  isClosed_iff.2 (Or.inr hs)

/-- If `X` is countable, the cocountable topology on `X` is discrete: every subset is
countable, so closed. -/
theorem discreteTopology [Countable X] : DiscreteTopology (CocountableTopology X) :=
  have : Countable (CocountableTopology X) := (of (X := X)).symm.injective.countable
  discreteTopology_iff_forall_isClosed.2 fun s ↦ s.to_countable.isClosed_cocountableTopology

/-- The cocountable topology is T₁: singletons are countable, so closed. -/
instance t1Space : T1Space (CocountableTopology X) :=
  ⟨fun x ↦ (countable_singleton x).isClosed_cocountableTopology⟩

/-- The cocountable topology is Lindelöf: one member of an open cover containing a point leaves out
only countably many points, and one member for each of these completes a countable subcover. -/
instance lindelofSpace : LindelofSpace (CocountableTopology X) := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcover ↦ ?_⟩
  rcases isEmpty_or_nonempty (CocountableTopology X) with hX | ⟨⟨x⟩⟩
  · exact ⟨∅, countable_empty, fun y ↦ (IsEmpty.false y).elim⟩
  have hmem (y : CocountableTopology X) : ∃ i, y ∈ U i := mem_iUnion.1 (hcover (mem_univ y))
  choose f hf using hmem
  refine ⟨insert (f x) (f '' (U (f x))ᶜ), ((isOpen_iff.1 (hU (f x)) ⟨x, hf x⟩).image f).insert _,
    fun y _ ↦ ?_⟩
  by_cases hy : y ∈ U (f x)
  · exact mem_biUnion (mem_insert _ _) hy
  · exact mem_biUnion (mem_insert_of_mem _ (mem_image_of_mem f hy)) (hf y)

/-- The cocountable topology is anticompact: an infinite set `s` contains a countably infinite set
`t`, and the open sets `(t \ {x})ᶜ` for `x ∈ t` cover `s` with no finite subcover. -/
instance anticompactSpace : AnticompactSpace (CocountableTopology X) := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hinf
  obtain ⟨t, hts, htc, hti⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  have hopen (x : t) : IsOpen ((t \ {(x : CocountableTopology X)})ᶜ) :=
    (htc.mono sdiff_subset).isClosed_cocountableTopology.isOpen_compl
  have hcover : s ⊆ ⋃ x : t, (t \ {(x : CocountableTopology X)})ᶜ := by
    intro y _
    by_cases hy : y ∈ t
    · exact mem_iUnion.2 ⟨⟨y, hy⟩, fun h ↦ h.2 rfl⟩
    · obtain ⟨x, hx⟩ := hti.nonempty
      exact mem_iUnion.2 ⟨⟨x, hx⟩, fun h ↦ hy h.1⟩
  obtain ⟨F, hF⟩ := hs.elim_finite_subcover _ hopen hcover
  obtain ⟨y, hyt, hyF⟩ := (hti.sdiff ((F.finite_toSet.image Subtype.val))).nonempty
  obtain ⟨x, hxF, hyx⟩ := mem_iUnion₂.1 (hF (hts hyt))
  refine hyF ⟨x, hxF, ?_⟩
  by_contra hne
  exact hyx ⟨hyt, Ne.symm hne⟩

/-- In the cocountable topology, the compact sets are exactly the finite sets. -/
theorem isCompact_iff_finite {s : Set (CocountableTopology X)} : IsCompact s ↔ s.Finite :=
  ⟨AnticompactSpace.finite_of_isCompact s, Set.Finite.isCompact⟩

/-- In the cocountable topology, a sequence converges to `x` if and only if it is eventually equal
to `x`. -/
theorem tendsto_nhds_iff {u : ℕ → CocountableTopology X} {x : CocountableTopology X} :
    Tendsto u atTop (𝓝 x) ↔ ∀ᶠ n in atTop, u n = x := by
  refine ⟨AnticompactSpace.sequentiallyDiscreteSpace.eventually_eq_of_tendsto u x, fun h ↦ ?_⟩
  exact tendsto_nhds_of_eventually_eq h

section Uncountable

variable [Uncountable X]

/-- An uncountable cocountable topology has uncountably many points. -/
theorem uncountable : Uncountable (CocountableTopology X) :=
  (of (X := X)).injective.uncountable

/-- An uncountable cocountable topology is nonempty. -/
theorem nonempty : Nonempty (CocountableTopology X) :=
  have := uncountable (X := X)
  inferInstance

/-- In an uncountable cocountable topology, any two nonempty open sets meet: otherwise the whole
space would be the union of their two countable complements. -/
theorem nonempty_inter {U V : Set (CocountableTopology X)} (hU : IsOpen U) (hV : IsOpen V)
    (hU' : U.Nonempty) (hV' : V.Nonempty) : (U ∩ V).Nonempty := by
  have := uncountable (X := X)
  by_contra h
  rw [not_nonempty_iff_eq_empty] at h
  apply not_countable_univ (α := CocountableTopology X)
  rw [← compl_empty, ← h, compl_inter]
  exact (isOpen_iff.1 hU hU').union (isOpen_iff.1 hV hV')

/-- An uncountable cocountable topology is hyperconnected: any two nonempty open sets meet. -/
instance preirreducibleSpace : PreirreducibleSpace (CocountableTopology X) :=
  ⟨fun _ _ hU hV ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ by
    simpa using nonempty_inter hU hV ⟨x, hxU⟩ ⟨y, hyV⟩⟩

/-- An uncountable cocountable topology is not separable: a countable set is closed, so it is its
own closure, which is not the whole space. -/
theorem not_separableSpace : ¬SeparableSpace (CocountableTopology X) := fun _ ↦ by
  have := uncountable (X := X)
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (CocountableTopology X)
  apply not_countable_univ (α := CocountableTopology X)
  rw [← hDd.closure_eq, hDc.isClosed_cocountableTopology.closure_eq]
  exact hDc

/-- An uncountable cocountable topology is of second category: a nowhere dense set has a closure
other than the whole space, so it is countable, and countably many countable sets do not cover an
uncountable set. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set (CocountableTopology X)) := by
  intro h
  have := uncountable (X := X)
  obtain ⟨S, hSn, hSc, hS⟩ := isMeagre_iff_countable_union_isNowhereDense.1 h
  have hcount (t : Set (CocountableTopology X)) (ht : t ∈ S) : t.Countable := by
    rcases isClosed_iff.1 (isClosed_closure (s := t)) with h1 | h1
    · have hnd := hSn t ht
      rw [IsNowhereDense, h1, interior_univ] at hnd
      obtain ⟨x⟩ : Nonempty (CocountableTopology X) := inferInstance
      exact absurd (hnd ▸ mem_univ x) (notMem_empty x)
    · exact h1.mono subset_closure
  exact not_countable_univ ((hSc.sUnion fun t ht ↦ hcount t ht).mono hS)

end Uncountable

end CocountableTopology

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.FortissimoSpaces
section _Consolidated_002

/-!
# Fortissimo spaces

The *fortissimo space* on a set `X` is `X` with one new point `p` adjoined: every point of `X` is
isolated, and the open sets containing `p` are the sets containing `p` whose complement is
countable. It is the one-point Lindelöfication of the discrete space `X`, as the Fort space is its
one-point compactification: the cocountable sets play the part of the cofinite ones.

Every set containing `p` is closed, so an open set containing `p` is clopen, and the space is
zero-dimensional; a set not containing `p` is closed exactly when it is countable. One member of
an open cover containing `p` leaves out countably many points, so the space is Lindelöf. A
countably infinite subset of `X` is closed and discrete, so the space is anticompact: its compact
sets are its finite sets. For countable `X` every subset is open and the space is discrete. For
uncountable `X`, `p` is the only point that is not isolated, so the space is almost discrete; and
splitting `X` into two uncountable sets `A` and `B`, the closure of the open set `A` is `A ∪ {p}`,
which is not open, so the space is not extremally disconnected.

## Main definitions

* `TopologyByExample.Fortissimo X`: the fortissimo space on `X`, with its topology.
* `TopologyByExample.Fortissimo.point`: the new point.
* `TopologyByExample.Fortissimo.some`: the inclusion of `X`, also available as a coercion.

## Main statements

* `TopologyByExample.Fortissimo.isOpen_iff`, `TopologyByExample.Fortissimo.isClosed_iff`: the open
  and the closed sets; `TopologyByExample.Fortissimo.mem_nhds_point_iff`: the neighbourhoods of the
  new point.
* `TopologyByExample.Fortissimo.lindelofSpace`, `TopologyByExample.Fortissimo.anticompactSpace`,
  `TopologyByExample.Fortissimo.zeroDimensionalSpace`: Lindelöf, anticompact and zero-dimensional
  for every `X`.
* `TopologyByExample.Fortissimo.discreteTopology`: discrete for countable `X`.
* `TopologyByExample.Fortissimo.almostDiscreteSpace`,
  `TopologyByExample.Fortissimo.not_countable`,
  `TopologyByExample.Fortissimo.not_extremallyDisconnected`: for uncountable `X`, almost discrete,
  uncountable and not extremally disconnected.
* `TopologyByExample.Fortissimo.isCompact_iff_finite`: the compact sets are the finite sets.
* `TopologyByExample.Fortissimo.tendsto_nhds_iff`: a sequence converges to a point only if it is
  eventually equal to it.
* `TopologyByExample.Fortissimo.isClosed_and_isDiscrete_of_countable`: a countable set of points of
  `X` is closed and discrete.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 25.

## Tags

fortissimo space, one-point Lindelöfication, cocountable, almost discrete, anticompact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- An infinite type is in bijection with the sum of two copies of itself. -/
theorem nonempty_sum_self_equiv (X : Type*) [Infinite X] : Nonempty (X ⊕ X ≃ X) :=
  Cardinal.eq.1 <| by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.add_eq_self (Cardinal.aleph0_le_mk X)]

/-- The fortissimo space on `X`: `X` with one new point adjoined, the points of `X` isolated and
the open sets containing the new point those with countable complement. The topology is the
instance `Fortissimo.instTopologicalSpace`. -/
def Fortissimo (X : Type*) : Type _ := Option X

namespace Fortissimo

variable {X : Type*}

/-- The new point of the fortissimo space. -/
@[match_pattern] def point : Fortissimo X := Option.none

/-- The inclusion of `X` in the fortissimo space. -/
@[coe, match_pattern] def some : X → Fortissimo X := Option.some

/-- The points of `X` are points of the fortissimo space. -/
instance : CoeTC X (Fortissimo X) := ⟨some⟩

/-- The fortissimo space always has a point, the new one. -/
instance : Inhabited (Fortissimo X) := ⟨point⟩

/-- Recursor for `Fortissimo` using the forms `point` and `↑x`. -/
@[elab_as_elim, induction_eliminator, cases_eliminator]
protected def rec {C : Fortissimo X → Sort*} (point : C point) (coe : ∀ x : X, C x) :
    ∀ z : Fortissimo X, C z
  | Option.none => point
  | Option.some x => coe x

/-- The inclusion of `X` in the fortissimo space is injective. -/
theorem some_injective : Function.Injective (some : X → Fortissimo X) :=
  Option.some_injective X

/-- Two points of `X` are equal in the fortissimo space if and only if they are equal. -/
@[simp, norm_cast]
theorem some_inj {x y : X} : (x : Fortissimo X) = y ↔ x = y :=
  some_injective.eq_iff

/-- A point of `X` is not the new point. -/
@[simp]
theorem some_ne_point (x : X) : (x : Fortissimo X) ≠ point :=
  nofun

/-- The new point is not a point of `X`. -/
@[simp]
theorem point_ne_some (x : X) : point ≠ (x : Fortissimo X) :=
  nofun

/-- The trace on `X` of a singleton of a point of `X`. -/
@[simp]
theorem preimage_some_singleton_some (x : X) : some ⁻¹' {(x : Fortissimo X)} = {x} := by
  ext
  simp

/-- The trace on `X` of the new point is empty. -/
@[simp]
theorem preimage_some_singleton_point : some ⁻¹' {(point : Fortissimo X)} = ∅ := by
  ext
  simp

/-- A set not containing the new point is the image of its trace on `X`. -/
theorem image_some_preimage_some {s : Set (Fortissimo X)} (hs : point ∉ s) :
    some '' (some ⁻¹' s) = s := by
  ext z
  cases z with
  | point => simp [hs]
  | coe x => simp

/-- The fortissimo space on a countable type is countable. -/
instance [Countable X] : Countable (Fortissimo X) :=
  inferInstanceAs (Countable (Option X))

/-- The fortissimo space on an uncountable type is uncountable. -/
instance [Uncountable X] : Uncountable (Fortissimo X) :=
  some_injective.uncountable

/-- The fortissimo space on `X` is countable if and only if `X` is. -/
theorem countable_iff : Countable (Fortissimo X) ↔ Countable X :=
  ⟨fun _ ↦ some_injective.countable, fun _ ↦ inferInstance⟩

/-- The fortissimo space on an uncountable set is not countable. -/
theorem not_countable [Uncountable X] : ¬Countable (Fortissimo X) :=
  _root_.not_countable

/-- The topology of the fortissimo space: a set is open if, when it contains the new point, its
complement is countable. -/
instance instTopologicalSpace : TopologicalSpace (Fortissimo X) where
  IsOpen s := point ∈ s → (some ⁻¹' s)ᶜ.Countable
  isOpen_univ _ := by simp
  isOpen_inter s t hs ht := fun ⟨hps, hpt⟩ ↦ by
    rw [preimage_inter, compl_inter]
    exact (hs hps).union (ht hpt)
  isOpen_sUnion S hS := fun hp ↦ by
    obtain ⟨s, hsS, hps⟩ := mem_sUnion.1 hp
    exact (hS s hsS hps).mono (compl_subset_compl.2 (preimage_mono (subset_sUnion_of_mem hsS)))

/-- A set is open if and only if, when it contains the new point, its trace on `X` has countable
complement. -/
theorem isOpen_iff {s : Set (Fortissimo X)} :
    IsOpen s ↔ (point ∈ s → (some ⁻¹' s)ᶜ.Countable) :=
  Iff.rfl

/-- A set not containing the new point is open. -/
theorem isOpen_of_point_notMem {s : Set (Fortissimo X)} (hs : point ∉ s) : IsOpen s :=
  fun h ↦ absurd h hs

/-- A set containing the new point is closed. -/
theorem isClosed_of_point_mem {s : Set (Fortissimo X)} (hs : point ∈ s) : IsClosed s :=
  isOpen_compl_iff.1 (isOpen_of_point_notMem (by simpa using hs))

/-- A set is closed if and only if, when it does not contain the new point, its trace on `X` is
countable. -/
theorem isClosed_iff {s : Set (Fortissimo X)} :
    IsClosed s ↔ (point ∉ s → (some ⁻¹' s).Countable) := by
  rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, compl_compl, mem_compl_iff]

/-- A set whose trace on `X` is countable is closed. -/
theorem isClosed_of_countable {s : Set (Fortissimo X)} (hs : (some ⁻¹' s).Countable) :
    IsClosed s :=
  isClosed_iff.2 fun _ ↦ hs

/-- Every point of `X` is isolated. -/
theorem isOpen_singleton_some (x : X) : IsOpen ({(x : Fortissimo X)} : Set (Fortissimo X)) :=
  isOpen_of_point_notMem (by simp)

/-- The neighbourhoods of a point of `X` are the sets containing it. -/
theorem nhds_some (x : X) : 𝓝 (x : Fortissimo X) = pure (x : Fortissimo X) :=
  (isOpen_singleton_iff_nhds_eq_pure _).1 (isOpen_singleton_some x)

/-- Every singleton of a point of `X` is clopen. -/
theorem isClopen_singleton_some (x : X) : IsClopen ({(x : Fortissimo X)} : Set (Fortissimo X)) :=
  ⟨isClosed_of_countable (by simp), isOpen_singleton_some x⟩

/-- The neighbourhoods of the new point are the sets containing it whose trace on `X` has countable
complement; all of them are open. -/
theorem mem_nhds_point_iff {s : Set (Fortissimo X)} :
    s ∈ 𝓝 (point : Fortissimo X) ↔ point ∈ s ∧ (some ⁻¹' s)ᶜ.Countable := by
  refine ⟨fun hs ↦ ?_, fun ⟨hp, hc⟩ ↦ IsOpen.mem_nhds (fun _ ↦ hc) hp⟩
  obtain ⟨t, hts, ht, hpt⟩ := mem_nhds_iff.1 hs
  exact ⟨hts hpt, (ht hpt).mono (compl_subset_compl.2 (preimage_mono hts))⟩

/-- For countable `X` the fortissimo space is discrete: every set is open. -/
theorem discreteTopology [Countable X] : DiscreteTopology (Fortissimo X) :=
  discreteTopology_iff_forall_isOpen.2 fun _ _ ↦ Set.to_countable _

/-- The fortissimo space is T₁: a singleton of a point of `X` has countable trace, and the
singleton of the new point contains it. -/
instance t1Space : T1Space (Fortissimo X) :=
  ⟨fun z ↦ by
    cases z with
    | point => exact isClosed_of_point_mem rfl
    | coe x => exact (isClopen_singleton_some x).isClosed⟩

/-- The fortissimo space is Hausdorff: a point of `X` and any other point are separated by the
singleton of the first and its complement. -/
instance t2Space : T2Space (Fortissimo X) := by
  have key (x : X) (z : Fortissimo X) (h : (x : Fortissimo X) ≠ z) :
      ∃ u v : Set (Fortissimo X), IsOpen u ∧ IsOpen v ∧ (x : Fortissimo X) ∈ u ∧ z ∈ v ∧
        Disjoint u v :=
    ⟨{(x : Fortissimo X)}, {(x : Fortissimo X)}ᶜ, isOpen_singleton_some x,
      (isClopen_singleton_some x).isClosed.isOpen_compl, rfl, mem_compl_singleton_iff.2 h.symm,
      disjoint_compl_right⟩
  refine ⟨fun y z hyz ↦ ?_⟩
  cases y with
  | coe x => exact key x z hyz
  | point =>
    cases z with
    | point => exact absurd rfl hyz
    | coe x =>
      obtain ⟨u, v, hu, hv, hxu, hzv, huv⟩ := key x point hyz.symm
      exact ⟨v, u, hv, hu, hzv, hxu, huv.symm⟩

/-- The fortissimo space is Lindelöf: a member of an open cover containing the new point leaves
out only countably many points, and a countable set is Lindelöf. -/
instance lindelofSpace : LindelofSpace (Fortissimo X) := by
  refine ⟨isLindelof_iff_countable_subcover.2 fun {ι} U hU hcover ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover (mem_univ point))
  have hc : ((U i)ᶜ).Countable := by
    refine ((hU i hi).image some).mono fun z hz ↦ ?_
    cases z with
    | point => exact absurd hi hz
    | coe x => exact ⟨x, hz, rfl⟩
  obtain ⟨r, hr, hrU⟩ := hc.isLindelof.elim_countable_subcover U hU fun z _ ↦ hcover (mem_univ z)
  refine ⟨insert i r, hr.insert i, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i
  · exact mem_iUnion₂.2 ⟨i, mem_insert _ _, hz⟩
  · obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.1 (hrU hz)
    exact mem_iUnion₂.2 ⟨j, mem_insert_of_mem _ hj, hzj⟩

/-- **Countable sets are closed and discrete.** A countable set of points of `X` is closed in the
fortissimo space, and discrete as a subspace. -/
theorem isClosed_and_isDiscrete_of_countable {A : Set X} (hA : A.Countable) :
    IsClosed (some '' A : Set (Fortissimo X)) ∧ IsDiscrete (some '' A : Set (Fortissimo X)) := by
  refine ⟨isClosed_of_countable (by rwa [some_injective.preimage_image]),
    isDiscrete_iff_forall_mem_exists_isOpen.2 ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  refine ⟨{(x : Fortissimo X)}, isOpen_singleton_some x, ?_⟩
  ext z
  simp only [mem_inter_iff, mem_singleton_iff, mem_image, and_iff_left_iff_imp]
  rintro rfl
  exact ⟨x, hx, rfl⟩

/-- The fortissimo space is anticompact: if a compact set were infinite, it would contain a
countably infinite set of points of `X`, which is closed and discrete, hence compact and finite. -/
instance anticompactSpace : AnticompactSpace (Fortissimo X) := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  obtain ⟨T, hTK, hTc, hTi⟩ :=
    (show K.Infinite from hinf).sdiff (finite_singleton point) |>.exists_subset_countable_infinite
  have hT : some '' (some ⁻¹' T) = T :=
    image_some_preimage_some fun h ↦ (hTK h).2 rfl
  obtain ⟨hcl, hdisc⟩ := isClosed_and_isDiscrete_of_countable (X := X) (hTc.preimage some_injective)
  rw [hT] at hcl hdisc
  exact hTi ((hK.of_isClosed_subset hcl (hTK.trans sdiff_subset)).finite hdisc)

/-- **Compact sets are finite.** In the fortissimo space, the compact sets are exactly the finite
sets. -/
theorem isCompact_iff_finite {s : Set (Fortissimo X)} : IsCompact s ↔ s.Finite :=
  ⟨AnticompactSpace.finite_of_isCompact s, Set.Finite.isCompact⟩

/-- **Convergent sequences are eventually constant.** In the fortissimo space, a sequence converges
to a point if and only if it is eventually equal to it. -/
theorem tendsto_nhds_iff {u : ℕ → Fortissimo X} {z : Fortissimo X} :
    Tendsto u atTop (𝓝 z) ↔ ∀ᶠ n in atTop, u n = z :=
  ⟨AnticompactSpace.sequentiallyDiscreteSpace.eventually_eq_of_tendsto u z,
    tendsto_nhds_of_eventually_eq⟩

/-- The fortissimo space is zero-dimensional: the singletons of points of `X` are clopen, and so
is every open set containing the new point, since every set containing it is closed. -/
instance zeroDimensionalSpace : ZeroDimensionalSpace (Fortissimo X) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := {s | IsClopen s}) (fun _ h ↦ h) ?_
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen)
    fun z U hz hU ↦ ?_
  cases z with
  | point => exact ⟨U, ⟨isClosed_of_point_mem hz, hU⟩, hz, subset_rfl⟩
  | coe x =>
    exact ⟨{(x : Fortissimo X)}, isClopen_singleton_some x, rfl, singleton_subset_iff.2 hz⟩

/-- The new point lies in the closure of every uncountable set of points of `X`: a neighbourhood
of it leaves out only countably many of them. -/
theorem point_mem_closure {A : Set X} (hA : ¬A.Countable) :
    (point : Fortissimo X) ∈ closure (some '' A) := by
  refine mem_closure_iff.2 fun U hU hp ↦ ?_
  obtain ⟨x, hxA, hxU⟩ : (A \ (some ⁻¹' U)ᶜ).Nonempty :=
    nonempty_of_not_subset fun h ↦ hA ((hU hp).mono h)
  exact ⟨x, not_not.1 hxU, x, hxA, rfl⟩

section Uncountable

variable [Uncountable X]

/-- For uncountable `X` the new point is not isolated: the complement of its singleton is the
whole of `X`. -/
theorem not_isOpen_singleton_point : ¬IsOpen ({point} : Set (Fortissimo X)) := fun h ↦ by
  have hc := h rfl
  rw [preimage_some_singleton_point, compl_empty, countable_univ_iff] at hc
  exact _root_.not_countable hc

/-- For uncountable `X` the fortissimo space is almost discrete: the new point is its only point
that is not isolated. -/
theorem almostDiscreteSpace : AlmostDiscreteSpace (Fortissimo X) :=
  ⟨⟨point, not_isOpen_singleton_point, fun z hz ↦ by
    cases z with
    | point => exact absurd rfl hz
    | coe x => exact isOpen_singleton_some x⟩⟩

/-- For uncountable `X` the fortissimo space is not extremally disconnected: if `X` is the union of
two disjoint uncountable sets `A` and `B`, the closure of the open set `A` contains the new point
but no point of `B`, so its complement is not countable, and it is not open. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected (Fortissimo X) := by
  intro h
  obtain ⟨e⟩ := nonempty_sum_self_equiv X
  have hinj : (e ∘ Sum.inl).Injective := e.injective.comp Sum.inl_injective
  have hinj' : (e ∘ Sum.inr).Injective := e.injective.comp Sum.inr_injective
  have hunc {f : X → X} (hf : f.Injective) : ¬(range f).Countable := fun hc ↦ by
    have := hc.preimage hf
    rw [preimage_range, countable_univ_iff] at this
    exact _root_.not_countable this
  set A := range (e ∘ Sum.inl)
  have hclosed := h.open_closure (some '' A) (isOpen_of_point_notMem (by simp))
  have hc := hclosed (point_mem_closure (hunc hinj))
  refine hunc hinj' (hc.mono ?_)
  rintro _ ⟨y, rfl⟩ hy
  have hmem : (some (e (Sum.inr y)) : Fortissimo X) ∈ closure (some '' A) := hy
  obtain ⟨_, hxo, x, ⟨w, hw⟩, rfl⟩ := mem_closure_iff.1 hmem _
    (isOpen_singleton_some (e (Sum.inr y))) rfl
  rw [mem_singleton_iff, some_inj, ← hw] at hxo
  exact Sum.inl_ne_inr (e.injective hxo)

end Uncountable

end Fortissimo

end TopologyByExample

end
end _Consolidated_002
