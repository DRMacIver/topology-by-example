/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CountableSupport
public import TopologyByExample.Forcing.PPoint.LimitMaster

/-!
# Hitting sets in countable support iterations

A prefix name for a set meeting every infinite subset of ω in the generic
submodel may lie outside the elementary submodel. The extension property
retains this hitting condition while preserving the entire given prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

/-- The interpretation of τ meets every infinite subset of ω belonging to
the generic submodel below q. -/
def HitAt (M : CTM.{u}) (P : ForcingPoset M.carrier) (N τ q : ZFSet.{u}) : Prop :=
  ∀ G : Set ZFSet.{u}, IsGeneric P G → q ∈ G →
    ∀ X ∈ genericSubmodel P N G, IsInfiniteSubOmega X → ∃ i ∈ X, i ∈ val G τ

/-- A master condition preserving the hitting property at a prefix extends
to the indicated stage, below each compatible condition of the submodel. -/
def Extension (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : Prop :=
  ∀ {θ N β q τ p : ZFSet.{u}},
    θ ∈ M.carrier → IsRegularCardinalIn M.carrier θ → aleph1In M.carrier ∈ θ →
    TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ →
    IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ) →
    csIterP M spec α ∈ N → csIterLe M spec α ∈ N →
    (hβ : β ∈ insert κ κ) → β ⊆ α → β ∈ N →
    q ∈ (csIterPoset M spec hβ).P → IsNGenericIn M.carrier (csIterPoset M spec hβ) N q →
    τ ∈ M.carrier → IsName (csIterPoset M spec hβ).P τ →
    HitAt M (csIterPoset M spec hβ) N τ q →
    p ∈ N → p ∈ (csIterPoset M spec hα).P → (csIterPoset M spec hβ).Le q (restrict p β) →
    ∃ r, (csIterPoset M spec hα).Le r p ∧ restrict r β = q ∧
      IsNGenericIn M.carrier (csIterPoset M spec hα) N r ∧
      HitAt M (csIterPoset M spec hα) N τ r

end TopologyByExample.Forcing.LaverHitting

namespace TopologyByExample.Forcing.LaverHitting

/-- The conditional form used at limit stages. The prefix is retained even
on branches where the given continuation is incompatible. -/
def ConditionalExtension (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : Prop :=
  ∀ {θ N β q τ p : ZFSet.{u}},
    θ ∈ M.carrier → IsRegularCardinalIn M.carrier θ → aleph1In M.carrier ∈ θ →
    TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ →
    IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ) →
    csIterP M spec α ∈ N → csIterLe M spec α ∈ N →
    (hβ : β ∈ insert κ κ) → β ⊆ α → β ∈ N →
    q ∈ (csIterPoset M spec hβ).P → IsNGenericIn M.carrier (csIterPoset M spec hβ) N q →
    τ ∈ M.carrier → IsName (csIterPoset M spec hβ).P τ →
    HitAt M (csIterPoset M spec hβ) N τ q →
    p ∈ N → p ∈ (csIterPoset M spec hα).P →
    ∃ r, PPointLimit.Master (csIterPoset M spec hα) N β q p r ∧
      HitAt M (csIterPoset M spec hα) N τ r

theorem ConditionalExtension.extension {M : CTM.{u}} {κ α : ZFSet.{u}}
    {S : CSIterSpec M κ} {hα : α ∈ insert κ κ} (h : ConditionalExtension M S hα) :
    Extension M S hα := by
  intro θ N β q τ p hθ hr hw hp hel hP hl hβ hba hbn hq hgen ht hn hh hpn hpm hle
  obtain ⟨r, ⟨he, hg, hb⟩, hit⟩ := h hθ hr hw hp hel hP hl hβ hba hbn hq hgen ht hn hh hpn hpm
  refine ⟨r, hb r hg.1 (.refl hg.1) ?_, he, hg, hit⟩
  have hres := csIter_le_restrict_self S hβ hα hba hg.1
  rw [he] at hres
  exact hres.trans (PPointLimit.lift_le hα hba hle)

end TopologyByExample.Forcing.LaverHitting
