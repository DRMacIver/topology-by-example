/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelDiscrete
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Baire.Lemmas
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Spaces.RealExtensions

/-!
# Neighbourhoods in Michael modifications

At retained points the ordinary neighbourhood filter pulls back along
the inclusion. Elsewhere singletons are open. These observations give
first countability, clopen bases and a criterion for the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

variable {X : Type} [TopologicalSpace X] {D L : Set X}

/-- Retained points have exactly their ordinary relative neighbourhoods. -/
theorem nhds_keep {p : Space D L} (hp : out p ∈ D) :
    𝓝 p = comap out (𝓝 (out p)) := by
  refine le_antisymm (continuous_out.tendsto _).le_comap ?_
  intro U hu
  obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨W, hw, hy, ht⟩ := isOpen_iff.mp hv p hx hp
  exact mem_comap.mpr ⟨W, hw.mem_nhds hy, ht.trans hs⟩

/-- The other neighbourhood filters are principal. -/
theorem nhds_isolated {p : Space D L} (hp : out p ∉ D) :
    𝓝 p = pure p :=
  (isOpen_singleton_iff_nhds_eq_pure p).mp (open_singleton hp)

/-- The construction preserves first countability. -/
theorem first_countable [FirstCountableTopology X] : FirstCountableTopology (Space D L) := by
  refine ⟨fun p ↦ ?_⟩
  by_cases hp : out p ∈ D
  · rw [nhds_keep hp]
    infer_instance
  rw [nhds_isolated hp]
  infer_instance

/-- Hausdorffness follows from the continuous injection into the ambient space. -/
theorem hausdorff [T2Space X] : T2Space (Space D L) :=
  .of_injective_continuous injective_out continuous_out

/-- A coarser metrizable topology comes from the ambient metric. -/
theorem submetrizable [MetrizableSpace X] : SubmetrizableSpace (Space D L) :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_out injective_out

/-- The Gδ diagonal pulls back from the ambient space. -/
theorem gdelta_diagonal (h : IsGδ (Set.diagonal X)) :
    IsGδ (Set.diagonal (Space D L)) :=
  gdeltaDiagonal_of_injective continuous_out injective_out h

/-- In particular this holds for a metric ambient space. -/
theorem metric_diagonal [MetrizableSpace X] : IsGδ (Set.diagonal (Space D L)) :=
  gdelta_diagonal isClosed_diagonal.isGδ

/-- The ordinary clopen sets together with singletons give a clopen basis. -/
theorem zero_dimensional [T1Space X] [ZeroDimensionalSpace X] :
    ZeroDimensionalSpace (Space D L) := by
  have : T1Space (Space D L) :=
    ⟨fun {p} ↦ by
      have he : ({p} : Set (Space D L)) = out ⁻¹' {out p} :=
        Set.ext fun _ ↦ injective_out.eq_iff.symm
      rw [he]
      exact isClosed_singleton.preimage continuous_out⟩
  refine ZeroDimensionalSpace.of_hasBasis fun p ↦ ?_
  by_cases hp : out p ∈ D
  · refine ⟨Set X, fun U ↦ IsClopen U ∧ out p ∈ U, fun U ↦ out ⁻¹' U,
      fun _ h ↦ h.1.preimage continuous_out, ?_⟩
    rw [nhds_keep hp]
    exact (nhds_basis_isClopen _).comap _
  refine ⟨Unit, fun _ ↦ True, fun _ ↦ {p}, fun _ _ ↦ ⟨isClosed_singleton, open_singleton hp⟩,
    ?_⟩
  rw [nhds_isolated hp]
  exact hasBasis_pure p

/-- If the isolated part is dense in the original space, it is also dense after refinement. -/
theorem dense_isolated (hd : Dense (L \ D)) : Dense (isolated D L) := by
  intro p
  refine mem_closure_iff.mpr fun V hv hp ↦ ?_
  by_cases h : out p ∈ D
  · obtain ⟨U, hu, hu', hs⟩ := isOpen_iff.mp hv p hp h
    obtain ⟨x, hx, hl, hn⟩ := hd.inter_open_nonempty U hu ⟨_, hu'⟩
    exact ⟨point x (.inr hl), hs hx, hn⟩
  exact ⟨p, hp, h⟩

/-- A dense set of isolated points gives the Baire property. -/
theorem baire (hd : Dense (L \ D)) : BaireSpace (Space D L) := by
  refine ⟨fun U _ hu ↦ (dense_isolated hd).mono fun p hp ↦ mem_iInter.mpr fun n ↦ ?_⟩
  obtain ⟨q, hq, h⟩ := (hu n).inter_open_nonempty {p} (open_singleton hp) ⟨p, rfl⟩
  exact (mem_singleton_iff.mp hq) ▸ h

end TopologyByExample.MichaelModification
