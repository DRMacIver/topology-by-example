/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Spaces.Octagon.PavingProduct
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# Local Euclidean charts from compact parametrizations

If two maps on a common compact domain have the same fibres, their
images are homeomorphic. At an interior point of each image this
transports charts between the ambient spaces. It suffices to check the
neighbourhood condition upstairs on every fibre of a closed surjection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

variable {K X Y : Type} [TopologicalSpace K] [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {n m : ℕ}

/-- A local Euclidean chart of dimension n. -/
abbrev Chart (n : ℕ) (x : X) := LocalModels.At x (Fin n → ℝ)

namespace Chart

theorem product {y : Y} (hx : Chart n x) (hy : Chart m y) : Chart (n + m) (x, y) :=
  (hx.prod hy).change (Tile.blocks n m).toHomeomorph.symm

theorem real (t : ℝ) : Chart 1 t :=
  (LocalModels.self t).change (Homeomorph.funUnique (Fin 1) ℝ).symm

theorem unit (t : Unit) : Chart 0 t :=
  (LocalModels.self t).change (Homeomorph.homeomorphOfUnique _ _)

theorem complex (z : ℂ) : Chart 2 z :=
  (LocalModels.self z).change (Complex.equivRealProdCLM.toHomeomorph.trans
    Homeomorph.finTwoArrow.symm)

theorem interval (t : Ioo (0 : I) 1) : Chart 1 t := by
  let u : Ioo (0 : I) 1 → ℝ := fun x ↦ x.val.val
  have hu : IsOpenEmbedding u := by
    refine ⟨(IsEmbedding.subtypeVal).comp IsEmbedding.subtypeVal, ?_⟩
    have hr : range u = Ioo 0 1 := by
      ext r
      refine ⟨?_, fun h ↦ ⟨⟨⟨r, le_of_lt h.1, le_of_lt h.2⟩, h.1, h.2⟩, rfl⟩⟩
      rintro ⟨t, rfl⟩
      exact ⟨t.property.1, t.property.2⟩
    rw [hr]
    exact isOpen_Ioo
  exact LocalModels.At.pull hu (real (u t))

theorem subspace {E : Set X} (x : E) (he : E ∈ 𝓝 x.val) (h : Chart n x.val) : Chart n x := by
  let y : interior E := ⟨x.val, mem_interior_iff_mem_nhds.mpr he⟩
  have hi : IsOpenEmbedding (inclusion (interior_subset : interior E ⊆ E)) :=
    .inclusion _ (isOpen_interior.preimage continuous_subtypeVal)
  have hy : Chart n y := LocalModels.At.pull isOpen_interior.isOpenEmbedding_subtypeVal h
  exact hy.push hi

theorem ambient {E : Set X} (x : E) (he : E ∈ 𝓝 x.val) (h : Chart n x) : Chart n x.val := by
  let y : interior E := ⟨x.val, mem_interior_iff_mem_nhds.mpr he⟩
  have hi : IsOpenEmbedding (inclusion (interior_subset : interior E ⊆ E)) :=
    .inclusion _ (isOpen_interior.preimage continuous_subtypeVal)
  have hy : Chart n y := LocalModels.At.pull hi h
  exact hy.push isOpen_interior.isOpenEmbedding_subtypeVal

theorem embed {f : X → Y} (hf : IsEmbedding f) (h : Chart n x)
    (hr : range f ∈ 𝓝 (f x)) : Chart n (f x) :=
  ambient (hf.toHomeomorph x) hr (h.map hf.toHomeomorph)

theorem compact [CompactSpace X] [T2Space Y] (f : C(X, Y)) (hf : Injective f)
    (h : Chart n x) (hr : range f ∈ 𝓝 (f x)) : Chart n (f x) :=
  embed (f.continuous.isClosedEmbedding hf).isEmbedding h hr

theorem transport [CompactSpace K] [T2Space X] [T2Space Y] (u : C(K, X)) (v : C(K, Y))
    (he : ∀ a b, u a = u b ↔ v a = v b) (a : K)
    (hu : range u ∈ 𝓝 (u a)) (hv : range v ∈ 𝓝 (v a)) (h : Chart n (u a)) :
    Chart n (v a) := by
  let q := rangeFactorization u
  have hq : IsQuotientMap q :=
    .of_surjective_continuous rangeFactorization_surjective u.continuous.rangeFactorization
  choose s hs using hq.surjective
  let f := v ∘ s
  have eq (k : K) : f (q k) = v k := (he _ _).mp (congrArg Subtype.val (hs (q k)))
  have hc : Continuous f := hq.continuous_iff.mpr (v.continuous.congr fun k ↦ (eq k).symm)
  have hi : Injective f := by
    intro x y hxy
    obtain ⟨k, rfl⟩ := hq.surjective x
    obtain ⟨l, rfl⟩ := hq.surjective y
    rw [eq, eq] at hxy
    exact Subtype.ext ((he _ _).mpr hxy)
  have hr : range f = range v := by
    refine Subset.antisymm (range_comp_subset_range _ _) ?_
    rintro _ ⟨k, rfl⟩
    exact ⟨q k, eq k⟩
  have : CompactSpace (range u) := isCompact_iff_compactSpace.mp (isCompact_range u.continuous)
  rw [← eq]
  exact embed (hc.isClosedEmbedding hi).isEmbedding (subspace (q a) hu h)
    (by rw [hr, eq]; exact hv)

end Chart

theorem nhds_of_fibres [CompactSpace K] [T2Space X] {p : K → X} (hc : Continuous p)
    (hp : Surjective p) {U : Set X} (h : ∀ k, p k = x → ∀ᶠ t in 𝓝 k, p t ∈ U) :
    U ∈ 𝓝 x := by
  have hh := hc.isClosedMap.eventually_nhds_fiber (p := fun t ↦ p t ∈ U) x h
  exact hh.mono fun y hy ↦ by
    obtain ⟨k, rfl⟩ := hp y
    exact hy k rfl

end TopologyByExample.CWOctagon
