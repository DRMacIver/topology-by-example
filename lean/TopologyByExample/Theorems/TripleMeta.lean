/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TripleBasic
public import TopologyByExample.Theorems.Metacompactness

/-!
# Point-finite refinements on the incidence space

Extend a point-finite refinement on the original copy by adding incident
edges and intersecting with the corresponding members of the given cover.
Choose one open neighbourhood for each marker, meeting only edges incident
to it. An edge can belong to only finitely many sets from the original
copy, at most two marker neighbourhoods and its own singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TripleSpace

open Space

variable {X : Type} [TopologicalSpace X]

private theorem finite_old {V : Set (Set X)}
    (hf : ∀ x, {v : V | x ∈ v.val}.Finite) (z : Space X) :
    {v : V | z ∈ old '' v.val ∪ edge '' {a | a.x ∈ v.val}}.Finite := by
  cases z with
  | old x => simpa [mem_image] using hf x
  | left p => simp [mem_image]
  | right q => simp [mem_image]
  | edge a => simpa [mem_image] using hf a.x

private theorem finite_left (z : Space X) :
    {p : Mark X | z ∈ {left p} ∪ edge '' {a | a.p = p}}.Finite := by
  cases z <;> simp [mem_image, eq_comm]

private theorem finite_right (z : Space X) :
    {q : Set X | z ∈ {right q} ∪ edge '' {a | a.q = q}}.Finite := by
  cases z <;> simp [mem_image, eq_comm]

/-- Metacompactness of the original space gives metacompactness of the incidence space. -/
theorem metacompact_of_metacompact [MetacompactSpace X] : MetacompactSpace (Space X) := by
  classical
  refine ⟨fun U ho hc ↦ ?_⟩
  obtain ⟨V, hV, hcov, hfin, href⟩ := MetacompactSpace.pointFinite_refinement
    ((fun u ↦ old ⁻¹' u) '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (ho u hu).preimage old_embedding.continuous)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  have lift (v : V) : ∃ u ∈ U, v.val ⊆ old ⁻¹' u := by
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := href _ v.property
    exact ⟨u, hu, hs⟩
  choose W hw hs using lift
  have cover (z : Space X) : ∃ u ∈ U, z ∈ u :=
    mem_sUnion.mp (show z ∈ ⋃₀ U by rw [hc]; trivial)
  choose B hb hz using cover
  let A (v : V) := (old '' v.val ∪ edge '' {a | a.x ∈ v.val}) ∩ W v
  let L (p : Mark X) := ({left p} ∪ edge '' {a | a.p = p}) ∩ B (left p)
  let R (q : Set X) := ({right q} ∪ edge '' {a | a.q = q}) ∩ B (right q)
  let E (a : Edge X) : Set (Space X) := {edge a}
  refine ⟨range A ∪ range L ∪ range R ∪ range E, ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro _ (((⟨v, rfl⟩ | ⟨p, rfl⟩) | ⟨q, rfl⟩) | ⟨a, rfl⟩)
    · exact (open_old _ (hV _ v.property)).inter (ho _ (hw v))
    · exact (open_left p).inter (ho _ (hb _))
    · exact (open_right q).inter (ho _ (hb _))
    · exact open_edge a
  · rintro (x | p | q | a)
    · obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ V by rw [hcov]; trivial)
      let j : V := ⟨v, hv⟩
      exact mem_sUnion_of_mem (show old x ∈ A j from ⟨.inl ⟨x, hx, rfl⟩, hs j hx⟩)
        (.inl (.inl (.inl (mem_range_self j))))
    · exact mem_sUnion_of_mem (show left p ∈ L p from ⟨.inl rfl, hz _⟩)
        (.inl (.inl (.inr (mem_range_self p))))
    · exact mem_sUnion_of_mem (show right q ∈ R q from ⟨.inl rfl, hz _⟩)
        (.inl (.inr (mem_range_self q)))
    · exact mem_sUnion_of_mem (show edge a ∈ E a from rfl) (.inr (mem_range_self a))
  · intro z
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (((((finite_old hfin z).image A).union ((finite_left z).image L)).union
      ((finite_right z).image R)).insert {z}).subset
    rintro _ ⟨⟨_, ((⟨v, rfl⟩ | ⟨p, rfl⟩) | ⟨q, rfl⟩) | ⟨a, rfl⟩⟩, h, rfl⟩
    · exact .inr (.inl (.inl ⟨v, h.1, rfl⟩))
    · exact .inr (.inl (.inr ⟨p, h.1, rfl⟩))
    · exact .inr (.inr ⟨q, h.1, rfl⟩)
    · exact .inl (congrArg singleton (show z = edge a from h).symm)
  · rintro _ (((⟨v, rfl⟩ | ⟨p, rfl⟩) | ⟨q, rfl⟩) | ⟨a, rfl⟩)
    · exact ⟨_, hw v, inter_subset_right⟩
    · exact ⟨_, hb (left p), inter_subset_right⟩
    · exact ⟨_, hb (right q), inter_subset_right⟩
    · exact ⟨_, hb (edge a), singleton_subset_iff.mpr (hz _)⟩

/-- In particular a paracompact original space suffices. -/
theorem metacompact [ParacompactSpace X] : MetacompactSpace (Space X) :=
  metacompact_of_metacompact

end TopologyByExample.TripleSpace
