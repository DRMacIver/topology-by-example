/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Theorems.FortSpaces
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Order

/-!
# Replacing a point by a Sierpiński space

For a point `p` of a space `X` we add an isolated point `q` that lies in every neighbourhood of
`p`. The resulting space is the subspace of the product of `X` with the Sierpiński space that
consists of `X × {closed point}` and `(p, open point)`.

If `X` is almost discrete with nonisolated point `p`, so is the new space, and it is not `T₁`. We
apply this to a convergent sequence and to the metric fan.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u

/-- The space `X` with an additional isolated point that lies in every neighbourhood of `p`. -/
def SierpinskiPoint (X : Type u) (_ : X) : Type u := Option X

namespace SierpinskiPoint

variable {X : Type u} {p : X}

/-- The points of the original space. -/
def of (x : X) : SierpinskiPoint X p := some x

/-- The additional point. -/
def twin : SierpinskiPoint X p := none

/-- The map into the product with the Sierpiński space. -/
def toProd : SierpinskiPoint X p → X × Prop
  | some x => (x, False)
  | none => (p, True)

@[simp] theorem toProd_of (x : X) : toProd (of x : SierpinskiPoint X p) = (x, False) := rfl

@[simp] theorem toProd_twin : toProd (twin : SierpinskiPoint X p) = (p, True) := rfl

@[simp] theorem of_ne_twin (x : X) : (of x : SierpinskiPoint X p) ≠ twin := Option.some_ne_none x

@[simp] theorem twin_ne_of (x : X) : (twin : SierpinskiPoint X p) ≠ of x := (of_ne_twin x).symm

@[simp] theorem of_inj {x y : X} : (of x : SierpinskiPoint X p) = of y ↔ x = y :=
  Option.some_inj

theorem eq_twin_or_of : ∀ x : SierpinskiPoint X p, x = twin ∨ ∃ y, x = of y
  | none => .inl rfl
  | some y => .inr ⟨y, rfl⟩

theorem toProd_injective : Function.Injective (toProd : SierpinskiPoint X p → X × Prop) := by
  intro x y h
  rcases eq_twin_or_of x with rfl | ⟨x, rfl⟩ <;> rcases eq_twin_or_of y with rfl | ⟨y, rfl⟩ <;>
    simp_all

variable [TopologicalSpace X]

/-- The topology is that of a subspace of the product with the Sierpiński space. -/
instance instTopologicalSpace : TopologicalSpace (SierpinskiPoint X p) :=
  .induced toProd inferInstance

theorem isEmbedding_toProd : IsEmbedding (toProd : SierpinskiPoint X p → X × Prop) :=
  ⟨⟨rfl⟩, toProd_injective⟩

/-- The original space is a subspace. -/
theorem isEmbedding_of : IsEmbedding (of : X → SierpinskiPoint X p) := by
  refine .of_comp ?_ isEmbedding_toProd.continuous (isEmbedding_prodMkLeft False)
  exact isEmbedding_toProd.continuous_iff.mpr (by exact Continuous.prodMk_left False)

/-- The additional point is isolated. -/
theorem isOpen_twin : IsOpen ({twin} : Set (SierpinskiPoint X p)) := by
  convert (isOpen_univ.prod isOpen_singleton_true).preimage
    (isEmbedding_toProd (X := X) (p := p)).continuous using 1
  ext x
  rcases eq_twin_or_of x with rfl | ⟨x, rfl⟩ <;> simp

/-- The original space is closed. -/
theorem isClosedEmbedding_of : IsClosedEmbedding (of : X → SierpinskiPoint X p) := by
  refine ⟨isEmbedding_of, ?_⟩
  convert (isOpen_twin (X := X) (p := p)).isClosed_compl using 1
  ext x
  rcases eq_twin_or_of x with rfl | ⟨x, rfl⟩ <;> simp

/-- The additional point lies in every neighbourhood of `p`. -/
theorem twin_mem {U : Set (SierpinskiPoint X p)} (hU : U ∈ 𝓝 (of p)) : twin ∈ U := by
  rw [isEmbedding_toProd.nhds_eq_comap, Filter.mem_comap] at hU
  obtain ⟨W, hW, h⟩ := hU
  refine h ?_
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.mp hW
  refine hAB ⟨mem_of_mem_nhds hA, ?_⟩
  rw [nhds_false] at hB
  exact Filter.mem_top.mp hB ▸ trivial

/-- The new space is not `T₁`. -/
theorem not_t1Space : ¬ T1Space (SierpinskiPoint X p) := fun _ ↦
  twin_mem (isClosed_singleton.isOpen_compl.mem_nhds (Option.some_ne_none p :
    (of p : SierpinskiPoint X p) ≠ twin)) rfl

