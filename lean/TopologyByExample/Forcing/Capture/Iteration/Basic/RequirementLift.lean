/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Formula
public import TopologyByExample.Forcing.Boolean.ChangeGround.GroundPoint

/-!
# Comparing the same requirement over two grounds

For a requirement on fixed names, it suffices to compare its truth
between the two extensions by each filter generic over the larger
ground. When these truth values agree, the two forcing predicates
coincide at every condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M N : CTM.{u}} {p a b c d : ZFSet.{u}}

/-- The name test is preserved on lifting an order. -/
theorem Name.lift {P : ForcingPoset V} (ha : Name P a) (h : V ⊆ W) : Name (P.lift h) a :=
  ⟨h ha.mem, ha.isName⟩

/-- Regard a verified name code as an argument to the Boolean operations. -/
def Name.typed {P : ForcingPoset V} (ha : Name P a) : P.Name := ⟨a, ha.mem, ha.isName⟩

namespace Requirement

variable {P : ForcingPoset M.carrier} (R : Requirement.{u}) (h : M.carrier ⊆ N.carrier)
  (ha : Name P a) (hb : Name P b) (hc : Name P c) (hd : Name P d) (hp : p ∈ P.P)
include ha hb hc hd hp

/-- Test the old requirement using filters generic over the larger model. -/
theorem forced_iff_lift_generic :
    R.Forced M.carrier P.P P.le p a b c d ↔
      ∀ G, ∀ hg : IsGeneric (P.lift h) G, p ∈ G →
        R.test (M.extend _ hg.of_lift).carrier (val G a) (val G b) (val G c) (val G d) := by
  rw [R.forced_iff ha hb hc hd hp]
  exact ForcingPoset.forall_generic_lift_iff h hp
    (fun | 0 => ha.typed | 1 => hb.typed | 2 => hc.typed | _ => hd.typed) R.uniform

/-- Absoluteness on the paired extensions suffices for the same forcing test. -/
theorem forced_lift_iff
    (e : ∀ G, ∀ hg : IsGeneric (P.lift h) G, p ∈ G →
      (R.test (N.extend _ hg).carrier (val G a) (val G b) (val G c) (val G d) ↔
        R.test (M.extend _ hg.of_lift).carrier (val G a) (val G b) (val G c) (val G d))) :
    R.Forced N.carrier P.P P.le p a b c d ↔ R.Forced M.carrier P.P P.le p a b c d := by
  refine Iff.trans (R.forced_iff (ha.lift h) (hb.lift h) (hc.lift h) (hd.lift h) hp) ?_
  rw [R.forced_iff_lift_generic h ha hb hc hd hp]
  exact forall₂_congr fun G hg ↦ imp_congr_right (e G hg)

end Requirement

end TopologyByExample.Forcing.CaptureIteration
