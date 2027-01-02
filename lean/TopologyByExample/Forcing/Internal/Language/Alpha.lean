/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Alpha
public import TopologyByExample.Forcing.Internal.Language.Operations
public import TopologyByExample.Forcing.Logic.Alpha

/-!
# Amalgamation of sequences on a transitive model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Language

open TransitiveModel ZFFormula
open scoped MembershipModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

open MembershipModel.Topology

variable {w x y n X Y A B τ U V g f D : Obj M}

theorem convergingSet : ConvergingSet (view M) (omega M) τ x D ↔
    Internal.ConvergingSet M τ.val x.val D.val :=
  and_congr countable (and_congr (not_congr finite)
    (all_mem fun _ _ ↦ imp_congr mem finiteDifference))

theorem amalgamates {P : Obj M → Obj M → Prop} {Q : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ U V, P U V ↔ Q U.val V.val) :
    Amalgamates (view M) (omega M) P X τ ↔ Internal.Amalgamates M Q X.val τ.val :=
  all_mem fun _ _ ↦ all_subsets (X := omega M) fun _ hf ↦
    imp_congr (all_mem fun _ hn ↦ (at_iff hf hn).trans convergingSet)
      (ex_sub fun _ _ ↦ and_congr
        (all_mem fun _ _ ↦ ex_mem fun _ hn ↦ (at_iff hf hn).trans mem)
        (and_congr convergingSet (all_mem fun _ hn ↦ (at_iff hf hn).trans (h _ _))))

theorem alphaOne : AlphaOne (view M) (omega M) X τ ↔ Internal.AlphaOne M X.val τ.val :=
  amalgamates fun _ _ ↦ finiteDifference

theorem alphaTwo : AlphaTwo (view M) (omega M) X τ ↔ Internal.AlphaTwo M X.val τ.val :=
  amalgamates fun _ _ ↦ not_congr finiteIntersection

theorem al_iff : Al (view M) ↔ Internal.Al M :=
  exists_naturals.trans (spaces fun _ _ _ ↦ imp_congr alphaTwo alphaOne)

end TopologyByExample.Forcing.Language
