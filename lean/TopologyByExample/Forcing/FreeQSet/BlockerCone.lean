/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Blockers
public import TopologyByExample.Forcing.FreeQSet.SharedRows
public import TopologyByExample.Forcing.Boolean.Name
import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideFormula
import TopologyByExample.Forcing.FormulaMeta.Forcing
import TopologyByExample.Forcing.FreeQSet.Uniform

/-!
# A cone witnessing an obstruction

If the prescribed rows admit an obstruction, name the family and its offending
set of stems. One condition forces that the witnesses still work, including the
assertion that the family is read from the given table.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel TreePoset ForcingPoset

/-- The obstruction for a particular family, set of stems and initial stem. -/
@[expose] def Obstruction (V : Set ZFSet.{u}) [TransitiveModel V]
    (T g O U D a : ZFSet.{u}) : Prop :=
  FamilyIn T g O U V ∧ D ⊆ sepA V ∧ a ∈ sepA V ∧
    (∀ Z ∈ V, IsCountableIn V Z → Blocked V Z D a) ∧ ¬ Blocked V (ran U) D a

private theorem uniform_blocked : Uniform.{u} fun V _ ρ ↦ Blocked V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Blocked sepB
  uform_auto [term_cantor, uniform_noConflict]

private theorem uniform_family : Uniform.{u} fun V _ ρ ↦ FamilyIn (ρ 0) (ρ 1) (ρ 2) (ρ 3) V := by
  have h : Uniform.{u} fun V _ ρ ↦ IsInjection (ρ 2) (cantorRealsIn V) (ρ 3) ∧
      ∀ ξ ∈ ρ 2, Reads (ρ 0) (ρ 1) ξ (apply (ρ 3) ξ) := by
    uform_auto [term_cantor, uniform_reads]
  exact h.of_iff fun _ _ _ hρ ↦ (and_iff_right (hρ 3)).symm

private theorem uniform_obstruction :
    Uniform.{u} fun V _ ρ ↦ Obstruction V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Obstruction sepA rndBinSeqs
  uform_auto [uniform_family, uniform_blocked, CaptureIteration.words_term]

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {T U : ZFSet.{u}} {hG : IsGeneric P G}

/-- The set of stems does not change on passing to a larger model. -/
theorem sepA_eq {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] (h : V ⊆ W) :
    sepA W = sepA V := finSubsetsIn_eq_of_subset h (prod_mem omega_mem rndBinSeqs_mem)

/-- Any failure persists throughout a cone with fixed names for the witnesses. -/
theorem FamilyIn.obstruction
    (h : FamilyIn T (genericSet P G) (aleph1In M.carrier) U (M.extend _ hG).carrier)
    (ht : T ∈ M.carrier) (hn : ¬ NoBlockers (M.extend _ hG).carrier (ran U)) :
    ∃ p ∈ G, ∃ (σ τ : P.Name) (a : ZFSet.{u}), ∀ H, ∀ hh : IsGeneric P H, p ∈ H →
      Obstruction (M.extend _ hh).carrier T (genericSet P H) (aleph1In M.carrier)
        (σ.eval hh) (τ.eval hh) a := by
  unfold NoBlockers at hn
  simp only [not_forall] at hn
  obtain ⟨D, hd, hD, a, ha, hb, hnb⟩ := hn
  have he : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have ha' := trans (sepA_mem (N := M.carrier)) (show a ∈ sepA M.carrier by rwa [← sepA_eq he])
  obtain ⟨σ, hσ⟩ := (Name.mem_extension_iff hG).mp h.1
  obtain ⟨τ, hτ⟩ := (Name.mem_extension_iff hG).mp hd
  have ho := P.on_cone (Name.env [P.checkName ht, P.genericName, P.checkName aleph1In_mem,
    σ, τ, P.checkName ha']) _ uniform_obstruction hG
  simp only [forcing_simps] at ho
  obtain ⟨p, hp, h'⟩ := ho (by rw [hσ, hτ]; exact ⟨h, hD, ha, hb, hnb⟩)
  exact ⟨p, hp, σ, τ, a, h'⟩

end TopologyByExample.Forcing.FreeQSet
