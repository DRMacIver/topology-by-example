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

/-- Coordinate hypotheses for taking a union. These refer to one iterand, so
the same local argument works in a mixed iteration. -/
structure UnionStage (S : CSIterSpec M κ) (R : Requirement.{u}) (T : ZFSet.{u})
    {ξ : ZFSet.{u}} (hξ : ξ ∈ κ) : Prop where
  mono : ∀ G (hG : IsGeneric (before S hξ) G),
    ∀ x ∈ ((csIterStageQ M S hξ).eval hG).P, ∀ y ∈ ((csIterStageQ M S hξ).eval hG).P,
      x ⊆ y → ((csIterStageQ M S hξ).eval hG).Le y x
  pool : ∀ X ∈ M.carrier, X ⊆ (csIterStageQ M S hξ).B →
    ZFSet.sUnion X ∈ (csIterStageQ M S hξ).B
  countable : ∀ G (hG : IsGeneric (before S hξ) G),
    ∀ y ∈ ((csIterStageQ M S hξ).eval hG).P, IsCountableIn (M.extend _ hG).carrier y
  dense : ∀ β ∈ aleph1In M.carrier, ∀ G (hG : IsGeneric (before S hξ) G),
    ∀ y ∈ ((csIterStageQ M S hξ).eval hG).P,
      ∃ z, ((csIterStageQ M S hξ).eval hG).Le z y ∧ ∃ γ ∈ aleph1In M.carrier,
        R.test (M.extend _ hG).carrier z β γ ZFSet.omega
  closed : ∀ G (hG : IsGeneric (before S hξ) G), ∀ δ ∈ T,
    ZFSet.omega ∈ δ → ClosedAt ((csIterStageQ M S hξ).eval hG) R δ

variable {R : Requirement.{u}} {θ K U ξ τ : ZFSet.{u}} {hξ : ξ ∈ κ}

private theorem entry_of_mem (hU : DirectedMeeting (full S) K U) (ht : τ ∈ entries U ξ) :
    ∃ p ∈ U, ξ ∈ dom p ∧ τ = apply p ξ := by
  obtain ⟨p, hp, ht⟩ := mem_entries.mp ht
  exact ⟨p, hp, mem_dom.mpr ⟨τ, ht⟩,
    (apply_eq_of_mem (spec_of (ZFSet.mem_inter.mp (hU.sub hp)).1).2.1 ht).symm⟩

private theorem entries_sub (hU : DirectedMeeting (full S) K U) (hξ : ξ ∈ κ) :
    entries U ξ ⊆ (csIterStageQ M S hξ).B := fun _ ht ↦ by
  obtain ⟨p, hp, hx, rfl⟩ := entry_of_mem hU ht
  exact (entry (ZFSet.mem_inter.mp (hU.sub hp)).1 hξ hx).1

/-- The union of the names for all entries belongs to the allowed name pool. -/
theorem UnionStage.union_mem (h : UnionStage S R T hξ) (hU : DirectedMeeting (full S) K U) :
    ZFSet.sUnion (entries U ξ) ∈ (csIterStageQ M S hξ).B :=
  h.pool _ (entries_mem hU.mem (trans S.κ_mem hξ)) (entries_sub hU hξ)

