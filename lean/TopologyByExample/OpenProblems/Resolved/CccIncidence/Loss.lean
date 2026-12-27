/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Forcing.CohenSymmetry.Finite
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Ladder
import Mathlib.Data.Set.Finite.Lattice

/-!
# Finite differences of ladder terms

A single finite omission suffices for any fixed finite set of labels.
We use this both in obtaining a bound for a promise and in finding an
extension under an existing bound.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Ladder

variable (T : Ladder V) {i j x y a b t u v α β γ δ e f p q z r : ZFSet.{u}}

/-- At earlier stages one can omit finitely many points to satisfy a prescribed
later ban on the same coordinates. -/
theorem loss (hu : u ∈ T.supports) (ha : α ∈ aleph1In V) (hb : β ∈ aleph1In V)
    (hab : α ∈ β) (he : e ∈ b3FinSubsetsIn V (aleph1In V)) :
    ∃ f ∈ b3FinSubsetsIn V α, T.ban u β e ⊆ T.ban u α f := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff T.labels).mp hu
  let s (i : ZFSet.{u}) := {x | x ∈ aleph1In V ∧ T.Has i α x ∧ ¬ T.Has i β x}
  have hfin := hf.biUnion (t := s) (fun i hi ↦ T.inc i (hs hi) α ha β hb hab)
  let W := (⋃ i ∈ {i | i ∈ u}, s i) ∪ {x | x ∈ e ∧ x ∈ α}
  have hw : W.Finite := hfin.union (((mem_finSubsetsIn_iff aleph1In_mem).mp he).2.subset
    fun _ h ↦ h.1)
  have hwα : ∀ x ∈ W, x ∈ α := by
    intro x hx
    rcases hx with hx | hx
    · obtain ⟨i, hi, hx⟩ := Set.mem_iUnion₂.mp hx
      exact T.below i (hs hi) α ha x hx.1 hx.2.1
    exact hx.2
  have hv := trans aleph1In_mem ha
  obtain ⟨f, _, _, hmem⟩ := CohenSymmetry.realise_finite (M := V) hw
    (fun x hx ↦ trans hv (hwα x hx))
  refine ⟨f, (mem_finSubsetsIn_iff hv).mpr ⟨fun x hx ↦ hwα _ ((hmem _).mp hx),
    hw.subset fun x hx ↦ (hmem _).mp hx⟩, fun t ht ↦ ?_⟩
  obtain ⟨i, hi, x, hx, rfl, hiu, hx'⟩ := T.of_ban ht
  refine T.mem_ban.mpr ⟨hi, hx, hiu, or_iff_not_imp_right.mpr fun h ↦ (hmem x).mpr ?_⟩
  have hax := not_not.mp h
  rcases hx' with hx' | hx'
  · exact .inr ⟨hx', T.below i hi α ha x hx hax⟩
  exact .inl (Set.mem_iUnion₂.mpr ⟨i, hiu, hx, hax, hx'⟩)

/-- External finite-difference criterion for a ladder term. -/
theorem covered_iff :
    T.Covered p i α ↔ Set.Finite {x | x ∈ aleph1In V ∧ ZFSet.pair i x ∈ p ∧ ¬ T.Has i α x} := by
  constructor
  · rintro ⟨e, he, h⟩
    exact ((mem_finSubsetsIn_iff aleph1In_mem).mp he).2.subset fun x hx ↦
      (h x hx.1 hx.2.1).resolve_right hx.2.2
  intro hf
  obtain ⟨e, -, -, he⟩ := CohenSymmetry.realise_finite (M := V) hf
    (fun _ hx ↦ trans aleph1In_mem hx.1)
  exact ⟨e, (mem_finSubsetsIn_iff aleph1In_mem).mpr ⟨fun _ h ↦ ((he _).mp h).1,
    hf.subset fun _ h ↦ (he _).mp h⟩, fun x hx hp ↦
      or_iff_not_imp_right.mpr fun h ↦ (he _).mpr ⟨hx, hp, h⟩⟩

/-- Coverage is upward closed in the ladder index. -/
theorem covered_up (hi : i ∈ T.I) (ha : α ∈ aleph1In V) (hb : β ∈ aleph1In V)
    (hab : α ∈ β) (hc : T.Covered p i α) : T.Covered p i β := by
  apply T.covered_iff.mpr
  refine (((T.covered_iff.mp hc).union (T.inc i hi α ha β hb hab))).subset ?_
  intro x hx
  by_cases h : T.Has i α x
  · exact .inr ⟨hx.1, h, hx.2.2⟩
  exact .inl ⟨hx.1, hx.2.1, h⟩

/-- Every point in a condition has a small coordinate. -/
theorem covered (hp : p ∈ T.poset.P) (hi : i ∈ T.I) (hx : x ∈ aleph1In V)
    (ht : ZFSet.pair i x ∈ p) : ∃ α ∈ aleph1In V, T.Covered p i α := by
  have h := (T.scheme.system.mem_conds.mp hp).2.2.2 _ ht
  obtain ⟨j, -, y, -, he, hc⟩ := (T.scheme.point_iff
    (show ZFSet.pair i x ∈ T.scheme.X from ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩)).mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hc

/-- A coordinate remains small when future additions lie in one fixed ladder term. -/
theorem covered_add (hi : i ∈ T.I) (ha : α ∈ aleph1In V) (hd : δ ∈ aleph1In V)
    (hc : T.Covered p i α) (hb : ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ b →
      ZFSet.pair i x ∈ p ∨ T.Has i δ x) : ∃ γ ∈ aleph1In V, T.Covered b i γ := by
  obtain ⟨γ, hg, hag, hdg⟩ : ∃ γ ∈ aleph1In V, α ∈ γ ∧ δ ∈ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem ha)
        (isOrdinal_aleph1In.mem hd) with h | rfl | h
    · exact ⟨_, isLimitOrdinal_aleph1In.2.2 _ hd, ZFSet.mem_insert_of_mem _ h,
        ZFSet.mem_insert _ _⟩
    · exact ⟨_, isLimitOrdinal_aleph1In.2.2 _ ha, ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
    exact ⟨_, isLimitOrdinal_aleph1In.2.2 _ ha, ZFSet.mem_insert _ _,
      ZFSet.mem_insert_of_mem _ h⟩
  refine ⟨γ, hg, T.covered_iff.mpr ?_⟩
  have hfin := T.covered_iff.mp (T.covered_up hi ha hg hag hc)
  refine (hfin.union (T.inc i hi δ hd γ hg hdg)).subset fun x hx ↦ ?_
  rcases hb x hx.1 hx.2.1 with h | h
  · exact .inl ⟨hx.1, h, hx.2.2⟩
  exact .inr ⟨hx.1, h, hx.2.2⟩

end Ladder

end TopologyByExample.Forcing.ENS
