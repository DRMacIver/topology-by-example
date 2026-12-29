/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitChoice.Product

/-!
# Choosing a factor by its first suitable code

Read the tables on an ordinal list using the generic set of the orbit preorder.
A preferred index must be no larger than every suitable one. This requirement
makes the choice unique even for an arbitrary set in place of the list. If
there is no preferred index, give the labels the total relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitSelection

open TransitiveModel OrbitChoice

/-- An index with a suitable reading, equal to or belonging to every such index. -/
@[expose] def First (V : Set ZFSet.{u}) [TransitiveModel V] (L k x H i : ZFSet.{u}) : Prop :=
  Kind V k x (fsEvalRel V (apply L i) H) ∧
    ∀ j ∈ dom L, Kind V k x (fsEvalRel V (apply L j) H) → i = j ∨ i ∈ j

/-- Intersect the preferred readings inside the square of the first uncountable ordinal. -/
@[expose] def select (V : Set ZFSet.{u}) [TransitiveModel V] (L k x H : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∀ i ∈ dom L, First V L k x H i → z ∈ fsEvalRel V (apply L i) H)
    (ZFSet.prod (aleph1In V) (aleph1In V))

variable {V : Set ZFSet.{u}} [TransitiveModel V] {L k x H i : ZFSet.{u}}

theorem select_eq (hi : i ∈ dom L) (hf : First V L k x H i) :
    select V L k x H = fsEvalRel V (apply L i) H := by
  ext z
  refine ⟨fun hz ↦ (ZFSet.mem_sep.mp hz).2 i hi hf, fun hz ↦
    ZFSet.mem_sep.mpr ⟨hf.1.2.1 hz, fun j hj hg ↦ ?_⟩⟩
  rcases hf.2 j hj hg.1 with rfl | hij
  · exact hz
  rcases hg.2 i hi hf.1 with rfl | hji
  exacts [hz, (ZFSet.mem_asymm hij hji).elim]

/-- When a suitable index is available on an ordinal list, the first one works. -/
theorem kind_of_candidate (ho : ZFSet.IsOrdinal (dom L))
    (h : ∃ i ∈ dom L, Kind V k x (fsEvalRel V (apply L i) H)) :
    Kind V k x (select V L k x H) := by
  obtain ⟨i, ⟨hi, hc⟩, hm⟩ := ZFSet.mem_wf.has_min
    {i | i ∈ dom L ∧ Kind V k x (fsEvalRel V (apply L i) H)} h
  have hf : First V L k x H i := by
    refine ⟨hc, fun j hj hg ↦ ?_⟩
    rcases (ho.mem hi).mem_trichotomous (ho.mem hj) with hij | hij | hij
    exacts [.inr hij, .inl hij, (hm j ⟨hj, hg⟩ hij).elim]
  rwa [select_eq hi hf]

theorem alternative (V : Set ZFSet.{u}) [TransitiveModel V] (L k x H : ZFSet.{u}) :
    Kind V k x (select V L k x H) ∨
    select V L k x H = ZFSet.prod (aleph1In V) (aleph1In V) := by
  by_cases h : ∃ i ∈ dom L, First V L k x H i
  · obtain ⟨i, hi, hf⟩ := h
    exact .inl ((select_eq hi hf).symm ▸ hf.1)
  exact .inr (ZFSet.ext fun _ ↦ ⟨fun hz ↦ (ZFSet.mem_sep.mp hz).1, fun hz ↦
    ZFSet.mem_sep.mpr ⟨hz, fun i hi hf ↦ (h ⟨i, hi, hf⟩).elim⟩⟩)

theorem select_mem (V : Set ZFSet.{u}) [TransitiveModel V] (L k x H : ZFSet.{u}) :
    select V L k x H ∈ V :=
  (alternative V L k x H).elim (fun h ↦ h.1)
    fun he ↦ he.symm ▸ prod_mem aleph1In_mem aleph1In_mem

/-- The fallback, like every prescribed order, is a preorder with largest element zero. -/
theorem pre (V : Set ZFSet.{u}) [TransitiveModel V] (L k x H : ZFSet.{u}) :
    Hechler.IsPre (aleph1In V) (select V L k x H) := by
  rcases alternative V L k x H with h | he
  · exact h.pre
  rw [he]
  have h0 : ∅ ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  exact ⟨fun _ hz ↦ hz, h0, fun _ hi ↦ ZFSet.pair_mem_prod.mpr ⟨hi, hi⟩,
    fun _ hi ↦ ZFSet.pair_mem_prod.mpr ⟨hi, h0⟩, fun _ _ _ hij hjk ↦
      ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp hij).1, (ZFSet.pair_mem_prod.mp hjk).2⟩⟩

/-- The selected relation always satisfies the hypothesis for the orbit product. -/
theorem good (V : Set ZFSet.{u}) [TransitiveModel V] (L k x H : ZFSet.{u}) :
    OrbitProduct.Good V (select V L k x H) := by
  rcases alternative V L k x H with h | he
  · exact h.good
  refine OrbitProduct.good_of_centred (select_mem V L k x H) (pre V L k x H) ?_
  intro P hp hr
  have ht : P.le = ZFSet.prod P.P P.P := by rw [hr, he, hp]
  refine ⟨{P.P}, singleton_mem P.P_mem, isCountableIn_singleton P.P_mem,
    fun C hc ↦ ?_, fun _ h ↦ ⟨P.P, ZFSet.mem_singleton.mpr rfl, h⟩⟩
  obtain rfl := ZFSet.mem_singleton.mp hc
  refine ⟨fun _ hz ↦ hz, fun F _ hs _ ↦ ⟨_, P.one_mem_P, fun p h ↦ ?_⟩⟩
  unfold ForcingPoset.Le
  rw [ht]
  exact ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hs h⟩

end TopologyByExample.Forcing.OrbitSelection
