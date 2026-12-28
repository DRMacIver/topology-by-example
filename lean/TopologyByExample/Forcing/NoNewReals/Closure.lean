/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Masters
public import TopologyByExample.Forcing.NoNewReals.Union
import TopologyByExample.Forcing.NoNewReals.Reflect
import TopologyByExample.Forcing.PPoint.LimitOrder

/-!
# A stagewise criterion for adding no reals

Consider countable support iterations of countable sets ordered by reverse inclusion.
The individual iterands need only allow unions of directed families with a common
countable bound on their witnesses for a dense requirement. The bound can be taken
from a fixed stationary set in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit CaptureIteration

/-- Unions of directed families are conditions when the requirement is met cofinally
below the given bound. The family itself need not belong to the model. -/
@[expose] def ClosedAt {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (R : Requirement.{u}) (δ : ZFSet.{u}) : Prop :=
  ∀ x ∈ V, IsCountableIn V x →
    ∀ U : Set ZFSet.{u}, (∀ t, t ∈ x ↔ ∃ a ∈ U, t ∈ a) →
      (∀ a ∈ U, a ∈ Q.P) →
      (∀ a ∈ U, ∀ b ∈ U, ∃ c ∈ U, Q.Le c a ∧ Q.Le c b) →
      (∀ β ∈ δ, ∀ a ∈ U, ∃ b ∈ U, Q.Le b a ∧ ∃ γ ∈ δ, R.test V b β γ ZFSet.omega) →
      x ∈ Q.P

variable {M : CTM.{u}} {κ o T : ZFSet.{u}} {S : CSIterSpec M κ}

/-- Countable support iterations of countable sets with coordinatewise unions satisfying
`ClosedAt` add no countable sequences of ground model objects. -/
theorem hasMasters_of_unions (ho : TopName S o) (hT : IsStationaryIn M.carrier T)
    (h : ExtendsByUnion S)
    (hpool : ∀ ξ (hξ : ξ ∈ κ), ∀ X ∈ M.carrier, X ⊆ (csIterStageQ M S hξ).B →
      ZFSet.sUnion X ∈ (csIterStageQ M S hξ).B)
    (R : Requirement.{u})
    (hc : ∀ ξ (hξ : ξ ∈ κ) G (hG : IsGeneric (before S hξ) G),
      ∀ y ∈ ((csIterStageQ M S hξ).eval hG).P, IsCountableIn (M.extend _ hG).carrier y)
    (hd : ∀ ξ (hξ : ξ ∈ κ) β, β ∈ aleph1In M.carrier →
      ∀ G (hG : IsGeneric (before S hξ) G), ∀ y ∈ ((csIterStageQ M S hξ).eval hG).P,
        ∃ z, ((csIterStageQ M S hξ).eval hG).Le z y ∧ ∃ γ ∈ aleph1In M.carrier,
          R.test (M.extend _ hG).carrier z β γ ZFSet.omega)
    (hcl : ∀ ξ (hξ : ξ ∈ κ) G (hG : IsGeneric (before S hξ) G), ∀ δ ∈ T,
      ZFSet.omega ∈ δ → ClosedAt ((csIterStageQ M S hξ).eval hG) R δ) :
    HasMasters (full S) := by
  refine hasMasters_of_decisions ho hT R hd fun θ K hK hKT U hU hs hdir hdec ↦ ?_
  have hpP {p} (hp : p ∈ U) := (ZFSet.mem_inter.mp (hs hp)).1
  have hpK {p} (hp : p ∈ U) := (ZFSet.mem_inter.mp (hs hp)).2
  have hD : dom (ZFSet.sUnion U) ⊆ K := fun ξ hξ ↦ by
    obtain ⟨τ, ht⟩ := mem_dom.mp hξ
    obtain ⟨p, hp, ht⟩ := ZFSet.mem_sUnion.mp ht
    exact dom_subset_model hK (hpP hp) (hpK hp) (mem_dom.mpr ⟨τ, ht⟩)
  have he {ξ τ} (ht : τ ∈ entries U ξ) : ∃ p ∈ U, ξ ∈ dom p ∧ τ = apply p ξ := by
    obtain ⟨p, hp, ht⟩ := mem_entries.mp ht
    exact ⟨p, hp, mem_dom.mpr ⟨τ, ht⟩, (apply_eq_of_mem (spec_of (hpP hp)).2.1 ht).symm⟩
  have hB {ξ} (hξ : ξ ∈ κ) : entries U ξ ⊆ (csIterStageQ M S hξ).B := fun _ ht ↦ by
    obtain ⟨p, hp, hx, rfl⟩ := he ht
    exact (entry (hpP hp) hξ hx).1
  have heM {ξ} (hξ : ξ ∈ κ) := entries_mem hU (trans S.κ_mem hξ)
  have hu ξ (hξ : ξ ∈ κ) := hpool ξ hξ _ (heM hξ) (hB hξ)
  refine h.exists_lower hU (fun _ ↦ hpP)
    (isCountableIn_of_subset (dom_mem (sUnion_mem hU)) hK.elem.1 hD hK.elem.2.1)
    (fun ξ hξ _ ↦ hu ξ hξ) fun ξ hξ hξD G hG hsub ↦ ?_
  have hξK := hD hξD
  let Q := csIterStageQ M S hξ
  let A := {a | ∃ p ∈ U, ξ ∈ dom p ∧ a = val G (apply p ξ)}
  have hva {p} (hp : p ∈ U) (hx : ξ ∈ dom p) :=
    (eval_le (.refl (hpP hp)) hξ hx hG (hsub _ hp)).2.mem_left
  have hn : IsCountableIn M.carrier (entries U ξ) := by
    refine isCountableIn_of_subset (heM hξ) hK.elem.1 (fun _ ht ↦ ?_) hK.elem.2.1
    obtain ⟨p, hp, hx, rfl⟩ := he ht
    exact elemSubmodel_apply_mem hK.mem hK.regular hK.elem.2.2 (hpK hp) hξK
      (spec_of (hpP hp)).2.1 hx
  have hvc := isCountableIn_val_sUnion hG (heM hξ) hn (fun _ ht ↦ Q.B_names _ (hB hξ ht))
    fun _ ht ↦ by
      obtain ⟨_, hp, hx, rfl⟩ := he ht
      exact hc ξ hξ G hG _ (hva hp hx)
  refine hcl ξ hξ G hG _ hKT (ZFSet.mem_inter.mpr ⟨hK.omega_mem hξK, omega_mem_aleph1In⟩) _
    ⟨_, trans Q.B_mem (hu ξ hξ), Q.B_names _ (hu ξ hξ), rfl⟩ hvc A
    (fun t ↦ ?_) (fun _ ha ↦ ?_) (fun _ ha _ hb ↦ ?_) (fun β hβ _ ha ↦ ?_)
  · rw [mem_val_sUnion]
    constructor
    · rintro ⟨τ, ht, hv⟩
      obtain ⟨p, hp, hx, rfl⟩ := he ht
      exact ⟨_, ⟨p, hp, hx, rfl⟩, hv⟩
    · rintro ⟨a, ⟨p, hp, hx, rfl⟩, ht⟩
      exact ⟨_, mem_entries.mpr ⟨p, hp, pair_apply_mem (spec_of (hpP hp)).2.1 hx⟩, ht⟩
  · obtain ⟨p, hp, hx, rfl⟩ := ha
    exact hva hp hx
  · obtain ⟨p, hp, hx, rfl⟩ := ha
    obtain ⟨q, hq, hy, rfl⟩ := hb
    obtain ⟨r, hr, hrp, hrq⟩ := hdir _ hp _ hq
    obtain ⟨hz, hl⟩ := eval_le hrp hξ hx hG (hsub _ hr)
    exact ⟨_, ⟨r, hr, hz, rfl⟩, hl, (eval_le hrq hξ hy hG (hsub _ hr)).2⟩
  · obtain ⟨p, hp, hx, rfl⟩ := ha
    obtain ⟨r, hr, hrp, γ, hγ, hz, hg⟩ := hdec ξ hξK hξ β hβ _ hp
    exact ⟨_, ⟨r, hr, hz, rfl⟩, (eval_le hrp hξ hx hG (hsub _ hr)).2,
      γ, hγ, hg G hG (hsub _ hr)⟩

end TopologyByExample.Forcing.NoNewReals
