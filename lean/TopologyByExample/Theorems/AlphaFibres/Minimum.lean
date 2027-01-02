/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFibres.Comparison
public import TopologyByExample.Theorems.AlphaFibres.Height
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaMoving.Quotients
import all TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Only points of the derivative need to be collapsed

For proper maps with first-countable fibres the test reduces to
compact first-countable subsets of the derivative. In particular,
when the derivative is countable and compact a single quotient
realises the weakest profile among all proper images.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

universe u

variable {X : Type u} {Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  [T2Space X] {F : Set X} {x : X} {f : X → Y} {g : X → Z} {y : Y} {z : Z} {k : Kind}

namespace Fibres

/-- One point of one image suffices for every compact fibre anywhere,
provided that the first fibre is countable and contains the derivative
and the map is injective elsewhere. -/
theorem minimum (hf : Continuous f) (hc : IsClosedMap f) (hs : Surjective f)
    (hi : InjOn f (f ⁻¹' {y})ᶜ) (hF : IsCompact (f ⁻¹' {y})) (hn : (f ⁻¹' {y}).Countable)
    (ho : ∀ a, f a ≠ y → IsOpen ({a} : Set X)) (h : Selects k y)
    (hg : IsProperMap g) (ht : Surjective g) : Space k Z := by
  constructor
  intro z
  exact compare hf hc hs hi hF hg.continuous hg.isClosedMap ht
    (hg.isCompact_preimage isCompact_singleton) (fun a ha ↦ ho a ha.2)
    (hn.mono sdiff_subset) h

/-- A comparison in which the first map is a collapse. -/
theorem via_collapse (hF : IsCompact F) (hx : x ∈ F) (h : Selects k (Collapse.mk F x))
    (hg : Continuous g) (hd : IsClosedMap g) (ht : Surjective g) (hK : IsCompact (g ⁻¹' {z}))
    (ho : ∀ a ∈ (g ⁻¹' {z}) \ F, IsOpen ({a} : Set X))
    (hn : (F \ g ⁻¹' {z}).Countable) : Selects k z := by
  refine compare Collapse.continuous_mk (Collapse.isClosedMap_mk hF.isClosed)
    Collapse.surjective_mk ?_ ?_ hg hd ht hK ?_ ?_ h <;> rw [collapse_fibre hx]
  · intro a ha b _ he
    exact (Collapse.mk_eq_mk_iff.mp he).resolve_right fun e ↦ ha e.1
  · exact hF
  · exact ho
  exact hn

/-- Isolated points can be left out of the collapsing set. -/
theorem via_derivative (hg : Continuous g) (hd : IsClosedMap g) (ht : Surjective g)
    (hK : IsCompact (g ⁻¹' {z}))
    (h : ∀ a ∈ (g ⁻¹' {z}) ∩ cbDerivedSet univ,
      Selects k (Collapse.mk ((g ⁻¹' {z}) ∩ cbDerivedSet univ) a)) : Selects k z := by
  let D := (g ⁻¹' {z}) ∩ cbDerivedSet univ
  have hc : IsCompact D := hK.inter_right (WeaklySigmaDiscreteSpace.closed_derivative isClosed_univ)
  rcases D.eq_empty_or_nonempty with he | ⟨a, ha⟩
  · have ho (a) (ha : g a = z) : IsOpen ({a} : Set X) := by
      apply not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp
      exact fun hn ↦ (he.subset ⟨ha, hn⟩).elim
    have hm : (g ⁻¹' {z}).Finite :=
      hK.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun a ha ↦
        ⟨_, ho a ha, inter_eq_left.mpr (singleton_subset_iff.mpr ha)⟩)
    apply selects_of_finite_fibre hg hd ht hm
    intro a ha s hs _
    exact ((hs 0).2.1 (Finite.of_sdiff
      ((hs 0).2.2 _ ((ho a ha).mem_nhds rfl)) (finite_singleton _))).elim
  refine via_collapse hc ha (h a ha) hg hd ht hK (fun a e ↦ ?_) ?_
  · exact not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp fun he ↦ e.2 ⟨e.1, he⟩
  exact countable_empty.mono fun _ p ↦ (p.2 p.1.1).elim

end Fibres

/-- Collapse only subsets of the nonisolated points. -/
theorem properImages_derivative : ProperImages k X ↔
    ∀ K ⊆ cbDerivedSet (univ : Set X), IsCompact K → FirstCountableTopology K →
      ∀ x ∈ K, Selects k (Collapse.mk K x) := by
  refine ⟨fun h K _ ↦ properImages_iff.mp h K, fun h Y _ f hp ↦ ⟨fun y ↦ ?_⟩⟩
  have hk := hp.proper.isCompact_preimage (isCompact_singleton (x := y))
  have := hp.first y
  refine Fibres.via_derivative hp.proper.continuous hp.proper.isClosedMap hp.onto hk
    (h _ inter_subset_right ?_ ?_)
  · exact hk.inter_right (WeaklySigmaDiscreteSpace.closed_derivative isClosed_univ)
  exact (IsEmbedding.inclusion inter_subset_left).isInducing.firstCountableTopology

end TopologyByExample.Alpha
