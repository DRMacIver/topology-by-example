/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Tests
public import TopologyByExample.Forcing.VariableLadders.Reflect

/-!
# The first stage of the induction on tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {D : Edges.{u}}
variable {d b π F B θ K i t : ZFSet.{u}}

theorem next_nat (hi : i ∈ ZFSet.omega) : insert i i ∈ ZFSet.omega := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  exact zfNat_mem_omega (n+1)

theorem empty_of_zero (ht : t ⊆ entries V ∅) : t = ∅ := by
  refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
  obtain ⟨_, hp, -⟩ := ZFSet.mem_prod.mp (ht hz)
  obtain ⟨_, he, -⟩ := ZFSet.mem_prod.mp hp
  exact ZFSet.notMem_empty _ he

/-- When no strips are available the predictions alone give every required answer. -/
theorem Decoded.zero_good (hD : Decoded M.carrier d b π F D) (h : Run M D B)
    (hK : Model M.carrier θ K) (he : Model.height M.carrier K ∈ D.E)
    (hp : Predicts M.carrier d b π K (Model.height M.carrier K)) : h.Good K ∅ ∅ := by
  let e := Model.height M.carrier K
  intro T _ ht n hn
  obtain ⟨k, hk, hr⟩ := hp _ ht
  obtain ⟨i, hi, hni, γ, hγ, hc⟩ := hD.hit he hk hn
  have hs := h.valid.past_mem he hi
  have hsK := beginning_in_model hK ht hs
  have h0 := (ZFSet.mem_inter.mp (height_positive hK ht)).1
  refine ⟨i, hi, hni, _, hs, h.valid.past_image he hi, ?_⟩
  by_cases hw : ∃ j ∈ ZFSet.omega, ∃ m ∈ aleph1In M.carrier, ticket (D.past e i) e j m ∅ ∈ T
  · obtain ⟨j, hj, m, hm, hw⟩ := hw
    obtain ⟨x, hx, l, hl, y, hy, hγx, ht'⟩ := reflect_request hK ht hsK hγ hj hm hw
    obtain ⟨z, hz, hz'⟩ := hc ⟨x, hx, l, hl, y, hy, hγx, (hr _ hs _ hx _ hl _ hy).mpr ht'⟩
    have hz₁ := (isOrdinal_aleph1In.mem hK.height_mem).subset_of_mem
      (h.valid.tip_lt he (next_nat hi)) hz
    have hz₂ := (hr _ hs _ (h.valid.tip_lt he hi) _ (h.valid.cut_nat he hi) _ hz₁).mp hz'
    exact .inr ⟨z, hz, ∅, h.legal.mpr Edges.Legal.empty, h0, hz₂,
      fun _ hy ↦ (ZFSet.notMem_empty _ hy).elim, fun _ hy ↦ hy⟩
  · left
    intro j hj m hm t _ hw' hs' _
    obtain rfl := empty_of_zero hs'
    exact hw ⟨j, hj, m, hm, hw'⟩

theorem Decoded.exists_good (hD : Decoded M.carrier d b π F D) (h : Run M D B)
    (hg : Guide M.carrier d b π) (xs : List ZFSet.{u}) (hxs : ∀ x ∈ xs, x ∈ M.carrier) :
    ∃ θ K, Model M.carrier θ K ∧ (∀ x ∈ xs, x ∈ K) ∧ Model.height M.carrier K ∈ D.E ∧
      h.Good K ∅ ∅ := by
  obtain ⟨θ, K, hK, hx, he, hp⟩ := hg.exists_prediction xs hxs
  rw [← hD.domain] at he
  exact ⟨θ, K, hK, hx, he, hD.zero_good h hK he hp⟩

end TopologyByExample.Forcing.VariableLadders
