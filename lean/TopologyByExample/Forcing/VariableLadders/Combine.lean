/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.March

/-!
# Combining the good prefixes at a limit

Every coordinate of a condition in the inner model is itself in
that model. Once the prefix reaches this coordinate it absorbs
the corresponding assignments. The union therefore keeps every
answer to a test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

namespace Run.March

variable {M : CTM.{u}} {D : Edges.{u}} {B a b q r K H θ η U : ZFSet.{u}}
variable {h : Run M D B} {g f l : ℕ → ZFSet.{u}}
variable (m : h.March K H b a q r U g f l)

include m

theorem mono {i j : ℕ} (hij : i ≤ j) : f i ⊆ f j ∧ l i ⊆ l j := by
  induction j, hij using Nat.le_induction with
  | base => exact ⟨fun _ hz ↦ hz, fun _ hz ↦ hz⟩
  | succ j _ ih =>
    exact ⟨fun _ hz ↦ (m.steps j).1 (ih.1 hz), fun _ hz ↦ (m.steps j).2 (ih.2 hz)⟩

theorem sub (n : ℕ) : f n ⊆ ZFSet.sUnion U :=
  sub_join ((m.ran _).mpr ⟨n, rfl⟩)

theorem legal (hc : h.Prepared θ K) (ho : h.Outer K η H) (hb : b ∈ stages M.carrier) :
    D.Legal M.carrier B b (ZFSet.sUnion U) := by
  have hm := ho.model
  have h0 := (ZFSet.mem_inter.mp (height_positive hc.model (m.states 0).index)).1
  have hf := sequence_family hm m.mem m.ran (fun n ↦ (m.states n).outer)
    (fun n ↦ (m.states n).legal.larger ((stage_ord hb).subset_of_mem (m.states n).earlier))
    (fun n ↦ (m.steps n).1)
  apply hf.join h.valid hm.height_mem _ _ (fun he ↦ (ho.outside he).elim)
  · intro p hp
    obtain ⟨i, rfl⟩ := (m.ran _).mp hp
    exact below_model hm (m.states i).outer (m.states i).legal
  intro c hc β hβ
  obtain ⟨_, _, hz⟩ := mem_strips.mp hc
  obtain ⟨p, hp, hx⟩ := ZFSet.mem_sUnion.mp hz
  obtain ⟨i, rfl⟩ := (m.ran _).mp hp
  obtain ⟨j, hj, ht⟩ := m.meets _ h.empty_test h0 _ ZFSet.omega_zero _
    (m.states 0).earlier (m.states 0).index _ hβ i
  have hcs := mem_strips.mpr ⟨_, _, (m.mono hj.le).1 hx⟩
  exact ⟨_, (m.ran _).mpr ⟨j+1, rfl⟩, ht.2.2.2.2.1 _ hcs⟩

theorem absorbs (hc : h.Prepared θ K) (ho : h.Outer K η H) (i : ℕ) :
    l i ⊆ ZFSet.sUnion U := by
  intro z hz
  have hK := hc.model
  have hs := m.states i
  have h0 := (ZFSet.mem_inter.mp (height_positive hK hs.index)).1
  obtain ⟨u, hu, v, -, rfl⟩ := ZFSet.mem_prod.mp (hs.full.sub hz)
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hu
  have hxK := (hK.unpair (hK.unpair (hK.countable_subset hs.inner hs.full.count hz)).1).1
  obtain ⟨j, hj, ht⟩ := m.meets _ h.empty_test h0 _ ZFSet.omega_zero _ hx hxK _
    (height_positive ho.model hs.outer) i
  have hz' := (m.mono (Nat.le_succ_of_le hj.le)).2 hz
  exact m.sub (j+1) ((m.states (j+1)).sub (mark_part.mpr ⟨hz', ht.2.1, hy⟩))

theorem finish (hc : h.Prepared θ K) (ho : h.Outer K η H) (hb : b ∈ stages M.carrier) :
    h.Extend K b q r := by
  have hp := m.legal hc ho hb
  refine ⟨_, hp, ?_, m.start.2.1 ▸ m.sub 0, m.start.2.2 ▸ m.absorbs hc ho 0⟩
  intro T ht hk n hn
  obtain ⟨i, -, hh⟩ := m.meets _ ht hk _ hn _ (m.states 0).earlier (m.states 0).index _
    (height_positive ho.model (m.states 0).outer) 0
  exact hh.2.2.2.2.2.answer ((h.at_stage hb).mp hp).1 hp.sub (m.sub i) (m.absorbs hc ho (i+1))

end Run.March

end TopologyByExample.Forcing.VariableLadders
