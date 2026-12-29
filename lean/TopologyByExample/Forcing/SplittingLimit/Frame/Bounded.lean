/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Signs

/-!
# Bounded formulas for decisions about a row

All quantifiers in a decision range over the order, the first uncountable ordinal or a
table belonging to the submodel. The formulas can therefore be used both in the ambient
model and by bounded separation in the elementary submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Frame

open TransitiveModel PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V} {H J R θ K : ZFSet.{u}}
  (h : Frame H J P R θ K)
  {p i j k U : (ℕ → ZFSet.{u}) → ZFSet.{u}}

include h

theorem nonempty : ∃ x, x ∈ K := ⟨_, h.plates⟩

theorem ordinals : aleph1In V ∈ K := h.model.aleph1 h.plates

theorem omega : ZFSet.omega ∈ K := h.model.omega_mem h.plates

theorem zero : ∅ ∈ K := (ZFSet.mem_inter.mp (subset_height h.model h.plates ZFSet.omega_zero)).1

theorem marked (hp : BTerm K p) (hi : BTerm K i) (hk : BTerm K k) :
    BDef K (fun ρ ↦ Marked P R (p ρ) (i ρ) (k ρ)) :=
  .bex (.const h.conditions) (.and (.pairMem hp.shift (.var h.nonempty 0) (.const h.order))
    (.tripleMem (.var h.nonempty 0) hi.shift hk.shift (.const h.matrix)))

theorem off (hp : BTerm K p) (hi : BTerm K i) (hk : BTerm K k) :
    BDef K (fun ρ ↦ Off P R (p ρ) (i ρ) (k ρ)) :=
  .ball (.const h.conditions) (.imp (.pairMem (.var h.nonempty 0) hp.shift (.const h.order))
    (h.marked (.var h.nonempty 0) hi.shift hk.shift).not)

theorem on (hp : BTerm K p) (hi : BTerm K i) (hk : BTerm K k) :
    BDef K (fun ρ ↦ On P R (p ρ) (i ρ) (k ρ)) :=
  .ball (.const h.conditions) (.imp (.pairMem (.var h.nonempty 0) hp.shift (.const h.order))
    (h.off (.var h.nonempty 0) hi.shift hk.shift).not)

theorem fixes (hp : BTerm K p) (hi : BTerm K i) (hu : BTerm K U) :
    BDef K (fun ρ ↦ Fixes P R (p ρ) (i ρ) (U ρ)) := by
  have h₀ := BTerm.var h.nonempty 0
  have h₁ := BTerm.var h.nonempty 1
  have hf := BTerm.const h.domains
  exact .ball hf (.ball hf (.imp (.isPair hu.shift.shift h₁ h₀)
    (.ball h₁ (.and
      (.imp (.mem h₀ h₁) (h.on hp.shift.shift.shift hi.shift.shift.shift h₀))
      (.imp (.not (.mem h₀ h₁)) (h.off hp.shift.shift.shift hi.shift.shift.shift h₀))))))

theorem valid (hp : BTerm K p) (hi : BTerm K i) :
    BDef K (fun ρ ↦ Valid P H J R (p ρ) (i ρ)) := by
  have h₀ := BTerm.var h.nonempty 0
  have h₁ := BTerm.var h.nonempty 1
  exact .ball (.const h.conditions) (.imp (.pairMem h₀ hp.shift (.const h.order))
    (.ball (.const h.opens) (.imp (h.fixes h₁ hi.shift.shift h₀)
      (.bex (.const h.plates) (.pairMem h₀ h₁ (.const h.contact))))))

theorem pinned (hp : BTerm K p) (hi : BTerm K i) :
    BDef K (fun ρ ↦ Pinned P R (p ρ) (i ρ)) :=
  .ball (.const h.ordinals) (.or (h.on hp.shift hi.shift (.var h.nonempty 0))
    (h.off hp.shift hi.shift (.var h.nonempty 0)))

theorem fresh (hp : BTerm K p) (hi : BTerm K i) :
    BDef K (fun ρ ↦ Fresh P R (p ρ) (i ρ)) :=
  .ball (.const h.conditions) (.imp (.pairMem (.var h.nonempty 0) hp.shift (.const h.order))
    (h.pinned (.var h.nonempty 0) hi.shift).not)

theorem apart (hp : BTerm K p) (hi : BTerm K i) (hj : BTerm K j) :
    BDef K (fun ρ ↦ Apart P R (p ρ) (i ρ) (j ρ)) := by
  have h₀ := BTerm.var h.nonempty 0
  exact .bex (.const h.ordinals) (.or
    (.and (h.on hp.shift hi.shift h₀) (h.off hp.shift hj.shift h₀))
    (.and (h.off hp.shift hi.shift h₀) (h.on hp.shift hj.shift h₀)))

theorem definable_on : Definable3 V (On P R) :=
  bdef_definable h.model (h.on (.var h.nonempty 0) (.var h.nonempty 1) (.var h.nonempty 2))

theorem definable_off : Definable3 V (Off P R) :=
  bdef_definable h.model (h.off (.var h.nonempty 0) (.var h.nonempty 1) (.var h.nonempty 2))

theorem definable_fixes : Definable3 V (Fixes P R) :=
  bdef_definable h.model (h.fixes (.var h.nonempty 0) (.var h.nonempty 1) (.var h.nonempty 2))

theorem definable_valid : Definable2 V (Valid P H J R) :=
  bdef_definable h.model (h.valid (.var h.nonempty 0) (.var h.nonempty 1))

theorem definable_fresh : Definable2 V (Fresh P R) :=
  bdef_definable h.model (h.fresh (.var h.nonempty 0) (.var h.nonempty 1))

theorem definable_pinned : Definable2 V (Pinned P R) :=
  bdef_definable h.model (h.pinned (.var h.nonempty 0) (.var h.nonempty 1))

end TopologyByExample.Forcing.SplittingLimit.Frame
