/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.Order.IntermediateValue

/-!
# Point-finite closed sets detecting nonconstant paths

Suppose a totally disconnected part has complement covered by a point-finite
sequence of closed pieces with finite coordinate embeddings. Record membership
in every piece and in each rational coordinate level on it. Each point belongs
to finitely many of these sets. A connected set on which membership is constant
is either in the totally disconnected part, or in a single piece with no
variation of any coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ArclessPol

variable {X : Type*} [TopologicalSpace X]

/-- Continuous functions whose zero sets cover the complement of M
point-finitely and distinguish points on any connected set. -/
structure Cuts (M : Set X) where
  /-- Index type for the zero sets. -/
  Index : Type
  /-- There are countably many tests. -/
  [countable : Countable Index]
  /-- Each closed set is presented as the zero set of a continuous function. -/
  d : Index → C(X, unitInterval)
  off : ∀ x, x ∈ M ↔ ∀ i, d i x ≠ 0
  finite : ∀ x, {i | d i x = 0}.Finite
  detect : ∀ S : Set X, IsPreconnected S →
    (∀ i, ∀ x ∈ S, ∀ y ∈ S, d i x = 0 → d i y = 0) → S.Subsingleton

attribute [instance] Cuts.countable

private theorem zero_set [MetrizableSpace X] {F : Set X} (hc : IsClosed F) :
    ∃ d : C(X, unitInterval), ∀ x, d x = 0 ↔ x ∈ F := by
  let := metrizableSpaceMetric X
  by_cases hn : F.Nonempty
  · let d (x : X) : unitInterval :=
      ⟨min 1 (Metric.infDist x F), le_min zero_le_one Metric.infDist_nonneg, min_le_left ..⟩
    have hd : Continuous d :=
      (continuous_const.min (Metric.continuous_infDist_pt F)).subtype_mk _
    refine ⟨⟨d, hd⟩, fun x ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
    · by_contra h'
      have hp := lt_min zero_lt_one ((hc.notMem_iff_infDist_pos hn).mp h')
      exact hp.ne' (congrArg Subtype.val h)
    · exact Subtype.ext (show min 1 (Metric.infDist x F) = 0 by
        rw [Metric.infDist_zero_of_mem h, min_eq_right zero_le_one])
  exact ⟨ContinuousMap.const _ 1, fun x ↦ iff_of_false one_ne_zero (fun h ↦ hn ⟨x, h⟩)⟩

private theorem eq_of_levels {S : Set X} (hs : IsPreconnected S) (f : C(X, ℝ))
    (h : ∀ q : ℚ, ∀ x ∈ S, ∀ y ∈ S, f x = q → f y = q)
    {x y : X} (hx : x ∈ S) (hy : y ∈ S) : f x = f y := by
  have aux {u v : X} (hu : u ∈ S) (hv : v ∈ S) : ¬f u < f v := by
    intro hlt
    obtain ⟨q, h₁, h₂⟩ := exists_rat_btwn hlt
    obtain ⟨z, hz, he⟩ := (hs.image _ f.continuous.continuousOn).Icc_subset
      (mem_image_of_mem f hu) (mem_image_of_mem f hv) ⟨h₁.le, h₂.le⟩
    exact h₁.ne (h q z hz u hu he)
  exact le_antisymm (le_of_not_gt (aux hy hx)) (le_of_not_gt (aux hx hy))

private abbrev Test (k : ℕ → ℕ) := Σ n, Option (Fin (k n) × ℚ)

private def region {k : ℕ → ℕ} (F : ℕ → Set X) (f : ∀ n, Fin (k n) → C(X, ℝ)) :
    Test k → Set X
  | ⟨n, none⟩ => F n
  | ⟨n, some (i, q)⟩ => F n ∩ {x | f n i x = q}

private theorem point_finite {k : ℕ → ℕ} {F : ℕ → Set X} (f : ∀ n, Fin (k n) → C(X, ℝ))
    (x : X) (hf : {n | x ∈ F n}.Finite) : {j | x ∈ region F f j}.Finite := by
  let part (n : ℕ) (i : Fin (k n)) : Set (Test k) :=
    (fun q : ℚ ↦ (⟨n, some (i, q)⟩ : Test k)) '' {q : ℚ | f n i x = q}
  have hp (n : ℕ) (i : Fin (k n)) : (part n i).Finite :=
    (show {q : ℚ | f n i x = q}.Subsingleton from fun _ hu _ hv ↦
      Rat.cast_injective (α := ℝ) (hu.symm.trans hv)).finite.image _
  let block (n : ℕ) := insert (⟨n, none⟩ : Test k) (⋃ i, part n i)
  have hb (n : ℕ) : (block n).Finite := (finite_iUnion (hp n)).insert _
  refine (hf.biUnion fun n _ ↦ hb n).subset ?_
  rintro ⟨n, _ | ⟨i, q⟩⟩ hx
  · exact mem_biUnion hx (mem_insert ..)
  · exact mem_biUnion hx.1 (Or.inr (mem_iUnion.mpr ⟨i, q, hx.2, rfl⟩))

/-- Add rational coordinate levels to each member of a point-finite closed cover. -/
theorem exists_cuts [MetrizableSpace X] {M : Set X} (hm : IsTotallyDisconnected M)
    {F : ℕ → Set X} (hc : ∀ n, IsClosed (F n)) (he : (⋃ n, F n) = Mᶜ)
    (hf : ∀ x, {n | x ∈ F n}.Finite)
    (hi : ∀ n, ∃ (k : ℕ) (f : Fin k → C(X, ℝ)), InjOn (fun x i ↦ f i x) (F n)) :
    Nonempty (Cuts M) := by
  choose k f hfi using hi
  have hr (j : Test k) : IsClosed (region F f j) := by
    rcases j with ⟨n, _ | ⟨i, q⟩⟩
    · exact hc n
    · exact (hc n).inter (isClosed_eq (f n i).continuous continuous_const)
  choose d hd using fun j ↦ zero_set (hr j)
  refine ⟨⟨Test k, d, ?_, ?_, ?_⟩⟩
  · intro x
    constructor
    · rintro hx ⟨n, _ | ⟨i, q⟩⟩ hz
      · exact he.subset (mem_iUnion.mpr ⟨n, (hd _ x).mp hz⟩) hx
      · exact he.subset (mem_iUnion.mpr ⟨n, ((hd _ x).mp hz).1⟩) hx
    · intro hx
      by_contra h
      obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset h)
      exact hx ⟨n, none⟩ ((hd _ x).mpr hn)
  · intro x
    exact (point_finite f x (hf x)).subset fun j hj ↦ (hd j x).mp hj
  · intro S hs h
    by_cases hsub : S ⊆ M
    · exact hm S hsub hs
    obtain ⟨z, hz, hz'⟩ := not_subset.mp hsub
    obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset hz')
    have hF : S ⊆ F n := fun y hy ↦ (hd ⟨n, none⟩ y).mp
      (h _ z hz y hy ((hd _ z).mpr hn))
    intro x hx y hy
    refine hfi n (hF hx) (hF hy) (funext fun i ↦ eq_of_levels hs (f n i) ?_ hx hy)
    intro q u hu v hv hq
    let j : Test k := ⟨n, some (i, q)⟩
    exact ((hd j v).mp (h j u hu v hv ((hd j u).mpr ⟨hF hu, hq⟩))).2

end TopologyByExample.ArclessPol
