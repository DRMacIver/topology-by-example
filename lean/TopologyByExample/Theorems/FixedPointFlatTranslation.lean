/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointOnFlats
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.Abel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Translations separating finite families of affine flats

When the sum of the two dimensions is smaller than the ambient
dimension, all forbidden translations lie on finitely many proper
affine flats. Their complement is dense.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology Module

namespace TopologyByExample.FixedPointIndex.OnFlats

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {K L : Set E} {k l : ℕ}

/-- Differences of points are carried by flats of dimension at most
the sum of the two bounds. -/
theorem differences (hk : OnFlats k K) (hl : OnFlats l L) :
    OnFlats (k + l) {z | ∃ x ∈ K, ∃ y ∈ L, z = x - y} := by
  obtain ⟨S, hs, hs', he⟩ := hk
  obtain ⟨T, ht, ht', he'⟩ := hl
  let f (p q : E × Submodule ℝ E) := (p.1 - q.1, p.2 ⊔ q.2)
  refine ⟨_, hs.biUnion (fun p _ ↦ ht.image (f p)), ?_, ?_⟩
  · intro a h
    obtain ⟨p, hp, q, hq, rfl⟩ := mem_iUnion₂.mp h
    exact (p.2.finrank_add_le_finrank_add_finrank q.2).trans
      (Nat.add_le_add (hs' _ hp) (ht' _ hq))
  rintro _ ⟨x, hx, y, hy, rfl⟩
  obtain ⟨p, hp, hx'⟩ := he x hx
  obtain ⟨q, hq, hy'⟩ := he' y hy
  refine ⟨f p q, mem_iUnion₂.mpr ⟨p, hp, q, hq, rfl⟩, ?_⟩
  change x - y - (p.1 - q.1) ∈ p.2 ⊔ q.2
  rw [show x - y - (p.1 - q.1) = x - p.1 - (y - q.1) by abel]
  exact Submodule.sub_mem _ (Submodule.mem_sup_left hx') (Submodule.mem_sup_right hy')

omit [FiniteDimensional ℝ E] in
private theorem dense_avoid {M : Submodule ℝ E} (hm : finrank ℝ M < finrank ℝ E)
    (a : E) : Dense {y | y - a ∉ M} := by
  have h : ∃ v, v ∉ M := by
    by_contra! h
    have htop : M = ⊤ := top_unique fun v _ ↦ h v
    rw [htop] at hm
    simp at hm
  obtain ⟨v, hv⟩ := h
  refine Metric.dense_iff.mpr fun y ε hε ↦ ?_
  by_cases hy : y - a ∈ M
  · let f (t : ℝ) := y + t • v
    have hf : Continuous f := continuous_const.add (continuous_id.smul continuous_const)
    have hb : f ⁻¹' ball y ε ∈ 𝓝 (0 : ℝ) :=
      hf.continuousAt (isOpen_ball.mem_nhds (by simpa [f] using hε))
    obtain ⟨t, ht, ht'⟩ := (dense_compl_singleton (0 : ℝ)).inter_nhds_nonempty hb
    refine ⟨f t, ht', fun h ↦ hv ?_⟩
    have h' := M.sub_mem h hy
    rw [show f t - a - (y - a) = t • v by unfold f; abel] at h'
    exact (M.smul_mem_iff (show t ≠ 0 from ht)).mp h'
  exact ⟨y, mem_ball_self hε, hy⟩

/-- A set on finitely many proper affine flats has dense complement. -/
theorem dense_compl (hk : OnFlats k K) (hd : k < finrank ℝ E) : Dense Kᶜ := by
  obtain ⟨S, hs, hh, he⟩ := hk
  let := hs.to_subtype
  let U (p : S) := {y | y - p.val.1 ∉ p.val.2}
  have ho (p) : IsOpen (U p) :=
    (p.val.2.isClosed_of_finiteDimensional.preimage
      (continuous_id.sub continuous_const)).isOpen_compl
  have hu (p : S) : Dense (U p) := dense_avoid ((hh _ p.property).trans_lt hd) _
  apply (dense_iInter_of_isOpen ho hu).mono
  intro y hy h
  obtain ⟨p, hp, he⟩ := he _ h
  exact mem_iInter.mp hy ⟨p, hp⟩ he

/-- An arbitrarily small translation separates two sets on finite
collections of affine flats when their dimensions sum to less than
the ambient dimension. -/
theorem translate_off (hk : OnFlats k K) (hl : OnFlats l L)
    (hd : k + l < finrank ℝ E) {ε : ℝ} (hε : 0 < ε) :
    ∃ v : E, ‖v‖ < ε ∧ ∀ x ∈ K, x + v ∉ L := by
  have hh := (hl.differences hk).dense_compl ((Nat.add_comm _ _).trans_lt hd)
  obtain ⟨v, hv, hv'⟩ := Metric.dense_iff.mp hh 0 ε hε
  exact ⟨v, mem_ball_zero_iff.mp hv, fun x hx h ↦
    hv' ⟨_, h, x, hx, (add_sub_cancel_left _ _).symm⟩⟩

assert_standard_axioms translate_off

end TopologyByExample.FixedPointIndex.OnFlats
