/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCover
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.UnknotExtension
import Mathlib.Topology.Homeomorph.Quotient

/-!
# Homogeneity of unordered two-point configurations in the Hilbert cube

Every two-point subset of the Hilbert cube is a Z-set. Unknotting carries
one prescribed pair to any other with the two points in the specified
order. Acting on both entries by this homeomorphism commutes with the swap.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set

namespace TopologyByExample.HilbertPairs

private def points (p : Total) : C(Bool, Cube) :=
  ⟨fun i ↦ if i then p.val.2 else p.val.1, continuous_of_discreteTopology⟩

private theorem embedding_points (p : Total) : Unknot.IsZEmbedding (points p) := by
  constructor
  · apply (points p).continuous.isClosedEmbedding
    rintro (_ | _) (_ | _) h
    · rfl
    · exact (p.property h).elim
    · exact (p.property h.symm).elim
    · rfl
  · have hr : range (points p) = {p.val.1} ∪ {p.val.2} := by
      ext x
      constructor
      · rintro ⟨(_ | _), rfl⟩
        · exact .inl rfl
        · exact .inr rfl
      · rintro (hx | hx)
        · exact ⟨false, (mem_singleton_iff.mp hx).symm⟩
        · exact ⟨true, (mem_singleton_iff.mp hx).symm⟩
    rw [hr]
    exact (Unknot.isZSet_singleton _).union (Unknot.isZSet_singleton _)

/-- The homeomorphisms of the Hilbert cube act transitively on ordered pairs
of distinct points. -/
public theorem exists_motion (p q : Total) :
    ∃ e : Cube ≃ₜ Cube, e p.val.1 = q.val.1 ∧ e p.val.2 = q.val.2 := by
  obtain ⟨e, he⟩ := Unknot.unknotting (embedding_points p) (embedding_points q)
  exact ⟨e, he false, he true⟩

/-- Every unordered pair can be moved to every other by a homeomorphism
induced by one of the Hilbert cube. -/
public theorem homogeneous : HomogeneousSpace Space := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨p, rfl⟩ := quotient_covering.surjective x
  obtain ⟨q, rfl⟩ := quotient_covering.surjective y
  obtain ⟨e, h₁, h₂⟩ := exists_motion p q
  let h : Total ≃ₜ Total := (e.prodCongr e).subtype fun z ↦
    not_congr (show z.1 = z.2 ↔ e z.1 = e z.2 from e.injective.eq_iff.symm)
  have hm : h p = q := Subtype.ext (Prod.ext h₁ h₂)
  have ho (z : Total) : h (opposite z) = opposite (h z) := rfl
  let r := MulAction.orbitRel (Multiplicative (ZMod 2)) Total
  have hr (v w : Total) : r v w ↔ r (h v) (h w) := by
    rw [← Quotient.eq'', ← Quotient.eq'']
    change project v = project w ↔ project (h v) = project (h w)
    rw [project_eq_iff, project_eq_iff, ← ho, h.injective.eq_iff, h.injective.eq_iff]
  exact ⟨Homeomorph.Quotient.congr h hr, congrArg project hm⟩

end TopologyByExample.HilbertPairs
