/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Tuples.Trace
import TopologyByExample.Theorems.Transversal.Paths.Cones
import all TopologyByExample.Theorems.Transversal.Tests

/-!
# Capture when the remaining coordinates have finite support

Take successively longer prefixes around a centre and use arbitrarily
late rows with infinite traces there. After discarding finitely many
points of each trace, their union satisfies the tuple test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.Transversal.Paths.Tuples

open CardinalCharacteristics ScaleSets

variable {I : Type} {f : BoundingIndex → ℕ → ℕ}

variable [Finite I] {s : ℕ → Set (I → D)} {a : Assignment I} {z : I → Path}

private theorem retain {e : D → ℕ} (he : Injective e) (n : ℕ) {A : Set (I → D)}
    (ha : BoundedTuples f A) (hi : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ x ∈ B, ∀ j, n < e (x j) := by
  let F := e ⁻¹' Iic n
  have hF : F.Finite := (finite_Iic n).preimage he.injOn
  let E (j : I) := ⋃ d ∈ F, {x ∈ A | x j = d}
  have hE (j) : (E j).Finite := hF.biUnion fun d _ ↦ (ha j).2 d
  have hU := (finite_univ : (univ : Set I).Finite).biUnion (t := E) fun j _ ↦ hE j
  refine ⟨_, sdiff_subset, hi.sdiff hU, ?_⟩
  intro x hx j
  exact lt_of_not_ge fun hn ↦ hx.2 (mem_iUnion₂.mpr
    ⟨j, mem_univ _, mem_iUnion₂.mpr ⟨x j, hn, hx.1, rfl⟩⟩)

/-- A centre with only finite supports in the free coordinates gives a
single successful set meeting infinitely many rows infinitely. -/
theorem capture (hf : Scale f) (hs : ∀ r, BoundedTuples f (s r))
    (hz : z ∈ centres f s a) (hfin : ∀ j ∈ free a, z j ∈ ScaleSets.finiteSupport) :
    ∃ A, BoundedTuples f A ∧ {r | (s r ∩ A).Infinite}.Infinite := by
  have hu (j) (h : z j ∉ ScaleSets.finiteSupport) : ∃ i, (j, i) ∈ a := by
    by_contra! hn
    exact h (hfin j hn)
  have hv : Valid f z := by
    intro j
    by_cases h : z j ∈ ScaleSets.finiteSupport
    · exact .inl h
    obtain ⟨i, hi⟩ := hu j h
    exact .inr ⟨i, (hz.1 j i hi).symm⟩
  have hmatch (j i) (h : z j = code f i) : (j, i) ∈ a := by
    obtain ⟨k, hk⟩ := hu j (h.symm ▸ hf.infinite i)
    exact hf.injective ((hz.1 j k hk).symm.trans h) ▸ hk
  have hlarge (n) : {r | (s r ∩ test f a z n).Infinite}.Infinite := hz.2 n
  choose r hr hrn using fun n ↦ (hlarge n).exists_gt n
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  choose t ht hi he' using fun n ↦
    retain he n (shrink (hs (r n)) inter_subset_left) (hr n)
  refine ⟨⋃ n, t n, gather (fun n ↦ shrink (hs (r n)) ((ht n).trans inter_subset_left))
    hv (fun n _ hx ↦ (ht n hx).2.2) ?_ he', ?_⟩
  · exact fun j i h n _ hx ↦ (ht n hx).2.1 j i (hmatch j i h)
  apply infinite_iff_exists_gt.mpr
  intro n
  refine ⟨r n, (hi n).mono ?_, hrn n⟩
  exact fun x hx ↦ ⟨(ht n hx).1, mem_iUnion.mpr ⟨n, hx⟩⟩

/-- In the absence of capture, one free coordinate of each centre has
infinite support. -/
theorem fresh (hf : Scale f) (hs : ∀ r, BoundedTuples f (s r))
    (hn : ¬∃ A, BoundedTuples f A ∧ {r | (s r ∩ A).Infinite}.Infinite)
    (hz : z ∈ centres f s a) : ∃ j ∈ free a, z j ∉ ScaleSets.finiteSupport := by
  by_contra! h
  exact hn (capture hf hs hz h)

end TopologyByExample.Alpha.Transversal.Paths.Tuples
