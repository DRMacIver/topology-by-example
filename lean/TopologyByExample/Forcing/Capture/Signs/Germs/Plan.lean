/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.GermTables
public import TopologyByExample.Forcing.Capture.Iteration.Pure.PureHom
public import TopologyByExample.Forcing.Model.Elements

/-!
# One-step data for an iteration of projections of names

The alphabets decrease with the cut. Each one-step Boolean homomorphism
is equipped with a map of germs. Only the tables of these one-step
maps need to be given internally. The interval can start after an
arbitrary initial forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel ForcingPoset CaptureEvents Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j k f δ Y E : ZFSet.{u}}
  {I : C.Iter f i} {J : C.Iter f j} {K : C.Iter f δ}

/-- The hypotheses on one-step maps over a fixed interval. -/
structure LabelPlan (K : C.Iter f δ) (o Y E : ZFSet.{u}) where
  /-- The ground sequence of alphabets. -/
  alphabets : Y ∈ M.carrier
  /-- All labels of a later alphabet are available earlier. -/
  shrink : ∀ {i j}, C.Iter f i → C.Iter f j → o ⊆ i → i ⊆ j → j ⊆ δ → apply Y j ⊆ apply Y i
  /-- The ground sequence of one-step tables. -/
  tables : E ∈ M.carrier
  /-- Conditions can be mixed at each coordinate. -/
  mixing : Mixing K
  /-- The required chain conditions. -/
  sound : C.Sound f δ
  /-- Pure decisions for all segments of the interval. -/
  answers : ∀ {i j} (I : C.Iter f i) (J : C.Iter f j), o ⊆ i → i ⊆ j → j ⊆ δ → Answers I J
  /-- The given one-step operations. -/
  one : ∀ {i} (J : C.Iter f (insert i i)) (ho : o ⊆ i) (hj : insert i i ⊆ δ),
    GermMap ((answers J.prev J ho (subset_insert_self i) hj).pureHom (subset_insert_self i))
      (apply Y (insert i i)) (apply Y i)
  /-- Each operation is represented by the given table. -/
  table : ∀ {i} (J : C.Iter f (insert i i)) (ho : o ⊆ i) (hj : insert i i ⊆ δ),
    (one J ho hj).Represents (apply E i)

namespace LabelPlan

variable (L : LabelPlan K o Y E)

/-- A name for one admissible variable at the specified cut. -/
abbrev Variable (Y : ZFSet.{u}) (I : C.Iter f i) := I.augmented.ElementName (apply Y i)

/-- Project Boolean events between augmented orders. -/
abbrev hom (I : C.Iter f i) (J : C.Iter f j) (ho : o ⊆ i) (h : i ⊆ j) (hj : j ⊆ δ) :=
  (L.answers I J ho h hj).pureHom h

theorem hom_comp (I : C.Iter f i) (J : C.Iter f j) (N : C.Iter f k)
    (ho : o ⊆ i) (hij : i ⊆ j) (hjk : j ⊆ k) (hk : k ⊆ δ) :
    (L.hom I J ho hij (fun _ h ↦ hk (hjk h))).comp
      (L.hom J N (fun _ h ↦ hij (ho h)) hjk hk) =
    L.hom I N ho (fun _ h ↦ hjk (hij h)) hk :=
  Mixing.pureHom_comp (K := N) (fun _ h ↦ L.mixing _ (hk h)) (L.sound.cut hk)
    _ _ _ hij hjk

end LabelPlan

end TopologyByExample.Forcing.CaptureIteration.Plan
