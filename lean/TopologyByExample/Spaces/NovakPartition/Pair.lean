/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NovakPartition.Properties
public import TopologyByExample.Spaces.TinyBundle019
public import TopologyByExample.Theorems.Consolidated.KorovinOrbits

/-!
# A Novák–Terasaka pair covering the Stone–Čech compactification

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NovakPartition

open Set Filter Topology
open NovakAccumulation NovakInvolution NovakSpace Cardinals.Standard

variable {f g : Stage → Ultrafilter ℕ}

/-- The extended swap identifies the two spaces. -/
def equivalence (h : range g = extension '' range f) : side f ≃ₜ side g :=
  (homeomorph.image (side f)).trans (Homeomorph.setCongr (image_eq h))

theorem product (h : Disjoint (range f) (range g)) :
    ¬PseudocompactSpace (side f × side g) :=
  OpenProblems.Solutions.KorovinOrbits.not_pseudocompactSpace_prod
    subset_union_left subset_union_left (intersection h).subset

theorem bad_square {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : ¬PseudocompactSpace (X × Y)) : ¬PseudocompactSpace (X × X) := by
  intro hc
  let t := (Homeomorph.refl X).prodCongr e
  exact h (PseudocompactSpace.of_surjective t.continuous t.surjective)

/-- Two legal selections over one enumeration, partitioning the remainder and
exhibiting the Novák product obstruction. -/
structure Pair (f g : Stage → Ultrafilter ℕ) : Prop where
  left : NovakSelection f
  right : NovakSelection g
  disjoint : Disjoint (range f) (range g)
  partition : range f ∪ range g = principalsᶜ
  image : range g = extension '' range f
  cover : side f ∪ side g = univ
  overlap : side f ∩ side g = principals
  leftCompact : IsCountablyCompact (side f)
  rightCompact : IsCountablyCompact (side g)
  leftSmall : AnticompactSpace (side f)
  rightSmall : AnticompactSpace (side g)
  homeomorphic : Nonempty (side f ≃ₜ side g)
  badProduct : ¬PseudocompactSpace (side f × side g)
  leftSquare : ¬PseudocompactSpace (side f × side f)
  rightSquare : ¬PseudocompactSpace (side g × side g)

/-- Any legal selection can be enlarged to one side of a full partition. -/
theorem exists_pair (h : NovakSelection f) :
    ∃ g k, Pair g k ∧ range f ⊆ range g ∧ extension '' range f ⊆ range k := by
  obtain ⟨g, k, hg, hk, hs, he, hd, hu⟩ := enlarge h
  have e := equivalence he
  refine ⟨g, k, ⟨hg, hk, hd, hu, he, coverage hu, intersection hd,
    compactness hg, compactness hk, anticompact hg, anticompact hk, ⟨e⟩, product hd,
    bad_square e (product hd), bad_square e.symm (product hd.symm)⟩, hs, ?_⟩
  rw [he]
  exact image_mono hs

/-- Simultaneously enlarge the specified Novák–Terasaka pair to cover βℕ. -/
theorem covering_pair :
    ∃ f g, Pair f g ∧ underlying ⊆ side f ∧ conjugate ⊆ side g := by
  obtain ⟨f, g, h, hs, -⟩ := exists_pair novakSelection_chosen
  have hu : underlying ⊆ side f := union_subset_union_right _ hs
  refine ⟨f, g, h, hu, ?_⟩
  rw [← image_eq h.image]
  exact image_mono hu

end TopologyByExample.NovakPartition
