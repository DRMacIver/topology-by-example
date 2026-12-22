/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianCoversBase
public import Mathlib.Order.WellQuasiOrder
public import Mathlib.Topology.Inseparable
import Mathlib.Tactic.TypeStar

/-!
# Artinian spaces and well-quasi-orders

A sequence in an Artinian space always has an earlier term specialising to a
later one. This characterises Artinian spaces and yields the product theorem.
For sums, use the order embedding obtained by restricting opens to each piece.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ArtinianSpace

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- An Artinian topology is characterised by the well-quasi-order of specialisation. -/
theorem iff_wellQuasiOrdered : ArtinianSpace X ↔ WellQuasiOrdered (@Specializes X _) := by
  constructor
  · intro h f
    have := alexandrov (X := X)
    obtain ⟨F, hs, hf, hd⟩ := finite_dense (range f)
    have : Finite F := hf
    choose m hm using fun y : F ↦ show ∃ i, f i = y.val from hs y.property
    obtain ⟨b, hb⟩ := (finite_range m).bddAbove
    obtain ⟨x, hx, hxF⟩ := mem_closure_iff.mp (hd (mem_range_self (b + 1)))
      (nhdsKer {f (b + 1)}) isOpen_nhdsKer (subset_nhdsKer (mem_singleton _))
    refine ⟨m ⟨x, hxF⟩, b + 1, Nat.lt_succ_of_le (hb (mem_range_self _)), ?_⟩
    rw [hm]
    exact mem_nhdsKer_singleton.mp hx
  · intro h
    refine wellFounded_iff_isEmpty_descending_chain.mpr ⟨?_⟩
    rintro ⟨U, hu⟩
    have ha : Antitone U := antitone_nat_of_succ_le fun n ↦ (hu n).le
    choose f hf hf' using fun n ↦
      not_subset.mp (show ¬ (U n : Set X) ⊆ U (n + 1) from (hu n).not_ge)
    obtain ⟨m, n, hmn, hs⟩ := h f
    exact hf' m (hs.mem_open (U (m + 1)).isOpen (ha hmn (hf n)))

/-- Artinian spaces are closed under continuous surjections. -/
theorem of_surjective [ArtinianSpace X] {f : X → Y} (hc : Continuous f)
    (hs : Function.Surjective f) : ArtinianSpace Y := by
  refine iff_wellQuasiOrdered.mpr fun g ↦ ?_
  choose h hh using fun n ↦ hs (g n)
  obtain ⟨m, n, hmn, he⟩ := iff_wellQuasiOrdered.mp ‹ArtinianSpace X› h
  exact ⟨m, n, hmn, hh m ▸ hh n ▸ he.map hc⟩

/-- Two continuous images of Artinian spaces covering a space make it Artinian. -/
theorem of_cover [ArtinianSpace X] [ArtinianSpace Y] {f : X → Z} {g : Y → Z}
    (hf : Continuous f) (hg : Continuous g) (h : ∀ z, z ∈ range f ∨ z ∈ range g) :
    ArtinianSpace Z := by
  let r : Opens Z → Opens X × Opens Y := fun U ↦
    (⟨f ⁻¹' U, U.isOpen.preimage hf⟩, ⟨g ⁻¹' U, U.isOpen.preimage hg⟩)
  suffices StrictMono r from this.wellFoundedLT
  refine fun U V huv ↦ lt_of_le_not_ge ⟨preimage_mono huv.le, preimage_mono huv.le⟩ fun H ↦
    huv.not_ge ?_
  intro z hz
  rcases h z with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · exact H.1 (show x ∈ f ⁻¹' (V : Set Z) from hz)
  · exact H.2 (show y ∈ g ⁻¹' (V : Set Z) from hz)

/-- A disjoint sum is Artinian if and only if each summand is. -/
theorem sum_iff : ArtinianSpace (X ⊕ Y) ↔ ArtinianSpace X ∧ ArtinianSpace Y :=
  ⟨fun _ ↦ ⟨of_isInducing (IsEmbedding.inl (Y := Y)).isInducing,
    of_isInducing (IsEmbedding.inr (X := X)).isInducing⟩,
    fun ⟨_, _⟩ ↦ of_cover continuous_inl continuous_inr fun z ↦ by
      cases z with
      | inl x => exact Or.inl (mem_range_self _)
      | inr y => exact Or.inr (mem_range_self _)⟩

/-- A product of two Artinian spaces is Artinian. -/
theorem prod [hX : ArtinianSpace X] [hY : ArtinianSpace Y] : ArtinianSpace (X × Y) := by
  refine iff_wellQuasiOrdered.mpr fun f ↦ ?_
  obtain ⟨m, n, hmn, hx, hy⟩ :=
    ((iff_wellQuasiOrdered.mp hX).prod (iff_wellQuasiOrdered.mp hY)) f
  exact ⟨m, n, hmn, hx.prod hy⟩

/-- A product with nonempty factors is Artinian if and only if both factors are. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    ArtinianSpace (X × Y) ↔ ArtinianSpace X ∧ ArtinianSpace Y :=
  ⟨fun _ ↦ ⟨of_isInducing (isInducing_prodMkLeft (Classical.arbitrary Y)),
    of_isInducing (isInducing_prodMkRight (Classical.arbitrary X))⟩,
    fun ⟨_, _⟩ ↦ prod⟩

/-- Adding one point, with any topology inducing the original one, preserves Artinianity. -/
theorem add_point_iff {f : X → Y} (hf : IsInducing f) (p : Y)
    (hc : ∀ y, y = p ∨ y ∈ range f) : ArtinianSpace Y ↔ ArtinianSpace X := by
  refine ⟨fun _ ↦ of_isInducing hf, fun _ ↦ ?_⟩
  have : ArtinianSpace Unit := iff_wellQuasiOrdered.mpr (Finite.wellQuasiOrdered _)
  refine of_cover hf.continuous (continuous_const (y := p) (X := Unit)) fun y ↦ ?_
  rcases hc y with rfl | hy
  · exact Or.inr ⟨(), rfl⟩
  exact Or.inl hy

/-- Passing to the Kolmogorov quotient preserves and reflects the Artinian property. -/
theorem separationQuotient_iff : ArtinianSpace (SeparationQuotient X) ↔ ArtinianSpace X :=
  ⟨fun _ ↦ of_isInducing SeparationQuotient.isInducing_mk, fun _ ↦
    of_surjective SeparationQuotient.continuous_mk SeparationQuotient.surjective_mk⟩

end TopologyByExample.ArtinianSpace
