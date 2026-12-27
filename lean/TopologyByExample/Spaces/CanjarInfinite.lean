/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarPowers
import all TopologyByExample.Theorems.ReznichenkoUltrafilter
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.LeafBundle006

/-!
# No infinite power of a free ultrafilter is Menger

Projection onto a countable subproduct would force compactness of the
one-factor space, contradicted by its coordinate cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open ReznichenkoUltrafilter CoverGames

variable {p : Ultrafilter ℕ} {J : Type}

/-- The coordinate clopens have no finite subcover. -/
theorem not_compact (hp : p.toFilter ≤ cofinite) : ¬ CompactSpace (Space p) := by
  intro h
  have hc : (univ : Set (Space p)) ⊆ ⋃ n, coordinate p n := by
    intro x _
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (f := p.toFilter) x.property
    exact mem_iUnion.mpr ⟨n, hn⟩
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover _
    (fun n ↦ (isClopen_coordinate p n).isOpen) hc
  obtain ⟨x, hx⟩ := point (p := p) (s := (↑t : Set ℕ)ᶜ) (hp t.finite_toSet.compl_mem_cofinite)
  obtain ⟨k, hk, hk'⟩ := mem_iUnion₂.mp (ht (mem_univ x))
  have hmem : k ∈ ones x.val := hk'
  rw [hx] at hmem
  exact hmem hk

/-- A projection onto countably many coordinates obstructs Menger selection. -/
theorem infinite_not_menger [Infinite J] (hp : p.toFilter ≤ cofinite) :
    ¬ Wins .point .fin .sequence (Power p J) := by
  intro h
  let e := Infinite.natEmbedding J
  let f (x : Power p J) : ℕ → Space p := x ∘ e
  have hc : Continuous f := continuous_pi fun n ↦ continuous_apply (e n)
  have hs : Surjective f := fun y ↦
    ⟨fun j ↦ y (invFun e j), funext fun n ↦ congrArg y (leftInverse_invFun e.injective n)⟩
  exact not_compact hp (compact_of_power (SatX3.wins_of_surjective hc hs h))

/-- The Menger powers of a free ultrafilter are exactly its nonempty finite powers
when the original subspace is Menger. -/
theorem menger_iff [Nonempty J] (hp : p.toFilter ≤ cofinite) :
    Wins .point .fin .sequence (Power p J) ↔
      Finite J ∧ Wins .point .fin .sequence (Space p) := by
  constructor
  · intro h
    refine ⟨?_, of_power h⟩
    rcases finite_or_infinite J with hJ | hJ
    · exact hJ
    · exact (infinite_not_menger hp h).elim
  rintro ⟨_, h⟩
  exact menger_power h

end TopologyByExample.Canjar
