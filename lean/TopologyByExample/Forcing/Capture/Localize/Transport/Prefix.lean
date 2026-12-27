/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Joint
public import TopologyByExample.Forcing.Capture.Frame.Start.Prepared
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Tail
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Augment
public import TopologyByExample.Forcing.Capture.Localize.Transport.Descent

/-!
# Removing the tail pattern

Over the iteration extension the pattern forcing on the remaining
coordinates adds no countable subsets of ground sets. The trace
chain condition and sections therefore descend from the product.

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

variable {C : Plan M.carrier} (J : C.Iter f j)

/-- Complete an iteration generic to an augmented generic with the same countable sets. -/
theorem complete (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hH : IsGeneric J.poset H) :
    ∃ G, ∃ hG : IsGeneric J.augmented G,
      FixedCounts (M.extend _ hH).carrier (M.extend _ hG).carrier := by
  have he := sdiff_mem C.sys.coords J.mem
  have ht := (reflect_subset C.sys he C.sys.coords (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)).ccc hc
  have hn := J.suffix_noNew hc hH he (fun _ h ↦ h) (System.noNew ht)
  let N := M.extend _ hH
  let Q : ForcingPoset N.carrier := (C.sys.tail J.mem).lift (subset_genericExtension _ hH.one_mem)
  obtain ⟨K, hK, -⟩ := exists_generic N Q Q.one_mem_P
  refine ⟨_, joint_generic hH hK, ?_⟩
  rw [joint_extension hH hK]
  exact fixed_of_noNew hn hK

/-- The trace chain condition descends to the iteration alone. -/
theorem prefix_ccc (hx : X ∈ M.carrier) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (ht : ∀ G, ∀ hG : IsGeneric J.augmented G, TraceCCC (M.extend _ hG).carrier X)
    (hH : IsGeneric J.poset H) : TraceCCC (M.extend _ hH).carrier X := by
  obtain ⟨G, hG, hf⟩ := complete J hc hH
  exact ccc_down hf (subset_genericExtension _ hH.one_mem hx) (ht G hG)

/-- The section property descends to the iteration alone. -/
theorem prefix_sections (hx : X ∈ M.carrier) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hs : ∀ G, ∀ hG : IsGeneric J.augmented G, CaptureTraces.Sections (M.extend _ hG).carrier X)
    (hH : IsGeneric J.poset H) : CaptureTraces.Sections (M.extend _ hH).carrier X := by
  obtain ⟨G, hG, hf⟩ := complete J hc hH
  exact sections_down hf (subset_genericExtension _ hH.one_mem hx) (hs G hG)

end TopologyByExample.Forcing.CaptureTransport
