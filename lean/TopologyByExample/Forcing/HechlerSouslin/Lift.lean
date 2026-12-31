/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Stages
public import TopologyByExample.Forcing.QSetIteration.Lift
import TopologyByExample.Forcing.CoherentTree.Iteration

/-!
# Commuting admissible iterations with a Souslin tree

At each stage the product of the iterand with the tree is ccc. In the reverse
order the iterand therefore keeps the chain condition. The lifted iteration
uses every stage of the original one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.HechlerSouslin

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {S : ZFSet.{u}}

/-- At each stage the order is either admissible or σ-centred. -/
def Stages (B : Book M) (S : ZFSet.{u}) : Prop :=
  ∀ α, ∀ hα : α ∈ aleph2In M.carrier, B.Good α →
    FSBook.Always M B.mem B.func Adm S (apply B.f α) hα ∨
      CentredStage B.mem B.func (apply B.f α) hα

variable (hS : S ∈ M.carrier) (ht : IsBinarySouslinTreeIn M.carrier S)

local notation "T" => souslinTreePoset S hS ht

/-- The same names define an iteration in the branch extension, with all stages active. -/
theorem Stages.exists_lift (h : Stages B S) (hg : ∀ α ∈ aleph2In M.carrier, B.Good α)
    {b : Set ZFSet.{u}} (hb : IsGeneric T b) :
    ∃ C : Book (M.extend _ hb), B.IsLift hb C ∧
      ∀ α ∈ aleph2In (M.extend _ hb).carrier, C.Good α := by
  have step (α) (hα : α ∈ aleph2In M.carrier) K
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) b (hb : IsGeneric ((T).after hK) b) :
      Book.IsCccOrder ((M.extend _ hK).extend _ hb).carrier (aleph1In M.carrier) (B.rel hα K) := by
    have hp : HasCCC M.carrier (prodPoset (B.poset (B.index_lt hα)) T) :=
      stage_prod_hasCCC B.mem B.func h α (B.index_lt hα)
    have hc := lift_hasCCC_of_prod (hasCCC_of_prod hp) hp hK
    let Q := (fsFrame M.carrier).stagePoset B.mem B.func (B.index_lt hα)
      (B.name_mem hα) (hg α hα) hK
    have hp' := prodAt B.mem B.func hα (h α hα (hg α hα)) hp K hK Q rfl rfl
    have hthin := thinIn_of_prod_hasCCC hc hp' hb
    have hq := (B.good_iff hα).mp (hg α hα) K hK
    exact ⟨hq.refl, hq.top, hq.trans, hthin⟩
  obtain ⟨C, hl⟩ := Book.exists_lift hg (souslinTreePoset_hasCCC S hS ht) step hb
  refine ⟨C, hl, fun α hα ↦ (C.good_iff hα).mpr fun K hK ↦ ?_⟩
  obtain ⟨hK', hb', he, hr⟩ := hl.stage hα hK
  rw [he, hr, hl.one]
  exact step α _ K hK' _ hb'

end TopologyByExample.Forcing.HechlerSouslin
