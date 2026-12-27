/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Rows
public import Mathlib.Data.Set.Card

/-!
# The quotient by the double-fan matching

We keep exactly the declared two-point classes. Every other point,
including every root, has a singleton class.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts.Fan

/-- Two representatives of one class. -/
def Related (x y : Source) : Prop :=
  x = y ∨ ∃ n i, x ∈ pair n i ∧ y ∈ pair n i

theorem Related.symm {x y : Source} (h : Related x y) : Related y x := by
  rcases h with h | ⟨n, i, hx, hy⟩
  · exact .inl h.symm
  · exact .inr ⟨n, i, hy, hx⟩

theorem Related.trans {x y z : Source} (h : Related x y) (g : Related y z) : Related x z := by
  rcases h with rfl | ⟨n, i, hx, hy⟩
  · exact g
  rcases g with rfl | ⟨m, j, hy', hz⟩
  · exact .inr ⟨n, i, hx, hy⟩
  obtain ⟨rfl, rfl⟩ := pair_unique hy hy'
  exact .inr ⟨n, i, hx, hz⟩

/-- Equivalence relation of the matching. -/
def matching : Setoid Source where
  r := Related
  iseqv := ⟨fun _ ↦ .inl rfl, Related.symm, Related.trans⟩

/-- The double-fan quotient. -/
abbrev Space := Quotient matching

/-- The map identifying just the matched pairs. -/
def project : Source → Space := Quotient.mk matching

theorem quotient_map : IsQuotientMap project := isQuotientMap_quotient_mk'

theorem project_eq {x y : Source} : project x = project y ↔ Related x y :=
  ⟨Quotient.exact, @Quotient.sound _ matching x y⟩

theorem project_pair (n : ℕ) (i : Index) : project (old n i) = project (young n i) :=
  project_eq.mpr (.inr ⟨n, i, old_mem_pair _ _, young_mem_pair _ _⟩)

theorem root_injective : Injective (project ∘ root) := by
  intro n m h
  rcases project_eq.mp h with h | ⟨k, i, hk, _⟩
  · exact Nat.succ.inj (congrArg Prod.fst h)
  · exact (root_notMem_pair _ _ _ hk).elim

instance : Nontrivial Space := root_injective.nontrivial

theorem preimage_pair {n : ℕ} {i : Index} {x : Source} (hx : x ∈ pair n i) :
    project ⁻¹' {project x} = pair n i := by
  ext y
  change project y = project x ↔ _
  rw [project_eq]
  constructor
  · rintro (rfl | ⟨m, j, hy, hx'⟩)
    · exact hx
    obtain ⟨rfl, rfl⟩ := pair_unique hx hx'
    exact hy
  · exact fun hy ↦ .inr ⟨n, i, hy, hx⟩

theorem preimage_cases (y : Space) :
    (∃ x : Source, project ⁻¹' {y} = {x}) ∨ ∃ n i, project ⁻¹' {y} = pair n i := by
  obtain ⟨x, rfl⟩ := quotient_map.surjective y
  by_cases h : ∃ n i, x ∈ pair n i
  · obtain ⟨n, i, hi⟩ := h
    exact .inr ⟨n, i, preimage_pair hi⟩
  left
  refine ⟨x, Set.ext fun z ↦ ?_⟩
  change project z = project x ↔ z = x
  rw [project_eq]
  exact ⟨fun hz ↦ hz.elim id fun ⟨n, i, _, hi⟩ ↦ (h ⟨n, i, hi⟩).elim, Or.inl⟩

theorem preimage_encard (y : Space) : (project ⁻¹' {y}).encard ≤ 2 := by
  rcases preimage_cases y with ⟨x, h⟩ | ⟨n, i, h⟩
  · rw [h, Set.encard_singleton]
    exact one_le_two
  · rw [h, pair, Set.encard_pair (old_ne_young _ _ _ _)]

theorem exceptional_countable : {y | (project ⁻¹' {y}).Nontrivial}.Countable := by
  apply (Set.countable_range (fun e : ℕ × Index ↦ project (old e.1 e.2))).mono
  intro y hy
  rcases preimage_cases y with ⟨x, h⟩ | ⟨n, i, h⟩
  · exact (hy.not_subsingleton (h.symm ▸ Set.subsingleton_singleton)).elim
  · exact ⟨(n, i), show old n i ∈ project ⁻¹' {y} from h.symm ▸ old_mem_pair n i⟩

end TopologyByExample.ConnectedCuts.Fan
