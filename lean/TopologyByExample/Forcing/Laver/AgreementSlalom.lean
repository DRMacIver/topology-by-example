/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementSlalomTree
public import TopologyByExample.Forcing.Laver.AgreementSlalomTruth
public import TopologyByExample.Forcing.Proper.LaverPureFusion

/-!
# Avoidance of slaloms after one Laver step

A slalom bounded by the Laver real and of ground-model width catches
only countably many members of a family of bounded functions with
separated coordinate classes, after reindexing by the Laver real.
The countable exception set and an injection into ω both belong to
the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.AgreementSlalom

open TransitiveModel

variable (M : CTM.{u}) {G : Set ZFSet.{u}}

/-- In one Laver extension, a slalom whose finite widths are bounded
by a ground-model function is eventually avoided by each reindexed
family member outside an internally countable ground-model set. -/
theorem avoid {X A w : ZFSet.{u}} (hG : IsGeneric (laverPoset M.carrier) G)
    (hX : X ∈ M.carrier) (hsub : X ⊆ omegaFunsIn M.carrier)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hA : A ∈ (M.extend (laverPoset M.carrier) hG).carrier)
    (ha : IsFunction A) (hdom : dom A = ZFSet.omega) (hw : w ∈ omegaFunsIn M.carrier)
    (hsl : ∀ n ∈ ZFSet.omega,
      let k := apply (val G (laverRealName M.carrier)) n
      apply A n ⊆ insert k k ∧
        HasInjectionIn (M.extend (laverPoset M.carrier) hG).carrier (apply A n) (apply w n)) :
    ∃ C ∈ M.carrier, C ⊆ X ∧ HasInjectionIn M.carrier C ZFSet.omega ∧
      ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
        apply x (apply (val G (laverRealName M.carrier)) n) ∉ apply A n := by
  obtain ⟨τ, hτ, hname, hval⟩ := hA
  obtain ⟨T, hTG, ht⟩ := eventually_below hG
    (definable_refinable hτ (mem_omegaFunsIn.mp hw).1)
    (refinable_of_generic M hG hτ hname hval ha hdom hw hsl)
  exact AgreementNode.generic_thin M hG hTG hX hsub hbd hsep (powersetIn_mem omega_mem)
    (decisions_mem hτ) (bounded_decisions hτ hw ht)
    (fun _ hU _ hu ↦ laver_pure_fusion hU hu) (reads M hG hτ hname hval ha)

end TopologyByExample.Forcing.AgreementSlalom
