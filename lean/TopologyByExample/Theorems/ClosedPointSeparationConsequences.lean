/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointTests
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalProperties
import all TopologyByExample.Theorems.NetworkMultiplicity
import all TopologyByExample.Theorems.CurveTestsPoints
import TopologyByExample.Operators.KolmogorovQuotient
import Mathlib.Tactic.TypeStar

/-!
# Closed point separation and connectedness

Small classes suffice for the separation property in pseudonormal spaces.
In the presence of compact point closures, common specialisations give
compactness and the fibres of the map to closed points give a closed partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Any finite family of open sets covering a point closure already covers
the whole space if any two point closures meet. -/
theorem CompactPointClosures.compact_of_ultraconnected [UltraconnectedSpace X]
    (hc : CompactPointClosures X) : CompactSpace X := by
  rcases isEmpty_or_nonempty X with h | hn
  · infer_instance
  obtain ⟨x⟩ := hn
  refine ⟨isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_⟩
  obtain ⟨s, hs⟩ := (hc x).elim_finite_subcover U ho ((subset_univ _).trans hcov)
  refine ⟨s, fun y _ ↦ ?_⟩
  obtain ⟨z, hzx, hzy⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
  obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp (hs hzx)
  exact mem_iUnion₂.mpr ⟨i, hi, (specializes_iff_mem_closure.mpr hzy).mem_open (ho i) hz⟩

namespace CountableClosedPointSeparation

/-- The part of an indistinguishability class outside a dispersion set has
at most one member. -/
theorem of_dispersion [PseudonormalSpace X] [HasCountableDispersionSet X] :
    CountableClosedPointSeparation X :=
  of_pseudonormal NetworkMultiplicity.dispersion

/-- In the absence of convergent injections every class is finite. -/
theorem of_noSequence [PseudonormalSpace X] (hn : ¬ HasNontrivialConvergentSequence X) :
    CountableClosedPointSeparation X :=
  of_pseudonormal (NetworkMultiplicity.sequence hn)

/-- The whole class of a point lies in any of its countable neighbourhoods. -/
theorem of_locallyCountable [PseudonormalSpace X] [LocallyCountableSpace X] :
    CountableClosedPointSeparation X := by
  apply of_pseudonormal
  intro x
  obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
  exact hc.mono fun y hy ↦ mem_of_mem_nhds ((show Inseparable y x from hy).specializes hu)

/-- In a hyperconnected space every pair belongs to the closure of the diagonal. -/
theorem ultra_of_hyper [PreirreducibleSpace X] (h : CountableClosedPointSeparation X)
    (hc : CompactPointClosures X) : UltraconnectedSpace X := by
  refine ⟨fun x y ↦ h.diagonal hc (mem_closure_iff.mpr ?_)⟩
  intro W hw hxy
  obtain ⟨A, B, ha, hb, hx, hy, hsub⟩ := isOpen_prod_iff.mp hw x y hxy
  obtain ⟨z, hza, hzb⟩ := nonempty_preirreducible_inter ha hb ⟨x, hx⟩ ⟨y, hy⟩
  exact ⟨(z, z), hsub ⟨hza, hzb⟩, rfl⟩

open KolmogorovQuotient in
/-- Countably many closed specialisation fibres form a closed partition, hence
a constant partition in a σ-connected space. -/
theorem ultra_of_sigma [Countable X] [hs : RadialMore.SigmaConnected X]
    (h : CountableClosedPointSeparation X) (hc : CompactPointClosures X) :
    UltraconnectedSpace X := by
  choose r hr hr' using fun x : X ↦ (CompactPointClosures.quotient_iff.mpr hc).points (mk x)
  have : Countable (SeparationQuotient X) := SeparationQuotient.surjective_mk.countable
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat (SeparationQuotient X)
  have closed (n : ℕ) : IsClosed {x | i (r x) = n} := by
    refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_)
    by_cases hn : ∃ y, i (r y) = n
    · obtain ⟨y, rfl⟩ := hn
      have hne : r x ≠ r y := fun he ↦ hx (congrArg i he)
      obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := CurveTests.Separates.pair h (hr x) (hr y) hne
      refine ⟨mk ⁻¹' U, fun z hz he ↦ disjoint_left.mp hd (show mk z ∈ U from hz)
        ((hr' z).mem_open hv ?_), hu.preimage continuous_mk, (hr' x).mem_open hu (ha rfl)⟩
      rw [hi (show i (r z) = i (r y) from he)]
      exact hb rfl
    exact ⟨univ, fun z _ he ↦ hn ⟨z, he⟩, isOpen_univ, mem_univ _⟩
  have spec (x : X) : x ⤳ mkSection (r x) :=
    (mk_eq_mk.mp (mk_mkSection (mk x)).symm).specializes.trans
      ((hr' x).map continuous_mkSection)
  refine ⟨fun x y ↦ ⟨mkSection (r x), (spec x).mem_closure, ?_⟩⟩
  rw [hi (hs.out (fun z ↦ i (r z)) closed x y)]
  exact (spec y).mem_closure

end CountableClosedPointSeparation

end TopologyByExample
