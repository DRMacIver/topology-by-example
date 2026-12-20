/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.Tail

/-!
# Two consecutive stages of the Laver iteration

Keep track of the two restricted filters and the generic Laver
filter extracted from the successor. We compare the successor
extension to the iterated extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverAgreement

open TransitiveModel


/-- A stage of the Laver iteration and a generic for the full iteration. -/
structure Stage where
  /-- Ground model. -/
  M : CTM.{u}
  /-- Index of the coordinate. -/
  α : ZFSet.{u}
  /-- The index lies below the length of the iteration. -/
  hα : α ∈ aleph2In M.carrier
  /-- Full generic filter. -/
  G : Set ZFSet.{u}
  /-- Genericity over the original model. -/
  hG : IsGeneric (laverIterPoset M) G

namespace Stage

variable (s : Stage.{u})

/-- The successor stage still lies below the length of the iteration. -/
theorem succ_lt : insert s.α s.α ∈ aleph2In s.M.carrier :=
  isLimitOrdinal_aleph2In.2.2 _ s.hα

/-- The index as an allowed initial segment length. -/
theorem lo : s.α ∈ insert (aleph2In s.M.carrier) (aleph2In s.M.carrier) :=
  ZFSet.mem_insert_of_mem _ s.hα

/-- The successor index as an allowed initial segment length. -/
theorem hi : insert s.α s.α ∈ insert (aleph2In s.M.carrier) (aleph2In s.M.carrier) :=
  ZFSet.mem_insert_of_mem _ s.succ_lt

/-- The initial forcing before the chosen coordinate. -/
abbrev pre := csIterPoset s.M (laverIterSpec s.M) s.lo

/-- The initial forcing including the chosen coordinate. -/
abbrev post := csIterPoset s.M (laverIterSpec s.M) s.hi

/-- Name data representing the coordinate forcing. -/
abbrev Q := csIterStageQ s.M (laverIterSpec s.M) s.hα

/-- Generic filter up to the coordinate. -/
abbrev K := laverStageGeneric s.M s.lo s.G

/-- Generic filter through the coordinate. -/
abbrev J := laverStageGeneric s.M s.hi s.G

/-- Generic for the Laver forcing at the chosen coordinate. -/
abbrev H := stageLaverFilter s.M s.hα s.hG

/-- Genericity up to the coordinate. -/
theorem hK : IsGeneric s.pre s.K := laverStageGeneric_isGeneric s.M s.lo s.hG

/-- Genericity through the coordinate. -/
theorem hJ : IsGeneric s.post s.J := laverStageGeneric_isGeneric s.M s.hi s.hG

/-- Model immediately before the coordinate forcing. -/
abbrev before := s.M.extend s.pre s.hK

/-- Model at the successor stage. -/
abbrev after := s.M.extend s.post s.hJ

/-- Genericity for the coordinate forcing over the preceding model. -/
theorem hH : IsGeneric (laverPoset s.before.carrier) s.H :=
  stageLaverFilter_isGeneric s.M s.hα s.hG

/-- One Laver extension of the preceding model. -/
abbrev step := s.before.extend (laverPoset s.before.carrier) s.hH

/-- The full extension. -/
abbrev finalModel := s.M.extend (laverIterPoset s.M) s.hG

/-- The coordinate index belongs to the ground model. -/
theorem index_mem : s.α ∈ s.M.carrier := trans aleph2In_mem s.hα

/-- The stage indices are nested. -/
theorem lo_subset : s.α ⊆ insert s.α s.α := fun _ h ↦ ZFSet.mem_insert_of_mem _ h

/-- A condition in the initial filter also lies in the successor filter. -/
theorem K_subset_J : s.K ⊆ s.J := fun _ hp ↦
  ⟨csIterP_mono (laverIterSpec s.M) s.index_mem (trans aleph2In_mem s.succ_lt)
    s.lo_subset hp.1, hp.2⟩

/-- Restricting a condition from the successor filter recovers a member
of the preceding filter. -/
theorem restrict_mem {p : ZFSet.{u}} (hp : p ∈ s.J) : restrict p s.α ∈ s.K := by
  have hr : restrict p s.α ∈ s.pre.P := csIterP_restrict_mem (laverIterSpec s.M)
    (isOrdinal_aleph2In.mem s.hα) s.index_mem (trans aleph2In_mem s.succ_lt) hp.1
  have hr' := csIterP_mono (laverIterSpec s.M) s.index_mem (trans aleph2In_mem s.succ_lt)
    s.lo_subset hr
  exact ⟨hr, (s.hJ.upward hp hr' (csIter_le_restrict_self (laverIterSpec s.M)
    s.lo s.hi s.lo_subset hp.1)).2⟩

/-- Each stage extension embeds by inclusion into the final model. -/
theorem stage_subset {δ : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In s.M.carrier) (aleph2In s.M.carrier)) :
    (s.M.extend (csIterPoset s.M (laverIterSpec s.M) hδ)
      (laverStageGeneric_isGeneric s.M hδ s.hG)).carrier ⊆ s.finalModel.carrier := by
  have h := (csIterInclEmbedding s.M (laverIterSpec s.M) hδ (ZFSet.mem_insert _ _)
    (csIter_subset_kappa (laverIterSpec s.M) hδ)).genericExtension_subset s.G
  rw [csIterInclEmbedding_preimage] at h
  exact h

end Stage

end TopologyByExample.Forcing.LaverAgreement
