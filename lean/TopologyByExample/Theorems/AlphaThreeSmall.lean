/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaGame
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.DomainTheoryCore
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Eventual bounds for discrete layers

Suppose a relatively compact set absorbs all rows converging to a point.
If each discrete layer of the closure of the absorbed points has size less
than the bounding number, a common bound controls the finite intersections
of the rows with neighbourhoods away from the limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X]

/-- First bound each layer, then bound the countable family of bounds. -/
private theorem bound_layers [SigmaDiscreteSpace X]
    (hsmall : ∀ D : Set X, IsDiscrete D → #D < Cardinal.lift.{u} boundingNumber)
    (b : X → ℕ → ℕ) : ∃ g : ℕ → ℕ, ∀ x, b x ≤ᶠ[atTop] g := by
  obtain ⟨D, he, hd⟩ := SigmaDiscreteSpace.out (X := X)
  have hbound (n : ℕ) : IsEventuallyBounded (range fun y : D n ↦ b y.val) := by
    apply isEventuallyBounded_of_cardinal_lt
    apply Cardinal.lift_lt.{0, u}.mp
    refine mk_range_le_lift.trans_lt ?_
    rw [Cardinal.lift_uzero]
    exact hsmall _ (hd n)
  choose f hf using hbound
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_countable (countable_range f)
  refine ⟨g, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
  exact (hf n _ (mem_range_self (⟨x, hn⟩ : D n))).trans (hg _ (mem_range_self n))

/-- Inside a relatively compact set, local finiteness away from the limit
suffices for convergence. -/
private theorem converges_of_locally_finite {A C : Set X} {x : X} (ha : A ⊆ C)
    (hc : WayBelowOpen C univ)
    (h : ∀ y : closure C, y.val ≠ x → ∃ U : Set X, IsOpen U ∧ y.val ∈ U ∧ (A ∩ U).Finite) :
    Converges x A := by
  intro W hw
  obtain ⟨W', hw', ho, hx⟩ := mem_nhds_iff.mp hw
  let 𝒰 := {U : Set X | IsOpen U ∧ ((A \ W) ∩ U).Finite}
  have hcov : univ ⊆ ⋃₀ 𝒰 := by
    intro y _
    by_cases hy : y = x
    · refine mem_sUnion.mpr ⟨W', ⟨ho, finite_empty.subset ?_⟩, hy.symm ▸ hx⟩
      exact fun _ hz ↦ (hz.1.2 (hw' hz.2)).elim
    by_cases hyc : y ∈ closure C
    · obtain ⟨U, hu, hyu, hfin⟩ := h ⟨y, hyc⟩ hy
      exact mem_sUnion.mpr ⟨U, ⟨hu, hfin.subset (inter_subset_inter_left _ sdiff_subset)⟩, hyu⟩
    refine mem_sUnion.mpr ⟨(closure C)ᶜ, ⟨isClosed_closure.isOpen_compl,
      finite_empty.subset ?_⟩, hyc⟩
    exact fun _ hz ↦ (hz.2 (subset_closure (ha hz.1.1))).elim
  obtain ⟨F, hF, hfin, hsub⟩ := hc.2 𝒰 (fun _ hu ↦ hu.1) hcov
  refine (hfin.biUnion (t := fun U ↦ (A \ W) ∩ U) fun _ hu ↦ (hF hu).2).subset ?_
  intro y hy
  obtain ⟨U, hu, hyu⟩ := mem_sUnion.mp (hsub (ha hy.1))
  exact mem_iUnion₂.mpr ⟨U, hu, hy, hyu⟩

variable [T2Space X] [SigmaDiscreteSpace X]

/-- The first α-property follows from relative absorption and a bound on
discrete subsets in the closures of relatively compact countable sets. -/
theorem one_of_small_layers
    (hsmall : ∀ C : Set X, C.Countable → WayBelowOpen C univ →
      ∀ D : Set (closure C), IsDiscrete D → #D < Cardinal.lift.{u} boundingNumber)
    (h : ∀ x : X, ∃ V : Set X, WayBelowOpen V univ ∧
      ∀ S : Set X, Converges x S → (S \ V).Finite) : Space .one X := by
  constructor
  intro x s hs _
  obtain ⟨V, hv, ha⟩ := h x
  let C := (⋃ n, s n) ∩ V
  have hcv : WayBelowOpen C univ := WayBelowOpen.mono inter_subset_right hv Subset.rfl
  have hc : C.Countable := (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_left
  have : SigmaDiscreteSpace (closure C) :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  obtain ⟨c, hci⟩ := countable_iff_exists_injOn.mp hc
  have hsep (y : closure C) : ∃ U : Set X, IsOpen U ∧ (y.val ≠ x → y.val ∈ U) ∧
      ∀ n, (s n ∩ U).Finite := by
    by_cases hy : y.val = x
    · exact ⟨∅, isOpen_empty, fun hn ↦ (hn hy).elim, fun n ↦ finite_empty.subset inter_subset_right⟩
    obtain ⟨U, W, hu, hw, hyu, hx, hd⟩ := t2_separation hy
    exact ⟨U, hu, fun _ ↦ hyu, fun n ↦ ((hs n).2.2 W (hw.mem_nhds hx)).subset
      (fun _ h ↦ ⟨h.1, disjoint_left.mp hd h.2⟩)⟩
  choose U ho hu hfin using hsep
  choose b hb using fun y n ↦ ((hfin y n).image c).bddAbove
  obtain ⟨g, hg⟩ := bound_layers (hsmall C hc hcv) b
  let A := ⋃ n, {z ∈ s n | z ∈ V ∧ g n < c z}
  have hsub : A ⊆ C := by
    intro z hz
    obtain ⟨n, hn, hvz, -⟩ := mem_iUnion.mp hz
    exact ⟨mem_iUnion.mpr ⟨n, hn⟩, hvz⟩
  have hall (n : ℕ) : (s n \ A).Finite := by
    have hf : {z ∈ C | c z ≤ g n}.Finite :=
      (finite_image_iff (hci.mono (sep_subset _ _))).mp ((finite_Iic _).subset
        (by rintro _ ⟨z, hz, rfl⟩; exact hz.2))
    refine ((ha (s n) (hs n).2.2).union hf).subset fun z hz ↦ ?_
    by_cases hzv : z ∈ V
    · exact Or.inr ⟨⟨mem_iUnion.mpr ⟨n, hz.1⟩, hzv⟩,
        not_lt.mp fun hlt ↦ hz.2 (mem_iUnion.mpr ⟨n, hz.1, hzv, hlt⟩)⟩
    exact Or.inl ⟨hz.1, hzv⟩
  refine ⟨A, hsub.trans inter_subset_left, hc.mono hsub, ?_, ?_, hall⟩
  · refine ((hs 0).2.1.sdiff (hall 0)).mono ?_
    exact fun _ hy ↦ by_contra fun h' ↦ hy.2 ⟨hy.1, h'⟩
  refine converges_of_locally_finite hsub hcv fun y hy ↦ ⟨U y, ho y, hu y hy, ?_⟩
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hg y)
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n ∩ U y) fun n _ ↦ hfin y n).subset ?_
  intro z hz
  obtain ⟨n, hzn, -, hlt⟩ := mem_iUnion.mp hz.1
  have hle := hb y n (mem_image_of_mem c (show z ∈ s n ∩ U y from ⟨hzn, hz.2⟩))
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun hge ↦ hlt.not_ge (hle.trans (hn n hge)), hzn, hz.2⟩

end TopologyByExample.Alpha
