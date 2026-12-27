/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.AnswerSeeds
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Bounded
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Later
public import TopologyByExample.Forcing.Capture.Iteration.Projection.SeededCompletion

/-!
# A common sequence of cuts for a graph

After fixing the assignment, use the countable support of the ordinary
reading of a Borel graph. Any label it takes in a final generic has
a matching witness above some cut in the sequence. The sequence is
independent of the arguments of the graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel ForcingPoset CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureFrame CaptureWide

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {i δ f X s S T E : ZFSet.{u}} {K : C.Iter f δ}
  {v : ZFSet.{u} → K.augmented.ElementName T}

/-- There is a sequence of cuts giving a pure answer to every parameter
in every final generic, possibly at different cuts for different answers. -/
theorem answer_cuts (h : Base M.carrier X S) (ht : T ⊆ S) (he : VariableCode S v E)
    (hn : Named K.augmented S (tests M.carrier X S) E)
    (hi : i ∈ δ) (hl : ∀ j ∈ δ, insert j j ∈ δ)
    (hc : C.Sound f δ) (hk : Safe K) (hs : C.Pattern i s) :
    ∃ x, Cuts M.carrier i δ x ∧ ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ charts M.carrier X S m,
      ∀ t ∈ tuples M.carrier X m,
      MeetsSeed K x (fun n ↦ answerSeed K S (tuples M.carrier X m) b E (apply x n)) s t := by
  have hp := (hs.tail (trans K.mem hi) K.mem (K.ord.isTransitive _ hi)).generic rfl K.mem
  obtain ⟨y, ⟨hy, hys⟩, F, hf, hr⟩ :=
    read_named hp (hk.prepared.fixed hp) (hk.stays hp) h.basis hn
  obtain ⟨U, hu, hus, huc, hdep⟩ := bounded hk.ccc h.basis hf
  obtain ⟨x, c, hcover⟩ := exists_cuts K.mem K.ord hl hi hu hus huc
  refine ⟨x, c, fun m hm b hb t htu G hg ↦ ?_⟩
  have hb' := h.value (trans omega_mem hm) hb htu
  obtain ⟨z, hz, hF⟩ := reading_total h ht he hf.toCode hy hr hg _ hb'
  have ht' := h.domain.pair hb' hz
  obtain ⟨n, hn, hw⟩ := later c hs hcover hdep ht' hg hf.toCode hF
  have hw' := (hr.replace hy hs.fn hys ht' hf.toCode).mpr hw
  have I := K.stage _ (c.inside _ hn)
  have hij := K.ord.isTransitive _ (c.inside _ hn)
  have hG := K.project_generic I hij hg
  have hsi := cut_pattern K c hs hn
  have hi' := hc.cut hij
  have ha := I.rho_code K h.mem_S he.mem
  refine ⟨n, hn, (ha.happens_answersAt htu).mpr ⟨z, hz, ?_⟩⟩
  exact (I.seen_joint hG hsi hi' (trans h.mem_S ht') ha).mp
    ((I.seen_rho K hij hG hsi hi' h.mem_S ht' he.mem).mpr hw')

end TopologyByExample.Forcing.CaptureProjection
