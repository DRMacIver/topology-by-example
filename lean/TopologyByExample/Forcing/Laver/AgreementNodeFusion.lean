/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementNodeCollect

/-!
# Avoiding slalom decisions throughout a Laver tree

With fusion for definable pure extensions, apply the one-node
thinning at every splitting node. An internally countable exceptional
set suffices simultaneously at all nodes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.AgreementNode

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Given fusion at `T`, thin the tree while retaining the stem so that,
outside one countable set, each member of `X` misses the lists decided
on all sufficiently large successors at every splitting node. -/
theorem all_nodes {X T s B Z : ZFSet.{u}}
    (hX : X ∈ M) (hsub : X ⊆ omegaFunsIn M)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hT : IsLaverTree M T) (hs : IsLaverStem T s) (hB : B ∈ M) (hZ : Z ∈ M)
    (h : ∀ n ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, ∀ U, (laverPoset M).Le U T →
      ∀ t, IsLaverStem U t → dom t = n → ∀ k ∈ ZFSet.omega, snoc t k ∈ U →
        ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V (snoc t k) ∧
          ∃ a ∈ B, HasInjectionIn M a b ∧
            ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∈ Z)
    (hFuse : ∀ P : ZFSet.{u} → Prop, Definable1 M P →
      (∀ U, (laverPoset M).Le U T → ∀ t, IsLaverStem U t →
        ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V t ∧ P V) →
      ∃ S, (laverPoset M).Le S T ∧ IsLaverStem S s ∧
        ∀ t ∈ S, s ⊆ t → ∃ V, (laverPoset M).Le V T ∧ IsLaverStem V t ∧ P V ∧
          laverSubtree S t ⊆ V) :
    ∃ S, (laverPoset M).Le S T ∧ IsLaverStem S s ∧
      ∃ C ∈ M, C ⊆ X ∧ HasInjectionIn M C ZFSet.omega ∧
        ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → ∃ N ∈ ZFSet.omega,
          ∀ k ∈ ZFSet.omega, N ⊆ k → snoc t k ∈ S →
            ∃ V ∈ laverP M, laverSubtree S (snoc t k) ⊆ V ∧ ∃ a ∈ B,
              ZFSet.pair (dom t) (ZFSet.pair V (ZFSet.pair k a)) ∈ Z ∧ apply x k ∉ a := by
  obtain ⟨S, hS, hss, he⟩ := hFuse _ (definable_good hX hT hB hZ) fun U hU t ht ↦ by
    obtain ⟨b, hb, hw⟩ := h _ (finSeqs_dom_mem_omega ((laverPoset_le_iff.mp hU).1.2.1 ht.1))
    exact exists_good hX hsub hbd hsep hU ht hb hB hZ (hw U hU t ht rfl)
  obtain ⟨C, hC, hc, hcnt, ha⟩ :=
    collect hX (laverPoset_le_iff.mp hS).1 (trans hT.1 hs.1) hB hZ he
  exact ⟨S, hS, hss, C, hC, hc, hcnt,
    fun x hx hn t ht hst ↦ (avoid_iff (hsub hx)).mp (ha x hx hn t ht hst)⟩

end TopologyByExample.Forcing.AgreementNode
