/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaJoins.Sparse
public import TopologyByExample.Theorems.AlphaJoins.Tall
public import TopologyByExample.Theorems.AlphaProductsHalf
public import TopologyByExample.Theorems.AlphaProductsClosed
import all TopologyByExample.Theorems.AlphaProductsHalf
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Simultaneous α₁.₅ on disjoint rows with sparse projections

First remove a finite exceptional set and the kernel of the
coordinate limit. The resulting images are disjoint. A cofinite
capture there pulls back to a cofinite capture of the original
rows, retaining all the removed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

namespace Fusion

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {s : ℕ → Set X}

private theorem project_half (hs : Rows x s) (hd : Pairwise (Disjoint on s))
    {f : X → Y} (hf : Continuous f) (hy : Space .half Y)
    {D : Set X} (hD : D.Finite)
    (hi : InjOn f (((⋃ n, s n) \ D) \ {z | ∀ U ∈ 𝓝 (f x), f z ∈ U}))
    (J : Set ℕ) (hj : J.Infinite) :
    ∃ K ⊆ J, K.Infinite ∧ ∃ B : Set X, (∀ U ∈ 𝓝 (f x), (B \ f ⁻¹' U).Finite) ∧
      ∀ n ∈ K, (s n \ B).Finite := by
  let H := {z | ∀ U ∈ 𝓝 (f x), f z ∈ U}
  let R := ((⋃ n, s n) \ D) \ H
  let t (n) := f '' (s n ∩ R)
  have ht (n) : (t n).Countable ∧ Converges (f x) (t n) := by
    have hc : Converges x (s n ∩ R) := fun U hu ↦
      ((hs n).2.2 U hu).subset (sdiff_subset_sdiff inter_subset_left Subset.rfl)
    exact ⟨((hs n).1.mono inter_subset_left).image _, hc.map hf⟩
  have htd : Pairwise (Disjoint on t) := by
    intro n m hnm
    refine disjoint_left.mpr ?_
    rintro _ ⟨z, ⟨hz, hr⟩, rfl⟩ ⟨w, ⟨hw, hr'⟩, he⟩
    exact disjoint_left.mp (hd hnm) hz ((hi hr' hr he) ▸ hw)
  obtain ⟨K, hk, hK, A, ha, hh⟩ := half_rows hy (f x) t ht htd hj
  let B := D ∪ H ∪ (R ∩ f ⁻¹' A)
  refine ⟨K, hk, hK, B, fun U hu ↦ ?_, fun n hn ↦ ?_⟩
  · have hfin : (R ∩ f ⁻¹' (A \ U)).Finite := by
      exact Set.Finite.of_finite_image ((ha U hu).subset
        (image_subset_iff.mpr inter_subset_right)) (hi.mono inter_subset_left)
    refine (hD.union hfin).subset ?_
    rintro _ ⟨(hz | hz) | hz, hn⟩
    · exact .inl hz
    · exact (hn (hz U hu)).elim
    exact .inr ⟨hz.1, hz.2, hn⟩
  have hsub : s n \ B ⊆ R := fun z hz ↦
    ⟨⟨mem_iUnion.mpr ⟨n, hz.1⟩, fun h ↦ hz.2 (.inl (.inl h))⟩,
      fun h ↦ hz.2 (.inl (.inr h))⟩
  refine Set.Finite.of_finite_image ((hh n hn).subset ?_) (hi.mono hsub)
  rintro _ ⟨z, hz, rfl⟩
  exact ⟨mem_image_of_mem _ ⟨hz.1, hsub hz⟩, fun h ↦ hz.2 (.inr ⟨hsub hz, h⟩)⟩

/-- On disjoint rows with injective projections outside a finite
set and the kernel, fewer than 𝔥 factors with α₁.₅ can achieve
simultaneous cofinite capture on infinitely many rows. -/
theorem sparse_half {I : Type} {Z : I → Type*} [∀ i, TopologicalSpace (Z i)]
    (hs : Rows x s) (hd : Pairwise (Disjoint on s))
    (hi : #I < distributivityNumber) (f : ∀ i, X → Z i)
    (hf : ∀ i, Continuous (f i)) (hz : ∀ i, Space .half (Z i))
    (hin : ∀ i, ∃ D : Set X, D.Finite ∧
      InjOn (f i) (((⋃ n, s n) \ D) \ {z | ∀ U ∈ 𝓝 (f i x), f i z ∈ U})) :
    ∃ A ⊆ ⋃ n, s n, (∀ i, ∀ U ∈ 𝓝 (f i x), (A \ f i ⁻¹' U).Finite) ∧
      Captures s A .half := by
  let F (i) := {V : Set X | ∃ U ∈ 𝓝 (f i x), V = f i ⁻¹' U}
  have hu (i) : ∀ V ∈ F i, ∀ n, (s n \ V).Finite := by
    rintro _ ⟨U, hU, rfl⟩ n
    exact (hs n).2.2 _ ((hf i).continuousAt.preimage_mem_nhds hU)
  have hp (i) (J : Set ℕ) (hj : J.Infinite) : ∃ K ⊆ J, K.Infinite ∧
      ∃ B : Set X, (∀ U ∈ F i, (B \ U).Finite) ∧ ∀ n ∈ K, (s n \ B).Finite := by
    obtain ⟨_, hD, hin'⟩ := hin i
    obtain ⟨K, hk, hK, B, hb, hh⟩ := project_half hs hd (hf i) (hz i) hD hin' J hj
    refine ⟨K, hk, hK, B, ?_, hh⟩
    rintro _ ⟨U, hU, rfl⟩
    exact hb U hU
  obtain ⟨K, -, hK, B, hb, hB, hh⟩ :=
    cofinite hi (fun n ↦ (hs n).1) F hu hp infinite_univ
  exact ⟨B, hb, fun i U hU ↦ hB i _ ⟨U, hU, rfl⟩, hK.mono hh⟩

end Fusion

end TopologyByExample.Alpha
