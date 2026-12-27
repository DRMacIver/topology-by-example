/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitMaster
public import TopologyByExample.Forcing.SouslinFree.Countable.Table

/-!
# Meeting rows in countable support iterations

A prefix table E names a relation, and a prefix name τ a set meeting every set of the generic
submodel which meets all rows of the relation. The extension property retains this while
preserving the entire given prefix.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.IndexedRows

open PPointLimit TransitiveModel

variable {M : CTM.{u}} {J κ k l N E a m i : ZFSet.{u}} {S : CSIterSpec M κ}

/-- E belongs to N and is a table of rows on the prefix k. -/
structure Rows (J : ZFSet.{u}) (S : CSIterSpec M κ) {k : ZFSet.{u}} (hk : k ∈ insert κ κ)
    (N E : ZFSet.{u}) : Prop where
  index : J ∈ N
  mem : E ∈ N
  sub : ∀ c m i, ZFSet.pair c (ZFSet.pair m i) ∈ E → c ∈ (P S hk).P
  full : Full J (P S hk) E

theorem Rows.proj {hk : k ∈ insert κ κ} (h : Rows J S hk N E) (hl : l ∈ insert κ κ)
    (ha : InRow (P S hl) E a m i) : InRow (P S hk) E (restrict a k) m i := by
  obtain ⟨c, -, hac, he⟩ := ha
  exact ⟨c, h.sub _ _ _ he, proj_le hk hac (h.sub _ _ _ he), he⟩

theorem InRow.lift {hk : k ∈ insert κ κ} (hl : l ∈ insert κ κ) (hkl : k ⊆ l)
    (h : InRow (P S hk) E a m i) : InRow (P S hl) E a m i := by
  obtain ⟨c, -, hac, he⟩ := h
  have hle := lift_le hl hkl hac
  exact ⟨c, hle.mem_right, hle, he⟩

/-- A table of rows on a prefix is one at every later stage. -/
theorem Rows.later {hk : k ∈ insert κ κ} (h : Rows J S hk N E) (hl : l ∈ insert κ κ)
    (hkl : k ⊆ l) : Rows J S hl N E := by
  refine ⟨h.index, h.mem, fun c m i he ↦
    (lift_le hl hkl ((P S hk).le_refl _ (h.sub c m i he))).mem_left, fun R hR m hm ↦ ?_⟩
  obtain ⟨i, hi, a, ha, hrow⟩ := h.full _ (res_mem hk hR) m hm
  obtain ⟨-, -, hv, hva⟩ := csIterConcat_props S hk hl hkl ha.mem_left hR ha
  exact ⟨i, hi, _, hv, (hrow.lift hl hkl).mono hva⟩

/-- A master condition preserving the hitting property for the name `τ` and the rows of E at a
prefix extends to the indicated stage. The prefix is retained even on branches incompatible with the
given continuation. The submodels contain the parameter `c`. -/
def ExtendsAt (J : ZFSet.{u}) (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (E c τ : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : Prop :=
  ∀ {θ N β q p : ZFSet.{u}},
    θ ∈ M.carrier → IsRegularCardinalIn M.carrier θ → aleph1In M.carrier ∈ θ →
    TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ →
    IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ) →
    csIterP M spec α ∈ N → csIterLe M spec α ∈ N → c ∈ N →
    (hβ : β ∈ insert κ κ) → β ⊆ α → β ∈ N → Rows J spec hβ N E →
    q ∈ (csIterPoset M spec hβ).P → IsNGenericIn M.carrier (csIterPoset M spec hβ) N q →
    τ ∈ M.carrier → IsName (csIterPoset M spec hβ).P τ →
    HitAt J M (csIterPoset M spec hβ) N E τ q →
    p ∈ N → p ∈ (csIterPoset M spec hα).P →
    ∃ r, PPointLimit.Master (csIterPoset M spec hα) N β q p r ∧
      HitAt J M (csIterPoset M spec hα) N E τ r

/-- The property `ExtendsAt` for all names, without a parameter. -/
def ConditionalExtension (J : ZFSet.{u}) (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (E : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : Prop :=
  ∀ {θ N β q τ p : ZFSet.{u}},
    θ ∈ M.carrier → IsRegularCardinalIn M.carrier θ → aleph1In M.carrier ∈ θ →
    TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ →
    IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ) →
    csIterP M spec α ∈ N → csIterLe M spec α ∈ N →
    (hβ : β ∈ insert κ κ) → β ⊆ α → β ∈ N → Rows J spec hβ N E →
    q ∈ (csIterPoset M spec hβ).P → IsNGenericIn M.carrier (csIterPoset M spec hβ) N q →
    τ ∈ M.carrier → IsName (csIterPoset M spec hβ).P τ →
    HitAt J M (csIterPoset M spec hβ) N E τ q →
    p ∈ N → p ∈ (csIterPoset M spec hα).P →
    ∃ r, PPointLimit.Master (csIterPoset M spec hα) N β q p r ∧
      HitAt J M (csIterPoset M spec hα) N E τ r

/-- The empty set belongs to all elementary submodels, so it is no restriction as a parameter. -/
theorem conditionalExtension_iff {M : CTM.{u}} {J κ E α : ZFSet.{u}} {S : CSIterSpec M κ}
    {hα : α ∈ insert κ κ} :
    ConditionalExtension J M S E hα ↔ ∀ τ, ExtendsAt J M S E ∅ τ hα :=
  ⟨fun h _ _ _ _ _ _ h1 h2 h3 h4 h5 h6 h7 _ ↦ h h1 h2 h3 h4 h5 h6 h7,
    fun h _ _ _ _ τ _ h1 h2 h3 h4 h5 h6 h7 ↦ h τ h1 h2 h3 h4 h5 h6 h7
      (elemSubmodel_empty_mem h1 h2 (h2.1.1.isTransitive.mem_trans omega_mem_aleph1In h3) h5.2.2
        ⟨_, h6⟩)⟩

end TopologyByExample.Forcing.IndexedRows