/-- In any intermediate generic containing all prefixes, the union is a condition. -/
theorem UnionStage.val_mem (h : UnionStage S R T hξ) (hK : Model M.carrier θ K)
    (hKT : Model.height M.carrier K ∈ T) (hξK : ξ ∈ K) (hU : DirectedMeeting (full S) K U)
    (hdec : DecidesBelow S R K U hξ) {G : Set ZFSet.{u}} (hG : IsGeneric (before S hξ) G)
    (hsub : ∀ p ∈ U, restrict p ξ ∈ G) :
    val G (ZFSet.sUnion (entries U ξ)) ∈ ((csIterStageQ M S hξ).eval hG).P := by
  have hpP {p} (hp : p ∈ U) := (ZFSet.mem_inter.mp (hU.sub hp)).1
  have hpK {p} (hp : p ∈ U) := (ZFSet.mem_inter.mp (hU.sub hp)).2
  have heM := entries_mem hU.mem (trans S.κ_mem hξ)
  let Q := csIterStageQ M S hξ
  let A := {a | ∃ p ∈ U, ξ ∈ dom p ∧ a = val G (apply p ξ)}
  have hva {p} (hp : p ∈ U) (hx : ξ ∈ dom p) :=
    (eval_le (.refl (hpP hp)) hξ hx hG (hsub _ hp)).2.mem_left
  have hn : IsCountableIn M.carrier (entries U ξ) := by
    refine isCountableIn_of_subset (heM) hK.elem.1 (fun _ ht ↦ ?_) hK.elem.2.1
    obtain ⟨p, hp, hx, rfl⟩ := entry_of_mem hU ht
    exact elemSubmodel_apply_mem hK.mem hK.regular hK.elem.2.2 (hpK hp) hξK
      (spec_of (hpP hp)).2.1 hx
  have hvc := isCountableIn_val_sUnion hG (heM) hn (fun _ ht ↦ Q.B_names _ (entries_sub hU hξ ht))
    fun _ ht ↦ by
      obtain ⟨_, hp, hx, rfl⟩ := entry_of_mem hU ht
      exact h.countable G hG _ (hva hp hx)
  refine h.closed G hG _ hKT (ZFSet.mem_inter.mpr ⟨hK.omega_mem hξK, omega_mem_aleph1In⟩) _
    ⟨_, trans Q.B_mem (h.union_mem hU), Q.B_names _ (h.union_mem hU), rfl⟩ hvc A
    (fun t ↦ ?_) (fun _ ha ↦ ?_) (fun _ ha _ hb ↦ ?_) (fun β hβ _ ha ↦ ?_)
  · rw [mem_val_sUnion]
    constructor
    · rintro ⟨τ, ht, hv⟩
      obtain ⟨p, hp, hx, rfl⟩ := entry_of_mem hU ht
      exact ⟨_, ⟨p, hp, hx, rfl⟩, hv⟩
    · rintro ⟨a, ⟨p, hp, hx, rfl⟩, ht⟩
      exact ⟨_, mem_entries.mpr ⟨p, hp, pair_apply_mem (spec_of (hpP hp)).2.1 hx⟩, ht⟩
  · obtain ⟨p, hp, hx, rfl⟩ := ha
    exact hva hp hx
  · obtain ⟨p, hp, hx, rfl⟩ := ha
    obtain ⟨q, hq, hy, rfl⟩ := hb
    obtain ⟨r, hr, hrp, hrq⟩ := hU.directed _ hp _ hq
    obtain ⟨hz, hl⟩ := eval_le hrp hξ hx hG (hsub _ hr)
    exact ⟨_, ⟨r, hr, hz, rfl⟩, hl, (eval_le hrq hξ hy hG (hsub _ hr)).2⟩
  · obtain ⟨p, hp, hx, rfl⟩ := ha
    obtain ⟨r, hr, hrp, γ, hγ, hz, hg⟩ := hdec β hβ _ hp
    exact ⟨_, ⟨r, hr, hz, rfl⟩, (eval_le hrp hξ hx hG (hsub _ hr)).2,
      γ, hγ, hg G hG (hsub _ hr)⟩

/-- A directed family deciding the bounds cofinally has a lower bound whenever the height
of its model is in the set on which all iterands admit unions. -/
theorem lower_of_unions (h : ∀ ξ (hξ : ξ ∈ κ), UnionStage S R T hξ)
    (hK : Model M.carrier θ K) (hKT : Model.height M.carrier K ∈ T)
    (hU : DirectedMeeting (full S) K U)
    (hdec : ∀ ξ ∈ K, ∀ hξ : ξ ∈ κ, DecidesBelow S R K U hξ) :
    ∃ q, ∀ p ∈ U, (full S).Le q p := by
  have hpP {p} (hp : p ∈ U) := (ZFSet.mem_inter.mp (hU.sub hp)).1
  have hpK {p} (hp : p ∈ U) := (ZFSet.mem_inter.mp (hU.sub hp)).2
  have hD : dom (ZFSet.sUnion U) ⊆ K := fun ξ hξ ↦ by
    obtain ⟨τ, ht⟩ := mem_dom.mp hξ
    obtain ⟨p, hp, ht⟩ := ZFSet.mem_sUnion.mp ht
    exact dom_subset_model hK (hpP hp) (hpK hp) (mem_dom.mpr ⟨τ, ht⟩)
  have hmono : ExtendsByUnion S := fun ξ hξ ↦ (h ξ hξ).mono
  exact hmono.exists_lower hU.mem (fun _ ↦ hpP)
    (isCountableIn_of_subset (dom_mem (sUnion_mem hU.mem)) hK.elem.1 hD hK.elem.2.1)
    (fun ξ hξ _ ↦ (h ξ hξ).union_mem hU) fun ξ hξ hd _ ↦
      (h ξ hξ).val_mem hK hKT (hD hd) hU (hdec ξ (hD hd) hξ)

/-- A countable support iteration consisting entirely of union stages has masters. -/
theorem hasMasters_of_unions (ho : TopName S o) (hT : IsStationaryIn M.carrier T)
    (R : Requirement.{u}) (h : ∀ ξ (hξ : ξ ∈ κ), UnionStage S R T hξ) :
    HasMasters (full S) :=
  hasMasters_of_decisions ho hT R (fun ξ hξ ↦ (h ξ hξ).dense)
    fun _ _ hK hKT _ hU ↦ lower_of_unions h hK hKT hU

end TopologyByExample.Forcing.NoNewReals
