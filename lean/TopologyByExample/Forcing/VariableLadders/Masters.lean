/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Limit
public import TopologyByExample.Forcing.NoNewReals.Masters
public import TopologyByExample.Forcing.NoNewReals.Criterion

/-!
# No new countable sets of ground-model elements

Take a countable elementary submodel with height off the ladders.
The union of a directed set meeting its dense sets is a condition
because each strip is filled below every ordinal in the submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {p P c e b B θ K : ZFSet.{u}}

/-- One relation codes all the dense sets asking that a strip is filled. -/
def fillTable (V : Set ZFSet.{u}) [TransitiveModel V] (b P : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun z p ↦ ∃ c ∈ b, ∃ e ∈ aleph1In V, z = ZFSet.pair c e ∧ Filled p c e)
    (ZFSet.prod b (aleph1In V)) P

theorem fillTable_mem (hb : b ∈ V) (hp : P ∈ V) : fillTable V b P ∈ V :=
  pairSep_mem (by unfold Filled; zfdef) (prod_mem hb aleph1In_mem) hp

theorem mem_fillTable : ZFSet.pair (ZFSet.pair c e) p ∈ fillTable V b P ↔
    c ∈ b ∧ e ∈ aleph1In V ∧ p ∈ P ∧ Filled p c e := by
  constructor
  · intro h
    obtain ⟨_, -, _, hp, he, x, hx, y, hy, hu, hf⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu
    exact ⟨hx, hy, hp, hf⟩
  · rintro ⟨hc, he, hp, hf⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hc, he⟩, _, hp,
      rfl, c, hc, e, he, rfl, hf⟩

theorem below_model (hK : Model V θ K) (hpK : p ∈ K) (hp : D.Legal V B b p) :
    Below p (Model.height V K) := by
  intro c y v hx
  have hy := (hK.unpair (hK.unpair (hK.countable_subset hpK hp.count hx)).1).2
  exact ZFSet.mem_inter.mpr ⟨hy, (hp.mark hx).2.1⟩

namespace Edges

variable {T U : ZFSet.{u}}

theorem Valid.meeting_union (h : D.Valid V) (hB : B ∈ V) (hb : b ∈ V)
    (hK : Model V θ K) (hd : Model.height V K ∉ D.E)
    (hP : (h.order hB hb).P ∈ K) (hF : fillTable V b (h.order hB hb).P ∈ K)
    (hU : DirectedMeeting (h.order hB hb) K U) :
    D.Legal V B b (ZFSet.sUnion U) := by
  let Q := h.order hB hb
  have hu (r) (hr : r ∈ U) := ZFSet.mem_inter.mp (hU.sub hr)
  have hleg (r) (hr : r ∈ U) := (h.mem_order hB hb).mp (hu r hr).1
  have ha : D.Family V B b U := by
    refine ⟨hU.mem, isCountableIn_of_subset hU.mem hK.elem.1
      (fun _ hx ↦ (hu _ hx).2) hK.elem.2.1, hleg, fun p hp q hq ↦ ?_⟩
    obtain ⟨r, hr, h₁, h₂⟩ := hU.directed _ hp _ hq
    exact ⟨r, hr, ((h.le hB hb).mp h₁).2.2, ((h.le hB hb).mp h₂).2.2⟩
  refine ha.join h hK.height_mem (fun _ hp ↦ below_model hK (hu _ hp).2 (hleg _ hp))
    (fun c hc e he ↦ ?_) (fun hm ↦ (hd hm).elim)
  obtain ⟨y, v, hv⟩ := mem_strips.mp hc
  obtain ⟨p, hp, hx⟩ := ZFSet.mem_sUnion.mp hv
  have hcp := (hleg _ hp).mark hx
  have hcK := (hK.unpair (hK.unpair (hK.countable_subset (hu _ hp).2 (hleg _ hp).count hx)).1).1
  obtain ⟨heK, he1⟩ := ZFSet.mem_inter.mp he
  let A := ZFSet.sep (fun r ↦ ZFSet.pair (ZFSet.pair c e) r ∈ fillTable V b Q.P) Q.P
  have hA : A ∈ K := hK.section_mem hP hF (hK.pair hcK heK)
  have hden : Q.IsDense A := by
    intro r hr
    have hrl := (h.mem_order hB hb).mp hr
    obtain ⟨s, hsl, hs, hf⟩ := hrl.fill h (hK.trans hcK) hcp.1 he1
    have hsP := (h.mem_order hB hb).mpr hsl
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, mem_fillTable.mpr ⟨hcp.1, he1, hsP, hf⟩⟩,
      (h.le hB hb).mpr ⟨hsl, hrl, hs⟩⟩
  obtain ⟨q, hq, hm, -⟩ := hU.meets A hA ZFSet.sep_subset hden p hp
  exact ⟨q, hq, (mem_fillTable.mp (ZFSet.mem_sep.mp hm).2).2.2.2⟩

variable {M : CTM.{u}}

theorem Valid.masters (h : D.Valid M.carrier) (hB : B ∈ M.carrier) (hb : b ∈ M.carrier)
    (hT : IsStationaryIn M.carrier T) (hd : ∀ e ∈ T, e ∉ D.E) :
    HasMasters (h.order hB hb) := by
  let P := h.order hB hb
  intro p hp l hl
  obtain ⟨θ, K, hK, he, hs⟩ := exists_model_height_list hT
    (P.P :: P.le :: p :: fillTable M.carrier b P.P :: l) (by
      simp only [List.forall_mem_cons]
      exact ⟨P.P_mem, P.le_mem, trans P.P_mem hp, fillTable_mem hb P.P_mem, hl⟩)
  simp only [List.forall_mem_cons] at hs
  obtain ⟨hP, hL, hpK, hf, hl'⟩ := hs
  obtain ⟨U, hU, hpU⟩ := exists_directed_meeting (P := P) hK hP hL hpK hp
  have hq := h.meeting_union hB hb hK (hd _ he) hP hf hU
  have hle (u) (hu : u ∈ U) : P.Le (ZFSet.sUnion U) u :=
    (h.le hB hb).mpr ⟨hq, (h.mem_order hB hb).mp (ZFSet.mem_inter.mp (hU.sub hu)).1,
      sub_join hu⟩
  refine ⟨θ, K, hK, hl', _, hle _ hpU, fun A ha hs hd ↦ ?_⟩
  obtain ⟨q, hqU, hqa, -⟩ := hU.meets A ha hs hd _ hpU
  exact ⟨q, hqa, hle q hqU⟩

end Edges

end TopologyByExample.Forcing.VariableLadders
