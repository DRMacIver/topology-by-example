/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Model
public import Mathlib.Topology.Bases
import Mathlib.Topology.Separation.Basic
import Mathlib.Order.Filter.Cofinite

/-!
# Accumulation points and infinite subsets

Compactness supplies an accumulation point of each infinite set.
First countability supplies, at a given accumulation point, an infinite
set whose every infinite subset has that accumulation point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type*} {p : X → (ℕ → Bool)} {A : Set X} {z : ℕ → Bool}

/-- The cluster filter for accumulation counts infinitely many original points. -/
theorem acc_iff_mapClusterPt :
    Acc p A z ↔ MapClusterPt z (cofinite ⊓ 𝓟 A) p := by
  simp only [Acc, mapClusterPt_iff_frequently, frequently_inf_principal,
    frequently_cofinite_iff_infinite]
  rfl

/-- Every infinite set has some accumulation point in the cube. -/
theorem exists_acc (p : X → (ℕ → Bool)) (ha : A.Infinite) :
    ∃ z, Acc p A z := by
  have := ha.cofinite_inf_principal_neBot
  simp only [acc_iff_mapClusterPt]
  exact exists_clusterPt_of_compactSpace (map p (cofinite ⊓ 𝓟 A))

/-- At a specified accumulation point choose an infinite subset
that still accumulates there after any infinite thinning. -/
theorem Acc.exists_infinite [Countable X] (h : Acc p univ z) :
    ∃ S : Set X, S.Infinite ∧ ∀ B ⊆ S, B.Infinite → Acc p B z := by
  have hb : (cofinite : Filter X).IsCountablyGenerated :=
    HasCountableBasis.isCountablyGenerated ⟨hasBasis_cofinite, Countable.ofPred_finite⟩
  have hp := acc_iff_mapClusterPt.mp h
  rw [principal_univ, inf_top_eq] at hp
  obtain ⟨u, hu, hv⟩ := hp.exists_seq_tendsto
  refine ⟨range u, fun hf ↦ ?_, fun B hs hi V hV ↦ ?_⟩
  · obtain ⟨n, hn⟩ := (hv.eventually hf.eventually_cofinite_notMem).exists
    exact hn (mem_range_self n)
  have he := hu.eventually (show ∀ᶠ w in 𝓝 z, w ∈ V from hV)
  obtain ⟨n, hn⟩ := eventually_atTop.1 he
  refine hi.inter_of_finite_sdiff (((finite_Iio n).image u).subset ?_)
  rintro x ⟨hx, hx'⟩
  obtain ⟨k, rfl⟩ := hs hx
  exact ⟨k, lt_of_not_ge fun hkn ↦ hx' (hn k hkn), rfl⟩

end TopologyByExample.Alpha.Transversal.Separation
