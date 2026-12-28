/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.Data.Set.Card
import TopologyByExample.Spaces.HomogeneousCellularity.Properties

/-!
# Uniformising finite supports

The regular cardinal Δ-system lemma is already available in
`HomogeneousCellularity`. The formulation here takes subsets as supports and
keeps the containment of the root explicit. A second thinning fixes labels
on the root when each coordinate has fewer labels than the regular cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Cardinal Set

namespace TopologyByExample.Forcing.Thinning

variable {α β γ : Type u} {s : Set α} {κ : Cardinal.{u}}

/-- Thin a family of finite supports at a regular uncountable cardinal.
Repetitions in the family are allowed. -/
theorem delta_system (hκ : κ.IsRegular) (hu : ℵ₀ < κ) (hs : κ ≤ #s)
    (f : α → Set β) (hf : ∀ i ∈ s, (f i).Finite) :
    ∃ t ⊆ s, κ ≤ #t ∧ ∃ r : Set β, r.Finite ∧ (∀ i ∈ t, r ⊆ f i) ∧
      t.Pairwise fun i j ↦ f i ∩ f j ⊆ r := by
  classical
  let g (i : α) := if hi : i ∈ s then (hf i hi).toFinset else ∅
  obtain ⟨t, ht, hsize, r, he⟩ :=
    HomogeneousCellularity.exists_delta_system hκ hu s g hs
  have eqn (i) (hi : i ∈ t) (j) (hj : j ∈ t) (hne : i ≠ j) :
      f i ∩ f j = (r : Set β) := by
    rw [← he i hi j hj hne, Finset.coe_inter]
    simp only [g, dite_eq_left (ht hi), dite_eq_left (ht hj), Finite.coe_toFinset]
  refine ⟨t, ht, hsize, r, r.finite_toSet, ?_, fun _ hi _ hj hij ↦ (eqn _ hi _ hj hij).le⟩
  intro i hi
  have hex : ∃ j ∈ t, i ≠ j := by
    by_contra! hn
    have hsub : t ⊆ {i} := fun j hj ↦ mem_singleton_iff.mpr (hn j hj).symm
    have hle := hsize.trans (mk_le_mk_of_subset hsub)
    rw [mk_singleton] at hle
    exact (one_lt_aleph0.trans hu).not_ge hle
  obtain ⟨j, hj, hij⟩ := hex
  rw [← eqn i hi j hj hij]
  exact inter_subset_left

/-- A family of conditions of regular uncountable size can be made constant
on a prescribed finite set of coordinates with small ranges. -/
theorem homogeneous (hκ : κ.IsRegular) (hu : ℵ₀ < κ) (hs : κ ≤ #s)
    {r : Set β} (hr : r.Finite) (c : α → β → γ)
    (hc : ∀ b ∈ r, #((fun i ↦ c i b) '' s) < κ) :
    ∃ t ⊆ s, κ ≤ #t ∧ ∀ i ∈ t, ∀ j ∈ t, ∀ b ∈ r, c i b = c j b := by
  induction r, hr using Set.Finite.induction_on with
  | empty => exact ⟨s, Subset.rfl, hs, fun _ _ _ _ _ hb ↦ (notMem_empty _ hb).elim⟩
  | @insert a r _ _ ih =>
    obtain ⟨t, ht, hsize, he⟩ := ih fun b hb ↦ hc b (mem_insert_of_mem a hb)
    let A := (fun i ↦ c i a) '' s
    let g (i : t) : A := ⟨c i.val a, i.val, ht i.property, rfl⟩
    obtain ⟨b, u, hu', hsize', he'⟩ := infinite_pigeonhole_set g κ hsize hu.le
      ((hc a (mem_insert _ _)).trans_le hκ.le_cof_ord)
    refine ⟨u, hu'.trans ht, hsize', fun i hi j hj k hk ↦ ?_⟩
    rcases mem_insert_iff.mp hk with rfl | hkr
    · exact congrArg Subtype.val ((he' hi).trans (he' hj).symm)
    · exact he i (hu' hi) j (hu' hj) k hkr

end TopologyByExample.Forcing.Thinning
