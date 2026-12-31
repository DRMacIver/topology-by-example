/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Coding
public import TopologyByExample.Forcing.FilledTowers.Order
public import TopologyByExample.Forcing.QSetIteration.Bookkeeping
import TopologyByExample.Forcing.FilledTowers.NiceBook

/-!
# Tower forcings and all nice relations

Over a model of GCH there is a finite support iteration of length `ω₂` which uses tower forcings at
the stages which are not successors and nice relations at the successor stages. Every name which is
forced to be nice at all late stages is used.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel

/-- There is an iteration with tower forcings at the stages which are not successors and nice
relations at the successor stages, which returns to every name of a nice relation. -/
theorem exists_nice_book (M : CTM.{u}) (hGCH : GCHIn M.carrier) {d : EscapeData.{u}}
    {Fn I : ZFSet.{u}} (s : Prop) (hl : ∀ x ∈ niceParams d Fn I, x ∈ M.carrier) :
    ∃ (D : Code.{u}) (B : Book M), D.T = limitStages M.carrier ∧ D.Ok M.carrier ∧
      D.Full M.carrier ∧ IsTower D B ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T → B.Good β → ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Nice d Fn I s (M.extend _ hK).carrier (B.rel hβ K)) ∧ B.Returns d Fn I s := by
  obtain ⟨D, hDT, ok, hF⟩ := exists_code (gchIn_implies_chIn hGCH) limitStages_mem
    limitStages_subset (fun _ ↦ exists_limitStage_above) fun _ ↦ exists_prev
  obtain ⟨B, ht, hB, hr⟩ := exists_active_book hGCH ok hDT (isRule_nice s hl)
  exact ⟨D, B, hDT, ok, hF, ht, fun β hβ hn hg ↦ (hB β hβ hn hg).choose_spec.2, hr⟩

end TopologyByExample.Forcing.MixedTower
