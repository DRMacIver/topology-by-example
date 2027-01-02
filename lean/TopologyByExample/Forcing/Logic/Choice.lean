/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Transitive
public import TopologyByExample.Forcing.Definability.RealChoice
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Restricted choice in the axiom profile of a transitive model

The axioms use the least inductive set for ω. They are single fixed sentences
at every universe level. Countable choice quantifies over arbitrary countable
indices in the API and over ω in the sentence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open ZFFormula TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {ρ : ℕ → ZFSet.{u}} {i j r : ℕ}

namespace ZFFormula

theorem realize_isInductiveSet (hi : ρ i ∈ M) :
    Realize M (isInductiveSet i) ρ ↔ ∅ ∈ ρ i ∧ ∀ x ∈ ρ i, insert x x ∈ ρ i := by
  rw [isInductiveSet, realize_and, realize_bex_of_transitive trans hi,
    realize_ball_of_transitive trans hi]
  apply and_congr
  · constructor
    · rintro ⟨x, hx, h⟩
      have he : x = ∅ := (realize_isEmpty trans (TransitiveZF.trans hi hx)).mp h
      exact he ▸ hx
    exact fun h ↦ ⟨_, h, (realize_isEmpty trans (empty_mem M)).mpr rfl⟩
  refine forall_congr' fun x ↦ imp_congr_right fun hx ↦ ?_
  rw [realize_bex_of_transitive trans (by simpa using hi)]
  constructor
  · rintro ⟨y, hy, h⟩
    have he : y = insert x x :=
      (realize_isSucc trans (x := 1) (y := 0) (TransitiveZF.trans hi hx)
        (TransitiveZF.trans hi hy)).mp h
    exact he ▸ hy
  exact fun h ↦ ⟨_, h, (realize_isSucc trans (TransitiveZF.trans hi hx)
    (TransitiveZF.trans hi h)).mpr rfl⟩

private theorem omega_least {b : ZFSet.{u}} (h : ∅ ∈ b ∧ ∀ x ∈ b, insert x x ∈ b) :
    ZFSet.omega ⊆ b := by
  intro x hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
  clear hx
  induction n with
  | zero => exact h.1
  | succ n ih => exact h.2 _ ih

theorem realize_isNaturalNumbers (hi : ρ i ∈ M) :
    Realize M (isNaturalNumbers i) ρ ↔ ρ i = ZFSet.omega := by
  rw [isNaturalNumbers, realize_and, realize_isInductiveSet hi, realize_all]
  have hw : (∅ : ZFSet.{u}) ∈ ZFSet.omega ∧
      ∀ x ∈ ZFSet.omega.{u}, insert x x ∈ ZFSet.omega :=
    ⟨ZFSet.omega_zero, fun _ ↦ ZFSet.omega_succ⟩
  constructor
  · rintro ⟨h, ht⟩
    have h' := ht _ omega_mem
    rw [realize_imp, realize_isInductiveSet (by change ZFSet.omega ∈ M; exact omega_mem),
      realize_subset trans (by simpa using hi)] at h'
    exact ZFSet.ext fun _ ↦ ⟨fun hx ↦ h' hw hx, fun hx ↦ omega_least h hx⟩
  intro he
  refine ⟨he.symm ▸ hw, fun x hx ↦ ?_⟩
  rw [realize_imp, realize_isInductiveSet (by exact hx), realize_subset trans (by simpa using hi)]
  simp only [envCons_zero, envCons_succ, he]
  exact omega_least

theorem realize_edge (hr : ρ r ∈ M) :
    Realize M (edge r i j) ρ ↔ ZFSet.pair (ρ i) (ρ j) ∈ ρ r := by
  rw [edge, realize_bex_of_transitive trans hr]
  constructor
  · rintro ⟨z, hz, h⟩
    rw [realize_isPair trans (TransitiveZF.trans hr hz)] at h
    simp only [envCons_zero, envCons_succ] at h
    exact h ▸ hz
  exact fun h ↦ ⟨_, h, (realize_isPair trans (TransitiveZF.trans hr h)).mpr rfl⟩

theorem realize_totalOn (hi : ρ i ∈ M) (hj : ρ j ∈ M) (hr : ρ r ∈ M) :
    Realize M (totalOn i j r) ρ ↔ ∀ a ∈ ρ i, ∃ b ∈ ρ j, ZFSet.pair a b ∈ ρ r := by
  rw [totalOn, realize_ball_of_transitive trans hi]
  refine forall_congr' fun a ↦ imp_congr_right fun _ ↦ ?_
  rw [realize_bex_of_transitive trans (by simpa using hj)]
  exact exists_congr fun b ↦ and_congr_right fun _ ↦ realize_edge hr

