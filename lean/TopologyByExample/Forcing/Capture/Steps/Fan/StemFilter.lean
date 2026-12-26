/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Fan.GuideRows
public import TopologyByExample.Forcing.Capture.Iteration.Pure.GuideFilter
public import TopologyByExample.Forcing.Boolean.Expressions

/-!
# Pure decision at a stem as a filter

The trees with the specified stem are a directed family of conditions.
An event holds at the stem precisely when it holds at a large set of
immediate successors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan.System

open TransitiveModel


open CaptureEvents CaptureRank Filter
open Capture.Trace (Large)

variable {M : CTM.{u}} {s t E T : ZFSet.{u}} (F : System M.carrier)

/-- The family of trees with a prescribed stem. -/
theorem basis (hs : s ∈ finSeqs ZFSet.omega) :
    F.poset.ConeBasis {p | p ∈ F.poset.P ∧ F.Stem p s} where
  subset := fun _ h ↦ h.1
  nonempty := stem F hs
  directed := by
    intro p q hp hq
    have a := hp.2.inter hp.1 hq.2 hq.1
    exact ⟨_, a, F.le_iff.mpr ⟨a.1, hp.1, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩,
      F.le_iff.mpr ⟨a.1, hq.1, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩⟩

theorem decides (hs : s ∈ finSeqs ZFSet.omega) : (F.basis hs).Decides :=
  (CaptureIteration.GuideDecisions.iff_decides (F.basis hs)).mp (F.decisions hs)

/-- Some tree with stem `s` forces the assertion. -/
def AtStem (s : ZFSet.{u}) (R : F.poset.Generics → Prop) :=
  ∃ p ∈ F.poset.P, F.Stem p s ∧ ∀ x : F.poset.Generics, p ∈ x.val → R x

variable {F} {R : F.poset.Generics → Prop}

theorem atStem_iff (hs : s ∈ finSeqs ZFSet.omega) :
    F.AtStem s R ↔ ∀ᶠ x in (F.basis hs).filter, R x := by
  rw [AtStem, ForcingPoset.ConeBasis.eventually_iff]
  exact exists_congr fun p ↦ and_assoc.symm

theorem atStem_event (he : Code F.poset T E) (ht : t ∈ M.carrier)
    (h : ∀ x : F.poset.Generics, R x ↔ Happens E x.val t) :
    F.AtStem s R ↔ Value F (At E) s t := by
  rw [AtStem, value_iff]
  refine exists_congr fun p ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  rw [CaptureEvents.forces_iff he ht]
  exact ⟨fun a G hg hp ↦ (h ⟨G, hg⟩).mp (a _ hp),
    fun a x hp ↦ (h x).mpr (a _ x.property hp)⟩

theorem AtStem.children (h : F.AtStem s R) :
    Large (F.fan s) fun k ↦ F.AtStem (snoc s k) R := by
  obtain ⟨p, hp, hs, h⟩ := h
  refine ⟨_, hs.2.2 _ hs.1 (fun _ h ↦ h), fun k hk ↦ ?_⟩
  obtain ⟨hq, hqs⟩ := hs.cone hp (ZFSet.mem_sep.mp hk).2 (subset_snoc _ _)
  exact ⟨_, hq.mem_left, hqs, fun x hx ↦ h x (x.property.upward hx hp hq)⟩

/-- Combine a large set of decisions of the same Boolean value. -/
theorem atStem_children {a : F.poset.completion} (hs : s ∈ finSeqs ZFSet.omega)
    (h : ∀ x : F.poset.Generics, x.property.point a ↔ R x) :
    F.AtStem s R ↔ Large (F.fan s) fun k ↦ F.AtStem (snoc s k) R := by
  refine ⟨AtStem.children, ?_⟩
  have hc := (F.poset.openRegion a).code omega_mem
  have e (s) := atStem_event (s := s) hc (empty_mem M.carrier)
    fun x ↦ (h x).symm.trans (x.property.happens_openCode a ZFSet.omega_zero).symm
  rintro ⟨A, ha, hh⟩
  exact (e s).mpr (System.join F.poset.one_mem_P hs (def_at.spec hc.mem) (empty_mem _) ha
    fun k hk ↦ (e _).mp (hh k hk))

theorem atStem_equal (hs : s ∈ finSeqs ZFSet.omega) (a b : F.poset.Name) :
    (F.AtStem s fun x ↦ a.eval x.property = b.eval x.property) ↔
      Large (F.fan s) fun k ↦ F.AtStem (snoc s k) fun x ↦ a.eval x.property = b.eval x.property :=
  atStem_children hs fun x ↦ a.point_equal b x.property

end TopologyByExample.Forcing.CaptureFan.System
