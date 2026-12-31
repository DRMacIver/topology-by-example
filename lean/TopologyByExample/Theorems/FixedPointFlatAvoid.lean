/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointAffineRuleApprox
public import TopologyByExample.Theorems.FixedPointFlatTranslation
import Mathlib.Topology.TietzeExtension

/-!
# Approximating maps on flats to avoid a second family of flats

Extend the map from the compact domain and approximate by finite
affine rules. The image still lies on finitely many flats of the
original dimension. A small translation avoids the target family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m k l : ℕ} [NeZero m]
local notation "V" => (Fin m → ℝ)

/-- Approximate a continuous map on a compact subset of a coordinate
space by a continuous map with finitely many affine rules. -/
theorem approximate_affine_rules_on {K : Set V} (hk : IsCompact K)
    {a : K → V} (ha : Continuous a) {ε : ℝ} (hε : 0 < ε) :
    ∃ p : V → V, Continuous p ∧ AffineRules p ∧ ∀ x : K, dist (p x) (a x) < ε := by
  obtain ⟨f, hf⟩ := ContinuousMap.exists_extension' hk.isClosed.isClosedEmbedding_subtypeVal
    (⟨a, ha⟩ : C(K, V))
  obtain ⟨p, hp, hp', hd⟩ := approximate_affine_rules hk f.continuous.continuousOn hε
  refine ⟨p, hp, hp', fun x ↦ ?_⟩
  rw [← show f x = a x from congrFun hf x]
  exact hd _ x.property

/-- Approximate a map on a compact set carried by k-flats with a
continuous map avoiding a set carried by l-flats. -/
theorem OnFlats.approximate_off {K L : Set V} (hk : IsCompact K)
    (hK : OnFlats k K) (hL : OnFlats l L) (hdim : k + l < m)
    {a : K → V} (ha : Continuous a) {ε : ℝ} (hε : 0 < ε) :
    ∃ q : K → V, Continuous q ∧ (∀ x, dist (q x) (a x) < ε) ∧ ∀ x, q x ∉ L := by
  obtain ⟨p, hp, hp', hd⟩ := approximate_affine_rules_on hk ha (half_pos hε)
  have hm : k + l < Module.finrank ℝ V := by simpa using hdim
  obtain ⟨d, hδ, hmiss⟩ := (hK.image hp').translate_off hL hm (half_pos hε)
  refine ⟨fun x ↦ p x + d, (hp.comp continuous_subtypeVal).add continuous_const, fun x ↦ ?_,
    fun x ↦ hmiss _ (mem_image_of_mem _ x.property)⟩
  have h : dist (p x + d) (p x) < ε / 2 := by
    rw [dist_eq_norm, add_sub_cancel_left]
    exact hδ
  exact (dist_triangle _ (p x) _).trans_lt ((add_lt_add h (hd x)).trans_eq (add_halves _))

end TopologyByExample.FixedPointIndex