theorem realize_choiceOn (hi : ρ i ∈ M) (hj : ρ j ∈ M) :
    Realize M (choiceOn i j) ρ ↔ ChoiceOn M (ρ i) (ρ j) := by
  rw [choiceOn, realize_all]
  refine forall_congr' fun R ↦ imp_congr_right fun hr ↦ ?_
  rw [realize_imp, realize_totalOn (by simpa using hi) (by simpa using hj) (by exact hr)]
  refine imp_congr_right fun _ ↦ exists_congr fun f ↦ and_congr_right fun hf ↦ ?_
  rw [realize_and, realize_isFunc trans (by simpa using hi) (by simpa using hj) (by exact hf)]
  refine and_congr_right fun hfn ↦ ?_
  rw [realize_ball_of_transitive trans (by simpa using hi)]
  refine forall_congr' fun a ↦ imp_congr_right fun ha ↦ ?_
  rw [realize_bex_of_transitive trans (by simpa using hj)]
  constructor
  · rintro ⟨b, -, h⟩
    rw [realize_and, realize_edge (by exact hf), realize_edge (by exact hr)] at h
    have he : apply f a = b := apply_eq_of_mem (isFunction_of_isFunc hfn) h.1
    rw [he]
    exact h.2
  intro h
  refine ⟨_, apply_mem_codomain hfn ha, ?_⟩
  rw [realize_and, realize_edge (by exact hf), realize_edge (by exact hr)]
  exact ⟨pair_apply_mem_of_isFunc hfn ha, h⟩

end ZFFormula

/-- Quantifying the least inductive set is equivalent to using the actual ω. -/
theorem satisfies_over_omega (φ : ZFFormula) :
    Satisfies M (.ex (.and (isNaturalNumbers 0) φ)) ↔
      Realize M φ (envCons ZFSet.omega (fun _ ↦ ∅)) := by
  constructor
  · rintro ⟨w, hw, h, hp⟩
    have he : w = ZFSet.omega := (realize_isNaturalNumbers hw).mp h
    exact he ▸ hp
  intro h
  exact ⟨_, omega_mem, (realize_isNaturalNumbers omega_mem).mpr rfl, h⟩

theorem satisfies_countableChoice_iff : Satisfies M countableChoice ↔ CountableChoiceIn M := by
  rw [countableChoice, satisfies_over_omega, realize_all, countableChoiceIn_iff_omega]
  exact forall_congr' fun x ↦ imp_congr_right fun hx ↦ realize_choiceOn omega_mem hx

theorem satisfies_countableRealChoice_iff :
    Satisfies M countableRealChoice ↔ RealChoiceIn M := by
  rw [countableRealChoice, satisfies_over_omega, realize_all]
  refine forall_congr' fun x ↦ imp_congr_right fun hx ↦ ?_
  rw [realize_imp, realize_ball_of_transitive trans (by exact hx),
    realize_choiceOn (by exact omega_mem) (by exact hx)]
  refine imp_congr (forall_congr' fun y ↦ imp_congr_right fun hy ↦ ?_) Iff.rfl
  exact realize_subset trans (TransitiveZF.trans hx hy)

theorem AxiomSystem.trueIn_add_iff (T : AxiomSystem) (a : SetAxiom) :
    (T.add a).TrueIn M ↔ T.TrueIn M ∧
      (MembershipModel.ofClass M TransitiveZF.nonempty).profile a := by
  rw [AxiomSystem.trueIn_iff _ TransitiveZF.nonempty, MembershipModel.models_add,
    ← AxiomSystem.trueIn_iff]

theorem AxiomSystem.zfCC_iff (M : Set ZFSet.{u}) [TransitiveZF M] :
    zfCC.TrueIn M ↔ CountableChoiceIn M := by
  rw [zfCC, trueIn_add_iff, MembershipModel.profile_countableChoice,
    MembershipModel.holds_ofClass _ (show countableChoice.IsSentence from rfl),
    satisfies_countableChoice_iff]
  exact and_iff_right satisfies_zfTheory

theorem AxiomSystem.zfRealChoice_iff (M : Set ZFSet.{u}) [TransitiveZF M] :
    zfRealChoice.TrueIn M ↔ RealChoiceIn M := by
  rw [zfRealChoice, trueIn_add_iff, MembershipModel.profile_realChoice,
    MembershipModel.holds_ofClass _ (show countableRealChoice.IsSentence from rfl),
    satisfies_countableRealChoice_iff]
  exact and_iff_right satisfies_zfTheory

end TopologyByExample.Forcing
