/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import Mathlib.Topology.Homeomorph.Lemmas
public import TopologyByExample.Theorems.Consolidated.FedorchukDim

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.FedorchukDim`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: FedorchukDim/LargeIndBridge.lean
section _Consolidated_001

/-!
# The large inductive dimension in relational form

`largeInductiveDimLe_iff_finRel`: the recursive large inductive dimension
`TopologyByExample.OpenProblems.LargeInductiveDimLe n X` (recursion through frontiers taken as
subspaces) agrees with the finite relational form `FinRel IndStep n`, whose relation holds of
subsets of `X` and whose residual sets are frontiers relative to the current set. A frontier of
an open subset `V'` of a subspace `S` is identified with its image in `X`, which is the frontier
in `S` of the relatively open set `S ∩ V`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.Solutions.FedorchukDim

variable {X : Type} [TopologicalSpace X]

/-- `Ind ≤ k` unfolded uniformly in `k`. -/
theorem largeInductiveDimLe_iff {Z : Type} [TopologicalSpace Z] (k : ℕ) :
    LargeInductiveDimLe k Z ↔ ∀ F U : Set Z, IsClosed F → IsOpen U → F ⊆ U →
      ∃ V : Set Z, IsOpen V ∧ F ⊆ V ∧ V ⊆ U ∧ (k = 0 → frontier V = ∅) ∧
        ∀ j, k = j + 1 → LargeInductiveDimLe j (frontier V) := by
  cases k with
  | zero =>
    constructor
    · intro h F U hF hU hFU
      obtain ⟨V, hV, hFV, hVU, hfr⟩ := h F U hF hU hFU
      exact ⟨V, hV, hFV, hVU, fun _ => hfr, fun j hj => absurd hj (Nat.zero_ne_add_one j)⟩
    · intro h F U hF hU hFU
      obtain ⟨V, hV, hFV, hVU, h0, -⟩ := h F U hF hU hFU
      exact ⟨V, hV, hFV, hVU, h0 rfl⟩
  | succ k =>
    constructor
    · intro h F U hF hU hFU
      obtain ⟨V, hV, hFV, hVU, hfr⟩ := h F U hF hU hFU
      refine ⟨V, hV, hFV, hVU, fun h => absurd h (Nat.add_one_ne_zero k), fun j hj => ?_⟩
      obtain rfl := Nat.succ_injective hj
      exact hfr
    · intro h F U hF hU hFU
      obtain ⟨V, hV, hFV, hVU, -, hs⟩ := h F U hF hU hFU
      exact ⟨V, hV, hFV, hVU, hs k rfl⟩

/-- The frontier in a subspace `S` of the trace of an open set `V`, seen in `X`, is the frontier
of `S ∩ V` relative to `S`. -/
theorem image_frontier_preimage {S V : Set X} (hV : IsOpen V) :
    Subtype.val '' frontier (Subtype.val ⁻¹' V : Set S) = (S ∩ closure (S ∩ V)) \ V := by
  have hV' : IsOpen (Subtype.val ⁻¹' V : Set S) := hV.preimage continuous_subtypeVal
  rw [hV'.frontier_eq, IsEmbedding.subtypeVal.closure_eq_preimage_closure_image,
    Subtype.image_preimage_coe, ← preimage_sdiff, Subtype.image_preimage_coe, inter_sdiff_assoc]

