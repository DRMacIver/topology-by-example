/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Boolean
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.Station
public import TopologyByExample.Forcing.Capture.Signs.Steps.Fan.LabelRule
public import TopologyByExample.Forcing.FormulaMeta.Parameters

/-!
# Reading the two fan inferences

The table of signed guides gives a station at every stem. Interpret
the internal closure rule there using the filter on its children
and the filter of generics at the stem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel

open CaptureIteration CaptureEvents Capture.Trace CaptureSmall CaptureSmall.Germ Filter

open CaptureRank LabelRule

/-- The available labelling tables at a fixed stage. The index of the
stage is represented by the vertex `b`. -/
structure Labelling {M : CTM.{u}} (F : System M.carrier) (S X B T : ZFSet.{u}) where
  /-- The incoming alphabet. -/
  alphabet : T ∈ M.carrier
  /-- The default label. -/
  empty : ∅ ∈ T
  /-- Labels are configurations. -/
  sub : T ⊆ S
  /-- Number the stems. -/
  m : ZFSet.{u}
  numbers : Numbering M.carrier m
  /-- The family of all conditions at each stem. -/
  W : ZFSet.{u}
  guides : W ∈ M.carrier
  rows : GuideRows (aleph1In M.carrier) W fun d u ↦
    u ∈ F.poset.P ∧ F.Stem u (apply m d)
  /-- The vertex numbering. -/
  w : ZFSet.{u}
  vertices : w ∈ M.carrier
  /-- The vertex of this stage. -/
  b : ZFSet.{u}
  vertex : b ∈ M.carrier
  /-- All tags for this stage are fresh in the incoming alphabet. -/
  fresh : ∀ s ∈ finSeqs ZFSet.omega, ∀ y ∈ T, ¬ HasTag (ZFSet.pair b s) y
  /-- One certificate at each stem. -/
  R : ZFSet.{u}
  certs : R ∈ M.carrier
  /-- The interpretation of the certificate. -/
  node : ∀ s ∈ finSeqs ZFSet.omega, Station M.carrier S X B
  tag : ∀ s hs, (node s hs).k = ZFSet.pair b s
  letter : ∀ s hs, apply (node s hs).D (node s hs).level = F.fan s
  record : ∀ s ∈ finSeqs ZFSet.omega, apply (apply R s) ∅ = F.fan s
  read : ∀ s hs f x y, Rule.StampLabel M.carrier S (apply (apply R s) (aleph1In M.carrier))
    w (ZFSet.pair b s) (ZFSet.pair ∅ f) x y ↔ (node s hs).Label f x y

namespace Labelling

variable {M : CTM.{u}} {F : System M.carrier} {S X B T : ZFSet.{u}}
  {E A s y f x C : ZFSet.{u}} (p : Labelling F S X B T)

/-- The calculation for one open graph code. -/
abbrev Graph (E A : ZFSet.{u}) := RelationClosure M.carrier (finSeqs ZFSet.omega) S
  (Step M.carrier F.poset.P p.m p.W S B T (aleph1In M.carrier) p.w p.b p.R E) A

/-- The corresponding first-order formula. -/
abbrev Computes (E s y : ZFSet.{u}) := Labelled M.carrier F.poset.P p.m p.W S B T
  (aleph1In M.carrier) p.w p.b p.R E s y

theorem graph (hE : E ∈ M.carrier) : ∃ A, p.Graph E A := by
  have h := (p.node ∅ empty_mem_finSeqs_omega).stored
  refine RelationClosure.exists_of_definable (finSeqs_mem_of_mem omega_mem) h.domain ?_
  zfparams [F.poset.P_mem, p.numbers.mem, p.guides, h.domain, h.tests, p.alphabet,
    aleph1In_mem (M := M.carrier), p.vertices, p.vertex, p.certs, hE] using [step]

theorem terminal_iff (hs : s ∈ finSeqs ZFSet.omega) :
    Terminal F.poset.P p.m p.W E s y ↔ Value F (At E) s y := by
  rw [value_iff]
  constructor
  · rintro ⟨d, hd, rfl, u, hu, hv⟩
    obtain ⟨hp, hs⟩ := (p.rows (omega_subset_aleph1In hd)).mp hu
    refine ⟨u, hp, hs, fun q hq hqu ↦ ?_⟩
    obtain ⟨r, hr, hrq, he⟩ := hv q hq (F.le_iff.mp hqu).2.2
    exact ⟨_, hr, F.le_iff.mpr ⟨hr, hq, hrq⟩, he⟩
  rintro ⟨u, hu, ht, hv⟩
  obtain ⟨d, hd, rfl⟩ := p.numbers.onto _ hs
  refine ⟨_, hd, rfl, _, (p.rows (omega_subset_aleph1In hd)).mpr ⟨hu, ht⟩, fun q hq hqu ↦ ?_⟩
  obtain ⟨r, hr, hrq, he⟩ := hv q hq (F.le_iff.mpr ⟨hq, hu, hqu⟩)
  exact ⟨_, hr, (F.le_iff.mp hrq).2.2, he⟩

theorem step_iff (hs : s ∈ finSeqs ZFSet.omega) :
    Step M.carrier F.poset.P p.m p.W S B T (aleph1In M.carrier) p.w p.b p.R E C s y ↔
      (y ∈ T ∧ Value F (At E) s y) ∨
      ∃ f, Germ.Array S B f ∧ ∃ x ∈ S, (p.node s hs).Label f x y ∧
        ∀ᶠ n in (p.node s hs).filter, ZFSet.pair (snoc s (zfNat n)) (seq f x n) ∈ C := by
  unfold Step Combine
  rw [p.terminal_iff hs, p.record s hs, ← p.letter s hs]
  refine or_congr Iff.rfl (exists_congr fun f ↦ ?_)
  have he (x) := roll_iff (p.node s hs).ultra
    (p := fun n ↦ ZFSet.pair (snoc s (zfNat n)) (seq f x n) ∈ C)
    (q := fun k ↦ ZFSet.pair (snoc s k) (atLetter f x k) ∈ C) fun _ ↦ Iff.rfl
  simp only [p.read s hs, ← he, Station.filter]
  exact ⟨fun ⟨hf, h, hh⟩ ↦ ⟨⟨hf, h⟩, hh⟩, fun ⟨hf, hh⟩ ↦ ⟨hf.mem, hf.func, hh⟩⟩

end Labelling

end TopologyByExample.Forcing.CaptureFan
