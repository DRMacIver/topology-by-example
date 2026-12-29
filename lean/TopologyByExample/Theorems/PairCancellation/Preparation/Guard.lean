/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Free
import TopologyByExample.Theorems.FixedPointCompactExtension

/-!
# Free transverse sections along a compact segment

A sufficiently thin tube in the chart has every transverse
section disjoint from its image. An isotopy acting independently
in those sections therefore preserves the fixed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation

open Crossing

local notation "V" => ℝ × ℝ × ℝ

/-- A closed tube over a subinterval of the axis. -/
def cylinder (a b r : ℝ) : Set V := Icc a b ×ˢ closedBall 0 r

variable {X : Type} [MetricSpace X] {e : V → X} {f : X ≃ₜ X} {O : Set X}
  {a b r : ℝ}

/-- Each section is disjoint from its image. -/
def FreeSections (f : X ≃ₜ X) (e : V → X) (a b r : ℝ) : Prop :=
  ∀ p ∈ cylinder a b r, ∀ q ∈ cylinder a b r, p.1 = q.1 → f (e p) ≠ e q

theorem free_sections (he : IsOpenEmbedding e) (ho : IsOpen O)
    (ha : ∀ s ∈ Icc a b, e (s, 0) ∈ O) (hf : ∀ x ∈ O, f x ≠ x) :
    ∃ r : ℝ, 0 < r ∧ e '' cylinder a b r ⊆ O ∧ FreeSections f e a b r := by
  let H (p : ℝ × (ℝ × ℝ) × (ℝ × ℝ)) := e (p.1, p.2.1)
  let L (p : ℝ × (ℝ × ℝ) × (ℝ × ℝ)) := e (p.1, p.2.2)
  have hh : Continuous H := he.continuous.comp (continuous_fst.prodMk continuous_snd.fst)
  have hl : Continuous L := he.continuous.comp (continuous_fst.prodMk continuous_snd.snd)
  let W := H ⁻¹' O ∩ {p | f (H p) ≠ L p}
  have hw : IsOpen W := (ho.preimage hh).inter (isOpen_ne_fun (f.continuous.comp hh) hl)
  have hs : Icc a b ×ˢ ({(0, 0)} : Set ((ℝ × ℝ) × (ℝ × ℝ))) ⊆ W := by
    rintro ⟨s, y⟩ ⟨ht, hy⟩
    obtain rfl : y = (0, 0) := hy
    exact ⟨ha s ht, hf _ (ha s ht)⟩
  obtain ⟨A, B, -, hB, hA, hz, hsub⟩ :=
    generalized_tube_lemma isCompact_Icc isCompact_singleton hw hs
  obtain ⟨r, hr, h⟩ := nhds_basis_closedBall.mem_iff.mp (hB.mem_nhds (hz rfl))
  have hpair {s y z} (hy : (s, y) ∈ cylinder a b r) (hz : (s, z) ∈ cylinder a b r) :
      (s, y, z) ∈ W :=
    hsub ⟨hA hy.1, h (mem_closedBall.mpr (by rw [Prod.dist_eq]; exact max_le hy.2 hz.2))⟩
  refine ⟨r, hr, image_subset_iff.mpr (fun p hp ↦ (hpair hp hp).1), ?_⟩
  rintro ⟨s, y⟩ hy ⟨t, z⟩ hz heq
  obtain rfl : s = t := heq
  exact (hpair hy hz).2

theorem FreeSections.lift (h : FreeSections f e a b r) (he : IsOpenEmbedding e)
    (hs : e '' cylinder a b r ⊆ O) {J : Isotopy V}
    (hj : J ∈ Isotopy.supportedIn (cylinder a b r)) (hJ : ∀ p, (J.map 1 p).1 = p.1) :
    ∃ R : Isotopy X, Supported R O ∧ (∀ x, R.map 1 (f x) = x ↔ f x = x) ∧
      ∀ p, R.map 1 (e p) = e (J.map 1 p) := by
  have hk : IsCompact (cylinder a b r) := isCompact_Icc.prod (isCompact_closedBall _ _)
  obtain ⟨R, hr, hR⟩ := extend_compact_isotopy he hk hj
  refine ⟨R, ⟨_, hk.image he.continuous, hs, hr⟩, fun x ↦ ?_, hR 1⟩
  by_cases hx : f x ∈ e '' cylinder a b r
  · obtain ⟨p, hp, heq⟩ := hx
    have hne : R.map 1 (f x) ≠ x := by
      intro hfix
      rw [← heq, hR] at hfix
      exact h _ (Isotopy.mapsTo_supportedIn hj 1 hp) p hp (hJ p)
        ((congrArg f hfix).trans heq.symm)
    exact iff_of_false hne fun hfix ↦ h p hp p hp rfl (by rw [heq, hfix, hfix])
  rw [hr 1 _ hx]

end TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation
