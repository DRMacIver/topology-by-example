/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Sequences covering the ordinal parts of submodels

Code the ordinal parts of the models along an increasing sequence. In any larger model
with the same ω₁, we can choose the cut closed under both the ground function witnessing
the coding and any given function on ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel

variable (M : Set ZFSet.{u}) [TransitiveModel M]

local notation "κ" => aleph2In M
local notation "W" => aleph1In M

/-- At each nonzero limit cut closed under a fixed function, one model containing the
parameter and all smaller ordinals has its support covered by the sequence up to the cut. -/
@[expose] def Captures (H F : ZFSet.{u}) : Prop :=
  ∃ a ∈ M, ZFSet.IsFunc W κ a ∧ ∃ g ∈ M, ZFSet.IsFunc W W g ∧
    ∀ δ ∈ W, δ ≠ ∅ → (∀ ξ ∈ δ, ∃ η ∈ δ, ξ ∈ η) → (∀ ξ ∈ δ, apply g ξ ∈ δ) →
      ∃ K ∈ H, F ∈ K ∧ δ ⊆ K ∧ ∀ i ∈ K ∩ κ, ∃ ξ ∈ δ, ZFSet.pair ξ i ∈ a

variable {M} {H F : ZFSet.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The cuts witnessing the covering remain available in the extension. -/
theorem Captures.lift (hc : Captures M H F) (hsub : M ⊆ V) (heq : aleph1In V = W) :
    ∃ a ∈ V, ZFSet.IsFunc W κ a ∧ ∀ f ∈ V, ZFSet.IsFunc W W f → ∀ d ∈ W, ∃ δ ∈ W,
      d ∈ δ ∧ (∀ ξ ∈ δ, apply f ξ ∈ δ) ∧
        ∃ K ∈ H, F ∈ K ∧ δ ⊆ K ∧ ∀ i ∈ K ∩ κ, ∃ ξ ∈ δ, ZFSet.pair ξ i ∈ a := by
  obtain ⟨a, ha, hai, g, hg, hgi, ht⟩ := hc
  refine ⟨a, hsub ha, hai, fun f hf hfi d hd ↦ ?_⟩
  have hg' := hsub hg
  obtain ⟨C, -, hC, hs⟩ := exists_club_closed (M := V)
    (R := fun ξ η ↦ apply f ξ ∈ η ∧ apply g ξ ∈ η) (by zfdef) (by
      rw [heq]
      exact fun _ hξ ↦ exists_mem_aleph1In_above
        (apply_mem_codomain hfi hξ) (apply_mem_codomain hgi hξ))
  obtain ⟨δ, hδ, hdδ⟩ := hC.2.1 d (heq.symm ▸ hd)
  have hδW : δ ∈ W := heq ▸ hC.1 hδ
  have ho := (isOrdinal_aleph1In.mem hδW).isTransitive
  obtain ⟨he, hp⟩ := hs δ hδ
  have hfg (ξ) (hξ : ξ ∈ δ) : apply f ξ ∈ δ ∧ apply g ξ ∈ δ := by
    obtain ⟨η, hη, _, β, hβ, hfβ, hgβ⟩ := hp ξ hξ
    exact ⟨ho _ (ho _ hη hβ) hfβ, ho _ (ho _ hη hβ) hgβ⟩
  refine ⟨δ, hδW, hdδ, fun ξ hξ ↦ (hfg ξ hξ).1, ht _ hδW (fun eq ↦ ?_) ?_
    (fun ξ hξ ↦ (hfg ξ hξ).2)⟩
  · exact ZFSet.notMem_empty _ (eq ▸ he)
  intro ξ hξ
  obtain ⟨η, hη, hξη, _⟩ := hp ξ hξ
  exact ⟨η, hη, hξη⟩

end TopologyByExample.Forcing.FreeBook
