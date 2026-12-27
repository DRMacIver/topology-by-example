/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Successor
public import TopologyByExample.Forcing.Capture.Localize.Lists.Lists
public import TopologyByExample.Forcing.Capture.Localize.Lists.Names

/-!
# Listing changes of the pure value

At a fixed node the pure values at its children are Borel words.
Their filter limits are the values at the node itself. A common list
therefore controls all changes on a large set of successors for each
tuple.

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

open CreatureQSet (definable_snoc snoc_mem_model)

/-- On a suitable set of children, the only possible new values are listed ones. -/
def Safe (F : CaptureFan.System V.carrier) (H E L t s l : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega, ∀ y ∈ V.carrier, ZFSet.pair j y ∈ H →
    Answer F E (snoc s l) (ZFSet.pair j y) t →
    ZFSet.pair j y ∈ L ∨ Answer F E s (ZFSet.pair j y) t

namespace Names

variable (h : Names F.poset X m H E)
include h

/-- Pure answers are Borel throughout the tree. -/
theorem test (hx : X ∈ V.carrier) (hm : m ∈ ZFSet.omega)
    (hc : TraceCCC V.carrier X) (hl : CaptureRank.Limits F X m)
    (hs : s ∈ finSeqs ZFSet.omega) (hp : p ∈ H) :
    Test V.carrier X m (Answer F E s p) :=
  CaptureRank.successor hx hm hc hl (h.borel _ hp) hs

/-- The pure answers on the immediate children form Borel rows. -/
theorem rows (hx : X ∈ V.carrier) (hm : m ∈ ZFSet.omega)
    (hc : TraceCCC V.carrier X) (hl : CaptureRank.Limits F X m)
    (hs : s ∈ finSeqs ZFSet.omega) :
    Rows V.carrier X m H (fun l ↦ Answer F E (snoc s l)) := by
  have hv := trans (finSeqs_mem_of_mem (omega_mem (M := V.carrier))) hs
  exact ⟨by zfdef [def_answer (F := F) h.mem, definable_snoc, snoc_mem_model],
    fun _ hk _ hp ↦ h.test hx hm hc hl (snoc_mem_finSeqs hs hk) hp,
    fun _ _ _ ht _ hj _ _ hu hv ↦ h.unique hx hm ht hj hu hv⟩

/-- A slalom covering changes on one step for every tuple. -/
theorem change_list (hmv : M ⊆ V.carrier) (hb : Base V.carrier X S)
    (hs : Sections V.carrier X) (hm : m ∈ ZFSet.omega)
    (hc : TraceCCC V.carrier X) (hl : CaptureRank.Limits F X m)
    (hu : s ∈ finSeqs ZFSet.omega)
    (hf : Capture.Trace.Lists M V.carrier S (tests V.carrier X S) (F.fan s))
    (hw : Budget M c) (ha : Alphabet M Y H) :
    ∃ L, Slim V.carrier Y c L ∧ ∀ t ∈ tuples V.carrier X m, Large (F.fan s) (Safe F H E L t s) := by
  have hd := F.ultra _ hu
  obtain ⟨L, hL, h'⟩ := (h.rows hb.mem_X hm hc hl hu).lists hmv hb hs hm hd hf hw ha
  refine ⟨L, hL, fun t ht ↦ ?_⟩
  obtain ⟨A, hA, hh⟩ := h' _ ht
  refine ⟨A, hA, fun l hl j hj y _ hy h₂ ↦ ?_⟩
  rcases hh _ hl _ hj _ hy h₂ with h₁ | ⟨B, hB, h₁⟩
  · exact .inl h₁
  obtain ⟨x, -, hx, han⟩ := h.exists_answer hmv ha hb.mem_X hm hu ht hj
  obtain ⟨D, hD, h₃⟩ := han.large
  obtain ⟨k, -, -, hk⟩ := hd.unbounded _ (hd.inter _ hB _ hD) _ ZFSet.omega_zero
  obtain ⟨hk₁, hk₂⟩ := ZFSet.mem_inter.mp hk
  obtain rfl := h.unique hb.mem_X hm ht hj hx hy (h₃ _ hk₂) (h₁ _ hk₁)
  exact .inr han

end Names

end TopologyByExample.Forcing.CaptureLists
