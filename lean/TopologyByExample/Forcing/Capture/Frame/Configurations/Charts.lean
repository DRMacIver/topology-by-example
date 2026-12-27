/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Build
public import TopologyByExample.Forcing.Capture.Frame.Traces.Action

/-!
# Charts on a finite power of the vertex set

A chart gives a configuration as a function of a tuple of vertices. Take
all projections and close under forming finite sets pointwise. This gives
an internal countable collection of charts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S A P U m f E i t : ZFSet.{u}}

/-- Reading one slot of the tuple. -/
def Slot (P i f : ZFSet.{u}) : Prop := ∀ t ∈ P, apply f t = apply t i

/-- The result of gathering the values of the functions in a set. -/
def Bundle (P E f : ZFSet.{u}) : Prop :=
  ∀ t ∈ P, (∀ x ∈ apply f t, ∃ g ∈ E, apply g t = x) ∧ ∀ g ∈ E, apply g t ∈ apply f t

/-- An entry of the pointwise bundle. -/
theorem Bundle.mem (h : Bundle P E f) (ht : t ∈ P) {x : ZFSet.{u}} :
    x ∈ apply f t ↔ ∃ g ∈ E, apply g t = x :=
  ⟨(h t ht).1 x, fun ⟨g, hg, e⟩ ↦ e ▸ (h t ht).2 g hg⟩

/-- First-order description of the bundle operation. -/
theorem def_bundle : Definable3 V Bundle := by
  unfold Bundle
  zfdef [def_app, app_mem]

/-- Membership in the least closed set of charts for fixed powers and map space. -/
def Charted (V : Set ZFSet.{u}) (m P U f : ZFSet.{u}) : Prop :=
  f ∈ U ∧ ∀ C ∈ V, (∀ g ∈ U, (∃ i ∈ m, Slot P i g) → g ∈ C) →
    (∀ E ∈ V, E ⊆ C → IsFiniteIn V E → ∀ g ∈ U, Bundle P E g → g ∈ C) → f ∈ C

/-- Least closure is first-order. -/
theorem def_charted (hx : X ∈ V) (hs : S ∈ V) : Definable2 V fun f m ↦
    Charted V m (tuples V X m) (tuples V S (tuples V X m)) f := by
  unfold Charted Slot
  zfdef [def_app, app_mem, def_bundle, definable1_isFiniteIn, def_tuples, tuples_mem]

/-- The charts from the power of arity `m` to the configuration domain. -/
def charts (V : Set ZFSet.{u}) [TransitiveModel V] (X S m : ZFSet.{u}) : ZFSet.{u} :=
  let P := tuples V X m
  let U := tuples V S P
  ZFSet.sep (Charted V m P U) U

/-- The chart collection belongs to the model. -/
theorem charts_mem (hx : X ∈ V) (hs : S ∈ V) : ∀ m ∈ V, charts V X S m ∈ V := by
  intro m hm
  have ht := tuples_mem _ hx _ hm
  have hu := tuples_mem _ hs _ ht
  unfold charts
  dsimp only
  exact sep_mem_of_definable (by zfdef [def_charted hx hs]) hu

/-- First-order formation of the chart collection. -/
theorem def_charts (hx : X ∈ V) (hs : S ∈ V) :
    Definable2 V fun C m ↦ C = charts V X S m := by
  refine definable_op₁ _ (charts_mem hx hs) ?_
  have hd : Definable2 V fun f m ↦ Charted V m (tuples V X m)
      (tuples V S (tuples V X m)) f := by
    exact def_charted hx hs
  exact hd.of_iff fun _ _ ↦ ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨h.1, h⟩, fun h ↦ (ZFSet.mem_sep.mp h).2⟩

/-- The projection functions in the available map space. -/
def slots (m P U : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun f ↦ ∃ i ∈ m, Slot P i f) U

/-- The least closed chart collection can be recognized by induction. -/
theorem charts_eq (ha : A ∈ V)
    (h : Build (slots m (tuples V X m) (tuples V S (tuples V X m)))
      (tuples V S (tuples V X m)) (Bundle (tuples V X m)) A) :
    charts V X S m = A := by
  ext f
  constructor
  · intro hf
    exact (ZFSet.mem_sep.mp hf).2.2 _ ha (fun _ hg hs ↦ h.closed.1 (ZFSet.mem_sep.mpr ⟨hg, hs⟩))
      (fun _ _ hs he ↦ h.closed.2.2 _ ⟨CohenSymmetry.finite_out he, hs⟩)
  intro hf
  refine ZFSet.mem_sep.mpr ⟨h.closed.2.1 hf, h.closed.2.1 hf, fun C _ hs hc ↦ ?_⟩
  refine h.ind (fun f ↦ f ∈ C) (fun _ hg ↦ hs _ (ZFSet.mem_sep.mp hg).1
      (ZFSet.mem_sep.mp hg).2) (fun E he ih ↦ ?_) _ hf
  have hv := small_mem ha he
  exact hc _ hv (fun _ h ↦ ih _ h) (CohenSymmetry.finite_in hv he.1)

/-- Bundling finitely many maps is a total single-valued operation. -/
theorem bundle_operation (d : Domain S) (hs : S ∈ V) (hp : P ∈ V) :
    Operation (tuples V S P) (Bundle P) := by
  intro E he
  have hv := small_mem (tuples_mem _ hs _ hp) he
  let R (t z : ZFSet.{u}) := (∀ x ∈ z, ∃ g ∈ E, apply g t = x) ∧ ∀ g ∈ E, apply g t ∈ z
  have hd : Definable2 V R := by unfold R; zfdef [def_app, app_mem]
  obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable hp hs hd fun t ht ↦ by
    have ht' : ∀ g ∈ E, apply g t ∈ S := fun _ hg ↦
      apply_mem_codomain ((mem_funsIn hp hs).mp (he.2 hg)).2 ht
    obtain ⟨a, -, ha⟩ := PartitionForcing.finite_mem (he.1.image fun g ↦ apply g t) (V := V)
      (by rintro _ ⟨g, hg, rfl⟩; exact trans hs (ht' _ hg))
    have haf : Small S a :=
      ⟨(he.1.image fun g ↦ apply g t).subset fun _ h ↦ (ha _).mp h, fun x hx ↦ by
        obtain ⟨g, hg, rfl⟩ := (ha x).mp hx
        exact ht' g hg⟩
    exact ⟨_, haf.mem d, fun x hx ↦ (ha x).mp hx, fun _ hg ↦ (ha _).mpr ⟨_, hg, rfl⟩⟩
  have hb : Bundle P E f := h
  refine ⟨f, ⟨(mem_funsIn hp hs).mpr ⟨hf, hff⟩, hb⟩, fun g hg ↦ ?_⟩
  exact func_ext ((mem_funsIn hp hs).mp hg.1).2 hff fun _ ht ↦
    ZFSet.ext fun _ ↦ (hg.2.mem ht).trans (hb.mem ht).symm

end TopologyByExample.Forcing.CaptureFrame
