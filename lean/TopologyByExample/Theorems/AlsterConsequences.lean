/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlsterProducts
public import TopologyByExample.Theorems.AlsterCompactSets
public import TopologyByExample.Theorems.LindelofPowers
public import TopologyByExample.Theorems.ProjectiveProperties
public import TopologyByExample.Theorems.PSpaces

/-!
# Alster spaces among the covering properties

Alster spaces are productively and powerfully Lindelöf and projectively
σ-compact. Lindelöf P-spaces are Alster. The finite product result
also gives the property in each finite power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alster

variable {X : Type*} [TopologicalSpace X]

/-- An Alster space is productively Lindelöf. -/
theorem productive (h : Alster X) : ProductivelyLindelof X :=
  fun _ _ _ ↦ h.prod_lindelof

/-- An Alster space is powerfully Lindelöf. -/
theorem powerful (h : Alster X) : PowerfullyLindelof X :=
  pi_nat (B := fun _ ↦ X) fun _ ↦ h

/-- All finite powers of an Alster space are Alster. -/
theorem fin (h : Alster X) (n : ℕ) : Alster (Fin n → X) := by
  induction n with
  | zero => exact of_compact
  | succ n ih =>
    refine (h.prod ih).image (f := fun z : X × (Fin n → X) ↦ Fin.cons z.1 z.2)
      (Continuous.finCons (A := fun _ : Fin (n + 1) ↦ X) continuous_fst continuous_snd) ?_
    exact fun x ↦ ⟨(x 0, Fin.tail x), Fin.cons_self_tail x⟩

/-- A metrizable image of an Alster space is σ-compact. -/
theorem projectivelySigmaCompact (h : Alster X) : ProjectivelySigmaCompact X := by
  intro Y _ _ _ f hf hs
  exact (h.image hf hs).sigmaCompact_of_countableType CountableTypeSpace.of_pseudoMetrizable

/-- Lindelöf P-spaces are Alster, as the Gδ sets are open. -/
theorem of_pSpace [PSpace X] [LindelofSpace X] : Alster X := by
  intro 𝒢 hg hc
  have ho (U) (hu : U ∈ 𝒢) : IsOpen (id U) := isOpen_of_isGδ (hg U hu)
  have he : (univ : Set X) ⊆ ⋃ U ∈ 𝒢, id U := by
    intro x _
    obtain ⟨D, hd, hs⟩ := hc _ (isCompact_singleton (x := x))
    obtain ⟨U, hu, hx⟩ := mem_iUnion₂.mp (hs (mem_singleton _))
    exact mem_iUnion₂.mpr ⟨U, hd U hu, hx⟩
  obtain ⟨D, hd, hdc, hs⟩ := isLindelof_univ.elim_countable_subcover_image ho he
  exact ⟨D, hd, hdc, univ_subset_iff.mp (by simpa only [sUnion_eq_biUnion, id] using hs)⟩

end TopologyByExample.Alster
