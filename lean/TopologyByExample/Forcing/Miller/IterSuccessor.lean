/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Succ
public import TopologyByExample.Forcing.Miller.ReflectStage

/-!
# Single Miller extensions within a countable support iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable (M : CTM.{u})

/-- An arbitrary successor extension splits as a single Miller extension
of the preceding model. -/
theorem millerIter_succ_split {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hs : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {J : Set ZFSet.{u}} (hJ : IsGeneric (csIterPoset M (millerIterSpec M) hs) J) :
    let hK := csIter_generic_restrict (millerIterSpec M) (ZFSet.mem_insert_of_mem _ hα)
      hs (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hJ
    let N := M.extend _ hK
    ∃ H, ∃ hH : IsGeneric (millerPoset N.carrier) H,
      (M.extend _ hJ).carrier = (N.extend _ hH).carrier := by
  let s : CSIterSucc.Stage := ⟨M, _, millerIterSpec M, α, hα, hs, J, hJ⟩
  obtain ⟨H, hH, he, _⟩ := s.split s.hK rfl (millerIterStageQ_eval M hα s.hK)
  exact ⟨H, hH, he⟩

/-- A Miller real at any given coordinate in the final extension, together
with the filter that realizes it and all active tree names at that coordinate. -/
theorem millerIter_stage {G : Set ZFSet.{u}} (hG : IsGeneric (millerIterPoset M) G)
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    let N := millerReflectStage M hG hα
    let K := {p | p ∈ (csIterPoset M (millerIterSpec M)
      (ZFSet.mem_insert_of_mem _ hα)).P ∧ p ∈ G}
    ∃ H, ∃ hH : IsGeneric (millerPoset N.carrier) H,
      (N.extend _ hH).carrier ⊆ (M.extend _ hG).carrier ∧
      ∀ p ∈ G, α ∈ dom p → val K (apply p α) ∈ H := by
  let S := millerIterSpec M
  have hs := isLimitOrdinal_aleph2In.2.2 _ hα
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hs
  have lo := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have he := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hsub := isOrdinal_aleph2In.isTransitive _ hs
  have hJ := csIter_generic_restrict S hi he hsub hG
  have hK := csIter_generic_restrict S lo he (isOrdinal_aleph2In.isTransitive _ hα) hG
  let s : CSIterSucc.Stage := ⟨M, _, S, α, hα, hi, _, hJ⟩
  have hk : s.K = {p | p ∈ s.pre.P ∧ p ∈ G} := by
    refine Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
    exact csIterP_mono S s.index_mem (csIter_mem_M S hi) s.lo_subset h.1
  obtain ⟨H, hH, hafter, hcoord⟩ := s.split hK hk (millerIterStageQ_eval M hα hK)
  refine ⟨H, hH, hafter ▸ MillerReflect.stage_subset M hG hs, fun p hp ha ↦ ?_⟩
  have hr := csIter_le_restrict_self S hi he hsub (hG.subset hp)
  have hpJ : restrict p (insert α α) ∈ s.J :=
    ⟨(csIter_le_restrict S hi he hr).mem_left, hG.upward hp hr.mem_right hr⟩
  have ha' : α ∈ dom (restrict p (insert α α)) := by
    rw [dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨ha, ZFSet.mem_insert _ _⟩
  have h := hcoord _ hpJ ha'
  rwa [apply_restrict ((mem_csIterP S he).mp (hG.subset hp)).2.1 ha (ZFSet.mem_insert _ _)] at h

end TopologyByExample.Forcing
