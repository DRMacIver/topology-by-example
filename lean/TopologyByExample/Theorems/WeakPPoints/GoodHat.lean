/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Trim
public import TopologyByExample.Theorems.WeakPPoints.PairConstraints

/-!
# Exact refinements from a hat function

A single hat can demand both the colours for goodness and those for the
pair constraints. Regularity then removes all small errors from the former.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter
open LinkedFilters

variable {κ : Cardinal.{0}} {X L C : Type} {p : Uniform X κ}

/-- A larger finite list of colours gives the property for any smaller list. -/
theorem HatPoint.mono {H H' : Hat L C} (h : HatPoint H p)
    (hw : ∀ s, H' s ⊆ H s) : HatPoint H' p := by
  intro B hb
  let U (s : Finset C) := ⋂ t ∈ s.powerset, B t
  have hu (s) : U s ∈ p.val :=
    (biInter_finset_mem (f := (p.val : Filter X)) _).mpr fun t _ ↦ hb t
  obtain ⟨D, hd, he⟩ := h U hu
  refine ⟨D, hd, fun s hs ↦ (he s hs).mono ?_⟩
  rintro x ⟨hx, hn⟩
  exact ⟨hx, fun hm ↦ hn (mem_iInter₂.mp hm _ (Finset.mem_powerset.mpr (hw s)))⟩

/-- Pull back the labels along an embedding of the colours. -/
def inverseHat (e : C ↪ L) : Hat L C := fun s ↦ s.preimage e e.injective.injOn

/-- The hatpoint property for an inverse image hat gives Keisler goodness
on the colour set. -/
theorem HatPoint.good (hr : κ.IsRegular) {e : Index κ ↪ L} (h : HatPoint (inverseHat e) p) :
    Good p.val (Index κ) := by
  intro B hb
  obtain ⟨D, hd, he⟩ := h B hb
  apply exact_refinement (p := p) hr (D ∘ e) (fun _ ↦ hd _)
  intro s hs
  have ht := he (s.map e) hs.map
  rw [inverseHat, Finset.preimage_map] at ht
  exact ht.mono (sdiff_subset_sdiff_left (finiteIntersection_map e D s))

/-- A uniform κ⁺-good ultrafilter also satisfying the pair constraints. -/
theorem exists_good_pairConstraints (hr : κ.IsRegular) (hx : #X = κ) :
    ∃ p : Uniform X κ, (∀ I : Type, #I ≤ κ → Good p.val I) ∧ PairConstraints p := by
  classical
  let e := (initial (le_succ κ)).toEmbedding
  let H (s : Finset (Label κ)) := inverseHat e s ∪ pairHat κ s
  obtain ⟨p, hp⟩ := exists_hatPoint hr hx (mk_index (succ κ)).le (mk_index κ).le H
  have h₁ : HatPoint (inverseHat e) p := hp.mono fun _ ↦ Finset.subset_union_left
  have h₂ : HatPoint (pairHat κ) p := hp.mono fun _ ↦ Finset.subset_union_right
  exact ⟨p, fun _ hi ↦ (h₁.good hr).of_embedding (index_embedding hi).some,
    h₂.pairConstraints⟩

end TopologyByExample.WeakPPoints
