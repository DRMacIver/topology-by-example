/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.OpcSequentialFan

/-!
# A convergent sequence of non-Hausdorff compact spaces

In this file we study `OnePoint (OnePoint SequentialFan × ℕ)`: countably many copies
`Y × {k}` of the one-point compactification `Y` of the sequential fan, with one further point `∞`
whose neighbourhoods contain all copies from some index on. That is, it is the one-point
compactification of `Y × ℕ`: a compact subset of `Y × ℕ` lies in finitely many copies, so the sets
`{∞} ∪ Y × {k | n ≤ k}` form a neighbourhood base at `∞`.

The space is compact, countable and T₁. It is scattered, since `Y` is. It is semiregular: each copy
`Y × {k}` is clopen and homeomorphic to the semiregular space `Y`, and the basic neighbourhoods of
`∞` are clopen. It is not first countable, as `Y` is not (at the vertex of the fan). Its points
`(v, k)`, `v` the vertex, are infinitely many points that are not isolated; the one-point
compactification of the sequential fan has only two, so the two spaces are not homeomorphic.

## Main statements

* `TopologyByExample.ConvergingSequenceNonHausdorff.hasBasis_nhds_infty`: the neighbourhoods of the
  point at infinity.
* `TopologyByExample.ConvergingSequenceNonHausdorff.countable`,
  `TopologyByExample.ConvergingSequenceNonHausdorff.t1Space`,
  `TopologyByExample.ConvergingSequenceNonHausdorff.scatteredSpace`,
  `TopologyByExample.ConvergingSequenceNonHausdorff.semiregularSpace`,
  `TopologyByExample.ConvergingSequenceNonHausdorff.not_firstCountableTopology`: the values of the
  space.
* `TopologyByExample.ConvergingSequenceNonHausdorff.isEmpty_homeomorph_opcSequentialFan`: the space
  is not homeomorphic to the one-point compactification of the sequential fan.

## Tags

one-point compactification, sequential fan, convergent sequence, not Hausdorff, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

namespace ConvergingSequenceNonHausdorff

/-- The one-point compactification of the sequential fan is countable. -/
instance : Countable (OnePoint SequentialFan) := countable_onePoint_iff.2 inferInstance

/-- The one-point compactification of the sequential fan is scattered. -/
instance : ScatteredSpace (OnePoint SequentialFan) := inferInstance

/-- The product of the one-point compactification of the sequential fan with `ℕ` is scattered. -/
instance : ScatteredSpace (OnePoint SequentialFan × ℕ) :=
  scatteredSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩

/-- The space is countable. -/
theorem countable : Countable (OnePoint (OnePoint SequentialFan × ℕ)) :=
  countable_onePoint_iff.2 inferInstance

/-- The space is T₁. -/
theorem t1Space : T1Space (OnePoint (OnePoint SequentialFan × ℕ)) := inferInstance

/-- The space is scattered. -/
theorem scatteredSpace : ScatteredSpace (OnePoint (OnePoint SequentialFan × ℕ)) := inferInstance

/-- The basic neighbourhood of the point at infinity: the point at infinity and the copies
`Y × {k}` with `n ≤ k`, written as the complement of the first `n` copies. -/
def tail (n : ℕ) : Set (OnePoint (OnePoint SequentialFan × ℕ)) :=
  ((↑) '' (univ ×ˢ Iio n : Set (OnePoint SequentialFan × ℕ)))ᶜ

/-- The point at infinity lies in each basic neighbourhood. -/
@[simp] theorem infty_mem_tail (n : ℕ) : ∞ ∈ tail n := infty_notMem_image_coe

/-- A point of the `k`-th copy lies in `tail n` exactly when `n ≤ k`. -/
@[simp] theorem coe_mem_tail {n : ℕ} {y : OnePoint SequentialFan} {k : ℕ} :
    (((y, k) : OnePoint SequentialFan × ℕ) : OnePoint (OnePoint SequentialFan × ℕ)) ∈ tail n ↔
      n ≤ k := by
  simp [tail, coe_injective.eq_iff]

/-- The first `n` copies form a closed compact set. -/
theorem isClosed_isCompact_initial (n : ℕ) :
    IsClosed (univ ×ˢ Iio n : Set (OnePoint SequentialFan × ℕ)) ∧
      IsCompact (univ ×ˢ Iio n : Set (OnePoint SequentialFan × ℕ)) :=
  ⟨isClosed_univ.prod (isClosed_discrete _), isCompact_univ.prod (finite_Iio n).isCompact⟩

