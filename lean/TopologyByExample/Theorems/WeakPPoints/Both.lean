/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.GoodHat
public import TopologyByExample.Theorems.WeakPPoints.Ambient

/-!
# Good weak P-points at every infinite regular cardinal

The same uniform ultrafilter has the full Keisler refinement property
and both weak P-point properties in Baker and Kunen's Theorem 1.2.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

variable {κ : Cardinal.{0}} {X : Type}

/-- A uniform κ⁺-good ultrafilter that is a weak P-point of order κ in
the ambient space and of order κ⁺ in the subspace of uniform ultrafilters. -/
theorem exists_good_weak (hr : κ.IsRegular) (hx : #X = κ) :
    ∃ p : Uniform X κ, (∀ I : Type, #I ≤ κ → Good p.val I) ∧
      (∀ S : Set (Ultrafilter X), #S < κ → p.val ∉ S → p.val ∉ closure S) ∧
      (∀ S : Set (Uniform X κ), #S ≤ κ → p ∉ S → p ∉ closure S) := by
  obtain ⟨p, hg, hp⟩ := exists_good_pairConstraints hr hx
  exact ⟨p, hg, hp.ambient hr hx, fun S hs hn ↦ (hp.avoids S hs hn).not_mem_closure⟩

end TopologyByExample.WeakPPoints
