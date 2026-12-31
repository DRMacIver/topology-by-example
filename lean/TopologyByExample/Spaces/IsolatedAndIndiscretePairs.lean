/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairOrbitActions
public import Mathlib.Topology.WithTopology
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.TinyBundle017

/-!
# Two isolated points and an indiscrete pair

The sum of a discrete pair and an indiscrete pair attains the four-point bound for a
strongly locally homogeneous space with abelian homeomorphism group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology WithTopology

namespace TopologyByExample.IsolatedAndIndiscretePairs

/-- The sum of the discrete and indiscrete two-point spaces. -/
abbrev Space := Bool ⊕ WithTopology Bool ⊤

private theorem isolated (b : Bool) : IsOpen ({Sum.inl b} : Set Space) := by
  simpa using (IsOpenEmbedding.inl (X := Bool) (Y := WithTopology Bool ⊤)).isOpenMap
    _ (isOpen_discrete {b})

private theorem not_isolated (b : WithTopology Bool ⊤) : ¬IsOpen ({Sum.inr b} : Set Space) := by
  intro h
  have ho : IsOpen ({b} : Set (WithTopology Bool ⊤)) := by
    have he : (Sum.inr : WithTopology Bool ⊤ → Space) ⁻¹' {Sum.inr b} = {b} := by
      ext x
      simp
    rw [← he]
    exact h.preimage continuous_inr
  rcases (IndiscreteTopology.isOpen_iff _).mp ho with he | he
  · exact (singleton_nonempty _).ne_empty he
  have hn : toTopology ⊤ (!ofTopology b) ∈ ({b} : Set (WithTopology Bool ⊤)) := he.ge (mem_univ _)
  exact (Bool.not_eq_self _).mp (congrArg ofTopology (mem_singleton_iff.mp hn))

private theorem preserved (e : Space ≃ₜ Space) (x : Space) :
    IsOpen ({e x} : Set Space) ↔ IsOpen ({x} : Set Space) := by
  simpa using (e.isOpen_image (s := {x}))

/-- Each summand is invariant, hence every orbit has at most two points. -/
theorem abelian : AbelianHomeomorphismGroup Space := by
  apply HomeoGroups.abelian_of_pair_orbits
  rintro (b | b)
  · refine ⟨Sum.inl (!b), fun e ↦ ?_⟩
    have h := (preserved e _).mpr (isolated b)
    generalize e (Sum.inl b) = a at *
    cases a with
    | inl c => cases c <;> cases b <;> simp
    | inr c => exact (not_isolated c h).elim
  · refine ⟨Sum.inr (toTopology ⊤ (!ofTopology b)), fun e ↦ ?_⟩
    have h := (preserved e (Sum.inr b)).not.mpr (not_isolated b)
    generalize e (Sum.inr b) = a at *
    cases a with
    | inr c =>
      obtain ⟨x, rfl⟩ := toTopology_surjective ⊤ b
      obtain ⟨y, rfl⟩ := toTopology_surjective ⊤ c
      cases x <;> cases y <;> simp
    | inl c => exact (h (isolated c)).elim

/-- Both summands are strongly locally homogeneous. -/
theorem stronglyLocallyHomogeneous : StronglyLocallyHomogeneousSpace Space := by
  exact HomeoGroups.sum_slh_iff.mpr
    ⟨HomeoGroups.discrete_slh, indiscrete_stronglyLocallyHomogeneous⟩

open Cardinal in
/-- The two pairs give four distinct points. -/
theorem four : 4 ≤ Cardinal.mk Space := by
  rw [Space, mk_sum, lift_id, lift_id, mk_congr (WithTopology.equiv Bool ⊤), mk_bool]
  norm_num

end TopologyByExample.IsolatedAndIndiscretePairs
