/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import TopologyByExample.Operators.LeafBundle001
public import TopologyByExample.Operators.WedgeBlowUpCovering
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.TinyBundle048
public import TopologyByExample.Theorems.LeafBundle015
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin012

/-!
# Sequential discreteness transfers and compact × Baire product theorem

This module proves:

* `WedgeAt.sequentiallyDiscreteSpace_iff` and `ClosedPointWedge.sequentiallyDiscreteSpace_iff`:
  a wedge sum (with closed basepoints) is sequentially discrete if and only if both summands are.
* `prod_sequentiallyDiscreteSpace_iff`: a nonempty product `X × Y` is sequentially discrete if and
  only if both factors are.
* `baireSpace_prod_of_compactSpace_left`: the product of a compact Hausdorff space with a Baire
  space is Baire (via `baireSpace_prod_of_locallyCompact_sober`).

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u v

/-- A subspace of a sequentially discrete space is sequentially discrete. -/
theorem sequentiallyDiscreteSpace_of_isEmbedding {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [SequentiallyDiscreteSpace Y]
    {f : X → Y} (hf : IsEmbedding f) : SequentiallyDiscreteSpace X := by
  refine ⟨fun u x hu ↦ ?_⟩
  have hfu : Tendsto (f ∘ u) atTop (𝓝 (f x)) := (hf.continuous.tendsto x).comp hu
  filter_upwards [SequentiallyDiscreteSpace.eventually_eq_of_tendsto (f ∘ u) (f x) hfu] with n hn
  exact hf.injective hn

/-- A nonempty product is sequentially discrete iff both factors are. -/
theorem prod_sequentiallyDiscreteSpace_iff {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    SequentiallyDiscreteSpace (X × Y) ↔
      SequentiallyDiscreteSpace X ∧ SequentiallyDiscreteSpace Y := by
  constructor
  · intro _
    let x₀ : X := Classical.arbitrary X
    let y₀ : Y := Classical.arbitrary Y
    have hx : IsEmbedding (fun x : X ↦ (x, y₀)) :=
      IsEmbedding.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsEmbedding.id
    have hy : IsEmbedding (fun y : Y ↦ (x₀, y)) :=
      IsEmbedding.of_comp (continuous_const.prodMk continuous_id) continuous_snd IsEmbedding.id
    exact ⟨sequentiallyDiscreteSpace_of_isEmbedding hx,
      sequentiallyDiscreteSpace_of_isEmbedding hy⟩
  · rintro ⟨_, _⟩
    refine ⟨fun u p hu ↦ ?_⟩
    have h1 := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((continuous_fst.tendsto p).comp hu)
    have h2 := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((continuous_snd.tendsto p).comp hu)
    filter_upwards [h1, h2] with n hn1 hn2
    exact Prod.ext hn1 hn2

/-- A wedge sum `WedgeAt X Y x₀ y₀` with closed basepoints is sequentially discrete iff both
summands are sequentially discrete. -/
theorem WedgeAt.sequentiallyDiscreteSpace_iff {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {x₀ : X} {y₀ : Y}
    (hx₀ : IsClosed ({x₀} : Set X)) (hy₀ : IsClosed ({y₀} : Set Y)) :
    SequentiallyDiscreteSpace (WedgeAt X Y x₀ y₀) ↔
      SequentiallyDiscreteSpace X ∧ SequentiallyDiscreteSpace Y := by
  constructor
  · intro _
    exact ⟨sequentiallyDiscreteSpace_of_isEmbedding
        (WedgeAt.isClosedEmbedding_inl (x₀ := x₀) hy₀).isEmbedding,
      sequentiallyDiscreteSpace_of_isEmbedding
        (WedgeAt.isClosedEmbedding_inr (y₀ := y₀) hx₀).isEmbedding⟩
  · rintro ⟨_, _⟩
    refine ⟨fun u p hu ↦ ?_⟩
    have h1 := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((WedgeAt.continuous_retractLeft.tendsto p).comp hu)
    have h2 := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((WedgeAt.continuous_retractRight.tendsto p).comp hu)
    filter_upwards [h1, h2] with n hn1 hn2
    change WedgeAt.retractLeft (u n) = WedgeAt.retractLeft p at hn1
    change WedgeAt.retractRight (u n) = WedgeAt.retractRight p at hn2
    cases hpn : u n with
    | glue =>
      cases p with
      | glue => rfl
      | left x =>
        rw [hpn] at hn1
        exact (x.property hn1.symm).elim
      | right y =>
        rw [hpn] at hn2
        exact (y.property hn2.symm).elim
    | left x =>
      cases p with
      | glue =>
        rw [hpn] at hn1
        exact (x.property hn1).elim
      | left x' =>
        rw [hpn] at hn1
        exact congrArg WedgeAt.left (Subtype.ext hn1)
      | right y =>
        rw [hpn] at hn1
        exact (x.property hn1).elim
    | right y =>
      cases p with
      | glue =>
        rw [hpn] at hn2
        exact (y.property hn2).elim
      | left x =>
        rw [hpn] at hn2
        exact (y.property hn2).elim
      | right y' =>
        rw [hpn] at hn2
        exact congrArg WedgeAt.right (Subtype.ext hn2)

/-- A closed-point wedge sum is sequentially discrete iff both summands are. -/
theorem ClosedPointWedge.sequentiallyDiscreteSpace_iff {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [hX : HasClosedPoint X] [hY : HasClosedPoint Y] :
    SequentiallyDiscreteSpace (ClosedPointWedge X Y) ↔
      SequentiallyDiscreteSpace X ∧ SequentiallyDiscreteSpace Y :=
  (Homeomorph.sequentiallyDiscreteSpace_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.sequentiallyDiscreteSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX)
      (ClosedPointWedge.isClosed_canonicalBasepoint hY))

/-- The product of a compact Hausdorff space with a Baire space is Baire. -/
theorem baireSpace_prod_of_compactSpace_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [TopologicalSpace Y] [BaireSpace Y] : BaireSpace (X × Y) := by
  have : SoberSpace X := soberSpace_of_t2Space
  exact (Homeomorph.baireSpace_iff (_root_.Homeomorph.prodComm X Y)).2
    baireSpace_prod_of_locallyCompact_sober

end TopologyByExample
