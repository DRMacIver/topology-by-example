/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Outcome
public import TopologyByExample.Forcing.Capture.Frame.Start.Zero
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Examples.CountablyClosedForcing

/-!
# Preservation of a ground Souslin tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
variable {i j k f p q r A B T E X Y F Z d e w y z t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {G H : Set ZFSet.{u}}

/-- A tree whose product with the pattern order is ccc stays Souslin. -/
theorem Iter.souslin (I : C.Iter f C.κ)
    (hT : T ∈ M.carrier) (ht : IsBinarySouslinTreeIn M.carrier T)
    (hc : HasCCC M.carrier (prodPoset (C.sys.poset C.sys.coords) (b3SouslinTreePoset T hT ht)))
    (hG : IsGeneric I.poset G) : IsBinarySouslinTreeIn (M.extend _ hG).carrier T :=
  b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hT ht (I.prod_ccc hc) hG

open CaptureStart

variable {hX : X ∈ M.carrier} {hG : IsGeneric (prep hX) G} {ho : X.IsOrdinal}

/-- In a prepared plan the product hypothesis holds for every tree from the
ground before the preparation. -/
theorem Iter.old_tree (I : (plan hG ho).Iter f X)
    (hT : T ∈ M.carrier) (ht : IsBinarySouslinTreeIn M.carrier T) (hH : IsGeneric I.poset H) :
    IsBinarySouslinTreeIn ((M.extend _ hG).extend _ hH).carrier T := by
  have hm : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h := countablyClosed_preserves_souslin_tree M _ (prep_closed hX) hG hT ht
  exact I.souslin (hm hT) h
    (poset_prod_ccc hG (hm hX) (b3SouslinTreePoset_hasCCC T hT ht)) hH

/-- Existence of a Souslin tree survives the composite forcing. -/
theorem Iter.exists_souslin (I : (plan hG ho).Iter f X)
    (ht : ExistsBinarySouslinTreeIn M.carrier) (hH : IsGeneric I.poset H) :
    ExistsBinarySouslinTreeIn ((M.extend _ hG).extend _ hH).carrier := by
  obtain ⟨T, hT, ht⟩ := ht
  exact ⟨T, subset_genericExtension _ hH.one_mem (subset_genericExtension _ hG.one_mem hT),
    I.old_tree hT ht hH⟩

end Plan

end TopologyByExample.Forcing.CaptureIteration