/-- The basic neighbourhoods of the point at infinity are clopen. -/
theorem isClopen_tail (n : ℕ) : IsClopen (tail n) :=
  ⟨isClosed_compl_iff.2 (isOpen_image_coe.2 ((isOpen_univ.prod (isOpen_discrete _)))),
    isOpen_compl_image_coe.2 (isClosed_isCompact_initial n)⟩

/-- A compact subset of `Y × ℕ` lies in finitely many copies. -/
theorem exists_subset_initial {K : Set (OnePoint SequentialFan × ℕ)} (hK : IsCompact K) :
    ∃ n, K ⊆ univ ×ˢ Iio n := by
  obtain ⟨b, hb⟩ := ((hK.image continuous_snd).finite_of_discrete).bddAbove
  exact ⟨b + 1, fun x hx ↦ ⟨mem_univ _, Nat.lt_succ_of_le (hb ⟨x, hx, rfl⟩)⟩⟩

/-- **The convergent sequence.** The sets `{∞} ∪ Y × {k | n ≤ k}` form a neighbourhood base at the
point at infinity. -/
theorem hasBasis_nhds_infty :
    (𝓝 (∞ : OnePoint (OnePoint SequentialFan × ℕ))).HasBasis (fun _ ↦ True) tail := by
  refine OnePoint.hasBasis_nhds_infty.to_hasBasis (fun s ⟨_, hs⟩ ↦ ?_) fun n _ ↦
    ⟨_, isClosed_isCompact_initial n, fun z hz ↦ ?_⟩
  · obtain ⟨n, hn⟩ := exists_subset_initial hs
    refine ⟨n, trivial, fun z hz ↦ ?_⟩
    induction z using OnePoint.rec with
    | infty => exact Or.inr rfl
    | coe x => exact Or.inl ⟨x, fun h ↦ hz ⟨x, hn h, rfl⟩, rfl⟩
  · rcases hz with ⟨x, hx, rfl⟩ | hz
    · rintro ⟨x', hx', hxx'⟩
      exact hx (coe_injective hxx' ▸ hx')
    · exact hz ▸ infty_mem_tail n

/-- The inclusion of the `k`-th copy of `Y`. -/
def incl (k : ℕ) (y : OnePoint SequentialFan) : OnePoint (OnePoint SequentialFan × ℕ) :=
  ((y, k) : OnePoint SequentialFan × ℕ)

/-- The inclusion of a copy is continuous. -/
theorem continuous_incl (k : ℕ) : Continuous (incl k) :=
  continuous_coe.comp (continuous_id.prodMk continuous_const)

/-- The inclusion of a copy is injective. -/
theorem incl_injective (k : ℕ) : Function.Injective (incl k) := fun _ _ h ↦
  congrArg Prod.fst (coe_injective h)

/-- The inclusion of a copy is an open map. -/
theorem isOpenMap_incl (k : ℕ) : IsOpenMap (incl k) := by
  intro U hU
  have : incl k '' U = (↑) '' (U ×ˢ {k}) := by
    ext z
    simp [incl, eq_comm]
  rw [this]
  exact isOpen_image_coe.2 (hU.prod (isOpen_discrete _))

/-- The `k`-th copy is closed. -/
theorem isClosed_range_incl (k : ℕ) : IsClosed (range (incl k)) := by
  have : range (incl k) = (↑) '' (univ ×ˢ {k} : Set (OnePoint SequentialFan × ℕ)) := by
    ext z
    simp [incl, eq_comm]
  rw [this]
  exact isClosed_image_coe.2 ⟨isClosed_univ.prod isClosed_singleton,
    isCompact_univ.prod isCompact_singleton⟩

/-- The image of a regular open set of `Y` in a copy is regular open. -/
theorem isRegularOpen_image_incl (k : ℕ) {R : Set (OnePoint SequentialFan)}
    (hR : IsRegularOpen R) : IsRegularOpen (incl k '' R) := by
  refine (interior_maximal ?_ ?_).antisymm' ?_
  · exact subset_closure
  · exact isOpenMap_incl k _ hR.isOpen
  · intro z hz
    obtain ⟨O, hOC, hO, hzO⟩ := mem_interior.1 hz
    have hsub : closure (incl k '' R) ⊆ range (incl k) :=
      closure_minimal (image_subset_range _ _) (isClosed_range_incl k)
    obtain ⟨y, rfl⟩ := hsub (hOC hzO)
    refine ⟨y, ?_, rfl⟩
    rw [← hR]
    refine mem_interior.2 ⟨incl k ⁻¹' O, fun y' hy' ↦ ?_, hO.preimage (continuous_incl k), hzO⟩
    have := (isOpenMap_incl k).preimage_closure_subset_closure_preimage (hOC hy')
    rwa [(incl_injective k).preimage_image] at this

/-- The space is semiregular: the images in the copies of the regular open sets of the semiregular
space `Y`, and the clopen basic neighbourhoods of the point at infinity, are regular open and form a
base. -/
theorem semiregularSpace : SemiregularSpace (OnePoint (OnePoint SequentialFan × ℕ)) := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.isOpen) ?_
  intro z u hz hu
  induction z using OnePoint.rec with
  | infty =>
    obtain ⟨n, -, hn⟩ := hasBasis_nhds_infty.mem_iff.1 (hu.mem_nhds hz)
    exact ⟨tail n, IsClopen.isRegularOpen (isClopen_tail n), infty_mem_tail n, hn⟩
  | coe x =>
    obtain ⟨y, k⟩ := x
    have hY := (semiregularSpace_iff_isRegularOpen.1 OpcSequentialFan.semiregularSpace)
    obtain ⟨R, hR, hyR, hRu⟩ := hY.isOpen_iff.1 (hu.preimage (continuous_incl k)) y hz
    exact ⟨incl k '' R, isRegularOpen_image_incl k hR, ⟨y, hyR, rfl⟩,
      image_subset_iff.2 hRu⟩

