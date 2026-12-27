/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.EarlierExtension
public import TopologyByExample.Forcing.Capture.Iteration.Basic.RowTransfer
public import TopologyByExample.Forcing.Boolean.Reading.EnumerationLift

/-!
# Comparing two presentations of the same ccc prefix

The smaller model is the one in which a new row is chosen. The larger
one is the full preparation, with the entire iteration in view. Equality
of the prefix orders after lifting gives a common filter, a comparison
of the resulting extensions, and unchanged tables of names and rows of
comparisons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureIteration

variable {M N : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcingPoset N.carrier}
  {G : Set ZFSet.{u}} {D I T : ZFSet.{u}} {W : P.Name} {wide : Bool}

/-- A ccc order used unchanged after a closed enlargement of the ground. -/
structure Comparison (P : ForcingPoset M.carrier) (Q : ForcingPoset N.carrier) : Prop where
  over : ClosedOver M N
  eq : Q = P.lift over.fixed.sub
  ccc : HasCCC N.carrier Q

namespace Comparison

variable (c : Comparison P Q)
include c

/-- The earlier model already sees the chain condition. -/
theorem earlier_ccc : HasCCC M.carrier P := by
  obtain ⟨h, rfl, hc⟩ := c
  exact down_ccc h.fixed hc

/-- The same filter is generic for the earlier presentation. -/
theorem ground (hg : IsGeneric Q G) : IsGeneric P G := by
  obtain ⟨_, rfl, -⟩ := c
  exact hg.of_lift

/-- In the two extensions the countable data and the old ccc orders agree. -/
theorem accurate (hg : IsGeneric Q G) :
    Accurate (M.extend P (c.ground hg)).carrier (N.extend Q hg).carrier :=
  (c.over.after_eq c.eq c.ccc hg).choose_spec

/-- Reuse a name of the smaller order unchanged in the larger model. -/
def name (σ : P.Name) : Q.Name :=
  ⟨σ.code, c.over.fixed.sub σ.mem, by rw [c.eq]; exact σ.isName⟩

@[forcing_simps]
theorem eval_name (σ : P.Name) (hg : IsGeneric Q G) :
    (c.name σ).eval hg = σ.eval (c.ground hg) := rfl

/-- Preserve a table enumerating names for the members of small sets. -/
theorem enumeration (t : P.NameTable D I T W.row) (hs : W.SmallRows D) :
    Q.NameTable D I T (c.name W).row := by
  obtain ⟨h, rfl, hc⟩ := c
  exact t.lift_rows hc (h.fixed.old _ (prod_mem P.P_mem omega_mem)) hs

/-- Preserve the comparison relation on an arbitrary old table of names. -/
theorem row_eq (hn : ∀ ⦃e⦄, e ∈ entries M.carrier wide → Name P (apply T e)) :
    row N.carrier Q.P Q.le T wide = row M.carrier P.P P.le T wide := by
  rw [c.eq]
  exact row_lift c.over.fixed.sub c.over.fixed.aleph1 hn

end Comparison

end TopologyByExample.Forcing.CaptureWide
