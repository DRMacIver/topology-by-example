/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Minimality
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Threads

/-!
# The closed presentation of the pattern extension

The projections of the marked generic recover both filters. Conversely
the marked pairs in the two filters form an internal set, so adjoining
the two filters gives exactly the extension by the closed marked order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {G H H' : Set ZFSet.{u}}
variable {D E F X Y B a b c s t r p q j i f : ZFSet.{u}}

variable {hD : D ∈ M.carrier}
variable (hG : IsGeneric (prep hD true) G) (hH : IsGeneric (threads hG) H)
include hH

/-- First coordinate of the marked generic. -/
theorem paired_dom : dom (genericSet (distinguished hD) (paired hD G H)) =
    genericSet (prep hD true) G := by
  ext a
  rw [mem_dom, mem_genericSet hG.subset]
  constructor
  · rintro ⟨s, hs⟩
    exact (mem_paired.mp ((mem_genericSet (paired_generic hG hH).subset).mp hs)).2.1
  intro ha
  obtain ⟨s, hs, -, hm⟩ := span hG hH ha hH.one_mem
  exact ⟨s, (mem_genericSet (paired_generic hG hH).subset).mpr
    (mem_paired.mpr ⟨hm, ha, hs⟩)⟩

/-- Second coordinate of the marked generic. -/
theorem paired_ran : ran (genericSet (distinguished hD) (paired hD G H)) =
    genericSet (threads hG) H := by
  ext s
  rw [mem_ran, mem_genericSet hH.subset]
  constructor
  · rintro ⟨a, ha⟩
    exact (mem_paired.mp ((mem_genericSet (paired_generic hG hH).subset).mp ha)).2.2
  intro hs
  have hm : Marked hD ∅ s true :=
    ⟨empty_mem_families hD, anchors_sub hG (in_generic hG hH hs), by simp, by simp⟩
  exact ⟨_, (mem_genericSet (paired_generic hG hH).subset).mpr
    (mem_paired.mpr ⟨hm, hG.one_mem, hs⟩)⟩

/-- Equality of the two extensions. -/
theorem paired_extension : ((M.extend _ hG).extend _ hH).carrier =
    (M.extend _ (paired_generic hG hH)).carrier := by
  let W := M.extend _ (paired_generic hG hH)
  let N := M.extend _ hG
  let L := N.extend _ hH
  have hN : M.carrier ⊆ N.carrier := subset_genericExtension _ hG.one_mem
  have hL : N.carrier ⊆ L.carrier := subset_genericExtension _ hH.one_mem
  have hW : M.carrier ⊆ W.carrier := subset_genericExtension _ (paired_generic hG hH).one_mem
  have hK : genericSet (distinguished hD) (paired hD G H) ∈ W.carrier :=
    genericSet_mem_genericExtension _ (paired_generic hG hH).toIsFilter
  have hNW : N.carrier ⊆ W.carrier := genericExtension_subset_of_mem _
    hG.subset hW ((paired_dom hG hH) ▸ dom_mem hK)
  refine Set.Subset.antisymm (genericExtension_subset_of_mem _
    hH.subset hNW ((paired_ran hG hH) ▸ ran_mem hK))
      (genericExtension_subset_of_mem _ (paired_generic hG hH).subset (Set.Subset.trans hN hL) ?_)
  have hG' : genericSet (prep hD true) G ∈ L.carrier :=
    hL (genericSet_mem_genericExtension _ hG.toIsFilter)
  have hH' : genericSet (threads hG) H ∈ L.carrier :=
    genericSet_mem_genericExtension _ hH.toIsFilter
  have he : genericSet (distinguished hD) (paired hD G H) =
      ZFSet.sep (fun x ↦ ∃ a ∈ genericSet (prep hD true) G, ∃ s ∈ genericSet (threads hG) H,
        x = ZFSet.pair a s) (marked hD true) := by
    ext x
    rw [mem_genericSet (paired_generic hG hH).subset, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun _ ↦
      and_congr (mem_genericSet hG.subset).symm (exists_congr fun _ ↦
        and_congr_left' (mem_genericSet hH.subset).symm)
  rw [he]
  exact sep_mem_of_definable (by zfdef) (hL (hN (marked_mem hD true)))

end TopologyByExample.Forcing.CaptureWide
