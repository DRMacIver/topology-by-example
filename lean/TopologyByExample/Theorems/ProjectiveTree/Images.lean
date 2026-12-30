/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Factor
public import TopologyByExample.Theorems.ProjectiveProperties

/-!
# Countable unions of continuous images of the colour space

There are countably many points below a fixed countable level
and countably many cones rooted at that level. Each of these
pieces contributes one continuous image of the colour space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace Presentation

variable (P : Presentation X Y) [SecondCountableTopology Y]

include P in
/-- Every continuous image in a second-countable T₀ space is a
countable union of continuous images of the colour space. -/
theorem countable_images {Z : Type*} [TopologicalSpace Z] [SecondCountableTopology Z]
    [T0Space Z] {f : X → Z} (hf : Continuous f) :
    ∃ F : ℕ → Y → Z, (∀ n, Continuous (F n)) ∧ range f = ⋃ n, range (F n) := by
  obtain ⟨a,h⟩ := P.factor hf
  let S := {s | P.tree.height s ≤ a}
  have ex (s : S) : ∃ G : Y → Z, Continuous G ∧ range G ⊆ range f ∧
      f (P.point s) ∈ range G ∧
      (a ≤ P.tree.height s → ∀ x, P.tree.Prefix s x → f (P.point x) ∈ range G) := by
    by_cases hs : a ≤ P.tree.height s
    · obtain ⟨G,hg,he⟩ := h s hs
      refine ⟨G,hg,range_subset_iff.mpr fun y ↦ ?_,⟨_,(he s (P.tree.refl _)).symm⟩,
        fun _ x hx ↦ ⟨_,(he x hx).symm⟩⟩
      obtain ⟨x,hx,rfl⟩ := P.full s y
      exact ⟨_,he x hx⟩
    exact ⟨fun _ ↦ f (P.point s),continuous_const,range_subset_iff.mpr
      (fun _ ↦ mem_range_self _),⟨P.colour (P.point s),rfl⟩,fun h ↦ (hs h).elim⟩
  choose G hg hs hm hx using ex
  obtain ⟨s,hs'⟩ := P.tree.onto a
  have : Nonempty S := ⟨⟨s,hs'.le⟩⟩
  have : Countable S := (P.tree.countable_below a).to_subtype
  obtain ⟨e,he⟩ := exists_surjective_nat S
  refine ⟨G ∘ e,fun n ↦ hg (e n),subset_antisymm (range_subset_iff.mpr ?_)
    (iUnion_subset fun n ↦ hs (e n))⟩
  intro z
  obtain ⟨x,rfl⟩ := P.onto z
  rcases le_total (P.tree.height x) a with hlow | hhigh
  · obtain ⟨n,hn⟩ := he ⟨x,hlow⟩
    exact mem_iUnion.mpr ⟨n,by rw [comp_apply,hn]; exact hm _⟩
  obtain ⟨u,hu,hux⟩ := P.tree.initial x a hhigh
  obtain ⟨n,hn⟩ := he ⟨u,hu.le⟩
  refine mem_iUnion.mpr ⟨n,?_⟩
  rw [comp_apply,hn]
  exact hx _ hu.ge x hux

include P in
/-- A second-countable σ-compact colour space gives projective
σ-compactness. -/
theorem projectively_sigma_compact [SigmaCompactSpace Y] : ProjectivelySigmaCompact X := by
  intro Z _ _ _ f hf hs
  let := metrizableSpaceMetric Z
  obtain ⟨F,hF,he⟩ := P.countable_images hf
  rw [← isSigmaCompact_univ_iff,← hs.range_eq,he]
  exact isSigmaCompact_iUnion _ (fun n ↦ isSigmaCompact_range (hF n))

end Presentation

end TopologyByExample.ProjectiveTree
