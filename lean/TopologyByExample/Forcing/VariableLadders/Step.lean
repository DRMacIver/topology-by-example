/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Heights
public import TopologyByExample.Forcing.VariableLadders.Paint

/-!
# One dense request with a finite set of active strips

Use a bound chosen inside the model. This lets us protect the
ladder values on all active strips before taking the response.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {Q X I F H K θ p A J : ZFSet.{u}}

theorem FreeOn.step (h : FreeOn V Q X I) (hv : D.Valid V)
    (hf : Offers V Q F) (hh : Heights V Q X I F H)
    (hK : Model V θ K) (hF : F ∈ K) (hH : H ∈ K) (hp : p ∈ Q) (hpK : p ∈ K)
    (ha : A ∈ powersetIn V Q) (haK : A ∈ K) (hj : J ∈ finSubsetsIn V (I ∩ K)) :
    ∃ q ∈ Q, q ∈ K ∧ p ⊆ q ∧ (DenseFor Q A → q ∈ A) ∧
      (∃ β ∈ Model.height V K, Below q β) ∧
      (Model.height V K ∈ D.E → D.Protected (Model.height V K) J p q) := by
  have hi := inter_mem h.free_mem hK.elem.1
  have hs := subset_of_mem_finSubsetsIn hi hj
  have hjI : J ⊆ I := fun _ hx ↦ (ZFSet.mem_inter.mp (hs hx)).1
  have hjK : J ⊆ K := fun _ hx ↦ (ZFSet.mem_inter.mp (hs hx)).2
  have hjf := finite_of_mem_finSubsetsIn hi hj
  have hj' := mem_finSubsetsIn_of_finite h.free_mem hjf hjI
  let β := apply H (mark p A J)
  have hb := hh.bound _ hp _ ha _ hj'
  have hβ : β ∈ Model.height V K := ZFSet.mem_inter.mpr
    ⟨lookup hK hH (hK.pair (hK.pair hpK haK) (hK.finite_mem hpK hjf hjK)), hb.1⟩
  have hbe := (isOrdinal_aleph1In.mem hK.height_mem).subset_of_mem hβ
  have aux : ∃ s, {z | z ∈ s}.Finite ∧ s ⊆ ZFSet.prod (ZFSet.prod J β) ZFSet.omega ∧
      IsFunction (p ∪ s) ∧ ∀ q, IsFunction q → p ∪ s ⊆ q → Below q β →
        Model.height V K ∈ D.E → D.Protected (Model.height V K) J p q := by
    by_cases he : Model.height V K ∈ D.E
    · obtain ⟨s, hs, ht, hu, hw⟩ := hv.paint he hβ (h.fn _ hp) hjf
      exact ⟨s, hs, ht, hu, fun q hq hsub hbb _ ↦ hw q hq hsub fun c _ ↦ hbb c⟩
    · exact ⟨∅, by simp, fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim,
        sub_function (h.fn _ hp) fun _ hx ↦
          (ZFSet.mem_union.mp hx).resolve_right (ZFSet.notMem_empty _),
        fun _ _ _ _ he' ↦ (he he').elim⟩
  obtain ⟨s, hsf, hst, hu, hw⟩ := aux
  have hsk := marks_in_model hK hjK hpK hbe hsf hst
  have st {Y} (hY : I ⊆ Y) : s ⊆ entries V Y := by
    intro z hz
    obtain ⟨x, hx, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hst hz)
    obtain ⟨c, hc, y, hy, rfl⟩ := ZFSet.mem_prod.mp hx
    exact mem_entries.mpr ⟨⟨hY (hjI hc), isOrdinal_aleph1In.subset_of_mem hb.1 hy⟩, hv⟩
  have hu' := h.add _ hp s hsf (st fun _ hx ↦ hx) hu
  have ht := hb.2 s (mem_finSubsetsIn_of_finite (entries_mem h.all_mem) hsf (st h.free)) hst hu'
  have hq := hf.extends_in _ hu' _ ha
  have hl : Below (apply F (ZFSet.pair (p ∪ s) A)) β :=
    fun _ _ _ hx ↦ (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (ht hx)).1).2
  exact ⟨_, hq.1, lookup hK hF (hK.pair (union_in_model hK hpK hsk) haK),
    fun _ hx ↦ hq.2.1 (left_union _ _ hx), hq.2.2, ⟨β, hβ, hl⟩,
    hw _ (h.fn _ hq.1) hq.2.1 hl⟩

end TopologyByExample.Forcing.VariableLadders
