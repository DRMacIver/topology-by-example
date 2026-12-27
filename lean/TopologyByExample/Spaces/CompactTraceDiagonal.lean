/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceClosedSets
public import Mathlib.Topology.Constructions.SumProd

/-!
# Diagonal tests in integer trace extensions

Extend each old diagonal test by the complement of the old square.
A further countable family separates off each isolated integer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem diagonal_iff : IsGδ (diagonal M.Space) ↔ IsGδ (diagonal X) := by
  let f : X × X → M.Space × M.Space := Prod.map old old
  have hf : IsClosedEmbedding f := M.embedding.prodMap M.embedding
  constructor
  · intro h
    have he : diagonal X = f ⁻¹' diagonal M.Space := by
      ext p
      exact M.old_injective.eq_iff.symm
    rw [he]
    exact h.preimage hf.continuous
  intro h
  obtain ⟨U, hu, he⟩ := h.eq_iInter_nat
  let A (n : ℕ) := ({added n} : Set M.Space)
  let V (n : ℕ) := (A n ×ˢ A n) ∪ ((A n)ᶜ ×ˢ (A n)ᶜ)
  have h₁ : IsGδ (⋂ n, (f '' (U n)ᶜ)ᶜ) :=
    .iInter_of_isOpen fun n ↦ (hf.isClosedMap _ (hu n).isClosed_compl).isOpen_compl
  have h₂ : IsGδ (⋂ n, V n) :=
    .iInter_of_isOpen fun n ↦ ((M.singleton_open n).prod (M.singleton_open n)).union
      ((M.singleton_closed n).isOpen_compl.prod (M.singleton_closed n).isOpen_compl)
  convert h₁.inter h₂ using 1
  ext ⟨p, q⟩
  rw [mem_diagonal_iff, mem_inter_iff, mem_iInter, mem_iInter]
  change p = q ↔ _
  constructor
  · rintro rfl
    refine ⟨fun n ⟨z, hn, hz⟩ ↦ hn ?_, fun n ↦ ?_⟩
    · apply Set.iInter_subset U n
      rw [← he, mem_diagonal_iff]
      exact M.old_injective ((congrArg Prod.fst hz).trans (congrArg Prod.snd hz).symm)
    by_cases hp : p ∈ A n
    · exact Or.inl ⟨hp, hp⟩
    exact Or.inr ⟨hp, hp⟩
  rintro ⟨h₁, h₂⟩
  cases p with
  | added n =>
    exact ((h₂ n).resolve_right (fun h ↦ h.1 rfl)).2.symm
  | old x =>
    cases q with
    | added n => exact ((h₂ n).resolve_right (fun h ↦ h.2 rfl)).1
    | old y =>
      have hxy : (x,y) ∈ diagonal X := by
        rw [he, mem_iInter]
        exact fun n ↦ by_contra fun hn ↦ h₁ n ⟨(x,y), hn, rfl⟩
      exact congrArg old (mem_diagonal_iff.mp hxy)

end TopologyByExample.MooreTraces.Data
