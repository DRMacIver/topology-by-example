/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.Limit
public import TopologyByExample.Forcing.CaptureTransport.Descent

/-!
# Descending trace properties from augmented wide orders

At any safe cut `K` of a wide iteration, the tail pattern order adds
no countable subsets of ground sets over the prefix extension
(`CaptureWide.Safe.after`). The trace chain condition and the section
property therefore descend directly from `K.augmented` to `K.poset`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureTraces CaptureEvents CapturePatterns CaptureRank
open CaptureLocate CaptureWide CaptureStart CaptureTransport
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {i j k δ f p q r a b u w s t T E F Z d n m l A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ}

/-- Complete a wide prefix generic to an augmented generic with unchanged countable sets. -/
theorem complete_wide (K : C.Iter f δ) (hSafe : Safe K) (hH : IsGeneric K.poset H) :
    ∃ G, ∃ hG : IsGeneric K.augmented G,
      FixedCounts (M.extend _ hH).carrier (M.extend _ hG).carrier := by
  let N := M.extend _ hH
  let Q : ForcingPoset N.carrier := (C.sys.tail K.mem).lift (subset_genericExtension _ hH.one_mem)
  obtain ⟨K', hK', -⟩ := exists_generic N Q Q.one_mem_P
  refine ⟨joint H K', joint_generic hH hK', ?_⟩
  rw [joint_extension hH hK']
  exact fixed_of_noNew (hSafe.after hH) hK'

/-- The trace chain condition descends from `K.augmented` to `K.poset` at a safe cut. -/
theorem prefix_ccc_wide (K : C.Iter f δ) (hSafe : Safe K) (hx : X ∈ M.carrier)
    (ht : ∀ G, ∀ hG : IsGeneric K.augmented G, TraceCCC (M.extend _ hG).carrier X)
    (hH : IsGeneric K.poset H) : TraceCCC (M.extend _ hH).carrier X := by
  obtain ⟨G, hG, hf⟩ := complete_wide K hSafe hH
  exact ccc_down hf (subset_genericExtension _ hH.one_mem hx) (ht G hG)

/-- The section property descends from `K.augmented` to `K.poset` at a safe cut. -/
theorem prefix_sections_wide (K : C.Iter f δ) (hSafe : Safe K) (hx : X ∈ M.carrier)
    (hs : ∀ G, ∀ hG : IsGeneric K.augmented G, CaptureTraces.Sections (M.extend _ hG).carrier X)
    (hH : IsGeneric K.poset H) : CaptureTraces.Sections (M.extend _ hH).carrier X := by
  obtain ⟨G, hG, hf⟩ := complete_wide K hSafe hH
  exact sections_down hf (subset_genericExtension _ hH.one_mem hx) (hs G hG)

end TopologyByExample.Forcing.CaptureWideModels
