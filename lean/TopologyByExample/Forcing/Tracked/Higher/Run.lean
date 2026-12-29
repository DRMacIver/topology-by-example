/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Higher.Schedule

/-!
# Hypotheses at the stages of the iteration

The ground data are fixed while the continuum and the assertion about the
clopen algebra are evaluated in the current intermediate model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel ProperIteration StageReflect FarRelationRows CompactPoints
open MillerReflect

variable {M : CTM.{u}} {A : Boundary.{u}}

/-- The iteration has small conditions, satisfies the isomorphism condition
and preserves adherence up to every proper initial segment. -/
structure Run (B : FarRelationRows.Book M) (hr : A.Ready M.carrier)
    (P : CSIterSpec M (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (full (iteration B hr P)) G) : Prop where
  pic : AllPic (iteration B hr P)
  gch : GCHIn M.carrier
  small : (full (iteration B hr P)).P ⊆ PartitionForcing.Small M.carrier
  holds : ∀ {α}, ∀ hα : α ∈ aleph2In M.carrier, A.Holds (stage hG hα).carrier

namespace Run

variable {B : FarRelationRows.Book M} {hr : A.Ready M.carrier}
  {P : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {hG : IsGeneric (full (iteration B hr P)) G} (r : Run B hr P hG)
  {α C : ZFSet.{u}}

include r

theorem stages : CHStages (iteration B hr P) :=
  r.pic.chStages (gchIn_implies_chIn r.gch)

theorem one (hα : α ∈ aleph2In M.carrier) :
    aleph1In (stage hG hα).carrier = aleph1In M.carrier :=
  (stage_facts_of_chStages r.stages r.gch r.small hα (generic_upTo hG hα)).2.2.2.2.1

theorem ch (hα : α ∈ aleph2In M.carrier) : CHIn (stage hG hα).carrier :=
  (stage_facts_of_chStages r.stages r.gch r.small hα (generic_upTo hG hα)).2.2.2.1

theorem power (hα : α ∈ aleph2In M.carrier) : PowerOneLeTwoIn (stage hG hα).carrier :=
  (stage_facts_of_chStages r.stages r.gch r.small hα (generic_upTo hG hα)).2.2.1

theorem ready (hα : α ∈ aleph2In M.carrier) : A.Ready (stage hG hα).carrier :=
  hr.mono (ground_stage hG hα) (r.one hα)

omit r in
theorem guess_mem (hα : α ∈ aleph2In M.carrier)
    (he : C = decodeRel (stage hG hα).carrier α (val (upTo (S := iteration B hr P) α G)
      (guessName B α (poset (S := iteration B hr P) hα).P))) :
    C ∈ (stage hG hα).carrier := by
  rw [he]
  exact decodeRel_mem (ground_stage hG hα (trans aleph2In_mem hα))
    ⟨_, guessName_mem B (trans aleph2In_mem hα) (ForcingPoset.P_mem _),
      code_name _ triples_mem (guessName_mem_codes B _ rfl (trans aleph2In_mem hα)), rfl⟩

end Run

end TopologyByExample.Forcing.Tracked.Boundary
