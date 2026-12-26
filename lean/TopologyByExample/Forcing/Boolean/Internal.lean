/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Values

/-!
# Internal completeness of the Boolean values

The internal algebra is a Boolean subalgebra of the external completion.
Coding joins by regularised unions avoids taking a supremum in the model
over a family known only externally.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)

theorem hull_mem {s : ZFSet.{u}} (hs : s ∈ M) : P.hull s ∈ M :=
  sep_mem_of_definable (P := fun p => ∀ q ∈ P.P, P.Le q p → ∃ r ∈ s, P.Compat q r)
    (Delta0Pred.ball_const TransitiveModel.trans P.P_mem
      ((P.delta0_le 0 1).imp
        (Delta0Pred.bex_const TransitiveModel.trans hs (P.delta0_compat 1 0)))).toDefinable P.P_mem

theorem delta0_mem_hull (i j : ℕ) : Delta0Pred M (fun ρ => ρ i ∈ P.hull (ρ j)) :=
  ((Delta0Pred.mem_const P.P_mem i).and
    (Delta0Pred.ball_const TransitiveModel.trans P.P_mem
      ((P.delta0_le 0 (i + 1)).imp
        (Delta0Pred.bex TransitiveModel.trans (j + 1) (P.delta0_compat 1 0))))).of_iff
    fun _ _ => mem_hull.symm

theorem delta0_eq_hull (i j : ℕ) : Delta0Pred M (fun ρ => ρ i = P.hull (ρ j)) := by
  have h₁ := Delta0Pred.ball TransitiveModel.trans i (P.delta0_mem_hull 0 (j + 1))
  have h₂ := Delta0Pred.ball_const TransitiveModel.trans P.P_mem
    ((P.delta0_mem_hull 0 (j + 1)).imp (Delta0Pred.mem TransitiveModel.nonempty 0 (i + 1)))
  refine (h₁.and h₂).of_iff fun ρ _ => ?_
  change ((ρ i ⊆ P.hull (ρ j)) ∧ ∀ p ∈ P.P, p ∈ P.hull (ρ j) → p ∈ ρ i) ↔ _
  constructor
  · rintro ⟨h, k⟩
    exact ZFSet.ext fun p => ⟨fun hp => h hp, fun hp => k p (mem_hull.mp hp).1 hp⟩
  · intro h
    rw [h]
    exact ⟨fun _ hp => hp, fun _ _ hp => hp⟩

variable {P} {a b : P.Values}

theorem openCode_compl (a : P.Values) :
    P.openCode aᶜ =
      ZFSet.sep (fun p => ∀ q ∈ P.openCode a, ¬ P.Le q p) P.P := by
  ext p
  rw [ZFSet.mem_sep]
  constructor
  · intro hp
    have ht := openCode_subset _ hp
    refine ⟨ht, fun q hq h => ?_⟩
    exact RO.mem_compl.mp ((mem_openCode ht).mp hp) (P.cond q h.mem_left) h
      ((mem_openCode h.mem_left).mp hq)
  · rintro ⟨hp, h⟩
    exact (mem_openCode hp).mpr (RO.mem_compl.mpr fun q hq he =>
      h _ ((mem_openCode (OrderDual.ofDual q).property).mpr he) hq)

theorem openCode_compl_mem (ha : P.openCode a ∈ M) : P.openCode aᶜ ∈ M := by
  rw [openCode_compl]
  exact sep_mem_of_definable (P := fun p => ∀ q ∈ P.openCode a, ¬ P.Le q p)
    (Delta0Pred.ball_const TransitiveModel.trans ha (P.delta0_le 0 1).not).toDefinable P.P_mem

theorem openCode_inf_mem (ha : P.openCode a ∈ M) (hb : P.openCode b ∈ M) :
    P.openCode (a ⊓ b) ∈ M := by
  rw [openCode_inf]
  exact inter_mem ha hb

