/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Choice
public import TopologyByExample.Forcing.Logic.Sizes
public import TopologyByExample.Forcing.Cardinals.CountableUnions
public import TopologyByExample.Forcing.Logic.Statement

/-!
# The countable-union axiom in transitive models

The same sentence works over abstract membership structures. The proof
here identifies its two tests with the actual injection and union used
in the topology library.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {ρ : ℕ → ZFSet.{u}} {i j : ℕ}

namespace ZFFormula

theorem realize_embedsIn (hi : ρ i ∈ M) (hj : ρ j ∈ M) :
    Realize M (embedsIn i j) ρ ↔ HasInjectionIn M (ρ i) (ρ j) := by
  rw [embedsIn, realize_ex]
  refine exists_congr fun f ↦ and_congr_right fun hf ↦ ?_
  rw [realize_and, realize_isFunc trans (by simpa using hi) (by simpa using hj) (by exact hf)]
  refine and_congr_right fun _ ↦ ?_
  rw [realize_ball_of_transitive trans (by simpa using hi)]
  refine forall_congr' fun x ↦ imp_congr_right fun _ ↦ ?_
  rw [realize_ball_of_transitive trans (by simpa using hi)]
  refine forall_congr' fun z ↦ imp_congr_right fun _ ↦ ?_
  rw [realize_ball_of_transitive trans (by simpa using hj)]
  refine forall_congr' fun y ↦ imp_congr_right fun _ ↦ ?_
  rw [realize_imp, realize_edge (by exact hf), realize_imp, realize_edge (by exact hf), realize_eq]
  rfl

theorem realize_unionOf (hi : ρ i ∈ M) (hj : ρ j ∈ M) :
    Realize M (unionOf i j) ρ ↔ ρ j = ZFSet.sUnion (ρ i) := by
  rw [unionOf, realize_all]
  have he (x : ZFSet.{u}) : Realize M
      ((ZFFormula.mem 0 (j+1)).iff (bex (i+1) (.mem 1 0))) (envCons x ρ) ↔
      (x ∈ ρ j ↔ x ∈ ZFSet.sUnion (ρ i)) := by
    rw [realize_iff, realize_mem, realize_bex_of_transitive trans (by simpa using hi),
      ZFSet.mem_sUnion]
    rfl
  constructor
  · intro h
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ ((he x).mp (h x (trans hj hx))).mp hx,
      fun hx ↦ ((he x).mp (h x (trans (sUnion_mem hi) hx))).mpr hx⟩
  · exact fun e x _ ↦ (he x).mpr (by rw [e])

end ZFFormula

theorem satisfies_countableUnions_iff : Satisfies M countableUnions ↔ CountableUnionsIn M := by
  rw [countableUnions, satisfies_over_omega, realize_all]
  refine forall_congr' fun a ↦ imp_congr_right fun ha ↦ ?_
  rw [realize_imp, realize_embedsIn (by exact ha) (by exact omega_mem), realize_imp,
    realize_ball_of_transitive trans (by exact ha), realize_all]
  refine imp_congr_right fun _ ↦ imp_congr ?_ ?_
  · exact forall_congr' fun x ↦ imp_congr_right fun hx ↦ realize_embedsIn (trans ha hx) omega_mem
  have hu (b) (hb : b ∈ M) := @realize_unionOf M _ (envCons b (envCons a
    (envCons ZFSet.omega (fun _ ↦ ∅)))) 1 0 ha hb
  constructor
  · intro h
    have h' := h _ (sUnion_mem ha)
    rw [realize_imp, hu _ (sUnion_mem ha), realize_embedsIn (by exact sUnion_mem ha)
      (by exact omega_mem)] at h'
    exact h' rfl
  intro h b hb
  rw [realize_imp, hu _ hb, realize_embedsIn (by exact hb) (by exact omega_mem)]
  intro e
  change b = ZFSet.sUnion a at e
  subst b
  exact h

/-- The countable union principle as a sentence over transitive ZF. -/
def CountableUnionsIn.statement : Statement.{u} (fun M _ ↦ CountableUnionsIn M) :=
  ⟨countableUnions, rfl, fun _ _ ↦ satisfies_countableUnions_iff⟩

theorem AxiomSystem.zf_unions (M : Set ZFSet.{u}) [TransitiveZF M] :
    (zf.add .countableUnions).TrueIn M ↔ CountableUnionsIn M := by
  rw [trueIn_add_iff, MembershipModel.profile_countableUnions,
    MembershipModel.holds_ofClass _ (show countableUnions.IsSentence from rfl),
    satisfies_countableUnions_iff]
  exact and_iff_right satisfies_zfTheory

end TopologyByExample.Forcing
