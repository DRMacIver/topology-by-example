/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Product.Extension
public import TopologyByExample.Forcing.Capture.Frame.Events.Borel
public import TopologyByExample.Forcing.Capture.Frame.Start.Prepared
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Tail
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Pattern
public import TopologyByExample.Forcing.Capture.Iteration.Succ.Freeze
public import TopologyByExample.Forcing.Capture.Iteration.Succ.Support

/-!
# Reading supported truth by a Borel event

A generic tail through a settling pattern yields a Borel test for
the frozen event. Since the tail forcing adds no countable subsets
of old sets, this test is already Borel in the prefix extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSucc

open TransitiveModel CaptureTraces CaptureIteration CapturePatterns
open CaptureStart CaptureEvents

variable {M : CTM.{u}} {C : Plan M.carrier} {G H K : Set ZFSet.{u}}
  {X i j b w x y z v m n A B D S T E F Y L f g α β a p q r s t u U R : ZFSet.{u}}

variable {I : C.Iter f i}

/-- A tail generic over the prefix preserves countable subsets of old sets. -/
theorem joint_fixed (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hG : IsGeneric I.poset G)
    (hH : IsGeneric ((C.sys.tail I.mem).lift (subset_genericExtension _ hG.one_mem) :
      ForcingPoset (M.extend _ hG).carrier) H) :
    FixedCounts (M.extend _ hG).carrier (M.extend I.augmented (joint_generic hG hH)).carrier := by
  have he := sdiff_mem C.sys.coords I.mem
  have ht := (reflect_subset C.sys he C.sys.coords (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)).ccc hc
  have hn := I.suffix_noNew hc hG he (fun _ h ↦ h) (System.noNew ht)
  rw [joint_extension hG hH]
  exact fixed_of_noNew hn hH

/-- Freezing at a settling pattern preserves the Borel property. -/
theorem Settles.borel (h : Settles I (tuples M.carrier X m) E y)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (he : Borel I.augmented X m E) (hy : y ∈ (C.sys.tail I.mem).P) :
    Borel I.poset X m (freeze I y (tuples M.carrier X m) E) := by
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  refine Borel.of_happens (freeze_code hy hT he.mem) hx hm fun G hG ↦ ?_
  let N := M.extend _ hG
  let Q : ForcingPoset N.carrier := (C.sys.tail I.mem).lift (subset_genericExtension _ hG.one_mem)
  obtain ⟨H, hH, hy'⟩ := exists_generic N Q hy
  have hf := joint_fixed hc hG hH
  have hx' := subset_genericExtension _ hG.one_mem hx
  exact ((hf.test_iff hx' hm).mp (he.happens hx hm (joint_generic hG hH))).of_iff
    fun _ _ ↦ (h.happens hT he.toCode hG hH hy').symm

/-- For any complete assignment of tail patterns, supported truth of a Borel event
is forcing of a single Borel event on the prefix. -/
theorem read_supported (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Borel I.augmented X m E) (hs : C.Pattern i s) :
    ∃ F, Borel I.poset X m F ∧ ∀ t ∈ tuples M.carrier X m, ∀ p,
      I.Supported s E p t ↔ CaptureEvents.Forces I.poset F p t := by
  obtain ⟨S, hv, hsub, hcnt, hh⟩ := countable_tail hc
    (cylinders_basis hx (trans omega_mem hm)) he
  obtain ⟨y, hy, hys, hd⟩ := hs.covers _ hv hsub hcnt
  have h := hh _ hy hd
  exact ⟨_, h.borel hc hx hm he hy, fun _ ht _ ↦ h.supported hy hs.fn hys ht⟩

end TopologyByExample.Forcing.CaptureSucc
