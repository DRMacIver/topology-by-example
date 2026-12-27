/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Family
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Nodes

/-!
# Promises conditional on the pattern filter

Each code is a name for a collection of finite sets of nodes at
specified levels. Membership persists under strengthening. Every
member has refinements at all higher levels, and a fixed finite
set of roots bounds the tree labels throughout the code.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The possible entries of a promise. -/
def space (V : Set ZFSet.{u}) [TransitiveModel V] := ZFSet.prod (aleph1In V) (fins V)

/-- The set of entries is internal. -/
theorem space_mem : space V ∈ V := prod_mem aleph1In_mem fins_mem

/-- A pattern condition admits this finite set of nodes at this height. -/
def Gives (Z p α s : ZFSet.{u}) := At Z p (ZFSet.pair α s)

/-- Membership in a conditional promise, with one argument fixed. -/
theorem def_gives (hz : Z ∈ V) : Definable3 V (Gives Z) := by
  unfold Gives
  zfdef [def_at]

/-- Conditional promises are pruned above each member in every generic. -/
structure Promise (P : ForcingPoset V) (A Z : ZFSet.{u}) : Prop
    extends Code P (space V) Z where
  /-- Only finitely many tree labels occur. -/
  roots : ∃ s ∈ fins V, Within A s ∧ ∀ p ∈ P.P, ∀ α ∈ aleph1In V, ∀ t ∈ fins V,
    Gives Z p α t → Above t s
  /-- The members are on their indicated levels. -/
  level : ∀ p ∈ P.P, ∀ α ∈ aleph1In V, ∀ t ∈ fins V, Gives Z p α t → Level t α
  /-- Extension at the next requested level is dense. -/
  prune : ∀ p ∈ P.P, ∀ α ∈ aleph1In V, ∀ t ∈ fins V, Gives Z p α t →
    ∀ β ∈ aleph1In V, α ⊆ β →
    ∃ q ∈ P.P, P.Le q p ∧ ∃ u ∈ fins V, Gives Z q β u ∧ Above u t

/-- Every entry has its condition, ordinal and finite set in the prescribed domains. -/
theorem Promise.parts (h : Promise P A Z) (he : Gives Z p α s) :
    p ∈ P.P ∧ α ∈ aleph1In V ∧ s ∈ fins V := by
  obtain ⟨hp, ha⟩ := ZFSet.pair_mem_prod.mp (h.sub he)
  exact ⟨hp, ZFSet.pair_mem_prod.mp ha⟩

/-- The target condition follows from the finite set of roots. -/
theorem Promise.within (h : Promise P A Z) (he : Gives Z p α s) : Within A s := by
  obtain ⟨u, -, hu, h'⟩ := h.roots
  obtain ⟨hp, ha, hs⟩ := h.parts he
  exact hu.above (mem_fins.mp hs).1 (h' _ hp _ ha _ hs he)

/-- The level of an entry. -/
theorem Promise.height (h : Promise P A Z) (he : Gives Z p α s) : Level s α := by
  obtain ⟨hp, ha, hs⟩ := h.parts he
  exact h.level _ hp _ ha _ hs he

/-- The promise requirements can be tested in the model. -/
theorem def_promise (P : ForcingPoset V) (ha : A ∈ V) :
    Definable1 V (Promise P A) := by
  have hp := P.P_mem
  have hw := aleph1In_mem (M := V)
  have hf := fins_mem (V := V)
  have hd : Definable1 V fun Z ↦ Code P (space V) Z ∧
      (∃ s ∈ fins V, Within A s ∧ ∀ p ∈ P.P, ∀ α ∈ aleph1In V, ∀ t ∈ fins V,
        Gives Z p α t → Above t s) ∧
      (∀ p ∈ P.P, ∀ α ∈ aleph1In V, ∀ t ∈ fins V, Gives Z p α t → Level t α) ∧
      ∀ p ∈ P.P, ∀ α ∈ aleph1In V, ∀ t ∈ fins V, Gives Z p α t →
        ∀ β ∈ aleph1In V, α ⊆ β →
        ∃ q ∈ P.P, P.Le q p ∧ ∃ u ∈ fins V, Gives Z q β u ∧ Above u t := by
    unfold Gives
    zfdef [def_code P space_mem, def_within, def_above, def_at, def_level, definable_le P]
  exact hd.of_iff fun _ _ ↦ ⟨fun ⟨h, hr, hl, hp⟩ ↦ ⟨h, hr, hl, hp⟩,
    fun h ↦ ⟨h.toCode, h.roots, h.level, h.prune⟩⟩

/-- The set of all available conditional promises. -/
def promises (P : ForcingPoset V) (A : ZFSet.{u}) :=
  ZFSet.sep (Promise P A) (powersetIn V (ZFSet.prod P.P (space V)))

/-- The set of promises is internal. -/
theorem promises_mem (P : ForcingPoset V) (ha : A ∈ V) : promises P A ∈ V :=
  sep_mem_of_definable (def_promise P ha) (powersetIn_mem (prod_mem P.P_mem space_mem))

/-- All internal codes satisfying the requirements are included. -/
theorem mem_promises : Z ∈ promises P A ↔ Promise P A Z :=
  ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn (prod_mem P.P_mem space_mem)).mpr ⟨h.mem, h.sub⟩, h⟩⟩

end TopologyByExample.Forcing.CaptureMarks
