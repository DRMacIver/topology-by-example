/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianStabilizers
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.ArtinianAttachmentMarks
import TopologyByExample.Theorems.ExceptionalClosedPoints
import TopologyByExample.Theorems.StabilizerEvaluation
import TopologyByExample.Theorems.ArtinianGenericCut

/-!
# Exceptional points and countable closed sets

With no isolated points a point of trivial stabilizer is generic.
A compact point closure contains it unless it contains a closed
point. With no closed points this leaves no nonempty proper countable
closed set in the countably compact case.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- With neither isolated nor closed points, a trivial stabilizer in a
countably compact Artinian space implies pseudonormality. -/
theorem PointStabilizers.pseudonormal [ArtinianSpace X] [CountablyCompactSpace X]
    (ho : ¬HasIsolatedPoint X) (hn : ¬HasClosedPoint X)
    (hs : ¬∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    PseudonormalSpace X := by
  obtain ⟨p, hp⟩ := PointStabilizers.exists_injective_eval hs
  constructor
  intro K L hk hc _ hd
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨∅, univ, isOpen_empty, isOpen_univ, empty_subset _, subset_univ _, empty_disjoint _⟩
  have hsub := closure_minimal (singleton_subset_iff.mpr hx) hc
  have hcompact := (hk.mono hsub).isLindelof.isCompact isClosed_closure.isCountablyCompact
  obtain ⟨y, hy, h | h⟩ :=
    ExceptionalClosedPoints.test (PointStabilizers.eq_of_away hp) x hcompact
  · exact (hn ⟨y, h⟩).elim
  have hK : p ∈ K := (show y = p from h) ▸ hsub hy
  have hL : L ⊆ ∅ := fun z hz ↦ disjoint_left.mp hd
    ((PointStabilizers.specializes_all hp ho z).mem_closed hc hK) hz
  exact ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, hL, disjoint_empty _⟩

/-- In a nontrivial space with a generic point, deleting a closed point
leaves a connected space. -/
theorem HasGenericPoint.closed_not_cut [Nontrivial X] [HasGenericPoint X] {b : X}
    (hb : IsClosed ({b} : Set X)) : IsPreconnected ({b}ᶜ : Set X) := by
  obtain ⟨p, hp⟩ := HasGenericPoint.out (X := X)
  have h : p ≠ b := by
    obtain ⟨x, hx⟩ := exists_ne b
    exact fun he ↦ hx ((hp x).mem_closed hb he)
  exact ChainAttachment.preconnected_of_links
    (singleton_subset_iff.mpr (show p ∈ ({b} : Set X)ᶜ from h))
    isPreconnected_singleton fun z _ ↦ ⟨p, h, p, mem_singleton _, hp z, specializes_rfl⟩

end TopologyByExample
