/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementNodeFusion

/-!
# Meeting the fusion conditions in a generic filter

A single countable exceptional set for all nodes is a definable
requirement. Applying fusion below any stronger condition makes that
requirement dense.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.AgreementNode

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {X T B Z : ZFSet.{u}}

/-- A tree below `T` witnessing simultaneous avoidance at all nodes
extending its stem outside one countable set of exceptions. -/
def AllGood (M : Set ZFSet.{u}) [TransitiveModel M] (X T B Z S : ZFSet.{u}) : Prop :=
  ∃ s ∈ T, ((laverPoset M).Le S T ∧ IsLaverStem S s) ∧
    ∃ C ∈ powersetIn M X, IsCountableIn M C ∧
      ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → Avoid M B Z S t x

/-- Definability of the property obtained by fusion. -/
theorem definable_allGood (hX : X ∈ M) (hT : IsLaverTree M T) (hB : B ∈ M) (hZ : Z ∈ M) :
    Definable1 M (AllGood M X T B Z) :=
  DefinablePred.bex_const trans hT.1 ((definable2_laver_le_stem hT).and
    (DefinablePred.bex_const trans (powersetIn_mem hX)
      ((definable1_isCountableIn (M := M)).and (DefinablePred.ball_const trans hX
        ((Delta0Pred.mem nonempty 0 1).not.toDefinable.imp (DefinablePred.ball trans 3
          ((Delta0Pred.subset trans nonempty 3 0).toDefinable.imp
            (definable_avoid hB hZ 4 0 1))))))))

/-- The pure fusion principle at every tree of the model. -/
def PureFusion (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ U, IsLaverTree M U → ∀ u, IsLaverStem U u →
    ∀ P : ZFSet.{u} → Prop, Definable1 M P →
      (∀ W, (laverPoset M).Le W U → ∀ t, IsLaverStem W t →
        ∃ V, (laverPoset M).Le V W ∧ IsLaverStem V t ∧ P V) →
      ∃ S, (laverPoset M).Le S U ∧ IsLaverStem S u ∧
        ∀ t ∈ S, u ⊆ t → ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V t ∧ P V ∧
          laverSubtree S t ⊆ V

/-- At a fixed level, pure decisions on the children have a common
finite width, uniformly over all stronger conditions with stems at
that level. -/
def BoundedDecisions (M : Set ZFSet.{u}) [TransitiveModel M] (T B Z : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, ∀ U, (laverPoset M).Le U T →
    ∀ t, IsLaverStem U t → dom t = n → ∀ k ∈ ZFSet.omega, snoc t k ∈ U →
      ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V (snoc t k) ∧
        ∃ a ∈ B, HasInjectionIn M a b ∧
          ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∈ Z

/-- A generic filter containing the original tree also contains a
stronger tree with simultaneous avoidance outside an internally
countable exceptional set. -/
theorem generic_conditions {G : Set ZFSet.{u}} (hG : IsGeneric (laverPoset M) G)
    (hTG : T ∈ G) (hX : X ∈ M) (hsub : X ⊆ omegaFunsIn M)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hB : B ∈ M) (hZ : Z ∈ M) (h : BoundedDecisions M T B Z) (hFuse : PureFusion M) :
    ∃ S ∈ G, (laverPoset M).Le S T ∧ ∃ s, IsLaverStem S s ∧
      ∃ C ∈ M, C ⊆ X ∧ HasInjectionIn M C ZFSet.omega ∧
        ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → ∃ N ∈ ZFSet.omega,
          ∀ k ∈ ZFSet.omega, N ⊆ k → snoc t k ∈ S →
            ∃ V ∈ laverP M, laverSubtree S (snoc t k) ⊆ V ∧ ∃ a ∈ B,
              ZFSet.pair (dom t) (ZFSet.pair V (ZFSet.pair k a)) ∈ Z ∧ apply x k ∉ a := by
  have hT := mem_laverP.mp (hG.subset hTG)
  obtain ⟨S, hS, ⟨s, _, ⟨_, hs⟩, C, hc, hcnt, he⟩, hst⟩ :=
    hG.meets_definable_denseBelow hTG (definable_allGood hX hT hB hZ)
      fun U hU hut ↦ by
        have hu := mem_laverP.mp hU
        obtain ⟨u, hsu⟩ := hu.2.2.2
        have hd : BoundedDecisions M U B Z := by
          intro n hn
          obtain ⟨b, hb, hw⟩ := h n hn
          exact ⟨b, hb, fun W hW ↦ hw W (hW.trans hut)⟩
        obtain ⟨V, hv, hvs, C, hc, hcx, hcnt, he⟩ :=
          all_nodes hX hsub hbd hsep hu hsu hB hZ hd (hFuse U hu u hsu)
        exact ⟨V, hv.mem_left, hv, u, (laverPoset_le_iff.mp hut).2.2 hsu.1,
          ⟨hv.trans hut, hvs⟩, C, (mem_powersetIn hX).mpr ⟨hc, hcx⟩, hcnt,
          fun x hx hn t ht hut ↦ (avoid_iff (hsub hx)).mpr (he x hx hn t ht hut)⟩
  obtain ⟨hc, hcx⟩ := (mem_powersetIn hX).mp hc
  exact ⟨S, hS, hst, s, hs, C, hc, hcx, hcnt,
    fun x hx hn t ht hut ↦ (avoid_iff (hsub hx)).mp (he x hx hn t ht hut)⟩

end TopologyByExample.Forcing.AgreementNode