/-- The algebra of regular opens that belong to the ground model. -/
def completion (P : ForcingPoset M) : BooleanSubalgebra P.Values where
  carrier := {a | P.openCode a ∈ M}
  bot_mem' := by
    change P.openCode ⊥ ∈ M
    rw [openCode_bot]
    exact empty_mem M
  compl_mem' := openCode_compl_mem
  infClosed' := fun _ ha _ hb => openCode_inf_mem ha hb
  supClosed' := by
    intro a ha b hb
    have h := openCode_compl_mem
      (openCode_inf_mem (openCode_compl_mem ha) (openCode_compl_mem hb))
    rwa [compl_inf, compl_compl, compl_compl] at h

theorem mem_completion : a ∈ P.completion ↔ P.openCode a ∈ M := Iff.rfl

theorem generatedValue_mem (P : ForcingPoset M) {s : ZFSet.{u}} (hs : s ∈ M) :
    P.generatedValue s ∈ P.completion := by
  rw [mem_completion, openCode_generatedValue]
  exact P.hull_mem hs

theorem hull_openCode (a : P.Values) : P.hull (P.openCode a) = P.openCode a := by
  rw [← openCode_generatedValue, generatedValue_openCode]

theorem generatedValue_singleton {p : ZFSet.{u}} (hp : p ∈ P.P) :
    P.generatedValue {p} = RO.principal (P.cond p hp) := by
  apply eq_of_forall_ge_iff
  intro b
  rw [generatedValue_le_iff (show ({p} : ZFSet.{u}) ⊆ P.P from
    fun _ hx => (ZFSet.mem_singleton.mp hx).symm ▸ hp),
    RO.principal_le_iff, ← mem_openCode]
  exact ⟨fun h => h (ZFSet.mem_singleton.mpr rfl),
    fun h _ hx => (ZFSet.mem_singleton.mp hx).symm ▸ h⟩

theorem principal_mem_completion {p : ZFSet.{u}} (hp : p ∈ P.P) :
    RO.principal (P.cond p hp) ∈ P.completion := by
  rw [← generatedValue_singleton]
  exact P.generatedValue_mem (singleton_mem (TransitiveModel.trans P.P_mem hp))

/-- The external join of a family of regular opens is computed by regularising the
union of their codes. No closure assumption is needed for the identity. -/
theorem sSup_eq_generatedValue {S : Set P.Values} {F : ZFSet.{u}}
    (hF : ∀ x, x ∈ F ↔ ∃ a ∈ S, P.openCode a = x) :
    sSup S = P.generatedValue (ZFSet.sUnion F) := by
  have hsub : (ZFSet.sUnion F) ⊆ P.P := by
    intro p hp
    obtain ⟨s, hs, hps⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨a, _, rfl⟩ := (hF s).mp hs
    exact openCode_subset a hps
  apply eq_of_forall_ge_iff
  intro b
  rw [sSup_le_iff, generatedValue_le_iff hsub]
  constructor
  · intro h p hp
    obtain ⟨s, hs, hps⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨a, ha, rfl⟩ := (hF s).mp hs
    exact openCode_subset_iff.mpr (h a ha) hps
  · intro h a ha
    exact openCode_subset_iff.mp fun _ hp =>
      h (ZFSet.mem_sUnion.mpr ⟨_, (hF _).mpr ⟨a, ha, rfl⟩, hp⟩)

/-- Completeness for every family whose set of codes belongs to the ground model. -/
theorem sSup_mem_completion {S : Set P.Values} {F : ZFSet.{u}} (hFM : F ∈ M)
    (hF : ∀ x, x ∈ F ↔ ∃ a ∈ S, P.openCode a = x) : sSup S ∈ P.completion := by
  rw [sSup_eq_generatedValue hF]
  exact P.generatedValue_mem (sUnion_mem hFM)

end ForcingPoset

end TopologyByExample.Forcing
