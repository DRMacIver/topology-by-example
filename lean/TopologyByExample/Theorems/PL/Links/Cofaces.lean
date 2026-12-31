/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Links.Local
public import TopologyByExample.Theorems.PL.Links.Overlap

/-!
# Connected vertex graphs of links

A coloring of the vertices of a link that is constant across edges
labels each strict coface unambiguously. At a point of the order
realization the greatest supported face gives a locally constant label
on the open set lying over the strict cofaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

variable {V : Type*} [Finite V] [DecidableEq V]
  {K : PreAbstractSimplicialComplex V} (p : K.faces)

open McCord.Realization

variable [Fintype ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)]

private def cofaceColor (P : V → Prop) : Set ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces) :=
  {q | ∃ i ∈ q.val.val \ p.val, P i}

omit [Finite V] [Fintype ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)] in
private theorem isUpperSet_cofaceColor (P : V → Prop) : IsUpperSet (cofaceColor p P) := by
  rintro q r hqr ⟨i, hi, hp⟩
  exact ⟨i, sdiff_subset_sdiff_left _ hqr hi, hp⟩

omit [Finite V] in
private theorem color_nonempty {P : V → Prop} {a : V} (ha : {a} ∈ link K p.val) (hp : P a) :
    ({w : McCord.Realization ↥(Set.Iio p ∪ Set.Ioi p) | p < w.greatestVertex.val} ∩
      {w | w.greatestVertex ∈ cofaceColor p P}).Nonempty := by
  let f := (linkOrderIso K p).symm ⟨{a}, ha⟩
  let q : ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces) := ⟨f.val, Or.inr f.property⟩
  refine ⟨vertex q, ?_⟩
  rw [Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_ofPred_eq, greatestVertex_vertex]
  exact ⟨f.property, a,
    mem_sdiff.mpr ⟨mem_union_right _ (mem_singleton_self _),
      disjoint_left.mp (mem_link.mp ha).2.1 (mem_singleton_self _)⟩, hp⟩

/-- Preconnectedness over strict cofaces implies connectivity of the vertex graph
of the link. -/
theorem VerticesConnected.of_preconnected_cofaces
    (h : IsPreconnected
      {w : McCord.Realization ↥(Set.Iio p ∪ Set.Ioi p) | p < w.greatestVertex.val}) :
    VerticesConnected (link K p.val) := by
  intro P hp a b ha hb hpa
  by_contra hpb
  have hcov : {w : McCord.Realization ↥(Set.Iio p ∪ Set.Ioi p) | p < w.greatestVertex.val} ⊆
      {w | w.greatestVertex ∈ cofaceColor p P} ∪
      {w | w.greatestVertex ∈ cofaceColor p (fun i ↦ ¬P i)} := by
    intro w hw
    obtain ⟨i, hi⟩ := sdiff_nonempty.mpr (not_le_of_gt
      (show p.val < w.greatestVertex.val.val from hw))
    by_cases hpi : P i
    · exact Or.inl ⟨i, hi, hpi⟩
    · exact Or.inr ⟨i, hi, hpi⟩
  obtain ⟨w, hw, ⟨i, hi, hpi⟩, j, hj, hpj⟩ :=
    h _ _ (isOpen_greatestVertex (isUpperSet_cofaceColor p P))
      (isOpen_greatestVertex (isUpperSet_cofaceColor p (fun i ↦ ¬P i)))
      hcov (color_nonempty p ha hpa) (color_nonempty p hb hpb)
  exact hpj (hp.across_face (linkOrderIso K p ⟨w.greatestVertex.val, hw⟩).property hi hj hpi)

end TopologyByExample.PL
