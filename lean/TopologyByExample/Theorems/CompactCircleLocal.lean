/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCircleDetection
import all TopologyByExample.Theorems.DendriteDetection
import all TopologyByExample.Theorems.PeanoRecognitionFundamental
import TopologyByExample.Theorems.PeanoRecognitionPinch
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.CompactHomologySupport

/-!
# Small circles in weak Hausdorff spaces of dimension at most one

If every neighbourhood of a point contains a circle, choose a sequence
of such circles, marking one point on each which all later circles avoid.
A finite relation among their classes already holds in a compact Hausdorff
subspace. Near the marked point on the first circle with nonzero coefficient,
a map of degree one can be supported away from every later circle.
Applying its winding functional contradicts the relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Topology Set CategoryTheory

namespace TopologyByExample.PolishSpaces

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
variable {R : Type} [CommRing R] {ι : Type}

private theorem map_cycleClass (R : Type) [CommRing R] (f : C(X, Y)) (e : C(Circle, X)) :
    singularHomologyMap R f 1 (cycleClass R e) = cycleClass R (f.comp e) := by
  unfold cycleClass
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp]
  rfl

/-- A relation among finitely many circle classes holds in a single closed compact
Hausdorff subspace containing all the circles. -/
private theorem compact_relation [WeakHausdorffSpace X] [Fintype ι]
    (e : ι → C(Circle, X)) (a : ι → R)
    (h : ∑ i, a i • cycleClass R (e i) = 0) :
    ∃ K : Set X, IsCompact K ∧ IsClosed K ∧ T2Space K ∧ ∃ g : ι → C(Circle, K),
      (∀ i z, (g i z).val = e i z) ∧ ∑ i, a i • cycleClass R (g i) = 0 := by
  let A := Σ _ : ι, ULift.{u} Circle
  let f : C(A, X) := ⟨fun t ↦ e t.1 t.2.down, continuous_sigma_iff.mpr fun i ↦
    (e i).continuous.comp Homeomorph.ulift.continuous⟩
  let j (i : ι) : C(Circle, A) :=
    ⟨fun z ↦ ⟨i, ULift.up z⟩, continuous_sigmaMk.comp Homeomorph.ulift.symm.continuous⟩
  have hf (i : ι) : f.comp (j i) = e i := rfl
  have hz : singularHomologyMap R f 1 (∑ i, a i • cycleClass R (j i)) = 0 := by
    simpa only [map_sum, map_smul, map_cycleClass, hf] using h
  obtain ⟨K, hk, hc, ht, g, hg, hzero⟩ := compact_homology_support f 1 _ hz
  refine ⟨K, hk, hc, ht, fun i ↦ g.comp (j i), fun i z ↦ hg (j i z), ?_⟩
  simpa only [map_sum, map_smul, map_cycleClass] using hzero

