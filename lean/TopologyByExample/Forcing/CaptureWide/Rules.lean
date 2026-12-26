/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWide.BookReading
public import TopologyByExample.Forcing.CaptureWide.CalendarRules
public import TopologyByExample.Forcing.CaptureWide.Service

/-!
# From guide selection to the calendar recursion

All rows chosen in the intermediate preparations are subsets of a
single ground set of triples. The recursion may take any row passing
the test, since a presentation using a guide table can be recovered
whenever needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns CaptureIteration

/-- A single bound on all comparison rows used in this recursion. -/
abbrev rows (M : CTM.{u}) := comparisonSpace M.carrier (aleph2In M.carrier) true

namespace Service

variable {M : CTM.{u}} {A : Requirement.{u}} {R : FanTask.{u}}
  {X S Z d i f : ZFSet.{u}} {G : Set ZFSet.{u}}
  (s : Service M X S Z A R) (hc : CHIn M.carrier) (hd : d ∈ M.carrier)
  {hi : i ∈ aleph2In M.carrier} {hg : IsGeneric (prep (trans aleph2In_mem hi) true) G}
  (t : LocalizedSequence hg (isOrdinal_aleph2In.mem hi) (step A) (rows M)
    (parameters (domain M.carrier) d Z) X f)

include s hc hd

/-- The two obligations at the actual cut where the test is evaluated. -/
theorem atCut :
    let V := (M.extend _ hg).carrier
    let g := genericSet (prep (trans aleph2In_mem hi) true) G
    let z := parameters (domain M.carrier) d Z
    let P := t.iter.poset
    let r := slot P (domain M.carrier) d i g
    (∃ y ∈ V, y ⊆ rows M ∧ (step A).test V y z f g) ∧
      ∀ y ∈ V, y ⊆ rows M → (step A).test V y z f g →
        VerifiedRow t.iter X y ∧ FanStage P i y r R ∧ Discharges P i y r (marker M.carrier) := by
  have h := fixed_closed (chain_prep (trans aleph2In_mem hi)) hg
  let I := t.iter
  let g := genericSet (prep (trans aleph2In_mem hi) true) G
  have hg' : g ∈ (M.extend _ hg).carrier := genericSet_mem_genericExtension _ hg.toIsFilter
  have ht := h.sub domain.mem
  have hd' := h.sub hd
  have hr : Name I.poset (slot I.poset (domain M.carrier) d i g) :=
    ⟨slot_mem _ ht hd' I.mem hg', slot_isName _ _ _ _ _⟩
  have he (y) := step_iff A (y := y) I (dom_eq_of_isFunc t.fn) rfl rfl ht hd'
    (h.sub s.parameter) hg'
  constructor
  · obtain ⟨y, hy, hu, hp⟩ := s.chooseRow h hc hi t.localizing hr
    have hs := triples_subset (C := widePlan hg (isOrdinal_aleph2In.mem hi)) (j := i)
      h aleph2In_mem (isOrdinal_aleph2In.isTransitive _ hi)
    exact ⟨_, hy, fun _ h ↦ hs (hu h), (he y).mpr hp⟩
  intro y hy hs hy'
  have hp := (he y).mp hy'
  have ht' := (mem_powersetIn (h.sub (comparisonSpace_mem aleph2In_mem true))).mpr ⟨hy, hs⟩
  exact ⟨s.verify h hc hi t.localizing hr t.fn hy ht' hp, s.serve h hc hi t.localizing hr hp⟩

/-- A local guide selection works over any ground calendar. -/
theorem rules : CalendarRules M (step A) (rows M) (parameters (domain M.carrier) d Z) X d R where
  exists_row _ hi _ _ _ t := (s.atCut hc hd (hi := hi) t).1
  verify _ hi _ _ _ t y hy hs he := ((s.atCut hc hd (hi := hi) t).2 y hy hs he).1
  serve _ hi _ _ _ _ t y hy hs he := ((s.atCut hc hd (hi := hi) t).2 y hy hs he).2

end Service

end TopologyByExample.Forcing.CaptureWide
