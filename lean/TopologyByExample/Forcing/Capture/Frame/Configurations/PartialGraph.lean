/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Algebra
public import TopologyByExample.Forcing.Capture.Frame.Base.Stored

/-!
# Borel restrictions of graphs

A function on configurations need not have a measurable graph everywhere.
The domains on which its graph is measurable are closed under restriction
to smaller measurable sets and under internal countable unions. In
particular it suffices to treat each chart image separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (row code row_code unpack unpack_pair)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S I : ZFSet.{u}}
  {v : ZFSet.{u} → ZFSet.{u}} {D E : ZFSet.{u} → Prop}

/-- One configuration test represents the graph on the indicated domain. -/
def PartialGraph (V : Set ZFSet.{u}) [TransitiveModel V] (X S : ZFSet.{u})
    (v : ZFSet.{u} → ZFSet.{u}) (D : ZFSet.{u} → Prop) : Prop :=
  ∃ g ∈ tests V X S, ∀ t ∈ S, ∀ z ∈ S, row g t z ↔ D t ∧ v t = z

namespace PartialGraph

/-- A restriction can be read as a predicate on the projections of a configuration. -/
theorem check (hg : PartialGraph V X S v D) (h : Base V X S) :
    Check V X S (fun u ↦ D (unpack u).1 ∧ v (unpack u).1 = (unpack u).2) := by
  obtain ⟨g, hg, he⟩ := hg
  exact (h.pred hg (.pair (.left .var) (.right .var))).of_iff fun _ hu ↦
    he _ (h.domain.projections hu).1 _ (h.domain.projections hu).2

/-- Conversely a test on projections gives a partial graph. -/
theorem of_check (h : Base V X S)
    (hc : Check V X S (fun u ↦ D (unpack u).1 ∧ v (unpack u).1 = (unpack u).2)) :
    PartialGraph V X S v D :=
  ⟨_, hc, fun _ ht _ hz ↦ row_code (Γ := fun t z ↦ D t ∧ v t = z) h.domain ht hz⟩

/-- The domain of a Borel graph is a test under the section hypothesis. -/
theorem domain (hg : PartialGraph V X S v D) (h : Base V X S) (hs : Sections V X)
    (hv : ∀ t ∈ S, v t ∈ S) : Check V X S D := by
  obtain ⟨g, hg, he⟩ := hg
  refine (h.proj hs (h.pred hg (.pair (.right .var) (.left .var)))).of_iff fun t ht ↦ ?_
  simp only [unpack_pair]
  exact ⟨fun ⟨_, hz, h⟩ ↦ ((he t ht _ hz).mp h).1, fun hd ↦
    ⟨_, hv t ht, (he t ht _ (hv t ht)).mpr ⟨hd, rfl⟩⟩⟩

/-- Further restriction to a Borel subset. -/
theorem restrict (hg : PartialGraph V X S v D) (h : Base V X S)
    (he : Check V X S E) (hs : ∀ t ∈ S, E t → D t) : PartialGraph V X S v E := by
  refine of_check h ((h.and (h.pred he (.left .var)) (hg.check h)).of_iff fun u hu ↦ ?_)
  have ht := (h.domain.projections hu).1
  rw [ZFSet.mem_sep, and_iff_right ht, ← and_assoc, and_iff_left_of_imp (hs _ ht)]

/-- Two restrictions of the same function may be joined. -/
theorem or (hg : PartialGraph V X S v D) (hf : PartialGraph V X S v E)
    (h : Base V X S) : PartialGraph V X S v (fun t ↦ D t ∨ E t) := by
  obtain ⟨g, hg, he⟩ := hg
  obtain ⟨a, ha, hf⟩ := hf
  refine ⟨_, h.closed.union (tests_mem h.mem_X h.mem_S) hg ha, fun t ht z hz ↦ ?_⟩
  exact ZFSet.mem_union.trans ((or_congr (he _ ht _ hz) (hf _ ht _ hz)).trans or_and_right.symm)

/-- Countably many restrictions of an internal graph, with the domains
given uniformly by a formula. -/
theorem indexed {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Base V X S) (hv : ∃ g ∈ V, ∀ t ∈ S, ∀ z ∈ S, row g t z ↔ v t = z)
    (hi : I ∈ V) (hc : IsCountableIn V I) (hd : Definable2 V R)
    (ha : ∀ i ∈ I, PartialGraph V X S v (R i)) :
    PartialGraph V X S v (fun t ↦ ∃ i ∈ I, R i t) := by
  obtain ⟨g, hg, he⟩ := hv
  have hr : Definable2 V fun i u ↦ R i (unpack u).1 ∧ row g (unpack u).1 (unpack u).2 := by
    have hl := internal_left (V := V)
    have hf := internal_right (V := V)
    unfold row
    zfdef [hd, hl.defn, hl.mem, hf.defn, hf.mem]
  have hr' := h.closed.indexed h.mem_S hi hc hr fun i hi ↦
    ((ha i hi).check h).of_iff fun u hu ↦ and_congr Iff.rfl
      (he _ (h.domain.projections hu).1 _ (h.domain.projections hu).2).symm
  refine of_check h (Capture.Trace.Test.of_iff hr' fun u hu ↦ ?_)
  rw [← he _ (h.domain.projections hu).1 _ (h.domain.projections hu).2]
  exact ⟨fun ⟨i, hi, h, he⟩ ↦ ⟨⟨i, hi, h⟩, he⟩, fun ⟨⟨i, hi, h⟩, he⟩ ↦ ⟨i, hi, h, he⟩⟩

/-- The graph is measurable if it is measurable on each chart image. -/
theorem charts_cover (h : Base V X S)
    (hv : ∃ g ∈ V, ∀ t ∈ S, ∀ z ∈ S, row g t z ↔ v t = z)
    (ha : ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ charts V X S m,
      PartialGraph V X S v fun t ↦ ∃ u ∈ tuples V X m, apply b u = t) :
    ∃ g ∈ tests V X S, ∀ t ∈ S, ∀ z ∈ S, row g t z ↔ v t = z := by
  have hx := h.mem_X
  have hs := h.mem_S
  have hd : Definable2 V fun m t ↦ ∃ b ∈ charts V X S m, ∃ u ∈ tuples V X m,
      apply b u = t := by
    zfdef [def_charts hx hs, charts_mem hx hs, def_tuples, tuples_mem, def_app, app_mem]
  obtain ⟨g, hg, he⟩ := indexed h hv omega_mem isCountableIn_omega hd fun m hm ↦ by
    have hu := tuples_mem _ hx _ (trans (omega_mem (M := V)) hm)
    exact indexed h hv (charts_mem hx hs _ (trans omega_mem hm)) (h.charts_count hm)
      (by zfdef [def_app, app_mem]) (ha m hm)
  exact ⟨_, hg, fun t ht _ hz ↦ (he t ht _ hz).trans (and_iff_right (h.cover ht))⟩

end PartialGraph

end TopologyByExample.Forcing.CaptureFrame
