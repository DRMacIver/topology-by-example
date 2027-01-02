/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FanCompact
public import TopologyByExample.Forcing.Logic.FanCorson
public import TopologyByExample.Forcing.Logic.FanNormal
public import TopologyByExample.Forcing.Logic.FanRefinement
public import TopologyByExample.Forcing.Logic.Laws
public import TopologyByExample.Forcing.Logic.Zermelo

/-!
# Hp implies multiple choice in a weak background

Use the punctured fan as a subspace. The literal refinement property
there produces a finite nonempty selection from each branch. Even
Infinity is supplied by the hypothesis Hp itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem Hp.multipleChoice (h : Hp M) : MultipleChoice M := by
  obtain ⟨w, hw, hp⟩ := h
  refine ⟨w, hw, fun A ha => ?_⟩
  have hered := hp _ _ (Fan.topology hw A) (Fan.compact hw A)
    (Fan.hausdorff hw A) (Fan.completelyNormal hw A) (Fan.corson hw A)
  obtain ⟨_, ht, k⟩ := hered _ (Fan.total_sub A)
  exact Fan.multiple hw ht ha k

derive_law Hp.multipleChoice

open AxiomSystem

theorem Hp.implies_multipleChoice :
    Provable zermeloWithoutFoundation.theory (Hp.formula.imp MultipleChoice.formula) :=
  Hp.multipleChoice.proof.over zermeloWithoutFoundation

end Topology

end TopologyByExample.Forcing.MembershipModel
