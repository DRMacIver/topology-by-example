/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetSpread.Branches
public import TopologyByExample.Theorems.SpreadClosures
public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.PiBases
import Mathlib.Tactic.TypeStar

/-!
# Strongly Choquet spaces of countable spread under PFA

The simultaneous plays contradict the countable covering property for closures.
Consequently, countably many nonempty open sets suffice to refine the closures
of all nonempty open sets. In semiregular spaces and in quasi-regular spaces
this supplies a countable π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ChoquetSpread

variable {X : Type*} [TopologicalSpace X]

variable [StronglyChoquetSpace X] [CountableSpread X]

/-- Under PFA there is a countable family of nonempty open sets refining all
closures of nonempty open sets. -/
theorem small (hp : SetTheory.PFA) : Small (univ : Set X) := by
  by_contra h
  obtain ⟨O, ho, hn, hl⟩ := exists_large h
  obtain ⟨P⟩ := exists_plan ho hn hl
  obtain ⟨S, hs, hx⟩ := branches (SetTheory.martinsAxiomKappa_alephOne_of_pfa hp) P
  obtain ⟨D, hd, hc⟩ := NoS.pfa_closures hp (fun i : S ↦ (P.c i).tree.box [])
    (fun i ↦ (P.c i).tree.isOpen [])
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hd.image Subtype.val)
  obtain ⟨i, hi, hlt⟩ := hs b
  obtain ⟨x, hxi, hn'⟩ := hx i hi
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hc (mem_iUnion.mpr ⟨⟨i, hi⟩, hxi⟩))
  exact hn' j j.property ((hb (mem_image_of_mem _ hj)).trans_lt hlt) hxj

/-- Under PFA every semiregular strongly Choquet space of countable spread has
countable π-weight. -/
theorem semiregular [SemiregularSpace X] (hp : SetTheory.PFA) : CountablePiWeight X := by
  obtain ⟨D, hd, ho, he⟩ := small (X := X) hp
  refine ⟨D, ⟨ho, ?_⟩, hd⟩
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, hxv, hvu⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open hx hu
  have hv' : interior (closure V) = V := hv
  obtain ⟨A, ha, hav⟩ := he V (SemiregularSpace.isTopologicalBasis.isOpen hv) ⟨x, hxv⟩
    (subset_univ V)
  exact ⟨A, ha, (interior_maximal hav (ho A ha).1).trans (hv'.symm ▸ hvu)⟩

/-- Under PFA every quasi-regular strongly Choquet space of countable spread has
countable π-weight. -/
theorem quasiRegular (hp : SetTheory.PFA) (h : QuasiRegularSpace X) : CountablePiWeight X := by
  obtain ⟨D, hd, ho, he⟩ := small (X := X) hp
  refine ⟨D, ⟨ho, ?_⟩, hd⟩
  intro U hu hn
  obtain ⟨V, hv, hvn, hcl⟩ := h U hu hn
  obtain ⟨A, ha, hav⟩ := he V hv hvn (subset_univ V)
  exact ⟨A, ha, hav.trans hcl⟩

end TopologyByExample.ChoquetSpread
