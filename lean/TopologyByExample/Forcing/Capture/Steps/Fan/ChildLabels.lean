/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Fan.DecidingLabels
public import TopologyByExample.Forcing.Capture.Signs.Small.PartialArray
public import TopologyByExample.Forcing.Capture.Signs.Small.Relabel

/-!
# The label graph at a successor rank

The child labels are partial functions. Read the countable family by
one array, filling any gaps, then use the station's graph on exactly
the parameters where the gaps are negligible.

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

open CreatureQSet (definable_snoc snoc_mem_model)

/-- A set of cells on which the labelling is Borel, stem by stem. -/
def Readable (V : Set ZFSet.{u}) [TransitiveModel V] (X S : ZFSet.{u})
    (l : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (C : ZFSet.{u}) :=
  ∀ s ∈ finSeqs ZFSet.omega, PartialGraph V X S (l s) fun t ↦ ZFSet.pair s t ∈ C

include r

/-- Read the children and also whether a large set of children is present. -/
theorem children (hc : C ∈ M.carrier) (hh : Readable M.carrier X S l C)
    (hs : s ∈ finSeqs ZFSet.omega) :
    Check M.carrier X S (fun t ↦ Large (F.fan s) fun k ↦ ZFSet.pair (snoc s k) t ∈ C) ∧
    ∃ f, Germ.Array S (tests M.carrier X S) f ∧ ∀ t ∈ S, ∀ k ∈ ZFSet.omega,
      ZFSet.pair (snoc s k) t ∈ C → p.Computes (apply A t) (snoc s k) (atLetter f t k) := by
  let R k t y := ZFSet.pair (snoc s k) t ∈ C ∧ p.Computes (apply A t) (snoc s k) y
  let u := p.node s hs
  have hsv := trans (finSeqs_mem_of_mem (omega_mem (M := M.carrier))) hs
  have hd : Definable3 M.carrier R := by unfold R; zfdef [r.formula, definable_snoc, snoc_mem_model]
  have hb (k) (hk : k ∈ ZFSet.omega) : Binary S (tests M.carrier X S) (R k) := by
    have hu := snoc_mem_finSeqs hs hk
    obtain ⟨g, hg, he⟩ := hh _ hu
    refine Read.of_iff u.frame.alg.toDomain (binary_row u.frame.alg hg) fun ρ hρ ↦ ?_
    exact (he _ (hρ 0) _ (hρ 1)).trans (and_congr Iff.rfl (r.computes hu (hρ 0)).symm)
  obtain ⟨hd', f, hf, he⟩ := array_of_partial u.stored u.frame.alg r.base.naturals hd hb
    (fun _ _ _ ht _ _ hy _ _ hz ↦ p.unique (r.graphs _ ht) hy.2 hz.2)
  have hm : Measurable S (tests M.carrier X S) (F.fan s) := p.letter s hs ▸ u.measurable
  refine ⟨(hm _ hd').test.of_iff fun t ht ↦ ?_, f, hf, fun t ht k hk ha ↦ ?_⟩
  · refine exists_congr fun D ↦ and_congr_right fun hD ↦ ?_
    have hw := ((mem_powersetIn omega_mem).mp ((F.ultra _ hs).sub hD)).2
    refine ⟨fun h k hk ↦ (h k hk).choose_spec.2.2.1, fun h k hk ↦ ?_⟩
    have hu := snoc_mem_finSeqs hs (hw hk)
    exact ⟨_, r.value hu ht, hw hk, h k hk, r.labels _ hu _ ht⟩
  have hu := snoc_mem_finSeqs hs hk
  rw [he t ht k hk _ (r.value hu ht) ⟨ha, r.labels _ hu _ ht⟩]
  exact r.labels _ hu _ ht

/-- Apply the measurable graph of the station to a row of the array. -/
theorem combine (hc : C ∈ M.carrier) (hh : Readable M.carrier X S l C)
    (hs : s ∈ finSeqs ZFSet.omega) :
    PartialGraph M.carrier X S (l s) (fun t ↦
      Large (F.fan s) fun k ↦ ZFSet.pair (snoc s k) t ∈ C) := by
  let u := p.node s hs
  obtain ⟨hd, f, hf, hv⟩ := r.children hc hh hs
  have ht : Binary S (tests M.carrier X S) (u.Label f) :=
    u.book.graph_test u.frame u.stored u.tag (u.avail hf)
  refine PartialGraph.of_check r.base
    ((r.base.and (r.base.pred hd (.left .var)) ht.test).of_iff fun a ha ↦ ?_)
  obtain ⟨hx, hy⟩ := r.base.domain.projections ha
  rw [ZFSet.mem_sep, and_iff_right hx]
  refine and_congr_right fun h ↦ ?_
  have hl {z} (hz : z ∈ S) (h' : u.Label f (unpack a).1 z) : l s (unpack a).1 = z := by
    obtain ⟨D, hD, h⟩ := h
    have hw := ((mem_powersetIn omega_mem).mp ((F.ultra _ hs).sub hD)).2
    exact (r.computes hs hx).mp (p.of_children (r.graphs _ hx).code.mem hs hf hx hz h'
      ⟨D, hD, fun k hk ↦ hv _ hx _ (hw hk) (h k hk)⟩)
  obtain ⟨y, ⟨hy', hh'⟩, -⟩ := u.unique hf hx
  exact ⟨hl hy, fun h ↦ ((hl hy' hh').symm.trans h) ▸ hh'⟩

/-- The new part of the domain has a measurable partial graph. -/
theorem add (hc : C ∈ M.carrier) (hh : Readable M.carrier X S l C)
    (hs : s ∈ finSeqs ZFSet.omega) :
    PartialGraph M.carrier X S (l s) (CaptureRank.Add F (Decided F T A) C s) :=
  (r.decided hs).or (r.combine hc hh hs) r.base

end TopologyByExample.Forcing.CaptureFan.Parameters