private theorem independent_marked [T2Space X] [NormalSpace X] [DimAtMostOneSpace X]
    [LinearOrder ι] [Finite ι] (R : Type) [CommRing R] (e : ι → C(Circle, X)) (z : ι → Circle)
    (he : ∀ i, Injective (e i)) (hd : ∀ i j, i < j → e i (z i) ∉ range (e j)) :
    LinearIndependent R (fun i ↦ cycleClass R (e i)) := by
  classical
  let := Fintype.ofFinite ι
  by_contra hn
  obtain ⟨a, ha, j, hj⟩ := Fintype.not_linearIndependent_iff.mp hn
  let s := Finset.univ.filter fun i ↦ a i ≠ 0
  have hs : s.Nonempty := ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_univ j, hj⟩⟩
  let i := s.min' hs
  let U := (⋃ k ∈ s.erase i, range (e k))ᶜ
  have ho : IsOpen U := (isClosed_biUnion_finset fun k _ ↦
    (isCompact_range (e k).continuous).isClosed).isOpen_compl
  have hu : e i (z i) ∈ U := by
    intro hx
    obtain ⟨k, hk, hx⟩ := mem_iUnion₂.mp hx
    obtain ⟨hne, hks⟩ := Finset.mem_erase.mp hk
    exact hd i k ((s.min'_le _ hks).lt_of_ne hne.symm) hx
  obtain ⟨p, hp, hpp⟩ := pinch (e i ⁻¹' U) (ho.preimage (e i).continuous) ⟨z i, hu⟩
  obtain ⟨r, hr, hr'⟩ := supported_degree ((e i).continuous.isClosedEmbedding (he i)) ho p hpp
  have hone : winding R r (cycleClass R (e i)) = 1 :=
    reads_one R (by rw [show r.comp (e i) = p from ContinuousMap.ext hr]; exact hp)
  have ha' := congrArg (winding R r) ha
  rw [map_sum, map_zero, Finset.sum_eq_single_of_mem i (Finset.mem_univ i)] at ha'
  · rw [map_smul, hone, smul_eq_mul, mul_one] at ha'
    exact (Finset.mem_filter.mp (s.min'_mem hs)).2 ha'
  intro k hk hki
  by_cases h : a k = 0
  · rw [h, zero_smul, map_zero]
  have hks : k ∈ s.erase i := Finset.mem_erase.mpr ⟨hki, Finset.mem_filter.mpr ⟨hk, h⟩⟩
  have hzero : winding R r (cycleClass R (e k)) = 0 :=
    reads_zero R fun t ↦ hr' _ fun ht ↦ ht (mem_iUnion₂.mpr ⟨k, hks, mem_range_self t⟩)
  rw [map_smul, hzero, smul_zero]

variable [WeakHausdorffSpace X] [DimAtMostOneSpace X]

private theorem independent_sequence (R : Type) [CommRing R]
    (e : ℕ → C(Circle, X)) (z : ℕ → Circle) (he : ∀ i, Injective (e i))
    (hd : ∀ i j, i < j → e i (z i) ∉ range (e j)) :
    LinearIndependent R (fun i ↦ cycleClass R (e i)) := by
  rw [linearIndependent_iff_linearIndepOn_finset]
  intro s
  change LinearIndependent R (fun i : ↥s ↦ cycleClass R (e i))
  rw [Fintype.linearIndependent_iff]
  intro a ha
  obtain ⟨K, hk, hc, ht, g, hg, hzero⟩ := compact_relation (fun i : ↥s ↦ e i) a ha
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : DimAtMostOneSpace K :=
    ⟨coveringDimLe_of_isClosedEmbedding hc.isClosedEmbedding_subtypeVal DimAtMostOneSpace.out⟩
  have hi (i : ↥s) : Injective (g i) := fun x y h ↦
    he i ((hg i x).symm.trans ((congrArg Subtype.val h).trans (hg i y)))
  have hd' (i j : ↥s) (h : i < j) : g i (z i) ∉ range (g j) := by
    rintro ⟨y, hy⟩
    exact hd i j h ⟨y, (hg j y).symm.trans ((congrArg Subtype.val hy).trans (hg i (z i)))⟩
  exact Fintype.linearIndependent_iff.mp (independent_marked R g (fun i ↦ z i) hi hd') a hzero

/-- Finite generation of first homology over a nontrivial commutative ring excludes
arbitrarily small embedded circles, even in weak Hausdorff spaces. -/
theorem weak_locally_no_circle_of_finite_first_homology (R : Type) [CommRing R] [Nontrivial R]
    (h : Module.Finite R (SingularHomology R X 1)) (x : X) :
    ∃ U ∈ 𝓝 x, NoSimpleClosedCurve U := by
  classical
  have : T1Space X := t1_of_weakHausdorff
  by_contra! hn
  let P (a : C(Circle, X) × Circle) := Injective a.1 ∧ a.1 a.2 ≠ x
  let r (a b : C(Circle, X) × Circle) := a.1 a.2 ∉ range b.1
  have step (s : Finset (C(Circle, X) × Circle)) (hs : ∀ a ∈ s, P a) :
      ∃ b, P b ∧ ∀ a ∈ s, r a b := by
    let U := (⋃ a ∈ s, {a.1 a.2})ᶜ
    have hu : U ∈ 𝓝 x := by
      refine (isClosed_biUnion_finset fun _ _ ↦ isClosed_singleton).isOpen_compl.mem_nhds ?_
      intro hx
      obtain ⟨a, ha, he⟩ := mem_iUnion₂.mp hx
      exact (hs a ha).2 (mem_singleton_iff.mp he).symm
    obtain ⟨f, hf⟩ := not_forall.mp (hn U hu)
    let e := (ContinuousMap.subtypeVal U).comp f
    have he : Injective e := Subtype.val_injective.comp (not_not.mp hf)
    obtain ⟨z, hz⟩ : ∃ z, e z ≠ x := by
      by_contra! hall
      exact Circle.neg_ne_self 1 (he ((hall _).trans (hall _).symm))
    refine ⟨(e, z), ⟨he, hz⟩, fun a ha ↦ ?_⟩
    rintro ⟨t, ht⟩
    exact (f t).property (mem_iUnion₂.mpr ⟨a, ha, ht⟩)
  obtain ⟨b, hb, hd⟩ := exists_seq_of_forall_finset_exists P r step
  exact Module.Finite.not_linearIndependent_of_infinite (R := R) _
    (independent_sequence R (fun i ↦ (b i).1) (fun i ↦ (b i).2) (fun i ↦ (hb i).1) hd)

end TopologyByExample.PolishSpaces
