/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Support
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Finite changes outside a prefix

Any finite partial assignment is legal. Adding such an assignment
beyond a given prefix leaves that prefix unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {p q s a b B c y v : ZFSet.{u}}

theorem part_after (h : ∀ c y k, mark c y k ∈ q → c ∉ a)
    : part V (p ∪ q) a = part V p a := by
  apply ZFSet.ext
  intro x
  refine ⟨fun hx ↦ ?_, fun hx ↦ part_mono (left_union _ _) hx⟩
  obtain ⟨hx', z, hz, v, rfl⟩ := mem_restrict.mp hx
  obtain ⟨c, hc, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
  exact mark_part.mpr ⟨(ZFSet.mem_union.mp hx').resolve_right (fun hq ↦ h c y v hq hc), hc, hy⟩

namespace Edges

theorem Valid.finite (h : D.Valid V) (hb : b ∈ V) (hf : {z | z ∈ s}.Finite)
    (hs : s ⊆ entries V b) (hu : IsFunction s) : D.Legal V B b s := by
  have hm := mem_of_mem_finSubsetsIn (entries_mem hb)
    (mem_finSubsetsIn_of_finite (entries_mem hb) hf hs)
  refine ⟨hm, hs, isCountableIn_of_finite hm hf, hu, fun c _ e he ↦ ?_⟩
  have hy : {y | ZFSet.pair c y ∈ dom s}.Finite :=
    (finite_dom hf).of_injOn (f := ZFSet.pair c) (fun _ hy ↦ hy)
      (fun _ _ _ _ h ↦ (ZFSet.pair_inj.mp h).2)
  apply eventually_nat.mpr
  filter_upwards [h.eventually_notMem he hy] with i hi v _ hx
  exact (hi _ (h.tip_pair he (zfNat_mem_omega i)) (mem_dom.mpr ⟨v, hx⟩)).elim

theorem Legal.add (hp : D.Legal V B b p) (h : D.Valid V) (hb : b ∈ V)
    (hc : c ∈ b) (hy : y ∈ aleph1In V) (hv : v ∈ ZFSet.omega)
    (hn : ZFSet.pair c y ∉ dom p) :
    D.Legal V B b (p ∪ {VariableLadders.mark c y v}) := by
  have hf : IsFunction {VariableLadders.mark c y v} := by
    refine ⟨fun z hz ↦ ⟨_, _, ZFSet.mem_singleton.mp hz⟩, fun _ _ _ hx hz ↦ ?_⟩
    exact (ZFSet.pair_inj.mp ((ZFSet.mem_singleton.mp hx).trans
      (ZFSet.mem_singleton.mp hz).symm)).2
  have hs : ({VariableLadders.mark c y v} : ZFSet.{u}) ⊆ entries V b :=
    fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ mem_entries.mpr ⟨⟨hc, hy⟩, hv⟩
  refine hp.union (h.finite hb (by simp) hs hf) (function_union hp.fn hf ?_)
  intro x w u hw hu
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hu)
  exact (hn (mem_dom.mpr ⟨w, hw⟩)).elim

end Edges

end TopologyByExample.Forcing.VariableLadders
