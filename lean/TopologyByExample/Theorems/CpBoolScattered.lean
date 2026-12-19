/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpCompactScattered
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Pointwise convergence on countable unions of scattered compacta

Countable families of maps to metrizable spaces have countable joint image
on these domains. Evaluations at representatives of the image give an
embedding of the pointwise closure into a countable product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [MetrizableSpace Y]

/-- Every continuous map to a metrizable space on a countable union of
scattered compact spaces has countable image. -/
theorem countable_range_of_scattered_cover {K : ℕ → Set X} (hk : ∀ n, IsCompact (K n))
    (hs : ∀ n, ScatteredSpace (K n)) (hcov : ⋃ n, K n = univ)
    {g : X → Y} (hg : Continuous g) : (range g).Countable := by
  rw [← image_univ, ← hcov, image_iUnion]
  refine countable_iUnion fun n ↦ ?_
  have : CompactSpace (K n) := isCompact_iff_compactSpace.mp (hk n)
  have := hs n
  rw [← show range (Subtype.val : K n → X) = K n from Subtype.range_coe, ← range_comp]
  exact ScatteredSpace.countable_range (hg.comp continuous_subtypeVal)

/-- On a countable union of scattered compact spaces, the pointwise
closure of any countable family of continuous maps to a metrizable space
is metrizable. -/
theorem metrizable_closure_of_scattered_cover {K : ℕ → Set X} (hk : ∀ n, IsCompact (K n))
    (hs : ∀ n, ScatteredSpace (K n)) (hcov : ⋃ n, K n = univ)
    {B : Set (PointwiseFunctionSpace X Y)} (hc : B.Countable) : MetrizableSpace (closure B) := by
  classical
  have : Countable B := hc.to_subtype
  let e : X → B → Y := fun x g ↦ g.val.toFun x
  have he : Continuous e := continuous_pi fun g ↦ g.val.toContinuousMap.continuous
  let := Encodable.ofCountable B
  let := metrizableSpaceMetric Y
  let := PiCountable.metricSpace (F := fun _ : B ↦ Y)
  have : Countable (range e) :=
    (countable_range_of_scattered_cover hk hs hcov he).to_subtype
  let := Encodable.ofCountable (range e)
  let := PiCountable.metricSpace (F := fun _ : range e ↦ Y)
  obtain ⟨r, hr⟩ := (rangeFactorization_surjective (f := e)).hasRightInverse
  let p (g : closure B) (i : range e) := g.val.toFun (r i)
  let u (v : range e → Y) (x : X) := v (rangeFactorization e x)
  have hp : Continuous p := continuous_pi fun i ↦ (continuous_eval (r i)).comp continuous_subtypeVal
  have hu : Continuous u := continuous_pi fun x ↦ continuous_apply (rangeFactorization e x)
  have eq : u ∘ p = toFun ∘ Subtype.val := by
    funext g x
    let i := rangeFactorization e x
    change g.val.toFun (r i) = g.val.toFun x
    refine closure_minimal ?_ (isClosed_eq (continuous_eval (r i)) (continuous_eval x)) g.property
    exact fun f hf ↦ congrFun (congrArg Subtype.val (hr i)) ⟨f, hf⟩
  have hj : IsEmbedding p :=
    .of_comp hp hu (eq.symm ▸ isEmbedding_toFun.comp IsEmbedding.subtypeVal)
  exact hj.metrizableSpace

/-- Pointwise convergence into a metrizable target is Fréchet–Urysohn on
any domain covered by countably many scattered compact subspaces. -/
theorem frechet_of_scattered_cover {K : ℕ → Set X} (hk : ∀ n, IsCompact (K n))
    (hs : ∀ n, ScatteredSpace (K n)) (hcov : ⋃ n, K n = univ) :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Y) := by
  have : SigmaCompactSpace X := ⟨K, hk, hcov⟩
  have ht : CountablyTightSpace (PointwiseFunctionSpace X Y) :=
    countablyTight_of_omega (countableSubcover_omega_iff_lindelof_fin.mpr
      fun _ ↦ inferInstance) inferInstance
  constructor
  intro A f hf
  obtain ⟨B, hb, hc, h⟩ := ht.out _ _ hf
  have := metrizable_closure_of_scattered_cover hk hs hcov hc
  have hm : (⟨f, h⟩ : closure B) ∈ closure (Subtype.val ⁻¹' B) := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image,
      Subtype.image_preimage_coe, inter_eq_self_of_subset_right subset_closure]
    exact h
  obtain ⟨u, hu, hf'⟩ := mem_closure_iff_seq_limit.mp hm
  exact ⟨Subtype.val ∘ u, fun n ↦ hb (hu n), continuous_subtypeVal.continuousAt.tendsto.comp hf'⟩

end TopologyByExample.PointwiseFunctionSpace
