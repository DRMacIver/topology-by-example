/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Model
public import TopologyByExample.Forcing.ProperIteration.Stages
public import TopologyByExample.Forcing.JointProfiles.TowerIteration

/-!
# The Mathias iteration keeps towers

A tower of length `ω₁` without infinite pseudointersection in an intermediate model of the Mathias
iteration has no infinite pseudointersection in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {T : ZFSet.{u}}

/-- Every countable set of members of a tower of length `ω₁` has a pseudointersection in it. -/
theorem IsTowerOn.countablyDirected {V : Set ZFSet.{u}} [TransitiveModel V]
    (h : IsTowerOn (aleph1In V) T) (hT : T ∈ V) : CountablyDirected V (ran T) := by
  refine ⟨ran_mem hT, fun C hC hCT hc ↦ ?_⟩
  obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hC aleph1In_mem
    (R := fun x ξ ↦ ZFSet.pair ξ x ∈ T)
    (Delta0Pred.pair_mem_const trans nonempty hT 1 0).toDefinable fun x hx ↦ by
      obtain ⟨ξ, hξ⟩ := mem_ran.mp (hCT hx)
      exact ⟨ξ, (h.mem _ _ hξ).1, hξ⟩
  have hgi := isFunction_of_isFunc hgf
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hg) (fun ξ hξ ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hξ
    exact (ZFSet.pair_mem_prod.mp (hgf.1 hx)).2)
    (hasInjectionIn_trans (ran_mem hg) hC omega_mem (hasInjectionIn_ran_of_func hC hg hgf) hc)
  obtain ⟨y, hy⟩ := h.total β hβ
  refine ⟨y, mem_ran.mpr ⟨β, hy⟩, fun x hx ↦ ?_⟩
  have hp := pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hx)
  exact h.anti _ _ _ _ (hgs _ _ hp) hy (.inl (hb _ (mem_ran.mpr ⟨x, hp⟩)))

/-- A Mathias real keeps free towers free. -/
theorem freeIn_mathias {M : CTM.{u}} {H : Set ZFSet.{u}}
    (hH : IsGeneric (mathiasPoset M.carrier) H) (hT : T ∈ M.carrier)
    (h : IsTowerOn (aleph1In M.carrier) T) (hf : FreeIn M.carrier T) :
    FreeIn (M.extend _ hH).carrier T :=
  freeIn_iff.mpr (Mathias.noPseudointersection hH (h.countablyDirected hT) (freeIn_iff.mp hf))

/-- **The Mathias iteration keeps towers.** A free tower of an intermediate model stays free. -/
theorem freeIn_mathiasIter {M : CTM.{u}} {G : Set ZFSet.{u}}
    (hG : IsGeneric (mathiasIterPoset M) G) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hT : T ∈ (Mathias.stage M hG hα).carrier)
    (h : IsTowerOn (aleph1In (Mathias.stage M hG hα).carrier) T)
    (hf : FreeIn (Mathias.stage M hG hα).carrier T) : FreeIn (M.extend _ hG).carrier T := by
  let S := mathiasIterSpec M
  have hs := isLimitOrdinal_aleph2In.2.2 _ hα
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hs
  have hJ := Mathias.stage_isGeneric M hG hi
  have hK := Mathias.stage_isGeneric M hG (ZFSet.mem_insert_of_mem _ hα)
  -- The next model adds one Mathias real.
  let s : CSIterSucc.Stage := ⟨M, _, S, α, hα, hi, _, hJ⟩
  have hk : s.K = {p | p ∈ s.pre.P ∧ p ∈ G} := by
    refine Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
    exact csIterP_mono S s.index_mem (csIter_mem_M S hi) s.lo_subset h.1
  obtain ⟨H, hH, he, -⟩ := s.split hK hk (mathiasIterStageQ_eval M hα hK)
  have he : (M.extend _ hJ).carrier = ((Mathias.stage M hG hα).extend _ hH).carrier := he
  have hprop := csIter_isProper_of_shelahIH S (ZFSet.mem_insert_of_mem _ hα)
    (csIter_shelah_extension S (mathiasIterSpec_allProper M) (ZFSet.mem_insert_of_mem _ hα))
  have h1 := proper_preserves_aleph1 M _ hprop hK
  refine freeIn_iterate (S := S) (mathiasIterSpec_allProper M)
    (fun γ hγ ↦ isLimitOrdinal_aleph2In.2.2 _ hγ) (fun γ hγ K hK T hT h hf ↦ ?_) hα hi
    (ZFSet.mem_insert _ _) (csIter_subset_kappa S hi) hG (T := T) ?_ (h1 ▸ h) ?_
  · rw [mathiasIterStageQ_eval M hγ hK]
    exact fun H hH ↦ freeIn_mathias hH hT h hf
  · exact he.symm.subset (subset_genericExtension _ hH.one_mem hT)
  · exact (freeIn_mathias hH hT h hf).mono he.subset

end TopologyByExample.Forcing
