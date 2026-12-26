/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Transport.Prefix

/-!
# Localization in the iteration extension

For each Borel word the slalom found in the augmented model can be
trimmed to the countable alphabet relation. This gives an old slalom,
since adding the remaining patterns preserves countable subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureTraces CaptureIteration CapturePatterns
open CaptureStart CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {X j b w x y z v m n A B C T E F Y I J K L f g α β a p q r s t u : ZFSet.{u}}
  {D : ZFSet.{u} → ZFSet.{u} → Prop}

open PartitionForcing CaptureVertices

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- Old Borel words are still Borel in the comparison model. -/
theorem words_up (h : FixedCounts V W) (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (hy : Y ∈ V) (hf : Words V X m Y B F) : Words W X m Y B F := by
  refine ⟨h.sub hf.mem, ?_, ?_, fun j hj y hy ↦ (h.test_iff hx hm).mpr (hf.fibres j hj y hy)⟩
  · rw [tuples_ext h.sub hx hm, h.sequences hy]
    exact hf.func
  rw [tuples_ext h.sub hx hm]
  exact hf.allowed

/-- Localization descends, keeping the specified model for bounds and alphabets. -/
theorem localizes_down (h : FixedCounts V W) (hn : N ⊆ V) (hx : X ∈ V) (hl : Localizes N W X) :
    Localizes N V X := by
  intro m hm c hc Y B hb F hf
  obtain ⟨L, hl, ht⟩ := hl _ hm _ hc _ _ hb _ (words_up h hx hm (hn hb.values) hf)
  have hm₁ := h.sub (hn hb.mem)
  have hm₂ := inter_mem hl.mem hm₁
  have hs : L ∩ B ⊆ B := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have hs' : L ∩ B ⊆ L := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have hc' : IsCountableIn W B := by
    obtain ⟨f, hfm, hi⟩ := alphabet_countable hb
    exact ⟨f, h.sub (hn hfm), hi⟩
  have ho := h.old _ (hn hb.mem) _ hm₂ hs (isCountableIn_of_subset hm₂ hm₁ hs hc')
  refine ⟨_, ⟨ho, fun _ hh ↦ hl.sub (hs' hh),
    fun n ↦ (Set.encard_mono (slice_mono hs' n)).trans (hl.bound n)⟩, ?_⟩
  rw [tuples_ext h.sub hx hm] at ht
  intro t ht'
  exact (ht _ ht').mono fun n h ↦ ZFSet.mem_inter.mpr ⟨h,
    hf.allowed _ ht' (graph (hf.value (hn hb.values) ht') (zfNat_mem_omega n))⟩

/-- Localization at the augmented cut implies localization for the iteration alone. -/
theorem prefix_localizes {C : CaptureIteration.Plan M.carrier} (J : C.Iter f j)
    (hn : N ⊆ M.carrier) (hx : X ∈ M.carrier) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hl : ∀ G, ∀ hG : IsGeneric J.augmented G, Localizes N (M.extend _ hG).carrier X)
    (hH : IsGeneric J.poset H) : Localizes N (M.extend _ hH).carrier X := by
  obtain ⟨G, hG, hf⟩ := complete J hc hH
  have hs := subset_genericExtension _ hH.one_mem
  exact localizes_down hf (hn.trans hs) (hs hx) (hl G hG)

end TopologyByExample.Forcing.CaptureTransport
