/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.State
import TopologyByExample.Forcing.Cardinals.Hessenberg

/-!
# Scheduling the back and forth

Enumerate each level of the filtration by countable ordinals. An injection
on triples leaves enough slots to cover every member of a level after that
level has been chosen.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T J E : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "κ" => aleph2In V

/-- A slot for each triple of countable ordinals. The last coordinate
allows the task indexed by the first two to be scheduled arbitrarily late. -/
structure Slots (V : Set ZFSet.{u}) [TransitiveModel V] (J : ZFSet.{u}) : Prop where
  mem : J ∈ V
  inj : IsInjection (ZFSet.prod (ZFSet.prod (aleph1In V) (aleph1In V)) (aleph1In V))
    (aleph1In V) J

theorem exists_slots (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ J, Slots V J := by
  have hw := aleph1In_mem (M := V)
  obtain ⟨J, hm, hj⟩ := hasInjectionIn_prod_of_bounds hw isCardinalIn_aleph1In
    omega_subset_aleph1In (prod_mem hw hw) hw
    (hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In omega_subset_aleph1In)
    (hasInjectionIn_of_subset hw subset_rfl)
  exact ⟨_, hm, hj⟩

theorem Slots.late (h : Slots V J) {η i : ZFSet.{u}} (hη : η ∈ W) (hi : i ∈ W) :
    ∃ ξ ∈ W, η ∈ ξ ∧ ∃ k ∈ W, ZFSet.pair (ZFSet.pair (ZFSet.pair η i) k) ξ ∈ J := by
  let p := ZFSet.pair η i
  have hp := ZFSet.pair_mem_prod.mpr ⟨hη, hi⟩
  have hw := aleph1In_mem (M := V)
  have hm : p ∈ V := trans (prod_mem hw hw) hp
  have hj := h.mem
  have hs := isLimitOrdinal_aleph1In.2.2 _ hη
  by_contra hn
  refine not_isCountableIn_aleph1In (M := V)
    (isCountableIn_of_injective hw (trans hw hs) (isCountableIn_of_mem_aleph1In hs)
      (R := fun ξ k ↦ ZFSet.pair (ZFSet.pair p k) ξ ∈ J) (by zfdef) ?_ ?_)
  · intro k hk
    obtain ⟨ξ, hf, -⟩ := h.inj.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hp, hk⟩)
    have hξ := (ZFSet.pair_mem_prod.mp (h.inj.1.1 hf)).2
    refine ⟨_, ?_, hf⟩
    rcases (isOrdinal_aleph1In.mem hη).mem_trichotomous (isOrdinal_aleph1In.mem hξ)
      with h' | rfl | h'
    · exact (hn ⟨_, hξ, h', _, hk, hf⟩).elim
    · exact ZFSet.mem_insert _ _
    exact ZFSet.mem_insert_of_mem _ h'
  intro ξ hξ k hk l hl hk' hl'
  have hξ' := isOrdinal_aleph1In.isTransitive _ hs hξ
  exact (ZFSet.pair_inj.mp (h.inj.2 _ (ZFSet.pair_mem_prod.mpr ⟨hp, hk⟩)
    _ (ZFSet.pair_mem_prod.mpr ⟨hp, hl⟩) _ hξ' hk' hl')).2

/-- An enumeration of each level by countable ordinals. -/
structure Levels (V : Set ZFSet.{u}) [TransitiveModel V] (T E : ZFSet.{u}) : Prop where
  mem : E ∈ V
  onto : ∀ α ∈ aleph2In V, IsSurjection (aleph1In V) (apply T α) (apply E α)

theorem Filtration.levels (hT : Filtration V T) : ∃ E, Levels V T E := by
  have hw := aleph1In_mem (M := V)
  have ht := hT.mem
  have hs := subsets_mem (V := V)
  obtain ⟨E, hm, -, he⟩ := exists_selector_of_definable aleph2In_mem (funsIn_mem hw hs)
    (P := fun α f ↦ IsSurjection W (apply T α) f) (by unfold IsSurjection; zfdef)
    (fun α hα ↦ by
      obtain ⟨f, hf, hf'⟩ := hasSurjectionIn_of_hasInjectionIn (hT.stage_mem hα) hw
        (hT.zero _ hα) (hT.small _ hα)
      exact ⟨f, (mem_funsIn hw hs).mpr ⟨hf, isFunc_mono_right hf'.1 (hT.sub hα)⟩, hf'⟩)
  exact ⟨E, hm, he⟩

end TopologyByExample.Forcing.TraceAut
