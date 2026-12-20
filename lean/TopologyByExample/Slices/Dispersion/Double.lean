/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.InsertArcs
public import TopologyByExample.Slices.Dispersion.InsertBases
public import TopologyByExample.Slices.Dispersion.InsertCover
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.TinyBundle007
import TopologyByExample.Theorems.CompactHausdorffCore
import all TopologyByExample.Slices.Dispersion.TailCover
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The interval with its left endpoint doubled

The two copies of zero share the same punctured neighbourhoods. Contraction
moves both along the common part of the interval to the right endpoint.
An embedded arc cannot connect the two copies of zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotDouble

open Pilot Pilot.Replacement

/-- Two labels at zero and a single empty labelling at every other site. -/
abbrev Labels (b : I) := PLift (b = 0) → Bool

/-- The interval with its left endpoint doubled. -/
abbrev Space := Replacement Labels

/-- The chosen representative at every coordinate. -/
def defaultPoint (t : I) : Labels t := fun _ ↦ false

/-- The undoubled right endpoint. -/
def root : Space := select defaultPoint 1

/-- Away from zero there is only one label. -/
theorem outside (t : I) (h : t ≠ 0) : Subsingleton (Labels t) :=
  ⟨fun _ _ ↦ funext fun e ↦ (h e.down).elim⟩

/-- Two points above the same positive coordinate agree. -/
private theorem unique_of_ne_zero {x y : Space} (he : x.base = y.base) (hn : x.base ≠ 0) :
    x = y := by
  obtain ⟨t, a⟩ := x
  obtain ⟨s, b⟩ := y
  change t = s at he
  subst s
  exact congrArg (mk t) ((outside t hn).elim a b)

/-- Each fibre is T₁. -/
theorem t1Space : T1Space Space := inferInstance

/-- The projection to the interval is surjective. -/
theorem nontrivial : Nontrivial Space :=
  (quotient_base (F := Labels)).surjective.nontrivial

/-- The singleton over one is the preimage of a Gδ singleton. -/
theorem isGδ_root : IsGδ ({root} : Set Space) := by
  have he : ({root} : Set Space) = base ⁻¹' ({1} : Set I) := by
    ext x
    exact ⟨fun h ↦ congrArg base (show x = root from h), fun h ↦
      unique_of_ne_zero (x := x) (y := root) h ((show x.base = 1 from h).trans_ne one_ne_zero)⟩
  rw [he]
  exact (IsGδ.singleton _).preimage continuous_base

/-- A section and the exceptional fibre are compact and cover the space. -/
theorem compact : CompactSpace Space := by
  apply isCompact_univ_iff.mp
  have hu := (isCompact_range (continuous_select defaultPoint)).union
    (isCompact_range (continuous_mk (F := Labels) 0))
  rwa [eq_univ_of_forall (section_cover 0 outside defaultPoint)] at hu

/-- At time zero keep the chosen representative. At positive times enter
the common half-open interval. -/
def slide (z : I × Space) : Space :=
  if z.1 = 0 then z.2 else select defaultPoint (max z.1 z.2.base)

