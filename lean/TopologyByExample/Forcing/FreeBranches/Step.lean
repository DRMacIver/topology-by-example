/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Requirement
import TopologyByExample.Forcing.FreeBranches.TwoStep
import TopologyByExample.Forcing.FreeBranches.Common
import TopologyByExample.Forcing.FreeBranches.Formula
import TopologyByExample.Forcing.FreeBranches.Pic
import TopologyByExample.Forcing.FreeBranches.Successor
import TopologyByExample.Forcing.Iteration.NamedPoset
import TopologyByExample.Forcing.ProperIteration.AddTop
import TopologyByExample.Forcing.ProperIteration.TwoStep
import TopologyByExample.Forcing.ProperTreeAxiom.TwoStep

/-!
# Adding free sets for all old thin relations under CH

First force the common thin relation by countable approximations.
CH is preserved, so the forcing for that relation has a copy on
the first uncountable ordinal and supplies the second step. The
combination satisfies the proper isomorphism condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel ProperIteration FarRelationRows.Joint ProperPreservation

variable {M : CTM.{u}} {I D e r : ZFSet.{u}}

/-- Choose a name for one order freeing the whole old family. -/
private theorem second (hC : CHIn M.carrier) (hI : I ∈ M.carrier) (hD : D ∈ M.carrier)
    (he : e ∈ M.carrier) (hr : r ∈ M.carrier) (ha : Admissible M.carrier e r)
    (hd : Indexed (· ∈ ·) (aleph1In M.carrier)
      (finSubsetsIn M.carrier (aleph1In M.carrier)) D I)
    (ht : ∀ S ∈ D, FreePoset.Thin M.carrier S) :
    ∃ Q : ForcedPosetData M (prep hI), ∀ G (hg : IsGeneric (prep hI) G),
      IsPicIn (M.extend _ hg).carrier (Q.eval hg) ∧
      HasTests (M.extend _ hg).carrier (Q.eval hg) e r ∧ ∀ S ∈ D,
        ∀ H (hh : IsGeneric (Q.eval hg) H), ∃ A ∈ ((M.extend _ hg).extend _ hh).carrier,
          A ⊆ aleph1In M.carrier ∧ IsCofinalAleph1In M.carrier A ∧
            ∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ S := by
  obtain ⟨φ, hφ⟩ := exists_family_formula.{u}
  have hp : PureFormula.{u} (fun T ρ ↦ Realize T φ ρ) := ⟨_, fun _ _ _ _ ↦ Iff.rfl⟩
  let P := prep hI
  let c := envCons D (envCons e fun _ ↦ r)
  have hc (i : ℕ) : c i ∈ M.carrier := by
    rcases i with _ | _ | i <;> [exact hD; exact he; exact hr]
  obtain ⟨Q, -, -, hQ⟩ := exists_forcedPoset hp P (c := fun i ↦ check P.one (c i))
    (fun i ↦ check_mem P.one_mem (hc i)) (fun _ ↦ isName_check P.one_mem_P _) fun G hg ↦ by
      have hc := countablyClosed_preserves_chIn M _ (closed hI) hg hC
      have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension _ hg.one_mem
      obtain ⟨U, hu, hemb⟩ := common_relation hg hd ht
      obtain ⟨Q, ho, hp, ht', h⟩ := successor (M.extend _ hg) hc (hsub he) (hsub hr)
        (ha.mono hsub) hu hemb
      refine ⟨Q, ho, ?_⟩
      simp only [Function.comp_def, val_check hg.one_mem]
      exact (hφ _ _ ho D (hsub hD) e (hsub he) r (hsub hr)).mpr ⟨hp, ht', h⟩
  refine ⟨Q, fun G hg ↦ ?_⟩
  obtain ⟨ho, h⟩ := hQ G hg
  simp only [Function.comp_def, val_check (show P.one ∈ G from hg.one_mem)] at h
  have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension _ hg.one_mem
  have hh := (hφ _ _ ho D (hsub hD) e (hsub he) r (hsub hr)).mp h
  unfold IsCofinalAleph1In at hh
  rw [countablyClosed_aleph1In_eq M _ (closed hI) hg] at hh
  exact hh

/-- Under CH a single order with the proper isomorphism condition adds
a cofinal free set for each thin relation in the ground model. -/
theorem step : HasStep.{u} := by
  intro N hC e he r hr ha
  obtain ⟨D, hD, ht⟩ := exists_relations N.carrier
  obtain ⟨I, hI, hs, hd⟩ := indices hD fun S hS ↦ ((ht S).mp hS).lt
  obtain ⟨Q, hQ⟩ := second (M := N) hC hI hD he hr ha hd fun S ↦ (ht S).mp
  let P := prep hI
  have hpic : IsPicIn N.carrier (twoStepPoset N P Q) :=
    twoStep_isPicIn rfl (pic hI hs) fun G hg ↦ (hQ G hg).1
  have hloc := localTests_twoStepPoset (Q := Q) (closed hI) (fun G hg ↦ (hQ G hg).2.1) he hr
  have he : ∅ ∉ (twoStepPoset N P Q).P := fun h ↦ by
    obtain ⟨x, -, y, -, h⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset (show ∅ ∈ twoStepP N P Q from h))
    exact pair_ne_empty _ _ h.symm
  refine ⟨addTop _ he, rfl, isPicIn_addTop hpic, hloc.addTop he, fun S _ hS H hH ↦ ?_⟩
  obtain ⟨H', hH', he⟩ := exists_generic_of_addTop hH
  obtain ⟨hg, hk⟩ := twoStep_generic_split N P Q hH'
  rw [he, ← extend_twoStep_eq hH' hg hk]
  exact (hQ _ hg).2.2 S ((ht _).mpr hS) _ hk

end TopologyByExample.Forcing.FreeBranches
