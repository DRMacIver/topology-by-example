/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphNormalRecord
public import TopologyByExample.Spaces.MooreGraphOpenCovers
public import TopologyByExample.Spaces.MooreGraphMetric
public import TopologyByExample.Theorems.Collectionwise

/-!
# Perfectly normal metacompact graph spaces

Failure of collectionwise Hausdorffness in a normal first countable
T₁ space gives a perfectly normal metacompact Moore space that is
not metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X] {D : Set X}

/-- A recorded obstruction to disjoint open expansions. -/
theorem LocalBases.unseparated (B : LocalBases D) (h : ¬Expands D) :
    ¬B.record.Separated univ := by
  rw [B.separated_iff, image_univ, Subtype.range_val]
  exact h

theorem Data.perfectlyNormal {V : Type} (A : Data V) (h : NormalSpace A.Space) :
    PerfectlyNormalSpace A.Space := by
  have := A.gdelta
  exact GDeltaSpace.perfectlyNormal

/-- An arbitrary first countable normal counterexample can be replaced by a graph. -/
theorem normal_graph [T1Space X] [NormalSpace X] [FirstCountableTopology X]
    (h : ¬CollectionwiseHausdorffSpace X) :
    ∃ (V : Type) (A : Data V), PerfectlyNormalSpace A.Space ∧ Develop.Moore A.Space ∧
      MetacompactSpace A.Space ∧ ¬MetrizableSpace A.Space := by
  have hf : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ¬Expands D := by
    by_contra! he
    apply h
    refine ⟨fun D hc hd ↦ ?_⟩
    obtain ⟨U, hu, hU⟩ := he D hc hd
    exact ⟨U, fun p ↦ (hu p).1, fun p ↦ (hu p).2, hU⟩
  obtain ⟨D, hc, hd, hD⟩ := hf
  obtain ⟨B⟩ := LocalBases.exists_of_regular hc hd
  exact ⟨D, B.record, B.record.perfectlyNormal (B.normal hc hd), B.record.moore,
    B.record.metacompact, mt B.record.metrizable_iff.mp (B.unseparated hD)⟩

/-- In the absence of a metacompact example, a normal nonmetrizable Moore space
must witness a gap between collectionwise Hausdorffness and collectionwise normality. -/
theorem normal_moore_alternative [NormalSpace X] [Develop.Moore X] (h : ¬MetrizableSpace X) :
    (∃ (V : Type) (A : Data V), PerfectlyNormalSpace A.Space ∧ Develop.Moore A.Space ∧
      MetacompactSpace A.Space ∧ ¬MetrizableSpace A.Space) ∨
    (PerfectlyNormalSpace X ∧ CollectionwiseHausdorffSpace X ∧
      ¬CollectionwiseNormalSpace X) := by
  have hm := Develop.Moore.out (X := X)
  have := hm.1.2
  have := hm.2
  have := Develop.first (X := X)
  by_cases hc : CollectionwiseHausdorffSpace X
  · refine Or.inr ⟨?_, hc, fun _ ↦ h metrizable_of_collectionwise_developable⟩
    obtain ⟨U, hu, hb⟩ := hm.2.out
    refine ⟨fun F hf ↦ ?_⟩
    let W (n : ℕ) := ⋃ x ∈ F, U n x
    have he : F = ⋂ n, W n := by
      refine Subset.antisymm (fun x hx ↦ mem_iInter.mpr fun n ↦
        mem_iUnion₂.mpr ⟨x, hx, (hu n x).2⟩) ?_
      intro x hx
      by_contra hn
      obtain ⟨n, hh⟩ := hb x _ (hf.isOpen_compl.mem_nhds hn)
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (mem_iInter.mp hx n)
      exact hh y hxy (hu n y).2 hy
    rw [he]
    exact IsGδ.iInter fun n ↦ (isOpen_biUnion fun _ _ ↦ (hu n _).1).isGδ
  exact Or.inl (normal_graph hc)

end TopologyByExample.MooreGraphs