/-- The underlying coordinate is a continuous maximum, including at time zero. -/
theorem base_slide (z : I × Space) : (slide z).base = max z.1 z.2.base := by
  unfold slide
  split
  · rename_i h
    rw [h, max_eq_right unitInterval.nonneg']
  · rfl

/-- The motion only takes a value over zero at time zero. -/
private theorem slide_of_base_zero (z : I × Space) (h : (slide z).base = 0) :
    slide z = z.2 := by
  rw [base_slide] at h
  have e : z.1 = 0 :=
    le_antisymm ((le_max_left _ _).trans h.le) unitInterval.nonneg'
  exact ite_eq_left e

/-- The collar handles all nearby distinct coordinates. Over zero the
initial representative must lie in the prescribed open set. -/
theorem continuous_slide : Continuous slide := by
  have hc : Continuous fun z : I × Space ↦ (slide z).base := by
    simp_rw [base_slide]
    exact continuous_fst.max (continuous_base.comp continuous_snd)
  rw [continuous_def]
  intro U hu
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  obtain ⟨V, hv, hvz, hall⟩ := collar hu (show slide z ∈ U from hz)
  let f : I × Space → I := fun p ↦ (slide p).base
  refine ⟨f ⁻¹' V ∩ (f ⁻¹' {0}ᶜ ∪ Prod.snd ⁻¹' U), ?_,
    (hv.preimage hc).inter ((isOpen_compl_singleton.preimage hc).union
      (hu.preimage continuous_snd)), hvz, ?_⟩
  · intro w hw
    change slide w ∈ U
    by_cases he : (slide w).base = (slide z).base
    · by_cases hn : (slide w).base = 0
      · have hw' : w.2 ∈ U := hw.2.resolve_left (fun h ↦ h hn)
        exact (slide_of_base_zero w hn).symm ▸ hw'
      · exact (unique_of_ne_zero he hn).symm ▸ (show slide z ∈ U from hz)
    · exact hall (slide w) hw.1 he
  · by_cases h : (slide z).base = 0
    · exact Or.inr (show z.2 ∈ U from slide_of_base_zero z h ▸ (show slide z ∈ U from hz))
    · exact Or.inl h

/-- Both copies of zero move to the right endpoint along the common interval. -/
theorem contractible : ContractibleSpace Space := by
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨root, ⟨⟨⟨slide, continuous_slide⟩, fun x ↦ ite_eq_left rfl, fun x ↦ ?_⟩⟩⟩
  change slide (1, x) = root
  simp only [slide, ite_eq_right one_ne_zero, max_eq_left unitInterval.le_one']
  rfl

/-- The interval and the finite discrete fibre are first countable. -/
theorem alpha : AlphaOne Space :=
  (Replacement.alpha_iff 0 outside).mpr ⟨alphaOne_of_firstCountable, alphaOne_of_firstCountable⟩

/-- The interval and the finite discrete fibre are countable-dimensional. -/
theorem dimension : CountableDimensionalSpace Space := by
  have : EmbeddableInRealLine I := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  exact (countableDimensional_iff 0 outside).mpr
    ⟨PolishSpaces.embeddableInRealLine_countableDimensional,
      PolishSpaces.zeroDimensional_countableDimensional⟩

/-- Small intervals containing only one copy of zero are arc connected. -/
theorem localArcs : LocallyArcConnectedSpace Space := by
  have := locallyInjectivelyPathConnectedSpace_unitInterval
  exact (local_arc_insert_iff 0 outside).mpr ⟨inferInstance, inferInstance⟩

/-- Closed refinement transfers from the compact Hausdorff base and fibre. -/
theorem subparacompact : SubparacompactSpace Space :=
  (subpara_iff 0 (IsGδ.singleton _) outside).mpr
    ⟨Pilot.subparacompact_compact, Pilot.subparacompact_compact⟩

/-- The weight bound follows from countable bases for the two pieces. -/
theorem weight : WeightAtMostContinuum Space :=
  (Replacement.weight_iff 0 outside).mpr ⟨CompactHausdorff.secondCountable_weightAtMostContinuum,
    CompactHausdorff.secondCountable_weightAtMostContinuum⟩

/-- An embedded arc connecting the copies of zero would lie in the discrete fibre. -/
theorem not_arcConnected : ¬ArcConnectedSpace Space := by
  intro h
  have := ((arc_insert_iff 0 outside).mp h).2
  have hs : Subsingleton (Labels 0) := subsingleton_of_preconnected_totallyDisconnected
  have he := congrFun (hs.elim (fun _ ↦ true) (fun _ ↦ false)) ⟨rfl⟩
  exact absurd he (by decide : true ≠ false)

assert_standard_axioms contractible
assert_standard_axioms not_arcConnected

end TopologyByExample.PilotDouble
