/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.PartialGraph
public import TopologyByExample.Forcing.Capture.Frame.Events.ConfigurationEvents
public import TopologyByExample.Forcing.Capture.Frame.Rank.Frame
public import TopologyByExample.Forcing.Capture.Frame.Rank.Successor
public import TopologyByExample.Forcing.Capture.Signs.Steps.Fan.ParameterLabels

/-!
# Measurability at deciding stems

Pull the evaluation graph back along any chart. Pure truth for
ordinary tests says exactly that the decided values give a Borel
partial graph on the configuration space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan.Parameters

open TransitiveModel


open CaptureIteration CaptureEvents Capture.Trace CaptureSmall CaptureSmall.Germ Filter

open CaptureRank CaptureFrame CaptureTraces CaptureVertices

variable {M : CTM.{u}} {F : System M.carrier} {S X T : ZFSet.{u}}
  {A C E H s t y z f x α m b : ZFSet.{u}}
  {p : Labelling F S X (tests M.carrier X S) T}
  {v : ZFSet.{u} → F.poset.ElementName T} {l : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}

variable (r : Parameters p A v l)

/-- The domain on which some condition with this stem decides the name. -/
def Decided (F : System M.carrier) (T A s t : ZFSet.{u}) :=
  ∃ z ∈ T, Value F (At (apply A t)) s z

include r

theorem decided_def : Definable2 M.carrier (Decided F T A) := by
  have hp := F.poset.P_mem
  have hm := trans hp F.poset.one_mem_P
  have ht := p.alphabet
  have ha := r.mem
  unfold Decided Value System.Pure System.Often At
  zfdef [F.definable_stem, definable_le F.poset, def_app, app_mem]

/-- Borel pure truth for configuration tests. -/
theorem check_value (he : Named F.poset S (tests M.carrier X S) E)
    (hs : s ∈ finSeqs ZFSet.omega) :
    Check M.carrier X S (Value F (At E) s) := by
  have hsv := trans (finSeqs_mem_of_mem (omega_mem (M := M.carrier))) hs
  have hev := he.mem
  have hd : Definable2 M.carrier (At E) := by zfdef [def_at]
  refine r.base.check (by zfdef [def_value F hd]) fun m hm b hb ↦ ?_
  have hv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ r.base.mem_X _ hv
  have hl : Limits F X m := limits r.base r.sections hm fun s hs ↦ by
    rw [← p.letter s hs]
    exact (p.node s hs).measurable
  have hc := he.chart r.base r.sections hm hb
  refine (successor r.base.mem_X hm r.ccc hl hc hs).of_iff fun t ht' ↦ ?_
  have htv := trans r.base.mem_S (r.base.value hv hb ht')
  exact (System.atStem_event hc.toCode (trans ht ht')
    (fun x ↦ (happens_pull (f := b) (E := E) x.property ht').symm)).symm.trans
    (System.atStem_event he.toCode htv (fun _ ↦ Iff.rfl))

/-- The terminal rule of the inductive definition gives a partial graph. -/
theorem decided (hs : s ∈ finSeqs ZFSet.omega) :
    PartialGraph M.carrier X S (l s) (Decided F T A s) := by
  have h := r.base
  have hf : VariableFamily S v := ⟨A, r.mem, r.graphs⟩
  obtain ⟨E, he⟩ := hf.events h.mem_S h.domain
  refine ⟨_, r.check_value (he.named r.borel h r.sections) hs, fun t ht z hz ↦ ?_⟩
  have ha := r.graphs _ ht
  have ev : F.AtStem s (fun x ↦ (v t).eval x = z) ↔ Value F (At E) s (ZFSet.pair t z) :=
    System.atStem_event he.toCode (trans h.mem_S (h.domain.pair ht hz))
      (fun x ↦ (he.pair h.domain x ht hz).symm)
  have ec : F.AtStem s (fun x ↦ (v t).eval x = z) ↔ Value F (At (apply A t)) s z :=
    System.atStem_event ha.code (trans h.mem_S hz) (fun x ↦ (ha.iff x z).symm)
  rw [Capture.Trace.row, ZFSet.mem_sep, and_iff_right (h.domain.pair ht hz), ← ev, ec]
  constructor
  · intro hv
    obtain ⟨q, hq, -, hh⟩ := ec.mpr hv
    obtain ⟨G, hg, hqG⟩ := exists_generic M F.poset hq
    have ht' : z ∈ T := hh ⟨G, hg⟩ hqG ▸ (v t).mem ⟨G, hg⟩
    exact ⟨⟨z, ht', hv⟩, (r.computes hs ht).mp (p.of_value ha.code.mem hs ht' hv)⟩
  rintro ⟨⟨y, hy, hv⟩, rfl⟩
  rw [(r.computes hs ht).mp (p.of_value ha.code.mem hs hy hv)]
  exact hv

end TopologyByExample.Forcing.CaptureFan.Parameters
