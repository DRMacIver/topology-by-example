/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionCompactFactor
public import TopologyByExample.Theorems.CompactHomologySupport
import all TopologyByExample.Theorems.CompactHomologySupport

/-!
# Bounding chains with compact Hausdorff support

Combine the original test map and the simplices of a bounding chain into
a map on a finite disjoint union. Its compact Hausdorff quotient still
carries the boundary equation because a continuous injection induces an
injection on singular chains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function TopologicalSpace CategoryTheory Convexity

namespace TopologyByExample.DispersionCompact

universe u

/-- A disjoint union of two first-countable spaces is first countable. -/
theorem firstCountable_sum {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [FirstCountableTopology A] [FirstCountableTopology B] : FirstCountableTopology (A ⊕ B) := by
  constructor
  rintro (a | b)
  · rw [nhds_inl]
    infer_instance
  · rw [nhds_inr]
    infer_instance

/-- A disjoint union of first-countable spaces is first countable. -/
theorem firstCountable_sigma {ι : Type*} {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    [∀ i, FirstCountableTopology (A i)] : FirstCountableTopology (Σ i, A i) := by
  constructor
  rintro ⟨i, a⟩
  rw [Sigma.nhds_mk]
  infer_instance

variable {R : Type} [CommRing R] {A X : Type u} [TopologicalSpace A] [TopologicalSpace X]
  [CompactSpace A] [T2Space A] [FirstCountableTopology A]
  [UniqueSequentialLimitsSpace X] [HasCountableDispersionSet X]

/-- Lift a test map and a finite singular chain simultaneously. -/
theorem chain_support (f : C(A, X)) {m : ℕ} (c : ConcreteChain R X m) :
    ∃ (K : Type u) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : T2Space K)
      (_ : DimAtMostOneSpace K) (g : C(A, K)) (i : C(K, X)), Injective i ∧ i.comp g = f ∧
        ∃ d : ConcreteChain R K m, concreteMapChain R i m d = c := by
  classical
  let Δ := StdSimplex ℝ (Fin (m + 1))
  have hΔ := StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (m + 1))
  have : T2Space Δ := hΔ.t2Space
  have : FirstCountableTopology Δ := hΔ.isInducing.firstCountableTopology
  have : FirstCountableTopology (Σ _ : ↥c.support, Δ) := firstCountable_sigma
  have : FirstCountableTopology (A ⊕ (Σ _ : ↥c.support, Δ)) := firstCountable_sum
  let p : C(A ⊕ (Σ _ : ↥c.support, Δ), X) :=
    ⟨Sum.elim f fun y ↦ y.1.val y.2, continuous_sum_dom.mpr
      ⟨f.continuous, continuous_sigma_iff.mpr fun s ↦ s.val.continuous⟩⟩
  obtain ⟨K, t, hk, ht, hd, q, i, hi, he⟩ := factor p
  let g : C(A, K) := ⟨fun a ↦ q (.inl a), q.continuous.comp continuous_inl⟩
  let lift (s : ↥c.support) : C(Δ, K) := ⟨fun x ↦ q (.inr ⟨s, x⟩),
    q.continuous.comp (continuous_inr.comp continuous_sigmaMk)⟩
  have hcomp (s : ↥c.support) : i.comp (lift s) = s.val :=
    ContinuousMap.ext fun x ↦ DFunLike.congr_fun he (.inr ⟨s, x⟩)
  refine ⟨K, t, hk, ht, hd, g, i, hi, ContinuousMap.ext fun a ↦ DFunLike.congr_fun he (.inl a),
    ∑ s ∈ c.support.attach, Finsupp.single (lift s) (c s.val), ?_⟩
  simp only [map_sum, concreteMapChain_single, hcomp]
  rw [Finset.sum_attach c.support (fun s ↦ Finsupp.single s (c s))]
  exact c.sum_single

open CompactHomologySupport in
/-- A vanishing class is already zero after factoring the test map through a compact
Hausdorff space of dimension at most one injecting continuously into the target. -/
theorem homology_support (f : C(A, X)) (n : ℕ) (v : SingularHomology R A n)
    (h : singularHomologyMap R f n v = 0) :
    ∃ (K : Type u) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : T2Space K)
      (_ : DimAtMostOneSpace K) (g : C(A, K)) (i : C(K, X)), Injective i ∧ i.comp g = f ∧
        singularHomologyMap R g n v = 0 := by
  obtain ⟨z, hz⟩ :=
    (ModuleCat.epi_iff_surjective ((concreteSingularChainComplex R A).homologyπ n)).mp
      inferInstance ((singularHomologyIsoConcrete R A n).hom v)
  obtain ⟨c, hc⟩ := (map_zero_iff f n v z hz).mp h
  obtain ⟨K, t, hk, ht, hd, g, i, hi, he, d, hmap⟩ := chain_support f c
  refine ⟨K, t, hk, ht, hd, g, i, hi, he, (map_zero_iff g n v z hz).mpr ⟨d, ?_⟩⟩
  have hinj : Injective (concreteMapChain R i n) :=
    Finsupp.mapDomain_injective fun _ _ he ↦ ContinuousMap.ext fun t ↦ hi (DFunLike.congr_fun he t)
  apply hinj
  rw [← LinearMap.comp_apply, ← concreteBoundary_comp_mapChain, LinearMap.comp_apply, hmap, hc,
    ← LinearMap.comp_apply (concreteMapChain R i n), ← concreteMapChain_comp, he]

end TopologyByExample.DispersionCompact
