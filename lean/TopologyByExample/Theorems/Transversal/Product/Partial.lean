/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Coordinates
public import TopologyByExample.Theorems.Transversal.Inducing.Partial
import all TopologyByExample.Theorems.AlphaSelection
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The partial transversal dichotomy with an α₁ factor

The first coordinate supplies infinite intersections in infinitely
many rows. In the second coordinate the α₁ assumption allows us to
discard just finitely many points in each row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [τ : TopologicalSpace Y]
  {x : X} {y : Y} {f : X → Y} {s : ℕ → Set X}

/-- Project the partial dichotomy onto one continuous coordinate. -/
theorem PartialAt.capture_coordinate (h : PartialAt (f x)) (hf : Continuous f)
    (hs : Rows x s) (hd : Pairwise (Disjoint on s))
    (ht : ∀ t : ℕ → Set X, (∀ i, t i ⊆ s i) → (∀ i, (t i).Infinite) →
      ∃ A, Converges x A ∧ Captures t A .four) :
    ∃ A, (∀ U ∈ 𝓝 (f x), (A \ f ⁻¹' U).Finite) ∧ Captures s A .three := by
  have hi : @IsInducing X Y (.induced f τ) τ f := .induced _
  have hr : @Rows X (.induced f τ) x s := fun i ↦
    ⟨(hs i).1, (hs i).2.1, (hs i).2.2.induced_of_continuous hf⟩
  have hm : ∀ t : ℕ → Set X, (∀ i, t i ⊆ s i) → (∀ i, (t i).Infinite) →
      ∃ A, @Converges X (.induced f τ) x A ∧ Captures t A .four := by
    intro t hsub hin
    obtain ⟨A, ha, hm⟩ := ht t hsub hin
    exact ⟨A, ha.induced_of_continuous hf, hm⟩
  let : TopologicalSpace X := .induced f τ
  obtain ⟨A, ha, hc⟩ := h.of_inducing hi s hr hd hm
  exact ⟨A, fun _ hu ↦ ha _ (hi.continuous.continuousAt.preimage_mem_nhds hu), hc⟩

/-- A point satisfying the partial dichotomy may be paired with any point
of an α₁ space. -/
theorem PartialAt.prod_of_one (hx : PartialAt x) (hy : Space .one Y) :
    PartialAt (x, y) := by
  intro s hs hd ht
  obtain ⟨A, ha, hm⟩ := PartialAt.capture_coordinate (x := (x, y))
    hx continuous_fst hs hd ht
  obtain ⟨t, ht, hv⟩ := trim_coordinate continuous_snd hy (x, y) s fun i ↦
    ⟨(hs i).1, (hs i).2.2⟩
  change {n | (s n ∩ A).Infinite}.Infinite at hm
  refine ⟨A ∩ ⋃ n, t n, converges_prod_inter ha hv, hm.mono ?_⟩
  intro i hi
  change (s i ∩ (A ∩ ⋃ n, t n)).Infinite
  rw [← inter_assoc]
  exact hi.inter_of_finite_sdiff ((ht i).subset
    (sdiff_subset_sdiff inter_subset_left (subset_iUnion t i)))

/-- An α₁ factor preserves the partial transversal dichotomy. -/
theorem PartialTransversalDichotomy.prod_of_one (hx : PartialTransversalDichotomy X)
    (hy : Space .one Y) : PartialTransversalDichotomy (X × Y) :=
  ⟨fun p ↦ (hx.out p.1).prod_of_one hy⟩

/-- A nonempty α₁ factor preserves and reflects the partial dichotomy. -/
theorem partial_prod_iff_of_one [Nonempty Y] (hy : Space .one Y) :
    PartialTransversalDichotomy (X × Y) ↔ PartialTransversalDichotomy X :=
  ⟨fun h ↦ h.of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    fun h ↦ h.prod_of_one hy⟩

end TopologyByExample.Alpha
