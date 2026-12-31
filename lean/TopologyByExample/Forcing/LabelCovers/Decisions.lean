/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Definable
public import TopologyByExample.Forcing.LabelCovers.Lists
public import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.Definability.Choice

/-!
# Deciding terms of an uncountable list

For a list in a generic extension, a nice name for its graph gives a relation in the ground
model. Below any condition in the filter we can select a cofinal list of possible terms there,
each with a condition which would put that term into the given list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {X J f : ZFSet.{u}}

/-- A ground relation giving conditions for the individual terms of a list. -/
structure Decisions {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)
    (G : Set ZFSet.{u}) (J f : ZFSet.{u})
    (A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The relation is definable in the ground model. -/
  definable : Definable3 V A
  /-- A term whose condition belongs to the filter occurs in the list. -/
  active : ∀ i a t, t ∈ G → A i a t → i ∈ J ∧ a = apply f i
  /-- Each actual term has a condition below each member of the filter. -/
  below : ∀ q ∈ G, ∀ i ∈ J, ∃ t ∈ P.P, P.Le t q ∧ A i (apply f i) t

/-- An antichain representation of the graph gives a decision relation. -/
theorem exists_decisions {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hX : X ∈ M.carrier) (hs : J ⊆ aleph1In M.carrier)
    (hf : f ∈ (M.extend _ hG).carrier) (hff : ZFSet.IsFunc J X f) :
    ∃ A, Decisions P G J f A := by
  have hw := aleph1In_mem (M := M.carrier)
  have hY := prod_mem hw hX
  obtain ⟨τ, hτ, ht, rfl⟩ := hf
  obtain ⟨N, hN, -, h⟩ := ccc_nice_antichain_map M P hY hτ ht
  have hNm := ((mem_funsIn hY (antichainsIn_mem P)).mp hN).1
  let A (i a t : ZFSet.{u}) : Prop := i ∈ aleph1In M.carrier ∧ a ∈ X ∧
    ∃ s ∈ apply N (ZFSet.pair i a), P.Le t s
  refine ⟨A, by zfdef [definable_le P], fun i a t ht ha ↦ ?_, fun q hq i hi ↦ ?_⟩
  · obtain ⟨hi, ha, s, hs, hts⟩ := ha
    have hm := (h _ (ZFSet.pair_mem_prod.mpr ⟨hi, ha⟩) G hG).mpr
      ⟨s, hs, hG.upward ht hts.mem_right hts⟩
    exact ⟨(ZFSet.pair_mem_prod.mp (hff.1 hm)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hff) hm).symm⟩
  have ha := apply_mem_codomain hff hi
  obtain ⟨s, hs', hsG⟩ := (h _ (ZFSet.pair_mem_prod.mpr ⟨hs hi, ha⟩) G hG).mp
    (pair_apply_mem_of_isFunc hff hi)
  obtain ⟨t, ht, htq, hts⟩ := hG.directed hq hsG
  exact ⟨t, hG.subset ht, htq, hs hi, ha, s, hs', hts⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V} {G : Set ZFSet.{u}}
  {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Select cofinally many terms in the ground model, retaining a definable test on each
individual term. -/
theorem Decisions.select (h : Decisions P G J f A) (hG : IsGeneric P G)
    (hX : X ∈ V) (hs : J ⊆ aleph1In V) (hu : IsCofinalAleph1In V J)
    (hff : ZFSet.IsFunc J X f) {L : ZFSet.{u} → ZFSet.{u} → Prop} (hL : Definable2 V L)
    (hl : ∀ i ∈ J, L i (apply f i)) {q : ZFSet.{u}} (hq : q ∈ G) :
    ∃ I ∈ V, I ⊆ aleph1In V ∧ IsCofinalAleph1In V I ∧
      ∃ b ∈ V, ZFSet.IsFunc I X b ∧ (∀ i ∈ I, L i (apply b i)) ∧
      ∃ p ∈ V, ZFSet.IsFunc I P.P p ∧ ∀ i ∈ I,
        P.Le (apply p i) q ∧ A i (apply b i) (apply p i) := by
  have hP := P.P_mem
  have hqV := trans hP (hG.subset hq)
  have hA := h.definable
  have hle := definable_le P
  let T (i a : ZFSet.{u}) : Prop := L i a ∧ ∃ t ∈ P.P, P.Le t q ∧ A i a t
  have hT : Definable2 V T := by zfdef [hL, hle, hA]
  let I := ZFSet.sep (fun i ↦ ∃ a ∈ X, T i a) (aleph1In V)
  have hI : I ∈ V := sep_mem_of_definable (by zfdef [hT]) aleph1In_mem
  have hi : IsCofinalAleph1In V I := hu.mono fun i hij ↦
    ZFSet.mem_sep.mpr ⟨hs hij, _, apply_mem_codomain hff hij, hl i hij, h.below q hq i hij⟩
  obtain ⟨b, hb, hbf, hbt⟩ := exists_selector_of_definable hI hX hT
    fun _ h ↦ (ZFSet.mem_sep.mp h).2
  obtain ⟨p, hp, hpf, hpt⟩ := exists_selector_of_definable hI hP
    (P := fun i t ↦ P.Le t q ∧ A i (apply b i) t) (by zfdef [hle, hA])
    fun i hi ↦ (hbt i hi).2
  exact ⟨I, hI, ZFSet.sep_subset, hi, b, hb, hbf, fun i hi ↦ (hbt i hi).1, p, hp, hpf, hpt⟩

end TopologyByExample.Forcing.LabelCovers
