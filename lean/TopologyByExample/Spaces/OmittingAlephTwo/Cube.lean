/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmittingAlephTwo.Branches
public import Mathlib.Topology.Separation.Regular

/-!
# Subspace topology and the closed-set gap

Use the Boolean coordinates to give the branches their topology. The closure of
every uncountable set then has the same cardinality as the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.OmittingAlephTwo

open Topology

section

variable {X J : Type} [TopologicalSpace X] {L : X → J → Bool} {s : Set X} {x : X}

/-- One-coordinate separation implies closedness in the induced topology. -/
theorem closed_of_separation (hl : IsInducing L)
    (h : ∀ x ∉ s, ∃ p, ∀ y ∈ s, L y p ≠ L x p) : IsClosed s := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  by_contra hn
  obtain ⟨p, hp⟩ := h x hn
  have hc : Continuous (fun y ↦ L y p) := (continuous_apply p).comp hl.continuous
  obtain ⟨y, hy, hs⟩ := mem_closure_iff.mp hx _
    ((isOpen_discrete {L x p}).preimage hc) (show L x p ∈ ({L x p} : Set Bool) from rfl)
  exact hp _ hs hy

/-- Finite projections test closure in the induced topology. -/
theorem mem_closure_of_patterns (hl : IsInducing L)
    (h : ∀ t : Finset J, ∃ y ∈ s, ∀ p ∈ t, L y p = L x p) : x ∈ closure s := by
  rw [mem_closure_iff]
  intro U hU hx
  obtain ⟨V, hv, rfl⟩ := hl.isOpen_iff.mp hU
  have hn := hv.mem_nhds (show L x ∈ V from hx)
  rw [nhds_pi, Filter.mem_pi'] at hn
  obtain ⟨t, W, hw, ht⟩ := hn
  obtain ⟨y, hy, he⟩ := h t
  refine ⟨y, ht ?_, hy⟩
  intro p hp
  rw [he p hp]
  exact mem_of_mem_nhds (hw p)

end

theorem mk_branch : #Branch = 2 ^ aleph 2 := by
  have h := aleph0_le_aleph (2 : Ordinal.{0})
  simp only [mk_prod, mk_arrow, lift_id, mk_stage, power_self_eq h]
  exact mul_eq_right (h.trans (cantor _).le) (cantor _).le (aleph0_pos.trans_le h).ne'

/-- Under the first two instances of GCH, a regular `T₁` space of size `2 ^ ℵ₂`
in which countable sets are closed and every uncountable set has closure of full size. -/
theorem exists_gap (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (h : (2 : Cardinal.{0}) ^ ℵ₁ = aleph 2) :
    ∃ (X : Type) (_ : TopologicalSpace X), RegularSpace X ∧ T1Space X ∧ #X = 2 ^ aleph 2 ∧
      (∀ s : Set X, s.Countable → IsClosed s) ∧
      ∀ s : Set X, ¬s.Countable → #(closure s) = #X := by
  obtain ⟨C⟩ := exists_coding h
  obtain ⟨L, hl, hf⟩ := C.exists_coordinates hch
  let τ := TopologicalSpace.induced L inferInstance
  have hi : @IsInducing Branch (Column → Bool) τ _ L := IsInducing.induced L
  have hc (s : Set Branch) (hs : s.Countable) : IsClosed s :=
    closed_of_separation hi (fun x hx ↦ hl x s hs hx)
  refine ⟨Branch, τ, hi.regularSpace, ⟨fun x ↦ hc _ (countable_singleton x)⟩,
    mk_branch, hc, fun s hs ↦ (mk_set_le _).antisymm ?_⟩
  rw [← le_aleph0_iff_set_countable, not_le, ← aleph_one_le_iff] at hs
  obtain ⟨f⟩ := (Cardinal.le_def Idx s).mp (mk_idx.le.trans hs)
  let F : Idx → Branch := Subtype.val ∘ f
  have hF : Injective F := Subtype.val_injective.comp f.injective
  refine mk_branch.trans_le ((C.mk_candidates hF).trans (mk_le_mk_of_subset ?_))
  intro x hx
  refine mem_closure_of_patterns hi fun t ↦ ?_
  have hinf : {i | ∀ p ∈ t, L (F i) p = L x p}.Infinite :=
    fun hfin ↦ hf x F hx t hfin.countable
  obtain ⟨i, hi⟩ := hinf.nonempty
  exact ⟨F i, (f i).property, hi⟩

end TopologyByExample.OmittingAlephTwo
