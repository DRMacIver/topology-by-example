/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Local
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Contractible neighbourhoods in the twice suspended zigzag

The least open neighbourhoods of the outer vertex poles cover the chain.
Every point of such a neighbourhood specialises to its vertex pole.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Zigzag

open TwoPoleExtension

private theorem below_pole (x : TwoPoleExtension Circle) (b : Bool) :
    (base x : Fibre) ⤳ pole b :=
  specializes_iff_forall_open.mpr fun _ hu hb ↦ hu.2 b hb x

private theorem pole_open (b : Bool) : IsOpen {x : Fibre | x ⤳ pole b} := by
  refine ⟨?_, fun _ _ x ↦ below_pole x b⟩
  rw [eq_univ_of_forall (fun x ↦ (show x ∈ base ⁻¹' {y : Fibre | y ⤳ pole b} from
    below_pole x b))]
  exact isOpen_univ

private def poleStar (i : ℤ) (b : Bool) : Set Space := {z | match z with
  | v j x => j = i ∧ x ⤳ pole b
  | e j x => j = i ∧ x ⤳ pole b ∨ j + 1 = i ∧ dyadic x ⤳ pole b}

private theorem poleStar_open (i : ℤ) (b : Bool) : IsOpen (poleStar i b) :=
  vertex_set_open dyadic i (pole_open b)

private theorem poleStar_contractible (i : ℤ) (b : Bool) : ContractibleSpace (poleStar i b) := by
  let p : poleStar i b := ⟨v i (pole b), rfl, specializes_rfl⟩
  refine SpecializationContractions.contractible_of_extremum p (Or.inl fun z ↦ ?_)
  apply (subtype_specializes_iff _ _).mpr
  have hv (j : ℤ) (x : Fibre) (h : j = i ∧ x ⤳ pole b) : v j x ⤳ p.val := by
    rw [h.1]
    exact h.2.map (continuous_v dyadic i)
  rcases z with ⟨⟨j, x⟩ | ⟨j, x⟩, hz⟩
  · exact hv j x hz
  exact Or.elim hz (fun h ↦ (left dyadic j x).trans (hv j x h))
    (fun h ↦ (right dyadic j x).trans (hv (j + 1) (dyadic x) h))

/-- Every point lies in a contractible open neighbourhood of an outer vertex pole. -/
theorem weakLocalContractible : LocalHomotopy.WeakLocalContractible Space := by
  have choosePole (x : Fibre) : ∃ b, x ⤳ pole b := by
    cases x with
    | base y => exact ⟨false, below_pole y false⟩
    | pole b => exact ⟨b, specializes_rfl⟩
  rintro (⟨i, x⟩ | ⟨i, x⟩) <;> obtain ⟨b, hb⟩ := choosePole x
  · exact ⟨_, (poleStar_open i b).mem_nhds ⟨rfl, hb⟩, poleStar_contractible i b⟩
  exact ⟨_, (poleStar_open i b).mem_nhds (Or.inl ⟨rfl, hb⟩), poleStar_contractible i b⟩

/-- The open neighbourhood contractions also contract the inclusions into the chain. -/
theorem semi : LocalHomotopy.SemiContractible Space :=
  LocalHomotopy.semi_of_weak weakLocalContractible

end TopologyByExample.Zigzag
