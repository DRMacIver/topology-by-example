/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Lists.Pure
public import TopologyByExample.Forcing.Capture.Localize.Transport.Cone
public import TopologyByExample.Forcing.Capture.Frame.Events.Borel

/-!
# Reading a word in a generic extension

A family of words parametrized by tuples is specified by a set
of letter and tuple pairs. Read this set by a single product event
and each letter by its corresponding row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRead

open TransitiveModel CaptureTraces CaptureLists CaptureVertices
open CaptureTransport CaptureEvents PartitionForcing
open Capture.Trace (Alphabet Budget)
open Filter (atTop)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {c : ℕ → ℕ}

/-- The open code reads precisely the true letter and tuple pairs. -/
structure Reads (hG : IsGeneric P G) (X m H F E : ZFSet.{u}) : Prop where
  /-- The code has the right domain. -/
  code : Code P (ZFSet.prod H (tuples M.carrier X m)) E
  /-- Each true event is membership in the corresponding word, and conversely. -/
  value : ∀ a ∈ H, ∀ t ∈ tuples M.carrier X m, Happens E G (ZFSet.pair a t) ↔ a ∈ apply F t

/-- The raw name does not need to work in any other extension. -/
theorem raw (hG : IsGeneric P G) (hh : H ∈ M.carrier) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (hf : F ∈ (M.extend _ hG).carrier) :
    ∃ E, Reads hG X m H F E := by
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  have hd : Definable2 (M.extend _ hG).carrier fun a t ↦ a ∈ apply F t := by
    zfdef [def_app, app_mem]
  obtain ⟨E, he, hh⟩ := read hG (prod_mem hh ht)
    (pairSep_mem hd (hs hh) (hs ht)) Filling.pairSep_subset
  refine ⟨E, he, fun a ha t ht ↦ ?_⟩
  rw [← he.eval_iff, hh, Filling.pair_mem_pairSep]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨ha, ht, h⟩⟩

namespace Reads

variable {hG : IsGeneric P G} (h : Reads hG X m H F E)
include h

/-- The interpretation of each row is a Borel set. -/
theorem borel (ha : Alphabet M.carrier Y H) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hf : Words (M.extend _ hG).carrier X m Y H F) (hp : p ∈ H) :
    eval (tuples M.carrier X m) (row P (tuples M.carrier X m) E p) G ∈
      CaptureTraces.borel (M.extend _ hG).carrier X m := by
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ha.sub hp)
  have hb := hf.fibres i hi y hy
  rw [Test, tuples_ext hs hx hm] at hb
  suffices he : eval (tuples M.carrier X m) (row P (tuples M.carrier X m) E (ZFSet.pair i y)) G =
      ZFSet.sep (fun t ↦ apply (apply F t) i = y) (tuples M.carrier X m) by
    rw [he]
    exact hb
  ext t
  rw [eval, ZFSet.mem_sep, ZFSet.mem_sep, happens_row h.code]
  refine and_congr_right fun ht ↦ ?_
  have ht' : t ∈ tuples (M.extend _ hG).carrier X m := by rw [tuples_ext hs hx hm]; exact ht
  have hff := hf.value (hs ha.values) ht'
  rw [h.value _ hp _ ht]
  exact ⟨apply_eq_of_mem (isFunction_of_isFunc hff), fun e ↦ e ▸ graph hff hi⟩

end Reads

end TopologyByExample.Forcing.CaptureRead
