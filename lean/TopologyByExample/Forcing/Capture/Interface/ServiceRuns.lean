/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Interface.DischargeGuides
public import TopologyByExample.Forcing.Capture.Interface.PreservedGuides
public import TopologyByExample.Forcing.Capture.Iteration.Wide.LocalPresent
public import TopologyByExample.Forcing.Capture.Interface.Service
public import TopologyByExample.Forcing.Capture.Interface.TaskStage
public import TopologyByExample.Forcing.Capture.Interface.VerifiedRow

/-!
# Choosing a row and using it throughout the iteration

Use the local witnesses in a smaller preparation to choose a single row.
On passage to a larger preparation the original guide family supplies
all successor estimates. The witnesses for scheduled requests can still
be read in the smaller prefix extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CaptureStart CaptureIteration CaptureTraces

namespace Service

variable {M N : CTM.{u}} {C : Plan N.carrier true} {A : Requirement.{u}} {R : Task.{u}}
  {X S Z i f r y T : ZFSet.{u}} {I : C.Iter f i} {G : Set ZFSet.{u}}
  (s : Service M X S Z A R) (h : FixedCounts M.carrier N.carrier) (hc : CHIn M.carrier)
  (hi : i ∈ aleph2In M.carrier) (k : Localizing I X)

include s h hc hi k

theorem atPrefix (hg : IsGeneric I.poset G) : Prefix M (N.extend _ hg) X S :=
  ⟨k.present h hc hi s.base hg, k.here.full _ hg, (k.localizes hg).restrict h.sub⟩

theorem response (hr : Name I.poset r) {W : I.poset.Name} (hs : Serves A W Z i r)
    (hg : IsGeneric I.poset G) :
    ∃ Q, Response M (N.extend _ hg) X S (W.eval hg) i (val G r) R Q :=
  s.read (s.atPrefix h hc hi k hg) i (trans aleph2In_mem hi) _ (hr.value hg)
    _ (W.mem_extend hg) (hs G hg)

theorem covers (hr : Name I.poset r) (W : I.poset.Name) (hs : Serves A W Z i r) :
    Covers W := by
  intro G hg
  obtain ⟨Q, a⟩ := s.response h hc hi k hr hs hg
  rw [← ccc_aleph1In_eq _ _ k.here.ccc hg]
  exact a.guides.small (s.atPrefix h hc hi k hg).ch (W.mem_extend hg)

/-- Existence in the smaller preparation uses only local choice and the size of this cut. -/
theorem chooseRow (hr : Name I.poset r) :
    ∃ y ∈ N.carrier, y ⊆ triples N.carrier I.poset.P true ∧ PresentsRow A I.poset Z i r y :=
  choose_row k.here.ccc (h.ch hc) (h.prefix_size C hc hi) (h.sub s.parameter) I.mem hr
    (fun _ hg ↦ s.choose (s.atPrefix h hc hi k hg) i (trans aleph2In_mem hi) _ (hr.value hg))
    (s.covers h hc hi k hr)

/-- The guides in each earlier extension still work in any larger preparation
to which the recursion compares the row. -/
theorem verify (hr : Name I.poset r) (hf : ZFSet.IsFunc i T f) (hy : y ∈ N.carrier)
    (ht : y ∈ T) (hp : PresentsRow A I.poset Z i r y) : VerifiedRow I X y := by
  obtain ⟨W, D, hs, hw, hb, he⟩ := hp.guides (s.covers h hc hi k hr)
  refine VerifiedRow.of_guides hf hy ht hw hb he ?_
  intro L B g J c b p l
  apply l.guides p b
  intro G hg
  let hh := c.ground hg
  obtain ⟨Q, a⟩ := s.response h hc hi k hr hs hh
  have e : aleph1In (N.extend _ hh).carrier = aleph1In L.carrier :=
    (ccc_aleph1In_eq _ _ k.here.ccc hh).trans c.over.fixed.aleph1.symm
  change ∃ P : ForcingPoset (L.extend _ hg).carrier,
    GoodOrder L.carrier P X (aleph1In L.carrier) ((c.name W).eval hg)
  rw [← e, c.eval_name]
  exact a.guides.transfer (h.transitive c.over.fixed) (c.accurate hg)
    (s.atPrefix h hc hi k hh).sub (subset_genericExtension _ hg.one_mem) s.base
    (k.here.full _ hh) (l.here.full _ hg)

/-- Recover both types of scheduled visit from a single successful test. -/
theorem serve (hr : Name I.poset r) (hp : PresentsRow A I.poset Z i r y) :
    TaskStage I.poset i y r R ∧ Discharges I.poset i y r (marker M.carrier) := by
  obtain ⟨W, D, hs, hw, hb, he⟩ := hp.guides (s.covers h hc hi k hr)
  have e : marker M.carrier ∉ CaptureBranch.slots (aleph1In N.carrier) := by
    rw [h.aleph1]
    exact marker.not_slots
  refine ⟨TaskStage.of_guides hr hw hb he ?_, Discharges.of_guides e hr hw hb he ?_⟩
  · rintro G hg Y _ hY rfl
    obtain ⟨Q, a⟩ := s.response h hc hi k hr hs hg
    rw [requests_eq h.aleph1] at hY
    have hq := a.guides.cover
    rw [ccc_aleph1In_eq _ _ k.here.ccc hg] at hq
    exact ⟨Q, hq, a.guides.ccc (k.here.full _ hg), a.task hY⟩
  intro G hg U _ hu ha
  obtain ⟨Q, a⟩ := s.response h hc hi k hr hs hg
  rw [h.aleph1] at hu
  have hq := a.guides.cover
  rw [ccc_aleph1In_eq _ _ k.here.ccc hg] at hq
  exact ⟨Q, hq, a.guides.ccc (k.here.full _ hg), a.tree U hu ha⟩

end Service

end TopologyByExample.Forcing.CaptureWide
