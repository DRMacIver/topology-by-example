/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Minimality
public import TopologyByExample.Forcing.Boolean.Product.Generic
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Division

/-!
# The extension by the two factors

Every condition in the preparation is tested by checking all its
assignments on each side separately. Thus both factors together recover
the full generic filter.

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

namespace Division

/-- Restrictions of generic assignments occur in the generic of the smaller
preparation. -/
theorem restrict_anchor {hD : D ∈ M.carrier} (hG : IsGeneric (prep hD true) G)
    (hE : E ∈ M.carrier) (he : E ⊆ D) (hs : s ∈ anchors hG) :
    restrict s E ∈ anchors (prep_project_generic hG hE he) := by
  have ha := anchors_sub hG hs
  have hb := restrict_assignment hD hE ha
  refine (mem_anchors_project hG hE he).mpr
    ⟨mem_anchors_of_coherent (assignments_mono hE hD he hb) ?_, hb⟩
  exact fun _ h ↦ ((generic_system hG).coh _ hs _ h).mono
    (fun _ hx ↦ (mem_restrict.mp hx).1) (fun _ hx ↦ hx)

variable (d : Division M.carrier D E F) (hG : IsGeneric (prep d.whole true) G)
include d hG

/-- Membership of an assignment is determined separately on the two sides. -/
theorem anchor_iff (hs : s ∈ assignments M.carrier D true) :
    s ∈ anchors hG ↔ restrict s E ∈ anchors (d.first hG) ∧
      restrict s F ∈ anchors (d.snd hG) := by
  refine ⟨fun h ↦ ⟨restrict_anchor hG d.left d.sub_left h,
    restrict_anchor hG d.right d.sub_right h⟩, fun ⟨ha, hb⟩ ↦ mem_anchors_of_coherent hs ?_⟩
  intro t ht
  have h₁ := (generic_system (d.first hG)).coh _ ha _ (restrict_anchor hG d.left d.sub_left ht)
  have h₂ := (generic_system (d.snd hG)).coh _ hb _ (restrict_anchor hG d.right d.sub_right ht)
  refine (Set.Finite.union h₁ h₂).subset ?_
  rintro i ⟨x, y, hx, hy, hn⟩
  have hi := dom_sub d.whole hs (mem_dom.mpr ⟨_, hx⟩)
  rw [d.eq, ZFSet.mem_union] at hi
  rcases hi with h | h
  · exact .inl ⟨x, y, pair_mem_restrict.mpr ⟨hx, h⟩, pair_mem_restrict.mpr ⟨hy, h⟩, hn⟩
  exact .inr ⟨x, y, pair_mem_restrict.mpr ⟨hx, h⟩, pair_mem_restrict.mpr ⟨hy, h⟩, hn⟩

/-- The suffix preparation is generic over the prefix preparation. -/
theorem second :
    IsGeneric ((prep d.right true).lift (subset_genericExtension _ (d.first hG).one_mem) :
      ForcingPoset (M.extend _ (d.first hG)).carrier) (prep_project d.right G true) :=
  second_generic (d.first hG) (d.snd hG) (d.product hG)

/-- The extension by the whole order equals the iterated extension. -/
theorem rectangle : (M.extend _ hG).carrier =
    ((M.extend _ (d.first hG)).extend _ (d.second hG)).carrier := by
  let N := M.extend _ (d.first hG)
  let W := N.extend _ (d.second hG)
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension _ (d.first hG).one_mem
  have hNW : N.carrier ⊆ W.carrier := subset_genericExtension _ (d.second hG).one_mem
  have hMW := Set.Subset.trans hMN hNW
  refine Set.Subset.antisymm (genericExtension_subset_of_mem _ hG.subset hMW ?_) ?_
  · have hE : anchors (d.first hG) ∈ W.carrier := hNW (generic_system (d.first hG)).mem
    have hF : anchors (d.snd hG) ∈ W.carrier :=
      sUnion_mem (genericSet_mem_genericExtension _ (d.second hG).toIsFilter)
    have hE' := hMW d.left
    have hF' := hMW d.right
    have hm : genericSet (prep d.whole true) G =
        ZFSet.sep (fun a ↦ ∀ s ∈ a, restrict s E ∈ anchors (d.first hG) ∧
          restrict s F ∈ anchors (d.snd hG)) (prep d.whole true).P := by
      ext a
      rw [mem_genericSet hG.subset, ZFSet.mem_sep]
      constructor
      · intro ha
        have hp := hG.subset ha
        exact ⟨hp, fun s hs ↦ (d.anchor_iff hG ((mem_prep.mp hp).2.1 hs)).mp
          (mem_anchors.mpr ⟨_, ha, hs⟩)⟩
      rintro ⟨hp, ha⟩
      exact (mem_generic_iff (hG := hG) hp).mpr fun s hs ↦
        (d.anchor_iff hG ((mem_prep.mp hp).2.1 hs)).mpr (ha s hs)
    rw [hm]
    exact sep_mem_of_definable (by zfdef) (hMW (prep d.whole true).P_mem)
  have hN : N.carrier ⊆ (M.extend _ hG).carrier := prep_project_subset hG d.left d.sub_left
  apply genericExtension_subset_of_mem _ (d.second hG).subset hN
  have hF : (M.extend _ (d.snd hG)).carrier ⊆ (M.extend _ hG).carrier :=
    prep_project_subset hG d.right d.sub_right
  exact hF (genericSet_mem_genericExtension _ (d.snd hG).toIsFilter)

end Division

end TopologyByExample.Forcing.CaptureWide
