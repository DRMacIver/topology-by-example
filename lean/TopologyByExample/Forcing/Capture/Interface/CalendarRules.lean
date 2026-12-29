/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Interface.CalendarRuns
public import TopologyByExample.Forcing.Capture.Iteration.Wide.LocalCovering
public import TopologyByExample.Forcing.Capture.Interface.LocalNoTree
public import TopologyByExample.Forcing.Capture.Models.Result
import TopologyByExample.Forcing.Capture.Frame.Patterns.Chain
import TopologyByExample.Forcing.Capture.Iteration.Schedule.Continuum

/-!
# Local rules for a common calendar

The row test need only be analyzed in the preparation through the
current coordinate. The preservation theorem for a passing row
allows us to continue the iteration. The two further conclusions for
nonzero rows give witnesses for ordinary requests and resolutions
for marked requests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureTraces CaptureIteration

variable {M : CTM.{u}} {G H : Set ZFSet.{u}} {B Z X d f : ZFSet.{u}}
  {α : Requirement.{u}} {R : Task.{u}}

/-- Local rules for a recursion over the common calendar. At a
nonzero coordinate each kind of request has its own conclusion. -/
structure CalendarRules (M : CTM.{u}) (α : Requirement.{u}) (B Z X d : ZFSet.{u})
    (R : Task.{u}) : Prop
    extends LocalRules (aleph2In_mem (M := M.carrier)) isOrdinal_aleph2In α B Z X where
  /-- The requests carried by the slot are served by the chosen row. -/
  serve : ∀ i, ∀ hi : i ∈ aleph2In M.carrier, ∅ ∈ i →
    ∀ G, ∀ hg : IsGeneric (prep (trans aleph2In_mem hi) true) G, ∀ f,
    ∀ s : LocalizedSequence hg (isOrdinal_aleph2In.mem hi) α B Z X f,
    ∀ y ∈ (M.extend _ hg).carrier, y ⊆ B →
      let g := genericSet (prep (trans aleph2In_mem hi) true) G
      α.test (M.extend _ hg).carrier y Z f g →
        let P := s.iter.poset
        let r := slot P (domain M.carrier) d i g
        TaskStage P i y r R ∧ Discharges P i y r (marker M.carrier)

namespace CalendarRules

variable (r : CalendarRules M α B Z X d R) (hb : B ∈ M.carrier) (hx : X ∈ M.carrier)
  (hf : Full M.carrier X) (hl : Localizes M.carrier M.carrier X)
  (h : GroundCalendar M.carrier (domain M.carrier) true d) (hCH : CHIn M.carrier)
  {hg : IsGeneric (prep (aleph2In_mem (M := M.carrier)) true) G}
  (s : LocalizedSequence hg isOrdinal_aleph2In α B Z X f) (hh : IsGeneric s.iter.poset H)
include r hb hx hf hl h hCH

/-- Every generic extension by this iteration has the required witnesses,
a small meagre covering and no Souslin tree. -/
theorem outcomes :
    let V := ((M.extend _ hg).extend _ hh).carrier
    Runs M.carrier V R ∧ MeagreCoveringEqAleph1In V ∧ ¬ ExistsBinarySouslinTreeIn V := by
  have hprep : ClosedOver M (M.extend _ hg) := ⟨_, chain_prep aleph2In_mem, _, hg, rfl⟩
  refine ⟨h.runs hCH domain.requests hg s.iter s.toPreparedSequence.earlierRows
    s.localizing.here.ccc ?_ hh, s.localizing.covering hprep.fixed hCH hh,
    r.toLocalRules.no_tree hb hx hf hl h hCH marker.mem_domain domain.slots ?_ s hh⟩
  · intro i hi h₀ _ _ _ K
    have p := r.toLocalRules.localize hb hx hf hl (s.iter.ord.isTransitive _ hi)
      (s.toPreparedSequence.stage hb hi)
    obtain ⟨hy, he⟩ := (s.earlier i hi).2
    have hB : B ∈ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem hb
    have hsub := ((mem_powersetIn hB).mp (apply_mem_codomain s.fn hi)).2
    exact @(r.serve i hi h₀ _ _ _ p _ hy hsub he).1
  intro i hi h₀ G hg f s y hy hsub _ he
  exact @(r.serve i hi h₀ _ hg f s y hy hsub he).2

/-- The choices of the generics, the cardinal bounds and the localisation are common
to the two calendars. The calculation of the profile may also use the sign rows. -/
theorem model (hz : Z ∈ M.carrier) {v : UniverseProfile} (hv : v.ch = false)
    (profile : ∀ {G H f} {hg : IsGeneric (prep (aleph2In_mem (M := M.carrier)) true) G}
      (s : LocalizedSequence hg isOrdinal_aleph2In α B Z X f) (hh : IsGeneric s.iter.poset H),
      let V := ((M.extend _ hg).extend _ hh).carrier
      Runs M.carrier V R → MeagreCoveringEqAleph1In V → ¬ ExistsBinarySouslinTreeIn V →
        v.Holds V) : ∃ N : CTM.{u}, CaptureResult M N v := by
  let P := prep (aleph2In_mem (M := M.carrier)) true
  obtain ⟨G, hg, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨f, s⟩ := r.toLocalRules.sequence hb hx hf hl hz hg
  obtain ⟨H, hh, -⟩ := exists_generic (M.extend _ hg) s.iter.poset s.iter.poset.one_mem_P
  obtain ⟨hr, hc, ht⟩ := r.outcomes hb hx hf hl h hCH s hh
  have hp := profile s hh hr hc ht
  have hfix := (show ClosedOver M (M.extend _ hg) from
    ⟨_, chain_prep aleph2In_mem, _, hg, rfl⟩).fixed
  refine ⟨_, hp, ⟨.cons (.ofGeneric M P hg) (.cons (.ofGeneric _ s.iter.poset hh) (.nil _))⟩,
    ?_, ?_, fun he ↦ (Bool.false_ne_true (he.symm.trans (hp.souslinHypothesis.mpr ht))).elim⟩
  · have hκ : (widePlan hg isOrdinal_aleph2In).κ = aleph2In (M.extend _ hg).carrier :=
      (aleph2CC_and_countablyClosed_preserves_alephNat M P (prep_closed aleph2In_mem true)
        (prep_cc hCH aleph2In_mem true) hg 2).symm
    exact ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
      aleph1In_mem fun h ↦ Bool.false_ne_true (hv.symm.trans (hp.ch.mpr h)),
      s.iter.continuum_upper hκ (hfix.ch hCH) s.localizing.here.ccc hh⟩
  · exact (hfix.localizesIn (s.localizing.prefixLocalizes H hh)).oneBoundLocalizationIn
      (hfix.sub.trans (subset_genericExtension _ hh.one_mem)) hCH
      ((ccc_aleph1In_eq _ _ s.localizing.here.ccc hh).trans hfix.aleph1)

end CalendarRules

end TopologyByExample.Forcing.CaptureWide
