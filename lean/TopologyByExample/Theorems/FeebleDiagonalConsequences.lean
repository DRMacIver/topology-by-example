/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularDiagonalSemiregularization
public import TopologyByExample.Theorems.AlmostHereditarilyLindelof
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Cardinals.CompactOpenCounts
import TopologyByExample.Theorems.Networks
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Consequences of a metrizable semiregularization

Closures of open sets and clopen sets are unchanged by semiregularization.
For a feebly compact space with a regular Gδ diagonal, the resulting topology
is compact metrizable. This controls arbitrary families of open sets as well
as the clopen sets and the exteriors of cozero sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace Semireg

/-- The closure of an open set is closed in the semiregularization. -/
theorem isClosed_closure_open {U : Set X} (hu : IsOpen U) :
    IsClosed (ofSemireg ⁻¹' closure U) := by
  have hs : closure U ⊆ toSemireg ⁻¹' closure (ofSemireg ⁻¹' U) :=
    (show MapsTo toSemireg U (ofSemireg ⁻¹' U) from fun _ hx ↦ hx).closure continuous_toSemireg
  have eq : ofSemireg ⁻¹' closure U = closure (ofSemireg ⁻¹' U) :=
    Subset.antisymm (fun _ hx ↦ hs hx) (closure_subset_closure hu)
  rw [eq]
  exact isClosed_closure

/-- A clopen set remains clopen in the semiregularization. -/
theorem isClopen_of_clopen {U : Set X} (hu : IsClopen U) : IsClopen (ofSemireg ⁻¹' U) := by
  have hcl := isClosed_closure_open hu.isOpen
  have hop := isOpen_interior_closure hu.isOpen
  rw [hu.isClosed.closure_eq] at hcl hop
  rw [hu.isOpen.interior_eq] at hop
  exact ⟨hcl, hop⟩

/-- A hereditarily Lindelöf semiregularization controls the closures
of all open families. -/
theorem almostHereditarilyLindelof [HereditarilyLindelofSpace (Semireg X)] :
    AlmostHereditarilyLindelof X := by
  intro U ho
  let V (u : U) := ofSemireg ⁻¹' interior (closure u.val)
  obtain ⟨S, hc, he⟩ := eq_open_union_countable V
    (fun u ↦ isOpen_interior_closure (ho _ u.property))
  refine ⟨Subtype.val '' S, image_subset_iff.mpr (fun u _ ↦ u.property), hc.image _, fun x hx ↦ ?_⟩
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp hx
  have h : toSemireg x ∈ ⋃ u, V u :=
    mem_iUnion.mpr ⟨⟨u, hu⟩, (ho _ hu).subset_interior_closure hxu⟩
  obtain ⟨v, hv, hxv⟩ := mem_iUnion₂.mp (he.symm.subset h)
  exact mem_iUnion₂.mpr ⟨v.val, mem_image_of_mem _ hv, interior_subset hxv⟩

/-- A perfectly normal semiregularization makes every exterior cozero. -/
theorem cozeroComplemented [PerfectlyNormalSpace (Semireg X)] : CozeroComplementedSpace X := by
  constructor
  intro U hu
  refine ⟨(closure U)ᶜ, ?_, disjoint_compl_right.mono_left subset_closure, ?_⟩
  · unfold IsCozero
    rw [compl_compl]
    exact (isZeroSet_of_closed_perfectlyNormal
      (isClosed_closure_open hu.isOpen)).preimage continuous_toSemireg
  · intro x
    rw [closure_union]
    exact (em (x ∈ closure U)).imp_right fun hx ↦ subset_closure hx

end Semireg

namespace RegularGDeltaDiagonal

/-- Countable subfamilies suffice after replacing opens by their closures. -/
theorem almostHereditarilyLindelof (hf : FeeblyCompactSpace X) (h : RegularGDeltaDiagonal X) :
    AlmostHereditarilyLindelof X := by
  obtain ⟨_, _⟩ := compact_semireg hf h
  exact Semireg.almostHereditarilyLindelof

/-- A feebly compact space with regular Gδ diagonal is cozero complemented. -/
theorem cozeroComplemented (hf : FeeblyCompactSpace X) (h : RegularGDeltaDiagonal X) :
    CozeroComplementedSpace X := by
  have := (compact_semireg hf h).2
  exact Semireg.cozeroComplemented

/-- The compact metrizable semiregularization has the same clopen sets. -/
theorem countablyManyClopenSets (hf : FeeblyCompactSpace X) (h : RegularGDeltaDiagonal X) :
    CountablyManyClopenSets X := by
  obtain ⟨hc, hm⟩ := compact_semireg hf h
  have : CountableKNetwork (Semireg X) := CountableKNetwork.of_secondCountable
  have : CountablyManyClopenSets (Semireg X) := Cardinals.countablyManyClopenSets_of_compact
  let f (U : {U : Set X | IsClopen U}) : {U : Set (Semireg X) | IsClopen U} :=
    ⟨_, Semireg.isClopen_of_clopen U.property⟩
  exact Injective.countable (f := f) fun U V e ↦ Subtype.ext (Set.ext fun x ↦
    show x ∈ U.val ↔ x ∈ V.val from Set.ext_iff.mp (congrArg Subtype.val e) (Semireg.toSemireg x))

end RegularGDeltaDiagonal

end TopologyByExample