/-- `Ind X ≤ n` gives the finite relational form of the large inductive dimension. -/
theorem finRel_of_largeInductiveDimLe {n : ℕ} (h : LargeInductiveDimLe n X) :
    FinRel (IndStep (X := X)) n := by
  refine ⟨fun k S => IsClosed S ∧ (k = 0 → S = ∅) ∧ ∀ j, k = j + 1 → LargeInductiveDimLe j S,
    ⟨isClosed_univ, fun h => absurd h (Nat.add_one_ne_zero n), fun j hj => ?_⟩,
    fun S hS => hS.2.1 rfl, ?_⟩
  · obtain rfl := Nat.succ_injective hj
    exact largeInductiveDimLe_of_homeomorph (Homeomorph.Set.univ X).symm h
  rintro k S ⟨hSc, -, hS⟩ F U hF hU hFU
  obtain ⟨V', hV', hFV', hV'U, h0, hs⟩ := (largeInductiveDimLe_iff k).1 (hS k rfl)
    (Subtype.val ⁻¹' F) (Subtype.val ⁻¹' U) (hF.preimage continuous_subtypeVal)
    (hU.preimage continuous_subtypeVal) (fun x hx => hFU ⟨x.property, hx⟩)
  obtain ⟨V'', hV'', rfl⟩ := isOpen_induced_iff.1 hV'
  have hpre : (Subtype.val ⁻¹' (V'' ∩ U) : Set S) = Subtype.val ⁻¹' V'' := by
    rw [preimage_inter]
    exact inter_eq_left.2 hV'U
  have himg := image_frontier_preimage (S := S) (hV''.inter hU)
  rw [hpre] at himg
  refine ⟨V'' ∩ U, hV''.inter hU, fun x hx => ⟨@hFV' ⟨x, hx.1⟩ hx.2, hFU hx⟩,
    inter_subset_right, (hSc.inter isClosed_closure).sdiff (hV''.inter hU), ?_, ?_⟩
  · intro hk
    rw [← himg, h0 hk, image_empty]
  · intro j hj
    rw [← himg]
    exact (largeInductiveDimLe_subspace_iff S _).1 (hs j hj)

/-- One level of the passage from the relational form to `Ind`, assuming it for lower levels. -/
theorem largeInductiveDimLe_of_rel_step (R : ℕ → Set X → Prop)
    (hbase : ∀ S : Set X, R 0 S → S = ∅)
    (hstep : ∀ (k : ℕ) (S : Set X), R (k + 1) S → IndStep S (R k)) (k : ℕ)
    (ih : ∀ j, k = j + 1 → ∀ S : Set X, IsClosed S → R (j + 1) S → LargeInductiveDimLe j S)
    (S : Set X) (hSc : IsClosed S) (hR : R (k + 1) S) : LargeInductiveDimLe k S := by
  rw [largeInductiveDimLe_iff]
  intro F' U' hF' hU' hFU'
  obtain ⟨U₀, hU₀, rfl⟩ := isOpen_induced_iff.1 hU'
  have hFc : IsClosed (Subtype.val '' F') := hSc.isClosedMap_subtypeVal _ hF'
  obtain ⟨V, hV, hFV, hVU, hRP⟩ := hstep k S hR (Subtype.val '' F') U₀ hFc hU₀
    (by rintro _ ⟨-, ⟨y, hy, rfl⟩⟩; exact hFU' hy)
  have himg := image_frontier_preimage (S := S) hV
  refine ⟨Subtype.val ⁻¹' V, hV.preimage continuous_subtypeVal,
    fun y hy => hFV ⟨y.property, y, hy, rfl⟩, fun y hy => hVU hy, ?_, ?_⟩
  · intro hk
    subst hk
    have hP := hbase _ hRP
    rw [← himg] at hP
    exact image_eq_empty.1 hP
  · intro j hj
    subst hj
    have hP := ih j rfl _ ((hSc.inter isClosed_closure).sdiff hV) hRP
    rw [← himg] at hP
    exact (largeInductiveDimLe_subspace_iff S _).2 hP

/-- The recursive large inductive dimension agrees with its finite relational form. -/
theorem largeInductiveDimLe_iff_finRel (n : ℕ) :
    LargeInductiveDimLe n X ↔ FinRel (IndStep (X := X)) n := by
  refine ⟨finRel_of_largeInductiveDimLe, ?_⟩
  rintro ⟨R, hroot, hbase, hstep⟩
  have key : ∀ k (S : Set X), IsClosed S → R (k + 1) S → LargeInductiveDimLe k S := by
    intro k
    induction k with
    | zero =>
      exact largeInductiveDimLe_of_rel_step R hbase hstep 0
        (fun j hj => absurd hj (Nat.zero_ne_add_one j))
    | succ k ih =>
      refine largeInductiveDimLe_of_rel_step R hbase hstep (k + 1) (fun j hj => ?_)
      obtain rfl := Nat.succ_injective hj
      exact ih
  exact largeInductiveDimLe_of_homeomorph (Homeomorph.Set.univ X)
    (key n univ isClosed_univ hroot)

end TopologyByExample.OpenProblems.Solutions.FedorchukDim

end
end _Consolidated_001
