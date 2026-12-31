/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.ContinuousExact
import Mathlib.Tactic

/-!
# A scale continuous at every uncountable cofinality

Replace each preliminary function at a limit of uncountable cofinality
by an exact upper bound. It lies eventually below or equal to the
preliminary function and eventually strictly above every earlier one.
These comparisons suffice to transfer both strict increase and exactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

open Set Filter
open Cardinal hiding univ

namespace ScaleConstruction

variable {G : Guide} (s : Seed G)

private theorem Seed.replace (δ : Ordinal.{0}) :
    ∃ u : ℕ → Ordinal.{0}, δ < lam.ord →
      (∀ n, u n < (κ n).ord) ∧
      (∀ α < δ, ∀ᶠ n in atTop, s.f α n < u n) ∧
      (∀ᶠ n in atTop, u n ≤ s.f δ n) ∧
      (High δ → (∀ᶠ n in atTop, High (u n)) ∧
        ∀ g : ℕ → Ordinal.{0}, (∀ᶠ n in atTop, g n < u n) →
          ∃ α < δ, ∀ᶠ n in atTop, g n < s.f α n) := by
  by_cases h : δ < lam.ord ∧ High δ
  case neg =>
    exact ⟨s.f δ, fun hd ↦ ⟨s.below δ hd, fun α hα ↦ s.strict α δ hα hd,
      Eventually.of_forall fun _ ↦ le_rfl, fun hh ↦ (h ⟨hd, hh⟩).elim⟩⟩
  obtain ⟨u, hu, hlt, hh, he⟩ := s.upper h.1 h.2
  refine ⟨u, fun hd ↦ ⟨hu, hlt, ?_, fun _ ↦ ⟨hh, fun g hg ↦ ?_⟩⟩⟩
  · obtain ⟨α, hα, ha⟩ := he (s.f δ)
    filter_upwards [ha, s.strict α δ hα hd] with n h₁ h₂
    exact le_of_not_gt fun hn ↦ h₂.not_ge (h₁ hn).le
  obtain ⟨α, hα, ha⟩ := he g
  exact ⟨α, hα, hg.mp ha⟩

include s in
theorem Seed.scale : Nonempty Scale := by
  choose f hf using s.replace
  have strict (α β) (h : α < β) (hβ : β < lam.ord) :
      ∀ᶠ n in atTop, f α n < f β n := by
    filter_upwards [(hf α (h.trans hβ)).2.2.1, (hf β hβ).2.1 α h] with n h₁ h₂
    exact h₁.trans_lt h₂
  refine ⟨{ κ := κ
            κ_isRegular := reg
            aleph0_lt_κ := uncountable
            κ_strictMono := mono
            lam := lam
            lam_isRegular := reg_lam
            iSup_κ_lt_lam := (ciSup_le fun n ↦ (lt_μ n).le).trans_lt below_lam
            f := f
            f_lt := fun β hβ ↦ (hf β hβ).1
            f_mono := ?_
            f_cofinal := ?_
            strict := strict
            high := fun δ hd hh ↦ ((hf δ hd).2.2.2 hh).1
            exactBound := ?_ }⟩
  · intro α β h hβ
    rcases h.eq_or_lt with rfl | h
    · exact Eventually.of_forall fun _ ↦ le_rfl
    exact (strict α β h hβ).mono fun _ h ↦ h.le
  · intro g hg
    obtain ⟨α, hα, ha⟩ := s.cofinal g hg
    have hb := (isSuccLimit_ord reg_lam.aleph0_le).succ_lt hα
    refine ⟨_, hb, ?_⟩
    filter_upwards [ha, (hf _ hb).2.1 α (Order.lt_succ _)] with n h₁ h₂
    exact h₁.trans h₂
  intro δ hd hh g hg
  obtain ⟨α, hα, ha⟩ := ((hf δ hd).2.2.2 hh).2 g hg
  obtain ⟨β, hβ, ht⟩ := hh.gap hα
  refine ⟨β, hβ, ?_⟩
  filter_upwards [ha, (hf β (hβ.trans hd)).2.1 α ht] with n h₁ h₂
  exact h₁.trans h₂

end ScaleConstruction

/-- The small-set guessing principle yields the required continuous scale. -/
theorem scale_of_principle (h : TopologyByExample.Forcing.Narrow.Principle) : Nonempty Scale := by
  obtain ⟨G⟩ := ScaleConstruction.guide_of_principle h
  obtain ⟨s⟩ := ScaleConstruction.exists_seed G h.1
  exact s.scale

end TopologyByExample.OpenProblems.Resolved.NormalRanks