/-- The new space is almost discrete if all other points are isolated. -/
theorem almostDiscreteSpace (h : ∀ x, x ≠ p → IsOpen ({x} : Set X)) :
    AlmostDiscreteSpace (SierpinskiPoint X p) := by
  refine ⟨of p, fun ho ↦ ?_, fun x hx ↦ ?_⟩
  · exact (Option.some_ne_none p).symm (twin_mem (ho.mem_nhds rfl))
  · rcases eq_twin_or_of x with rfl | ⟨x, rfl⟩
    · exact isOpen_twin
    · have hxp : x ≠ p := fun e ↦ hx (e ▸ rfl)
      convert ((h x hxp).prod isOpen_univ).preimage
        (isEmbedding_toProd (X := X) (p := p)).continuous using 1
      ext y
      rcases eq_twin_or_of y with rfl | ⟨y, rfl⟩
      · simp [hxp.symm]
      · simp

instance instSecondCountableTopology [SecondCountableTopology X] :
    SecondCountableTopology (SierpinskiPoint X p) :=
  isEmbedding_toProd.secondCountableTopology

/-- The new space is compact if the original one is. -/
theorem compactSpace [CompactSpace X] : CompactSpace (SierpinskiPoint X p) := by
  refine ⟨?_⟩
  convert (isCompact_range (isEmbedding_of (X := X) (p := p)).continuous).union
    (isCompact_singleton (x := (twin : SierpinskiPoint X p))) using 1
  refine (eq_univ_of_forall fun x ↦ ?_).symm
  rcases eq_twin_or_of x with rfl | ⟨x, rfl⟩
  exacts [.inr rfl, .inl ⟨x, rfl⟩]

/-- The original space is weakly locally compact if the new one is. -/
theorem weaklyLocallyCompactSpace_of [WeaklyLocallyCompactSpace (SierpinskiPoint X p)] :
    WeaklyLocallyCompactSpace X :=
  (isClosedEmbedding_of (X := X) (p := p)).weaklyLocallyCompactSpace

/-- The original space is Alexandrov if the new one is. -/
theorem alexandrovDiscrete_of [AlexandrovDiscrete (SierpinskiPoint X p)] : AlexandrovDiscrete X :=
  (isEmbedding_of (X := X) (p := p)).isInducing.alexandrovDiscrete

/-- The new space is not Alexandrov if `X` is `T₁` and not discrete. -/
theorem not_alexandrovDiscrete [T1Space X] (h : ¬ DiscreteTopology X) :
    ¬ AlexandrovDiscrete (SierpinskiPoint X p) := fun _ ↦ by
  have := alexandrovDiscrete_of (X := X) (p := p)
  exact h inferInstance

end SierpinskiPoint

/-- A convergent sequence whose limit is replaced by a Sierpiński space. -/
abbrev SequenceSierpinskiLimit : Type := SierpinskiPoint (OnePoint ℕ) OnePoint.infty

/-- The metric fan with its vertex replaced by a Sierpiński space. -/
abbrev FanSierpinskiVertex : Type := SierpinskiPoint MetricFan MetricFan.vertex

namespace SequenceSierpinskiLimit

/-- Exactly one point is not isolated. -/
theorem almostDiscreteSpace : AlmostDiscreteSpace SequenceSierpinskiLimit := by
  refine SierpinskiPoint.almostDiscreteSpace fun x hx ↦ ?_
  obtain ⟨n, rfl⟩ := OnePoint.ne_infty_iff_exists.mp hx
  rw [← image_singleton]
  exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)

/-- The space is not Alexandrov. -/
theorem not_alexandrovDiscrete : ¬ AlexandrovDiscrete SequenceSierpinskiLimit := by
  refine SierpinskiPoint.not_alexandrovDiscrete fun h ↦ ?_
  have := finite_of_compact_of_discrete (X := OnePoint ℕ)
  exact not_finite (OnePoint ℕ)

end SequenceSierpinskiLimit

namespace FanSierpinskiVertex

/-- Exactly one point is not isolated. -/
theorem almostDiscreteSpace : AlmostDiscreteSpace FanSierpinskiVertex := by
  refine SierpinskiPoint.almostDiscreteSpace fun x hx ↦ ?_
  obtain ⟨m, n, rfl⟩ := (MetricFan.eq_vertex_or_exists_pt x).resolve_left hx
  exact MetricFan.isOpen_singleton_pt m n

/-- The space is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace FanSierpinskiVertex :=
  fun _ ↦ MetricFan.not_weaklyLocallyCompactSpace
    (SierpinskiPoint.weaklyLocallyCompactSpace_of (p := MetricFan.vertex))

end FanSierpinskiVertex

end TopologyByExample