/-- The space is not first countable: the one-point compactification of the sequential fan is not,
and it embeds as each copy. -/
theorem not_firstCountableTopology :
    ¬FirstCountableTopology (OnePoint (OnePoint SequentialFan × ℕ)) := fun _ ↦ by
  have : FirstCountableTopology (OnePoint SequentialFan × ℕ) := firstCountableTopology_of_onePoint
  have : FirstCountableTopology (OnePoint SequentialFan) :=
    (isEmbedding_prodMkLeft (X := OnePoint SequentialFan) 0).isInducing.firstCountableTopology
  have : FirstCountableTopology SequentialFan := firstCountableTopology_of_onePoint
  exact SequentialFan.not_firstCountableTopology this

/-- The vertex of the fan in the `k`-th copy is not isolated. -/
theorem not_isOpen_singleton_vertex (k : ℕ) :
    ¬IsOpen {incl k ((SequentialFan.vertex : SequentialFan) : OnePoint SequentialFan)} := by
  intro h
  have h' := h.preimage ((continuous_incl k).comp continuous_coe)
  have : (incl k ∘ OnePoint.some) ⁻¹'
      {incl k ((SequentialFan.vertex : SequentialFan) : OnePoint SequentialFan)} =
      {SequentialFan.vertex} := by
    ext s
    simp [(incl_injective k).eq_iff, coe_injective.eq_iff]
  rw [this] at h'
  exact SequentialFan.not_isOpen_singleton_vertex h'

/-- In the one-point compactification of the sequential fan every point other than the point at
infinity and the vertex is isolated. -/
theorem opcSequentialFan_eq_of_not_isOpen {z : OnePoint SequentialFan} (hz : ¬IsOpen {z}) :
    z = ∞ ∨ z = ((SequentialFan.vertex : SequentialFan) : OnePoint SequentialFan) := by
  induction z using OnePoint.rec with
  | infty => exact Or.inl rfl
  | coe s =>
    refine Or.inr (congrArg _ ?_)
    by_contra hs
    refine hz ?_
    rw [← image_singleton]
    exact isOpen_image_coe.2 (SequentialFan.isOpen_singleton_of_ne hs)

/-- **Not the one-point compactification of the sequential fan.** The space is not homeomorphic to
the one-point compactification of the sequential fan: it has infinitely many points that are not
isolated, the vertices of the copies, while that space has only two. -/
theorem isEmpty_homeomorph_opcSequentialFan :
    IsEmpty (OnePoint (OnePoint SequentialFan × ℕ) ≃ₜ OnePoint SequentialFan) := by
  refine ⟨fun h ↦ ?_⟩
  set v : ℕ → OnePoint (OnePoint SequentialFan × ℕ) :=
    fun k ↦ incl k ((SequentialFan.vertex : SequentialFan) : OnePoint SequentialFan)
  have hv : Function.Injective v := fun k l hkl ↦ congrArg Prod.snd (coe_injective hkl)
  have hsub : range (h ∘ v) ⊆
      {∞, ((SequentialFan.vertex : SequentialFan) : OnePoint SequentialFan)} := by
    rintro _ ⟨k, rfl⟩
    refine opcSequentialFan_eq_of_not_isOpen fun ho ↦ not_isOpen_singleton_vertex k ?_
    have := ho.preimage h.continuous
    have hpre : h ⁻¹' {(h ∘ v) k} = {v k} := by
      ext z
      simp [h.injective.eq_iff]
    rwa [hpre] at this
  exact infinite_range_of_injective (h.injective.comp hv) ((toFinite _).subset hsub)

end ConvergingSequenceNonHausdorff

end TopologyByExample
