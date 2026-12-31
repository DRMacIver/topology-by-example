/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Shape
public import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.Definability.Uniform

/-!
# The forcing order for marked club points

All admissibility and consistency requirements are hereditary. Compatible
conditions have their union as a common extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ T S Y p q : ZFSet.{u}}

/-- Only the limit heights of the set being covered are used. -/
def target (κ Y : ZFSet.{u}) : ZFSet.{u} := ProperIteration.limits κ ∩ Y

theorem target_mem (hκ : κ ∈ V) (hY : Y ∈ V) : target κ Y ∈ V :=
  inter_mem (ProperIteration.limits_mem hκ) hY

theorem mem_target : p ∈ target κ Y ↔ (p ∈ κ ∧ IsLimitOrdinal p) ∧ p ∈ Y := by
  rw [target, ZFSet.mem_inter, ProperIteration.limits, ZFSet.mem_sep]

/-- The finite conditions on the indicated ordinal. -/
def conditions (V : Set ZFSet.{u}) [TransitiveModel V] (κ T S : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (Valid κ T S) (finSubsetsIn V (ZFSet.prod κ κ))

theorem mem_conditions (hκ : κ ∈ V) :
    p ∈ conditions V κ T S ↔ Cond κ T S p := by
  rw [conditions, ZFSet.mem_sep, mem_finSubsetsIn_iff (prod_mem hκ hκ)]
  exact ⟨fun h ↦ ⟨h.1.1, h.1.2, h.2⟩, fun h ↦ ⟨⟨h.sub, h.fin⟩, h.good⟩⟩

theorem valid_def (hκ : κ ∈ V) (hT : T ∈ V) (hS : S ∈ V) :
    Definable1 V (Valid κ T S) := by
  unfold Valid Admits Permits Ready Mark
  zfdef

variable (hκ : κ ∈ V) (hT : T ∈ V) (hS : S ∈ V)

/-- The order is extension of the finite set of requirements. -/
def poset : ForcingPoset V :=
  ForcingPoset.ofExtension (sep_mem_of_definable (valid_def hκ hT hS)
    (finSubsetsIn_mem (prod_mem hκ hκ))) ((mem_conditions hκ).mpr empty)

theorem mem_poset : p ∈ (poset hκ hT hS).P ↔ Cond κ T S p :=
  mem_conditions hκ

theorem le_iff : (poset hκ hT hS).Le p q ↔ Cond κ T S p ∧ Cond κ T S q ∧ q ⊆ p :=
  ForcingPoset.ofExtension_le.trans (and_congr (mem_conditions hκ)
    (and_congr_left' (mem_conditions hκ)))

theorem compat_iff : (poset hκ hT hS).Compat p q ↔ Cond κ T S (p ∪ q) := by
  constructor
  · rintro ⟨r, hr, hp, hq⟩
    exact ((mem_poset hκ hT hS).mp hr).mono fun _ hx ↦ (ZFSet.mem_union.mp hx).elim
      (((le_iff hκ hT hS).mp hp).2.2 ·) (((le_iff hκ hT hS).mp hq).2.2 ·)
  · intro h
    have hp : p ⊆ p ∪ q := fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)
    have hq : q ⊆ p ∪ q := fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)
    exact ⟨_, (mem_poset hκ hT hS).mpr h, (le_iff hκ hT hS).mpr ⟨h, h.mono hp, hp⟩,
      (le_iff hκ hT hS).mpr ⟨h, h.mono hq, hq⟩⟩

end TopologyByExample.Forcing.MarkedTree.Club
