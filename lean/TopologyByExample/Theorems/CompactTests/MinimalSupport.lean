/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Order.Zorn

/-!
# Minimal closed supports for lifts

A pair of maps from a compact space can be restricted over a minimal nonempty
closed support by intersecting chains of supports, first in the base and then in
each fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.CondensedTopology.Cofinite

/-- A nonempty closed set supports lifts if every point above it has a lift whose
image under `g` remains in the set. -/
def Supports {K T : Type*} [TopologicalSpace K] (r : T → K × OnePoint ℕ) (g : T → K)
    (A : Set K) : Prop :=
  IsClosed A ∧ A.Nonempty ∧ ∀ x ∈ A, ∀ n, (x, n) ∈ r '' (g ⁻¹' A)

/-- A surjection from a compact space admits a minimal closed support for lifts. -/
theorem minimal_support {K T : Type*} [TopologicalSpace K] [TopologicalSpace T]
    [CompactSpace K] [T2Space K] [CompactSpace T] [Nonempty K]
    (r : C(T, K × OnePoint ℕ)) (g : C(T, K)) (hr : Function.Surjective r) :
    ∃ A, Minimal (Supports r g) A := by
  have htop : Supports r g univ := by
    refine ⟨isClosed_univ, univ_nonempty, fun x _ n ↦ ?_⟩
    obtain ⟨t, ht⟩ := hr (x, n)
    exact ⟨t, mem_univ _, ht⟩
  refine (zorn_superset_nonempty {B | Supports r g B} ?_ univ htop).imp fun _ hA ↦ hA.2
  intro c hc hchain hne
  have : Nonempty c := hne.coe_sort
  have h : ∀ B : c, Supports r g B.val := fun B ↦ hc B.property
  have hrev : IsChain (· ⊇ ·) c := hchain.symm
  have hd : Directed (· ⊇ ·) (fun B : c ↦ B.val) :=
    directedOn_iff_directed.mp hrev.directedOn
  refine ⟨⋂ B : c, B.val, ⟨isClosed_iInter fun B ↦ (h B).1, ?_, ?_⟩,
    fun B hB ↦ iInter_subset (fun D : c ↦ D.val) ⟨B, hB⟩⟩
  · exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _
      hd (fun B ↦ (h B).2.1) (fun B ↦ (h B).1.isCompact) (fun B ↦ (h B).1)
  intro x hx n
  let F (B : c) := g ⁻¹' B.val ∩ r ⁻¹' {(x, n)}
  have hclosed : ∀ B, IsClosed (F B) := fun B ↦
    ((h B).1.preimage g.continuous).inter (isClosed_singleton.preimage r.continuous)
  have hdir : Directed (· ⊇ ·) F := by
    intro B D
    obtain ⟨E, hB, hD⟩ := hd B D
    exact ⟨E, fun _ ht ↦ ⟨hB ht.1, ht.2⟩, fun _ ht ↦ ⟨hD ht.1, ht.2⟩⟩
  have hnonempty : ∀ B, (F B).Nonempty := by
    intro B
    obtain ⟨t, ht, he⟩ := (h B).2.2 x (mem_iInter.mp hx B) n
    exact ⟨t, ht, he⟩
  obtain ⟨t, ht⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F
    hdir hnonempty (fun B ↦ (hclosed B).isCompact) hclosed
  obtain ⟨B⟩ := ‹Nonempty c›
  exact ⟨t, mem_iInter.mpr fun D ↦ (mem_iInter.mp ht D).1, (mem_iInter.mp ht B).2⟩

end TopologyByExample.CondensedTopology.Cofinite
