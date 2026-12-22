/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianStabilizers
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.ArtinianFiniteUnitComponents
import TopologyByExample.Theorems.StabilizerEvaluation
import Mathlib.Tactic.TypeStar

/-!
# Pseudonormal spaces with a moving closed point

A point with trivial stabilizer and its preimage under a fixed-point-free
homeomorphism meet every nonempty clopen. In a pseudonormal Alexandrov
space with a closed point this gives a discrete kernel of size two.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PointStabilizers

variable {X : Type*} [TopologicalSpace X] [AlexandrovDiscrete X] [PseudonormalSpace X]

private theorem clopen_principal {x : X} (hx : IsClosed ({x} : Set X)) :
    IsClopen (nhdsKer {x}) := by
  have ho : IsOpen (nhdsKer ({x} : Set X)) := isOpen_nhdsKer
  obtain ⟨V, W, hv, hw, hxv, hcw, hd⟩ := PseudonormalSpace.out
    (countable_singleton x) hx ho.isClosed_compl (disjoint_compl_right.mono_left subset_nhdsKer)
  have he : (nhdsKer ({x} : Set X))ᶜ = W := Subset.antisymm hcw fun _ hy h ↦
    disjoint_left.mp hd (nhdsKer_minimal hxv hv h) hy
  exact ⟨isOpen_compl_iff.mp (he.symm ▸ hw), ho⟩

/-- A moving closed point and its preimage can be chosen to form a
kernel for all open neighbourhood assignments simultaneously. -/
theorem kernel_of_moving_closed [HasClosedPoint X]
    (hs : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X)
    (hf : ¬ HomeomorphismFixedPointProperty X) : VanDouwenDSpace X := by
  obtain ⟨p, hp⟩ := exists_injective_eval hs
  obtain ⟨x, hx⟩ := HasClosedPoint.exists_isClosed (X := X)
  have hn : ¬ ∀ f : X ≃ₜ X, ∃ x : X, f x = x := fun h ↦ hf ⟨h⟩
  push Not at hn
  obtain ⟨f, h⟩ := hn
  obtain ⟨q, hq, hpq⟩ : ∃ q : X, IsClosed ({q} : Set X) ∧ p ⤳ q := by
    by_cases he : p ∈ nhdsKer {x}
    · exact ⟨x, hx, mem_nhdsKer_singleton.mp he⟩
    have hv := clopen_preimage hp h (clopen_principal hx)
      ((singleton_nonempty x).mono subset_nhdsKer) he
    exact ⟨f x, by simpa using f.isClosedMap _ hx,
      by simpa using (mem_nhdsKer_singleton.mp hv).map f.continuous⟩
  have hr : IsClosed ({f.symm q} : Set X) := by simpa using f.symm.isClosedMap _ hq
  let U := nhdsKer ({q} : Set X) ∪ nhdsKer ({f.symm q} : Set X)
  have hc : IsClopen U := (clopen_principal hq).union (clopen_principal hr)
  have hall (z : X) : z ∈ U := by
    by_contra hz
    have ht := clopen_preimage hp h hc.compl ⟨z, hz⟩
      (fun hh ↦ hh (Or.inl (mem_nhdsKer_singleton.mpr hpq)))
    exact ht (Or.inr (mem_nhdsKer_singleton.mpr (hpq.map f.symm.continuous)))
  intro N hN
  have hd : ({q, f.symm q} : Set X) ⊆ closedPoints X :=
    insert_subset hq (singleton_subset_iff.mpr hr)
  refine ⟨{q, f.symm q}, hq.union hr,
    ((finite_singleton _).insert _).isDiscrete_of_subset_closedPoints hd, eq_univ_of_forall ?_⟩
  intro z
  rcases hall z with hz | hz
  · exact mem_iUnion₂.mpr ⟨q, Or.inl rfl,
      (mem_nhdsKer_singleton.mp hz).mem_open (hN _).2 (hN _).1⟩
  exact mem_iUnion₂.mpr ⟨f.symm q, Or.inr rfl,
    (mem_nhdsKer_singleton.mp hz).mem_open (hN _).2 (hN _).1⟩

end TopologyByExample.PointStabilizers
