/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Ground
public import TopologyByExample.Forcing.Capture.Localize.Lists.Changes
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Selecting slaloms throughout the tree

At each node choose a slalom controlling the changes of pure
values. Merge these into a single slalom eventually containing
each local one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLists

open TransitiveModel CaptureVertices CaptureTraces CaptureFrame
open PartitionForcing CaptureEvents
open Capture.Trace (Alphabet Budget Numbering Large)
open Filter (atTop)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {X Y H S B L E T m n r t s u : ZFSet.{u}} {c : ℕ → ℕ}

variable {F : CaptureFan.System V.carrier}

open CreatureQSet (snoc_mem_model)

/-- The list covers all changes at the given node for each tuple on a
large set of children. -/
def Changes (F : CaptureFan.System V.carrier) (T H E s L : ZFSet.{u}) :=
  ∀ t ∈ T, Large (F.fan s) (Safe F H E L t s)

/-- Coverage of changes at a node is first-order. -/
theorem def_changes (ht : T ∈ V.carrier) (hh : H ∈ V.carrier) (he : E ∈ V.carrier) :
    Definable2 V.carrier (Changes F T H E) := by
  unfold Changes Safe Capture.Trace.Large
  zfdef [def_answer (F := F) he, F.defn, F.mem, definable_snoc, snoc_mem_model]

/-- A single list eventually contains suitable slaloms for every stem. -/
theorem Names.select (h : Names F.poset X m H E) (hmv : M ⊆ V.carrier)
    (hb : Base V.carrier X S) (hs : Sections V.carrier X) (hm : m ∈ ZFSet.omega)
    (hc : TraceCCC V.carrier X) (hl : CaptureRank.Limits F X m)
    (hf : ∀ s ∈ finSeqs ZFSet.omega, Capture.Trace.Lists M V.carrier S
      (tests V.carrier X S) (F.fan s))
    (hw : Budget M c) (ha : Alphabet M Y H) :
    ∃ L, Slim V.carrier Y c L ∧ ∀ s ∈ finSeqs ZFSet.omega, ∃ D,
      Changes F (tuples V.carrier X m) H E s D ∧ ∀ᶠ n in atTop, slice D n ⊆ slice L n := by
  obtain ⟨r, hr, hrc⟩ := hw.root
  obtain ⟨ρ, hρ⟩ := hr.code
  have ht := tuples_mem _ hb.mem_X _ (trans omega_mem hm)
  have hy := hmv ha.values
  have hd := def_changes (F := F) ht (hmv ha.mem) h.mem
  have hv := finSeqs_mem_of_mem (omega_mem (M := V.carrier))
  obtain ⟨f, hfv, hff, hh⟩ := exists_selector_of_definable hv
    (slaloms_mem hy (hρ.mono hmv)) hd (by
      intro s hs'
      obtain ⟨B, hB, h₂⟩ := h.change_list hmv hb hs hm hc hl hs' (hf _ hs') hr ha
      exact ⟨_, (mem_slaloms hy).mpr hB, h₂⟩)
  obtain ⟨L, hL, hl⟩ := merge hy (ran_mem hfv)
    (isCountableIn_ran hv isCountableIn_finSeqs_omega hfv hff)
    (fun _ h ↦ (ZFSet.pair_mem_prod.mp (hff.1 (mem_ran.mp h).choose_spec)).2)
    (hρ.mono hmv) hr.grows hr.one hrc
  exact ⟨L, hL, fun _ hs ↦ ⟨_, hh _ hs, hl _ (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hs⟩)⟩⟩

end TopologyByExample.Forcing.CaptureLists
