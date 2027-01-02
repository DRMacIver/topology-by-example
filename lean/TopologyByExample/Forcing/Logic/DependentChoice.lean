/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Choice
public import TopologyByExample.Forcing.Definability.DependentChoice
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Dependent choice as a first-order axiom

Both the path and the relation in the axiom belong to the model. A starting
point is specified even if the given serial relation is disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveZF M]

theorem ZFFormula.realize_walk {ρ : ℕ → ZFSet.{u}} {w x r a f : ℕ}
    (hw : ρ w = ZFSet.omega) (hx : ρ x ∈ M) (hr : ρ r ∈ M) (hf : ρ f ∈ M) :
    Realize M (walk w x r a f) ρ ↔ ZFSet.IsFunc ZFSet.omega (ρ x) (ρ f) ∧
      apply (ρ f) ∅ = ρ a ∧ ∀ n ∈ ZFSet.omega,
        ZFSet.pair (apply (ρ f) n) (apply (ρ f) (insert n n)) ∈ ρ r := by
  have hwm : ρ w ∈ M := hw.symm ▸ omega_mem
  rw [walk, realize_and, realize_isFunc trans hwm hx hf, hw]
  refine and_congr_right fun hfn ↦ ?_
  rw [realize_and, realize_bex_of_transitive trans hwm, realize_ball_of_transitive trans hwm, hw]
  apply and_congr
  · constructor
    · rintro ⟨z, hz, h⟩
      rw [realize_and, realize_isEmpty trans (by exact TransitiveZF.trans omega_mem hz),
        realize_edge (by simpa using hf)] at h
      simp only [envCons_zero, envCons_succ] at h
      obtain ⟨rfl, he⟩ := h
      exact (pair_mem_iff_apply_eq hfn ZFSet.omega_zero).mp he
    intro h
    refine ⟨_, ZFSet.omega_zero, ?_⟩
    rw [realize_and, realize_isEmpty trans (by exact empty_mem M), realize_edge (by simpa using hf)]
    exact ⟨rfl, (pair_mem_iff_apply_eq hfn ZFSet.omega_zero).mpr h⟩
  refine forall_congr' fun n ↦ imp_congr_right fun hn ↦ ?_
  rw [realize_bex_of_transitive trans (by simpa using hwm)]
  constructor
  · rintro ⟨m, hm, h⟩
    rw [realize_and, realize_isSucc trans (by exact TransitiveZF.trans omega_mem hn)
      (by exact TransitiveZF.trans hwm hm),
      realize_bex_of_transitive trans (by simpa using hx)] at h
    obtain ⟨he, p, _, hp⟩ := h
    change m = insert n n at he
    subst m
    rw [realize_bex_of_transitive trans (by simpa using hx)] at hp
    obtain ⟨q, _, hq⟩ := hp
    rw [realize_and, realize_and, realize_edge (by simpa using hf),
      realize_edge (by simpa using hf), realize_edge (by simpa using hr)] at hq
    have he : apply (ρ f) n = p := (pair_mem_iff_apply_eq hfn hn).mp hq.1
    have he' : apply (ρ f) (insert n n) = q :=
      (pair_mem_iff_apply_eq hfn (ZFSet.omega_succ hn)).mp hq.2.1
    rw [he, he']
    exact hq.2.2
  intro h
  have hm := ZFSet.omega_succ hn
  have hm' : insert n n ∈ ρ w := hw.symm ▸ hm
  refine ⟨_, hm', ?_⟩
  rw [realize_and, realize_isSucc trans (by exact TransitiveZF.trans omega_mem hn)
    (by exact TransitiveZF.trans hwm hm'), realize_bex_of_transitive trans (by simpa using hx)]
  refine ⟨rfl, _, apply_mem_codomain hfn hn, ?_⟩
  rw [realize_bex_of_transitive trans (by simpa using hx)]
  refine ⟨_, apply_mem_codomain hfn hm, ?_⟩
  rw [realize_and, realize_and, realize_edge (by simpa using hf),
    realize_edge (by simpa using hf), realize_edge (by simpa using hr)]
  exact ⟨pair_apply_mem_of_isFunc hfn hn, pair_apply_mem_of_isFunc hfn hm, h⟩

theorem satisfies_dependentChoice_iff :
    Satisfies M dependentChoice ↔ DependentChoiceIn M := by
  rw [dependentChoice, satisfies_over_omega, realize_all]
  refine forall_congr' fun X ↦ imp_congr_right fun hx ↦ ?_
  rw [realize_all]
  refine forall_congr' fun R ↦ imp_congr_right fun hr ↦ ?_
  rw [realize_imp, realize_totalOn (by exact hx) (by exact hx) (by exact hr),
    realize_ball_of_transitive trans (by exact hx)]
  refine imp_congr_right fun _ ↦ forall_congr' fun a ↦ imp_congr_right fun _ ↦
    exists_congr fun f ↦ and_congr_right fun hf ↦ ?_
  exact realize_walk rfl hx hr hf

theorem AxiomSystem.zfDC_iff (M : Set ZFSet.{u}) [TransitiveZF M] :
    zfDC.TrueIn M ↔ DependentChoiceIn M := by
  rw [zfDC, trueIn_add_iff, MembershipModel.profile_dependentChoice,
    MembershipModel.holds_ofClass _ (show dependentChoice.IsSentence from rfl),
    satisfies_dependentChoice_iff]
  exact and_iff_right satisfies_zfTheory

end TopologyByExample.Forcing
