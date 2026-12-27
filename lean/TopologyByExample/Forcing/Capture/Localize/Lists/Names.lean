/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Localization
public import TopologyByExample.Forcing.Capture.Frame.Events.Induction
public import TopologyByExample.Forcing.Capture.Frame.Rank.Boolean
public import TopologyByExample.Forcing.Capture.Frame.Rank.Frame
public import TopologyByExample.Forcing.Capture.Localize.Lists.Lists

/-!
# Names of Borel words on a finite power

A ground function, indexed by the alphabet relation, gives a Borel
event for each potential letter. The events for one position form
a partition in every generic extension. The same is true of pure
values at a fixed stem of a fan.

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
  {X Y H S A B U J K L E T m n p q r z t x y a b i j k l s u v : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {c w d : ℕ → ℕ}

variable {P : ForcingPoset V.carrier} {F : CaptureFan.System V.carrier} {G : Set ZFSet.{u}}

open CaptureRank (Value)

/-- A name for a family of words, with one Borel name per letter. -/
structure Names (P : ForcingPoset V.carrier) (X m H E : ZFSet.{u}) : Prop where
  /-- The code for the family is in the ground model. -/
  mem : E ∈ V.carrier
  /-- Each letter is a Borel event. -/
  borel : ∀ a ∈ H, Borel P X m (apply E a)
  /-- The events partition each column on every tuple. -/
  reads : ∀ G, IsGeneric P G → ∀ t ∈ tuples V.carrier X m, ∀ j ∈ ZFSet.omega,
    ∃! y, ZFSet.pair j y ∈ H ∧ Happens (apply E (ZFSet.pair j y)) G t

/-- The answer at a stem to the event associated with a possible letter. -/
def Answer (F : CaptureFan.System V.carrier) (E s p t : ZFSet.{u}) :=
  Value F (At (apply E p)) s t

/-- Pure answers are uniformly definable. -/
theorem def_answer (he : E ∈ V.carrier) : Definable3 V.carrier (Answer F E) := by
  have hp := F.poset.P_mem
  have h₁ := trans hp F.poset.one_mem_P
  unfold Answer Value CaptureFan.System.Pure CaptureFan.System.Often
  zfdef [def_at, def_app, app_mem, F.definable_stem, definable_le F.poset]

/-- Each positive answer is inherited by a large set of children. -/
theorem Answer.large (h : Answer F E s p t) :
    Large (F.fan s) fun l ↦ Answer F E (snoc s l) p t := by
  obtain ⟨q, hq, hqs, hf⟩ := CaptureRank.value_iff.mp h
  refine ⟨CreatureQSet.lab q s, hqs.2.2 _ hqs.1 (fun _ h ↦ h), fun l hl ↦ ?_⟩
  have hsl := (ZFSet.mem_sep.mp hl).2
  obtain ⟨hle, hs⟩ := hqs.cone hq hsl (subset_snoc _ _)
  exact CaptureRank.value_iff.mpr ⟨_, hle.mem_left, hs, hf.mono hle⟩

namespace Names

variable (h : Names F.poset X m H E)
include h

/-- Two pure answers to the same question cannot prescribe different letters. -/
theorem unique (hx : X ∈ V.carrier) (hm : m ∈ ZFSet.omega) (ht : t ∈ tuples V.carrier X m)
    (hj : j ∈ ZFSet.omega) (hu : ZFSet.pair j x ∈ H) (hv : ZFSet.pair j y ∈ H)
    (h₁ : Answer F E s (ZFSet.pair j x) t) (h₂ : Answer F E s (ZFSet.pair j y) t) : x = y := by
  have htv := trans (tuples_mem _ hx _ (trans omega_mem hm)) ht
  obtain ⟨p, hp, hps, hp'⟩ := CaptureRank.value_iff.mp h₁
  obtain ⟨q, hq, hqs, hq'⟩ := CaptureRank.value_iff.mp h₂
  obtain ⟨r, hr, hrp, hrq⟩ := hps.compat hp hqs hq
  obtain ⟨G, hG, hrg⟩ := exists_generic V F.poset hr
  exact (h.reads G hG _ ht _ hj).unique
    ⟨hu, hp'.truth (h.borel _ hu).mem htv hG (hG.upward hrg hp hrp)⟩
    ⟨hv, hq'.truth (h.borel _ hv).mem htv hG (hG.upward hrg hq hrq)⟩

/-- At a fixed stem the finitely many alternatives admit a pure decision. -/
theorem exists_answer (hmv : M ⊆ V.carrier) (ha : Alphabet M Y H)
    (hx : X ∈ V.carrier) (hm : m ∈ ZFSet.omega) (hs : s ∈ finSeqs ZFSet.omega)
    (ht : t ∈ tuples V.carrier X m) (hj : j ∈ ZFSet.omega) :
    ∃ y ∈ Y, ZFSet.pair j y ∈ H ∧ Answer F E s (ZFSet.pair j y) t := by
  have htv := trans (tuples_mem _ hx _ (trans omega_mem hm)) ht
  have hjv := trans (omega_mem (M := V.carrier)) hj
  let A := ZFSet.sep (fun y ↦ ZFSet.pair j y ∈ H) Y
  have ha' : A ∈ V.carrier := slice_sep_mem (hmv ha.mem) (hmv ha.values) hjv
  have hf : A.toSet.Finite := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    exact (ha.finite n).subset fun _ h ↦ (ZFSet.mem_sep.mp h).2
  obtain ⟨p, hp, hps⟩ := CaptureRank.stem F hs
  have hev := h.mem
  have hv := hmv ha.mem
  let R (p y : ZFSet.{u}) := ZFSet.pair j y ∈ H ∧ At (apply E (ZFSet.pair j y)) p t
  have hd : Definable2 V.carrier R := by unfold R; zfdef [def_at, def_app, app_mem]
  obtain ⟨y, hy, q, hq, -, hqs, hh⟩ := CaptureFan.System.pure_finite_of_down hp hps hd ha' hf
    (fun _ _ _ h' hl ↦ ⟨h'.1, (h.borel _ h'.1).down hl h'.2⟩) fun r hr ↦ by
      obtain ⟨G, hG, hrg⟩ := exists_generic V F.poset hr.mem_left
      obtain ⟨y, ⟨hy, hh⟩, -⟩ := h.reads _ hG _ ht _ hj
      obtain ⟨q, -, hqr, ha'⟩ := (h.borel _ hy).toCode.meet hG.toIsFilter hrg hh
      exact ⟨_, hqr, y, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (ha.sub hy)).2, hy⟩, hy, ha'⟩
  obtain ⟨hy', hhy⟩ := ZFSet.mem_sep.mp hy
  refine ⟨y, hy', hhy, CaptureRank.value_iff.mpr ⟨_, hq, hqs, fun r hr hl ↦ ?_⟩⟩
  obtain ⟨u, hu, hur, -, ha'⟩ := hh r hr hl
  exact ⟨u, hu, hur, ha'⟩

end Names

end TopologyByExample.Forcing.CaptureLists
