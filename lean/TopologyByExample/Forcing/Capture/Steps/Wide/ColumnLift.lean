/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.ColumnGuides
public import TopologyByExample.Forcing.Capture.Steps.Wide.OrdersLift
public import TopologyByExample.Forcing.Capture.Steps.Wide.RowLink

/-!
# Signed rows in a larger preparation

The family of tests is unchanged. The underlying guides, their levels
and the sign schedules may all be carried over without new choices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel


open CapturePatterns CaptureIteration CaptureStart CaptureTraces CaptureFrame

variable {M V L : CTM.{u}} {W i : ZFSet.{u}} {c : ColumnSetup M}

/-- Pass the signed witnesses to the extension of the larger preparation. -/
theorem ColumnGuides.lift (g : ColumnGuides c V (aleph1In V.carrier) i W)
    (a : Accurate V.carrier L.carrier) (h : Prefix M V c.X c.S) (hi : i ∈ M.carrier) :
    ColumnGuides c L (aleph1In L.carrier) i W := by
  have k := a.toFixedCounts
  rw [k.aleph1]
  have e := k.tests_eq h.base h.sections
  cases g with
  | fan F rows nodes signs =>
    obtain ⟨J, hj, r, f⟩ := rows.fan_system (FixedCounts.refl _) k h.base h.sections nodes
    refine .fan J r f ?_
    intro t ht
    rw [hj _ ht, e]
    obtain ⟨R, hr, hf, hs⟩ := signs _ ht
    exact ⟨R, k.sub hr, hf, hs⟩
  | tree H rows p signs =>
    refine .tree (H.lift a) (rows.tree_lift H k) (p.lift_tests k h.base h.sections) ?_
    intro η hη
    rw [e]
    obtain ⟨R, hr, he, hs⟩ := signs _ hη
    exact ⟨R, k.sub hr, he, hs⟩
  | cone D p signs =>
    refine .cone (D.lift k) (p.lift (FixedCounts.refl _) k h.sub (h.sub.trans k.sub)) ?_
    intro η hη
    rw [e]
    have hj := apply_mem (h.sub c.spec.rows) (pair_mem (h.sub hi)
      (apply_mem (h.sub c.spec.vertices) (trans aleph1In_mem hη)))
    exact (signs η hη).mono k.sub hj


/-- The actual row of the signed iteration is presented by a single
name whose values come with the required signed guides. -/
theorem ColumnSetup.link {j f : ZFSet.{u}} {G : Set ZFSet.{u}}
    {hj : j ∈ aleph2In M.carrier} {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
    (t : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M)
      c.input c.X f)
    (hi : i ∈ j) (J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i)) :
    ∃ W : J.prev.poset.Name, ∃ D, Plan.GuideLink J W D ∧
      ∀ L, ∀ hh : IsGeneric J.prev.poset L,
        ColumnGuides c ((M.extend _ hg).extend _ hh) (aleph1In (M.extend _ hg).carrier)
          i (W.eval hh) := by
  have s := column_service c.spec c.base c.numbering
  obtain ⟨W, D, hl, hw⟩ := s.linkAt c.initial c.fresh c.calendar.mem (hj := hj) t hi J
  refine ⟨W, D, hl, fun L hh ↦ ?_⟩
  obtain ⟨V, a, h, hm, Y, _, ha⟩ := hw L hh
  have hi' := trans (trans aleph2In_mem hj) hi
  have hc := (t.localizing.preserved i J.prev ((isOrdinal_aleph2In.mem hj).isTransitive _ hi)).ccc
  rw [← ccc_aleph1In_eq _ _ hc hh]
  exact (ColumnGuides.of_test c h hi' hm ha).lift a h hi'

end TopologyByExample.Forcing.CaptureWide
