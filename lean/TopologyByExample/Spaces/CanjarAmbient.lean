/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarPowers
public import Mathlib.Topology.DenseEmbedding
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Two disjoint dense copies in a binary cube

The second copy is obtained by interchanging the bits in every
position. In one factor this is precisely the complementary set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open ReznichenkoUltrafilter

variable {p : Ultrafilter ℕ} {J : Type}

/-- Bitwise negation is an involution of Cantor space. -/
def exchange : Bits ≃ₜ Bits :=
  ⟨⟨opposite, opposite, fun x ↦ by ext; simp [opposite], fun x ↦ by ext; simp [opposite]⟩,
    continuous_opposite, continuous_opposite⟩

/-- Complementation reverses membership in an ultrafilter. -/
theorem opposite_mem (p : Ultrafilter ℕ) (x : Bits) :
    opposite x ∈ members p ↔ x ∉ members p := by
  have he : ones (opposite x) = (ones x)ᶜ := by ext; simp [ones, opposite]
  change ones (opposite x) ∈ p ↔ ones x ∉ p
  rw [he]
  exact Ultrafilter.compl_mem_iff_notMem

/-- A free ultrafilter is dense in Cantor space. -/
theorem dense_members (hp : p.toFilter ≤ cofinite) : Dense (members p) := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨s, u, hsu, hs⟩ := isOpen_pi_iff.mp hu x hx
  let y : Bits := fun k ↦ if k ∈ s then x k else true
  refine ⟨y, hs fun k hk ↦ ?_, ?_⟩
  · have he : y k = x k := ite_eq_left hk
    rw [he]
    exact (hsu k hk).2
  · apply mem_of_superset (f := p.toFilter) (hp s.finite_toSet.compl_mem_cofinite)
    exact fun k hk ↦ ite_eq_right hk

/-- Record the bits without the filter membership proofs. -/
def ambient (x : Power p J) (j : J) : Bits := (x j).val

/-- Record their complements instead. -/
def negative (x : Power p J) (j : J) : Bits := opposite (x j).val

/-- Either choice of bit names gives a dense embedding. -/
theorem dense_pair (hp : p.toFilter ≤ cofinite) :
    IsDenseEmbedding (ambient (p := p) (J := J)) ∧
      IsDenseEmbedding (negative (p := p) (J := J)) := by
  let i : Space p → Bits := Subtype.val
  have hi : IsEmbedding i := IsEmbedding.subtypeVal
  have hd : DenseRange i := (dense_members hp).denseRange_subtypeVal
  have he : IsEmbedding (exchange ∘ i) := exchange.isEmbedding.comp hi
  have hn : DenseRange (exchange ∘ i) :=
    exchange.surjective.denseRange.comp hd exchange.continuous
  have ha : IsEmbedding (ambient (p := p) (J := J)) := IsEmbedding.piMap fun _ ↦ hi
  have hb : IsEmbedding (negative (p := p) (J := J)) := IsEmbedding.piMap fun _ ↦ he
  exact ⟨⟨⟨ha.isInducing, DenseRange.piMap fun _ ↦ hd⟩, ha.injective⟩,
    ⟨⟨hb.isInducing, DenseRange.piMap fun _ ↦ hn⟩, hb.injective⟩⟩

/-- If there is at least one row, the two copies are disjoint. -/
theorem disjoint_pair [Nonempty J] (p : Ultrafilter ℕ) :
    Disjoint (range (ambient (p := p) (J := J))) (range (negative (p := p) (J := J))) := by
  obtain ⟨j⟩ := ‹Nonempty J›
  apply disjoint_left.mpr
  rintro _ ⟨x, rfl⟩ ⟨y, he⟩
  apply (opposite_mem p _).mp _ (y j).property
  change negative y j ∈ members p
  rw [he]
  exact (x j).property

end TopologyByExample.Canjar
