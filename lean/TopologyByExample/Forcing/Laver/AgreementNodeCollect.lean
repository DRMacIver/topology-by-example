/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementNodeCountable
public import TopologyByExample.Forcing.Laver.AgreementNodePure

/-!
# Countably many exceptions on a Laver tree

Avoidance at a node descends from a condition containing its
subtree. Consequently, when every splitting node has such a condition,
we can collect all the exceptions inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.AgreementNode

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {X S T V B Z s t x : ZFSet.{u}}

/-- Avoidance above a node passes to any tree whose subtree at that
node lies in the witnessing condition. -/
theorem Avoid.mono (h : Avoid M B Z V t x) (hS : IsLaverTree M S)
    (ht : t ∈ S) (hs : laverSubtree S t ⊆ V) : Avoid M B Z S t x := by
  obtain ⟨N, hN, hn⟩ := h
  refine ⟨N, hN, fun k hk hnk u hu he ↦ ?_⟩
  have htu : t ⊆ u := he.symm ▸ subset_snoc t k
  have huv := hs (ZFSet.mem_sep.mpr ⟨hu, .inr htu⟩)
  obtain ⟨W, hw, hsub, a, ha, hd⟩ := hn k hk hnk u huv he
  refine ⟨W, hw, fun v hv ↦ hsub (ZFSet.mem_sep.mpr ⟨?_, (ZFSet.mem_sep.mp hv).2⟩),
    a, ha, hd⟩
  obtain ⟨hv, hc⟩ := ZFSet.mem_sep.mp hv
  refine hs (ZFSet.mem_sep.mpr ⟨hv, ?_⟩)
  rcases hc with h | h
  · exact finSeqs_prefix_linear (hS.2.1 hv) (hS.2.1 ht) (hS.2.1 hu) h htu
  exact .inr fun _ hmem ↦ h (htu hmem)

/-- Collect the exceptions at all nodes extending the stem. Only
local witnesses containing the corresponding subtrees are needed. -/
theorem collect (hX : X ∈ M) (hS : IsLaverTree M S) (hs : s ∈ M)
    (hB : B ∈ M) (hZ : Z ∈ M)
    (h : ∀ t ∈ S, s ⊆ t → ∃ V, (laverPoset M).Le V T ∧ IsLaverStem V t ∧
      Good M X T B Z V ∧ laverSubtree S t ⊆ V) :
    ∃ C ∈ M, C ⊆ X ∧ IsCountableIn M C ∧
      ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → Avoid M B Z S t x := by
  let I := ZFSet.sep (fun t ↦ s ⊆ t) S
  have hd : Definable1 M (fun t ↦ s ⊆ t) :=
    ((Delta0Pred.subset trans nonempty 0 1).spec hs).toDefinable
  have hI : I ∈ M := sep_mem_of_definable hd hS.1
  have hi : IsCountableIn M I :=
    isCountableIn_of_subset hI (finSeqs_mem_of_mem omega_mem)
      (fun _ ht ↦ hS.2.1 (ZFSet.mem_sep.mp ht).1) isCountableIn_finSeqs_omega
  have hq : Definable2 M (Avoid M B Z S) := (definable_avoid hB hZ 0 1 2).spec hS.1
  obtain ⟨C, hC, hc, hcnt, he⟩ := uniform_exceptions hX hI hi hq fun t ht ↦ by
    obtain ⟨ht, hst⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨V, hV, hv, ⟨u, -, ⟨-, hu⟩, C, hC, hc, he⟩, hv'⟩ := h _ ht hst
    obtain rfl := hu.unique (laverPoset_le_iff.mp hV).1.2.1 hv
    obtain ⟨hC, hc'⟩ := (mem_powersetIn hX).mp hC
    exact ⟨C, hC, hc', hc, fun x hx hn ↦ (he x hx hn).mono hS ht hv'⟩
  exact ⟨C, hC, hc, hcnt,
    fun x hx hn t ht hst ↦ he x hx hn t (ZFSet.mem_sep.mpr ⟨ht, hst⟩)⟩

end TopologyByExample.Forcing.AgreementNode
