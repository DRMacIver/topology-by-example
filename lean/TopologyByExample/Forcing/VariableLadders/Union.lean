/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Cuts

/-!
# Compatibility of the cut conditions

An obligation concerns all but finitely many edges of a ladder. The
union of two compatible partial functions keeps their decisions, and
an exceptional index for the union was exceptional in some summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b c a e p q r B v : ZFSet.{u}}
  {D : Edges.{u}}

theorem eventually_nat {P : ZFSet.{u} → Prop} :
    (∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ∈ i → P i) ↔
      ∀ᶠ i in atTop, P (zfNat i) := by
  constructor
  · rintro ⟨k, hk, h⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact (eventually_gt_atTop k).mono fun i hi ↦ h _ (zfNat_mem_omega i) (zfNat_mem_iff.mpr hi)
  · intro h
    obtain ⟨k, hk⟩ := eventually_atTop.1 h
    refine ⟨_, zfNat_mem_omega k, fun i hi hki ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    exact hk i (zfNat_mem_iff.mp hki).le

theorem left_union (p q : ZFSet.{u}) : p ⊆ p ∪ q := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)

theorem right_union (p q : ZFSet.{u}) : q ⊆ p ∪ q := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

theorem union_inside (hp : p ⊆ r) (hq : q ⊆ r) : p ∪ q ⊆ r :=
  fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hp h) (fun h ↦ hq h)

namespace Edges

theorem Legal.mark (h : D.Legal V B b p) (hm : VariableLadders.mark c a v ∈ p) :
    c ∈ b ∧ a ∈ aleph1In V ∧ v ∈ ZFSet.omega := by
  obtain ⟨⟨hc, ha⟩, hn⟩ := mem_entries.mp (h.sub hm)
  exact ⟨hc, ha, hn⟩

theorem Legal.empty : D.Legal V B b ∅ := by
  refine ⟨empty_mem _, fun x h ↦ (ZFSet.notMem_empty x h).elim, isCountableIn_empty,
    isFunction_empty, fun _ _ _ _ ↦ ?_⟩
  exact ⟨_, zfNat_mem_omega 0, fun _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

theorem Legal.obeys_all (h : D.Legal V B b p) (c : ZFSet.{u}) (he : e ∈ D.E) :
    D.Obeys B p c e := by
  by_cases hc : c ∈ b
  · exact h.obeys _ hc _ he
  exact ⟨_, zfNat_mem_omega 0, fun _ _ _ _ _ hp ↦ (hc (h.mark hp).1).elim⟩

theorem Legal.larger (h : D.Legal V B a p) (hab : a ⊆ b) : D.Legal V B b p := by
  refine ⟨h.mem, fun x hx ↦ ?_, h.count, h.fn, fun c _ _ he ↦ h.obeys_all c he⟩
  obtain ⟨y, hy, v, hv, rfl⟩ := ZFSet.mem_prod.mp (h.sub hx)
  obtain ⟨c, hc, i, hi, rfl⟩ := ZFSet.mem_prod.mp hy
  exact mem_entries.mpr ⟨⟨hab hc, hi⟩, hv⟩

theorem Legal.union (h : D.Legal V B b p) (g : D.Legal V B b q) (hf : IsFunction (p ∪ q)) :
    D.Legal V B b (p ∪ q) := by
  refine ⟨union_mem h.mem g.mem, union_inside h.sub g.sub,
    isCountableIn_union h.mem g.mem h.count g.count, hf, fun c hc e he ↦ ?_⟩
  apply eventually_nat.mpr
  filter_upwards [eventually_nat.mp (h.obeys _ hc _ he), eventually_nat.mp (g.obeys _ hc _ he)]
    with i hp hq
  intro v hv h'
  rcases ZFSet.mem_union.mp h' with h' | h'
  · exact (hp _ hv h').imp_right fun hm ↦ hm.mono (left_union p q)
  · exact (hq _ hv h').imp_right fun hm ↦ hm.mono (right_union p q)

/-- Reverse inclusion on the legal conditions at stage b. -/
def Valid.order (h : D.Valid V) (hB : B ∈ V) (hb : b ∈ V) : ForcingPoset V :=
  supersetPoset (h.pool_mem hB hb) ((mem_pool hb).mpr Legal.empty)
    fun _ _ x hx ↦ (ZFSet.notMem_empty x hx).elim

theorem Valid.mem_order (h : D.Valid V) (hB : B ∈ V) (hb : b ∈ V) :
    p ∈ (h.order hB hb).P ↔ D.Legal V B b p :=
  mem_pool hb

theorem Valid.le (h : D.Valid V) (hB : B ∈ V) (hb : b ∈ V) :
    (h.order hB hb).Le p q ↔ D.Legal V B b p ∧ D.Legal V B b q ∧ q ⊆ p :=
  supersetPoset_le.trans (and_congr (mem_pool hb) (and_congr_left' (mem_pool hb)))

end Edges

end TopologyByExample.Forcing.VariableLadders
