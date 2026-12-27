/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.SmallFamilies
public import Mathlib.Topology.Compactification.StoneCech

/-!
# Weak P-points in the space of uniform ultrafilters

On a set of infinite regular cardinality κ there is a uniform ultrafilter
outside the closure of every family of at most κ other uniform ultrafilters.
This is the main assertion of Baker and Kunen's Theorem 1.2.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

variable {κ : Cardinal.{0}} {X : Type} {p : Uniform X κ}

theorem Avoids.not_mem_closure {S : Set (Uniform X κ)} (h : Avoids p S) :
    p ∉ closure S := by
  obtain ⟨B, hb, he⟩ := h
  have ho : IsOpen {q : Uniform X κ | B ∈ q.val} :=
    (ultrafilter_isOpen_basic B).preimage continuous_subtypeVal
  intro h
  obtain ⟨q, hq, hs⟩ := mem_closure_iff_nhds.mp h _ (ho.mem_nhds hb)
  exact he q hs hq

/-- The uniform subspace of the Stone–Čech compactification of a discrete
space of infinite regular size κ has a weak P-point of order κ⁺. -/
theorem exists_weak_point (hr : κ.IsRegular) (hx : #X = κ) :
    ∃ p : Uniform X κ, ∀ S : Set (Uniform X κ), #S ≤ κ → p ∉ S → p ∉ closure S := by
  obtain ⟨p, hp⟩ := exists_pairConstraints hr hx
  exact ⟨p, fun S hs hn ↦ (hp.avoids S hs hn).not_mem_closure⟩

end TopologyByExample.WeakPPoints
