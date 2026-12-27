/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteCellularity
public import TopologyByExample.Theorems.OpenFamilyCriteria
public import TopologyByExample.Operators.Product
import Mathlib.Tactic.TypeStar

/-!
# Finite irreducible covers of sums and products

A space of finite cellularity has a finite cover by irreducible sets.
For a product one can use all rectangles from the two covers.
For a disjoint sum it suffices to combine the two covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.CountablyManyRegularOpenSets

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A finite cover by hyperconnected subspaces precludes cellular sequences. -/
theorem of_cover {ι : Type*} [Finite ι] (C : ι → Set X) (hp : ∀ i, IsPreirreducible (C i))
    (hc : ∀ x, ∃ i, x ∈ C i) : CountablyManyRegularOpenSets X := by
  apply NoCellularSequence.countablyManyRegularOpenSets
  intro U ho hn hd
  have hit (n : ℕ) : ∃ i, (C i ∩ U n).Nonempty := by
    obtain ⟨x, hx⟩ := hn n
    obtain ⟨i, hi⟩ := hc x
    exact ⟨i, x, hi, hx⟩
  choose f hf using hit
  have hi : Injective f := by
    intro n m he
    by_contra hne
    obtain ⟨x, -, hx, hy⟩ := hp _ _ _ (ho n) (ho m) (hf n) (he.symm ▸ hf m)
    exact disjoint_left.mp (hd hne) hx hy
  have := Finite.of_injective f hi
  exact _root_.not_finite ℕ

/-- Both summands have finite cellularity if and only if the sum does. -/
theorem sum_iff :
    CountablyManyRegularOpenSets (X ⊕ Y) ↔
      CountablyManyRegularOpenSets X ∧ CountablyManyRegularOpenSets Y := by
  refine ⟨fun _ ↦ ⟨of_open (IsOpenEmbedding.inl (Y := Y)),
    of_open (IsOpenEmbedding.inr (X := X))⟩, ?_⟩
  rintro ⟨hx, hy⟩
  have : Finite (irreducibleComponents X) :=
    (countablyManyRegularOpenSets_iff_components.mp hx).to_subtype
  have : Finite (irreducibleComponents Y) :=
    (countablyManyRegularOpenSets_iff_components.mp hy).to_subtype
  let C : irreducibleComponents X ⊕ irreducibleComponents Y → Set (X ⊕ Y)
    | .inl Z => Sum.inl '' Z.val
    | .inr W => Sum.inr '' W.val
  apply of_cover C
  · rintro (Z | W)
    · exact Z.property.1.2.image _ continuous_inl.continuousOn
    · exact W.property.1.2.image _ continuous_inr.continuousOn
  rintro (x | y)
  · exact ⟨.inl ⟨_, irreducibleComponent_mem_irreducibleComponents x⟩,
      mem_image_of_mem _ mem_irreducibleComponent⟩
  exact ⟨.inr ⟨_, irreducibleComponent_mem_irreducibleComponents y⟩,
    mem_image_of_mem _ mem_irreducibleComponent⟩

/-- Finite cellularity is productive for two factors. -/
theorem prod [hx : CountablyManyRegularOpenSets X] [hy : CountablyManyRegularOpenSets Y] :
    CountablyManyRegularOpenSets (X × Y) := by
  have : Finite (irreducibleComponents X) :=
    (countablyManyRegularOpenSets_iff_components.mp hx).to_subtype
  have : Finite (irreducibleComponents Y) :=
    (countablyManyRegularOpenSets_iff_components.mp hy).to_subtype
  let C : irreducibleComponents X × irreducibleComponents Y → Set (X × Y) :=
    fun p ↦ p.1.val ×ˢ p.2.val
  apply of_cover C
  · rintro ⟨Z, W⟩
    have := Subtype.preirreducibleSpace Z.property.1.2
    have := Subtype.preirreducibleSpace W.property.1.2
    let f : Z.val × W.val → X × Y := fun p ↦ (p.1.val, p.2.val)
    have hf : Continuous f := (continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd)
    have h : f '' univ = C (Z, W) := by
      refine subset_antisymm ?_ ?_
      · rintro _ ⟨⟨x, y⟩, -, rfl⟩
        exact ⟨x.property, y.property⟩
      rintro ⟨x, y⟩ h
      exact ⟨(⟨x, h.1⟩, ⟨y, h.2⟩), trivial, rfl⟩
    rw [← h]
    exact PreirreducibleSpace.isPreirreducible_univ.image _ hf.continuousOn
  rintro ⟨x, y⟩
  exact ⟨(⟨_, irreducibleComponent_mem_irreducibleComponents x⟩,
    ⟨_, irreducibleComponent_mem_irreducibleComponents y⟩),
    mem_irreducibleComponent, mem_irreducibleComponent⟩

/-- The converse for inhabited factors follows by projection. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    CountablyManyRegularOpenSets (X × Y) ↔
      CountablyManyRegularOpenSets X ∧ CountablyManyRegularOpenSets Y := by
  refine ⟨fun _ ↦ ⟨dense_image (continuous_fst (Y := Y)) Prod.fst_surjective.denseRange,
    dense_image (continuous_snd (X := X)) Prod.snd_surjective.denseRange⟩, ?_⟩
  rintro ⟨_, _⟩
  exact prod

end TopologyByExample.CountablyManyRegularOpenSets
