/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableDeletion
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Constructions
import Mathlib.Tactic.Choose

/-!
# The diagonal under countable deletions

A countable collection of squares suffices to test any neighbourhood
of the refined diagonal. Countably many further conditions handle
all exceptional points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]

/-- A refined neighbourhood of the diagonal controls ordinary squares
near each point up to countably many exceptions. -/
private theorem diagonal_squares {U : Set (CountableDeletion X × CountableDeletion X)}
    (hu : IsOpen U) (hd : diagonal _ ⊆ U) (x : X) :
    ∃ V C : Set X, IsOpen V ∧ x ∈ V ∧ C.Countable ∧
      ∀ a ∈ V, a ∉ C → ∀ b ∈ V, b ∉ C → (mk a, mk b) ∈ U := by
  obtain ⟨A, B, ha, hb, hxa, hxb, hs⟩ :=
    isOpen_prod_iff.mp hu (mk x) (mk x) (hd rfl)
  obtain ⟨V, hv, hx, C, hc, h⟩ := isOpenIff.mp (ha.inter hb) (mk x) ⟨hxa, hxb⟩
  exact ⟨V, C, hv, hx, hc, fun a h₁ h₂ b h₃ h₄ ↦
    hs ⟨(h (mk a) h₁ h₂).1, (h (mk b) h₃ h₄).2⟩⟩

variable [T1Space X] [LindelofSpace X]

/-- Lift a single open neighbourhood of the refined diagonal to a Gδ
in the old topology with no extra pairs. -/
private theorem diagonal_lift (hp : ∀ x : X, IsGδ ({x} : Set X))
    {U : Set (CountableDeletion X × CountableDeletion X)} (hu : IsOpen U)
    (hd : diagonal _ ⊆ U) :
    ∃ W : Set (X × X), IsGδ W ∧ diagonal X ⊆ W ∧
      ∀ a b, (a, b) ∈ W → (mk a, mk b) ∈ U := by
  classical
  choose V C hv hx hc hs using diagonal_squares hu hd
  obtain ⟨F, hf, hF⟩ := isLindelof_univ.elim_countable_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  let D := ⋃ x ∈ F, C x
  have hd' : D.Countable := hf.biUnion fun x _ ↦ hc x
  let A := ⋃ x ∈ F, V x ×ˢ V x
  have ha : IsOpen A := isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ (hv x).prod (hv x)
  let B (x : X) := (({x}ᶜ : Set X) ×ˢ ({x}ᶜ : Set X)) ∪ ({x} ×ˢ {x})
  have hb (x) : IsGδ (B x) :=
    (isOpen_compl_singleton.prod isOpen_compl_singleton).isGδ.union
      (((hp x).preimage continuous_fst).inter ((hp x).preimage continuous_snd))
  refine ⟨A ∩ ⋂ x ∈ D, B x, ha.isGδ.inter (IsGδ.biInter hd' fun x _ ↦ hb x), ?_, ?_⟩
  · rintro ⟨x, y⟩ h
    obtain rfl : x = y := h
    obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (hF (mem_univ x))
    exact ⟨mem_biUnion hz ⟨hx, hx⟩, mem_iInter₂.mpr fun a _ ↦
      if he : x = a then Or.inr ⟨he, he⟩ else Or.inl ⟨he, he⟩⟩
  rintro a b ⟨hA, hB⟩
  by_cases he : a = b
  · exact hd (congrArg mk he)
  obtain ⟨x, hx, ha, hb⟩ := mem_iUnion₂.mp hA
  refine hs x a ha (fun h ↦ ?_) b hb (fun h ↦ ?_)
  · rcases mem_iInter₂.mp hB a (mem_biUnion hx h) with ht | ht
    · exact ht.1 rfl
    exact he (Eq.symm ht.2)
  rcases mem_iInter₂.mp hB b (mem_biUnion hx h) with ht | ht
  · exact ht.2 rfl
  exact he ht.1

/-- For Lindelöf T₁ spaces with Gδ points, refining by countable
deletions preserves and reflects a Gδ diagonal. -/
theorem diagonal_iff (hp : ∀ x : X, IsGδ ({x} : Set X)) :
    IsGδ (diagonal (CountableDeletion X)) ↔ IsGδ (diagonal X) := by
  constructor
  · intro h
    obtain ⟨U, hu, he⟩ := isGδ_iff_eq_iInter_nat.mp h
    have hd (n : ℕ) : diagonal _ ⊆ U n := he.symm ▸ iInter_subset U n
    choose W hw hs ht using fun n ↦ diagonal_lift hp (hu n) (hd n)
    have hW : diagonal X = ⋂ n, W n := by
      refine subset_antisymm (subset_iInter hs) ?_
      rintro ⟨a, b⟩ hab
      have hh : (mk a, mk b) ∈ diagonal (CountableDeletion X) := by
        rw [he]
        exact mem_iInter.mpr fun n ↦ ht _ a b (mem_iInter.mp hab n)
      exact hh
    exact hW.symm ▸ IsGδ.iInter hw
  intro h
  exact h.preimage (continuousOut.prodMap continuousOut)

end TopologyByExample.CountableDeletion
