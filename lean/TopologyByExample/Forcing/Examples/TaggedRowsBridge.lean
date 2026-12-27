/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsCapture
public import TopologyByExample.Spaces.TaggedRowsPrinciple

/-!
# Equivalence of the set-theoretic and topological formulations

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

open Cardinal CohenSymmetry PLotsSpace TopologyByExample.TaggedRows

theorem statement_iff : Statement Set.univ ZFSet.omega ↔ Principle := by
  let e : Coding OmegaTwo ordTwo.toZFSet := ord ordTwo
  have he (i j) : e.enc i ∈ e.enc j ↔ i < j := mem_ord
  constructor
  · rintro ⟨C, -, I, -, D, -, W, -, hc, hi, hl, hh, ha, hs⟩
    obtain rfl := eq_second hc hi
    let d := Coding.small D
    let s (x : Shrink.{0} D) := {i | ZFSet.pair (d.enc x) (e.enc i) ∈ W}
    refine ⟨_, lt_of_not_ge fun h ↦ hl ((d.injection_iff e).mpr h),
      ⟨s, ?_, ?_, (capture_iff d e he (s := s) (fun _ _ ↦ Iff.rfl)).mp hs⟩⟩
    · intro x i
      obtain ⟨y, hy, h, h'⟩ := hh _ (d.mem x) _ (e.mem i)
      obtain ⟨j, rfl⟩ := e.onto _ hy
      exact ⟨j, (he i j).mp h, h'⟩
    intro x y hne
    obtain ⟨z, hz, h⟩ := ha _ (d.mem x) _ (d.mem y) (d.inj.ne hne)
    obtain ⟨a, rfl⟩ := e.onto _ hz
    exact ⟨a, fun i hi hx hy ↦ hi.not_gt ((he i a).mp (h _ (e.mem i) hx hy))⟩
  rintro ⟨A, h, ⟨s⟩⟩
  obtain ⟨D, ⟨d⟩⟩ := coding A
  let W := encode d e fun x i ↦ i ∈ s.row x
  have hw (x i) : ZFSet.pair (d.enc x) (e.enc i) ∈ W ↔ i ∈ s.row x :=
    mem_encode _ _ _ _ _
  refine ⟨_, Set.mem_univ _, _, Set.mem_univ _, D, Set.mem_univ _, W, Set.mem_univ _,
    first, second, fun hi ↦ h.not_ge ((d.injection_iff e).mp hi), ?_, ?_,
    (capture_iff d e he hw).mpr s.captures⟩
  · intro x hx a ha
    obtain ⟨r, rfl⟩ := d.onto _ hx
    obtain ⟨i, rfl⟩ := e.onto _ ha
    obtain ⟨j, hj, ht⟩ := s.cofinal r i
    exact ⟨_, e.mem j, (he i j).mpr hj, (hw _ _).mpr ht⟩
  intro x hx y hy hne
  obtain ⟨r, rfl⟩ := d.onto _ hx
  obtain ⟨t, rfl⟩ := d.onto _ hy
  obtain ⟨a, ha⟩ := s.separate r t (fun h ↦ hne (congrArg _ h))
  refine ⟨_, e.mem a, fun z hz hr ht ↦ ?_⟩
  obtain ⟨i, rfl⟩ := e.onto _ hz
  exact (he i a).mpr (lt_of_not_ge fun h ↦ ha _ h ((hw _ _).mp hr) ((hw _ _).mp ht))

end TopologyByExample.Forcing.TaggedRows
