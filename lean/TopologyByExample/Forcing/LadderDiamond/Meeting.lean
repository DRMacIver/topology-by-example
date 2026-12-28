/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Masters
public import TopologyByExample.Forcing.LadderDiamond.Predictions

/-!
# Transporting a directed family through its ordinal codes

On a correct row there is a family meeting the predicted dense sets,
obtained by encoding a descending sequence in the submodel. Conversely
any family chosen on that row decodes to one meeting the actual dense
sets of the submodel and marking the same bits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderDiamond

open TransitiveModel PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {d b X e K p F θ U : ZFSet.{u}}

/-- The image of a directed family from the submodel meets the coded dense sets. -/
theorem Correct.exists_meets (h : Correct P d b X e K p F) (hK : Model V θ K)
    (he : e ∈ V) (hP : P.P ∈ K) (hl : P.le ∈ K) (hp : p ∈ P.P) (hpk : p ∈ K) :
    ∃ U ∈ V, Meets d b (Model.height V K) U := by
  obtain ⟨A, ha, hpA⟩ := exists_directed_meeting hK hP hl hpk hp
  have hA := ha.mem
  let δ := Model.height V K
  have hδ : δ ∈ V := trans aleph1In_mem hK.height_mem
  let U := ZFSet.sep (fun i ↦ ∃ x ∈ A, apply e x = i) δ
  have hx {x} (h : x ∈ A) := ZFSet.mem_inter.mp (ha.sub h)
  have him {x} (ha : x ∈ A) : apply e x ∈ U := ZFSet.mem_sep.mpr
    ⟨h.below (hx ha).2, x, ha, rfl⟩
  refine ⟨U, sep_mem_of_definable (by zfdef) hδ, ZFSet.sep_subset, fun i hi ↦ ?_,
    ⟨_, him hpA, (h.start _ (h.below hpk)).mpr rfl⟩, fun i hi j hj ↦ ?_,
    fun j hj hD i hi ↦ ?_⟩
  · obtain ⟨hi, x, hxa, rfl⟩ := ZFSet.mem_sep.mp hi
    exact (h.condition _ hi).mpr ⟨x, (hx hxa).2, rfl, (hx hxa).1⟩
  · obtain ⟨-, x, hxa, rfl⟩ := ZFSet.mem_sep.mp hi
    obtain ⟨-, y, hya, rfl⟩ := ZFSet.mem_sep.mp hj
    obtain ⟨z, hza, hzx, hzy⟩ := ha.directed _ hxa _ hya
    exact ⟨_, him hza, (h.order _ (hx hza).2 _ (hx hxa).2).mpr hzx,
      (h.order _ (hx hza).2 _ (hx hya).2).mpr hzy⟩
  · obtain ⟨D, hDk, rfl, hDs, hDd⟩ := (h.dense j hj).mp hD
    obtain ⟨-, x, hxa, rfl⟩ := ZFSet.mem_sep.mp hi
    obtain ⟨y, hya, hyD, hyx⟩ := ha.meets _ hDk hDs hDd _ hxa
    exact ⟨_, him hya, (h.member _ (hx hya).2 _ hDk).mpr hyD,
      (h.order _ (hx hya).2 _ (hx hxa).2).mpr hyx⟩

/-- Decode any successful choice of a directed family. -/
theorem Correct.decode (h : Correct P d b X e K p F) (hK : Model V θ K)
    (he : e ∈ V) (hpk : p ∈ K) (hU : U ∈ V) (hu : Meets d b (Model.height V K) U) :
    ∃ A, DirectedMeeting P K A ∧ p ∈ A ∧
      ∀ β ∈ Model.height V K, (∃ i ∈ U, read d b (Model.height V K) 6 i β) ↔
        ∃ x ∈ A, ZFSet.pair x β ∈ F := by
  obtain ⟨hs, hw, ⟨i, hi, hpi⟩, hd, hm⟩ := hu
  let A := ZFSet.sep (fun x ↦ apply e x ∈ U) K
  have hx {x} (ha : x ∈ A) : x ∈ K ∧ apply e x ∈ U := ZFSet.mem_sep.mp ha
  have hback {j} (hj : j ∈ U) : ∃ x ∈ A, apply e x = j ∧ x ∈ P.P := by
    obtain ⟨x, hx, rfl, hp⟩ := (h.condition j (hs hj)).mp (hw j hj)
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, hj⟩, rfl, hp⟩
  refine ⟨A, ⟨sep_mem_of_definable (by zfdef) hK.elem.1, fun x hxa ↦ ?_,
    fun x hxa y hya ↦ ?_, fun D hD hDs hDd x hxa ↦ ?_⟩,
    ZFSet.mem_sep.mpr ⟨hpk, ((h.start _ (hs hi)).mp hpi).symm ▸ hi⟩, fun β hβ ↦ ?_⟩
  · obtain ⟨y, hya, heq, hy⟩ := hback (hx hxa).2
    have he : y = x := h.inj.apply_inj (h.sub (hx hya).1) (h.sub (hx hxa).1) heq
    exact ZFSet.mem_inter.mpr ⟨he ▸ hy, (hx hxa).1⟩
  · obtain ⟨k, hk, hkx, hky⟩ := hd _ (hx hxa).2 _ (hx hya).2
    obtain ⟨z, hza, rfl, -⟩ := hback hk
    exact ⟨z, hza, (h.order _ (hx hza).1 _ (hx hxa).1).mp hkx,
      (h.order _ (hx hza).1 _ (hx hya).1).mp hky⟩
  · have ht := (h.dense _ (h.below hD)).mpr ⟨D, hD, rfl, hDs, hDd⟩
    obtain ⟨k, hk, hkD, hkx⟩ := hm _ (h.below hD) ht _ (hx hxa).2
    obtain ⟨y, hya, rfl, -⟩ := hback hk
    exact ⟨y, hya, (h.member _ (hx hya).1 _ hD).mp hkD,
      (h.order _ (hx hya).1 _ (hx hxa).1).mp hkx⟩
  · constructor
    · rintro ⟨i, hi, hbit⟩
      obtain ⟨x, hxa, rfl, -⟩ := hback hi
      exact ⟨x, hxa, (h.bit _ (hx hxa).1 _ hβ).mp hbit⟩
    · rintro ⟨x, hxa, hbit⟩
      exact ⟨_, (hx hxa).2, (h.bit _ (hx hxa).1 _ hβ).mpr hbit⟩

end TopologyByExample.Forcing.LadderDiamond
