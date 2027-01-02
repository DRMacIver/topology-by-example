/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.OldOpens
import Mathlib.Data.Set.Finite.Powerset
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# When is the old topology still a topology?

If the old cube topology remains a topology then the extension adds no subsets of the
index set. Conversely, for an infinite set of coordinates a cylinder is coded by two
finite sets, so every open set is coded by a subset of the coordinates. Thus whenever
the points stay the same, so do the open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  {I U : ZFSet.{u}}

/-- For an infinite coordinate set the basic neighbourhood codes inject into it. -/
theorem cylinder_codes_small (hI : I ∈ M) (hi : HasInjectionIn M ZFSet.omega I) :
    HasInjectionIn M (ZFSet.prod (finSubsetsIn M I) (finSubsetsIn M I)) I := by
  have hc := cardIn_mem hI
  have hf := finSubsetsIn_mem hI
  have hfi := hasInjectionIn_trans hf hc hI
    (hasInjectionIn_finSubsetsIn hI hc (isCardinalIn_cardIn hI)
      (omega_subset_cardIn hI hi) (hasInjectionIn_cardIn hI)) (hasInjectionIn_cardIn_rev hI)
  exact hasInjectionIn_prod_of_infinite hI hi hf hf hfi hfi

/-- Decode a new open set as an old set from an old enumeration of basic neighbourhoods. -/
private theorem open_mem_of_infinite (h : M ⊆ N) (hI : I ∈ M)
    (hi : HasInjectionIn M ZFSet.omega I) (he : powersetIn N I = powersetIn M I)
    (hU : U ∈ opens N I) : U ∈ M := by
  obtain ⟨e, heM, hi⟩ := cylinder_codes_small hI hi
  obtain ⟨⟨hUN, hUs⟩, ho⟩ := (mem_opens (h hI)).mp hU
  rw [he] at hUs
  rw [he, finSubsetsIn_eq_of_subset h hI] at ho
  have hf := finSubsetsIn_mem hI
  have hp := powersetIn_mem hI
  let Y := ZFSet.sep (fun i ↦ ∃ F ∈ finSubsetsIn M I, ∃ G ∈ finSubsetsIn M I,
    apply e (ZFSet.pair F G) = i ∧ ∀ z ∈ powersetIn M I, Agrees F z G → z ∈ U) I
  have hYM : Y ∈ M := by
    have hYN : Y ∈ powersetIn N I := by
      unfold Y Agrees
      exact (mem_powersetIn (h hI)).mpr
        ⟨by in_model [h hf, h hp, h heM, h hI], ZFSet.sep_subset⟩
    rw [he] at hYN
    exact trans hp hYN
  have hu : U = ZFSet.sep (fun z ↦ ∃ F ∈ finSubsetsIn M I, ∃ G ∈ finSubsetsIn M I,
      apply e (ZFSet.pair F G) ∈ Y ∧ Agrees F z G) (powersetIn M I) := by
    apply ZFSet.ext
    intro z
    rw [ZFSet.mem_sep]
    constructor
    · intro hz
      obtain ⟨F, hF, hs⟩ := ho z hz
      have hG := mem_finSubsetsIn_of_subset (G := z ∩ F) hI hF fun _ h ↦
        (ZFSet.mem_inter.mp h).2
      have hag : Agrees F z (z ∩ F) := fun _ hi ↦
        (and_iff_left hi).symm.trans ZFSet.mem_inter.symm
      exact ⟨hUs hz, F, hF, z ∩ F, hG, ZFSet.mem_sep.mpr
        ⟨apply_mem_codomain hi.1 (ZFSet.pair_mem_prod.mpr ⟨hF, hG⟩), F, hF, z ∩ F, hG, rfl,
          fun w hw ha ↦ hs w hw fun i hi ↦ (ha i hi).trans (hag i hi).symm⟩, hag⟩
    · rintro ⟨hz, F, hF, G, hG, hy, hag⟩
      obtain ⟨-, F', hF', G', hG', eq, hs⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hi.apply_inj
        (ZFSet.pair_mem_prod.mpr ⟨hF', hG'⟩) (ZFSet.pair_mem_prod.mpr ⟨hF, hG⟩) eq)
      exact hs z hz hag
  rw [hu]
  unfold Agrees
  in_model

/-- With no new points there are no new open sets either. -/
theorem opens_eq_of_points_eq (h : M ⊆ N) (hI : I ∈ M)
    (he : powersetIn N I = powersetIn M I) : opens N I = opens M I := by
  have hm {U : ZFSet.{u}} (hU : U ∈ opens N I) : U ∈ M := by
    by_cases hi : HasInjectionIn M ZFSet.omega I
    · exact open_mem_of_infinite h hI hi he hU
    have hIf := ((isFiniteIn_iff_exists_hasInjectionIn_omega hI).mpr
      (exists_mem_hasInjectionIn_of_not_hasInjectionIn omega_mem isOrdinal_omega hI hi)).finite
    have hs := ((mem_opens (h hI)).mp hU).1.2
    rw [he] at hs
    have hu : {z | z ∈ U}.Finite := hIf.powerset.of_injOn (f := fun z ↦ {i | i ∈ z})
      (fun _ hz ↦ ((mem_powersetIn hI).mp (hs hz)).2)
      (fun _ _ _ _ h ↦ ZFSet.ext (Set.ext_iff.mp h))
    exact mem_of_mem_finSubsetsIn (powersetIn_mem hI)
      (mem_finSubsetsIn_of_finite (powersetIn_mem hI) hu hs)
  apply ZFSet.ext
  intro U
  constructor
  · intro hU
    have ho := (mem_opens (h hI)).mp hU
    rw [he, finSubsetsIn_eq_of_subset h hI] at ho
    exact (mem_opens hI).mpr ⟨⟨hm hU, ho.1.2⟩, ho.2⟩
  · intro hU
    have ho := (mem_opens hI).mp hU
    rw [mem_opens (h hI), he, finSubsetsIn_eq_of_subset h hI]
    exact ⟨⟨h ho.1.1, ho.1.2⟩, ho.2⟩

/-- Exactly when the old topology on the old carrier is still a topology. -/
theorem old_isTopology_iff (h : M ⊆ N) (hI : I ∈ M) :
    Internal.IsTopology N (powersetIn M I) (opens M I) ↔ powersetIn N I = powersetIn M I := by
  refine ⟨points_eq_of_old_topology h hI, fun he ↦ ?_⟩
  rw [← he, ← opens_eq_of_points_eq h hI he]
  exact isTopology (h hI)

end TopologyByExample.Forcing.InternalCube
