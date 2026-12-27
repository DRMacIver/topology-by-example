/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Fan.ChildLabels

/-!
# Countable ranks for the label graph

Close the set of deciding stems under ultrafilter limits. At each
countable stage the partial graphs are measurable. A separate bound
on each chart suffices to read the entire graph.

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

/-- `H` is the chain of ranks of the decided sequences above the parameters in `S`. -/
abbrev Ranks (F : System M.carrier) (S T A H : ZFSet.{u}) :=
  Chain M.carrier (finSeqs ZFSet.omega) S (CaptureRank.Add F (Decided F T A)) H

include r

/-- The full labelling belongs to any set closed at this parameter. -/
theorem closed (hs : s ∈ finSeqs ZFSet.omega) (ht : t ∈ S)
    (h : ∀ s ∈ finSeqs ZFSet.omega, CaptureRank.Add F (Decided F T A) C s t →
      ZFSet.pair s t ∈ C) : ZFSet.pair s t ∈ C := by
  refine p.induct (r.graphs _ ht).code.mem (fun u _ ↦ ZFSet.pair u t ∈ C)
    (fun u hu y hy he ↦ h u hu (.inl ⟨y, hy, he⟩)) ?_ s _ (r.labels _ hs _ ht)
  intro u hu _ _ _ _ _ _ _ _ he
  exact h u hu (.inr ((p.children_iff hu _).mp (he.mono fun _ hh ↦ hh.2)))

/-- Countable unions at a limit and the child calculation at a successor. -/
theorem readable (hh : Ranks F S T A H) (hα : α ∈ aleph1In M.carrier) :
    Readable M.carrier X S l (apply H α) := by
  refine Chain.induction (P := Readable M.carrier X S l) hα fun β hβ ih s hs ↦ ?_
  have hd := hh.step
  have hm := hh.mem
  have hv := trans hh.indices hs
  have hd' : Definable2 M.carrier fun γ t ↦
      CaptureRank.Add F (Decided F T A) (apply H γ) s t := by
    zfdef [hd, def_app, app_mem]
  obtain ⟨g, hg, he⟩ := PartialGraph.indexed r.base (r.internal hs)
    (trans aleph1In_mem hβ) (isCountableIn_of_mem_aleph1In hβ) hd'
    (fun _ hγ ↦ r.add (hh.stage (smaller hβ hγ)) (ih _ hγ) hs)
  exact ⟨g, hg, fun t ht z hz ↦ (he _ ht _ hz).trans
    (and_congr (hh.iff _ hβ _ hs _ ht).symm Iff.rfl)⟩

/-- Each chart is covered by one countable approximation. -/
theorem covered (hh : Ranks F S T A H) (hm : m ∈ ZFSet.omega)
    (hb : b ∈ charts M.carrier X S m) :
    ∃ α ∈ aleph1In M.carrier, ∀ t ∈ tuples M.carrier X m, ∀ s ∈ finSeqs ZFSet.omega,
      ZFSet.pair s (apply b t) ∈ apply H α := by
  have h := r.base
  have hv := trans (omega_mem (M := M.carrier)) hm
  have hbv := trans (charts_mem h.mem_X h.mem_S _ hv) hb
  have hd : Definable2 M.carrier fun y t ↦ y = apply b t := by zfdef [def_app, app_mem]
  have hc (α) (hα : α ∈ aleph1In M.carrier) (s) (hs : s ∈ finSeqs ZFSet.omega) :
      CaptureTraces.Test M.carrier X m (fun t ↦
        Change (CaptureRank.Add F (Decided F T A)) H s α (apply b t)) := by
    have hr := r.readable hh hα
    have ho := (hr s hs).domain h r.sections (fun _ ht ↦ r.value hs ht)
    have hn := (r.add (hh.stage hα) hr hs).domain h r.sections fun _ ht ↦ r.value hs ht
    exact h.read (h.and hn (h.not ho)) hm hb
  obtain ⟨α, hα, hclose⟩ := hh.stabilizesAlong h.mem_X hm r.ccc isCountableIn_finSeqs_omega
    (pointwise_add F S) hd (fun _ ht ↦ apply_mem hbv ht) (fun _ ht ↦ h.value hv hb ht) hc
  exact ⟨α, hα, fun t ht _ hs ↦ r.closed hs (h.value hv hb ht) (hclose _ ht)⟩

/-- All label graphs are Borel, with no fixed bound on the arities of their parameters. -/
theorem graph (hs : s ∈ finSeqs ZFSet.omega) :
    ∃ g ∈ tests M.carrier X S, ∀ t ∈ S, ∀ z ∈ S, row g t z ↔ l s t = z := by
  have h := r.base
  obtain ⟨H, hh⟩ := chain (finSeqs_mem_of_mem omega_mem) h.mem_S (def_add F r.decided_def)
  refine PartialGraph.charts_cover h (r.internal hs) fun m hm b hb ↦ ?_
  obtain ⟨α, hα, hcov⟩ := r.covered hh hm hb
  have hp := h.image_borel r.sections hm hb
    (borel_closed h.mem_X (trans (omega_mem (M := M.carrier)) hm)).full
  refine (r.readable hh hα s hs).restrict h hp ?_
  rintro t ht ⟨u, hu, rfl⟩
  exact hcov _ hu _ hs

end TopologyByExample.Forcing.CaptureFan.Parameters
