/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLines
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.Abel

/-!
# Small translations separating lines from a plane

Forbidden translations putting a point of an affine line on a given
linear plane lie in an affine space of dimension at most three.
A single small translation can avoid finitely many such spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Module

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "V" => (Fin m → ℝ)

private theorem dense_translates {M : Submodule ℝ V} (hM : finrank ℝ M < m) (a : V) :
    Dense {d | a + d ∉ M} := by
  have h : ∃ v, v ∉ M := by
    by_contra! h
    have htop : M = ⊤ := top_unique fun v _ ↦ h v
    rw [htop] at hM
    simp at hM
  obtain ⟨v, hv⟩ := h
  refine Metric.dense_iff.mpr fun d ε hε ↦ ?_
  by_cases hd : a + d ∈ M
  · let f (t : ℝ) := d + t • v
    have hc : Continuous f := continuous_const.add (continuous_id.smul continuous_const)
    have hb : f ⁻¹' ball d ε ∈ 𝓝 (0 : ℝ) :=
      hc.continuousAt (isOpen_ball.mem_nhds (by simpa [f] using hε))
    obtain ⟨t, ht, he⟩ := (dense_compl_singleton (0 : ℝ)).inter_nhds_nonempty hb
    refine ⟨f t, he, fun h ↦ hv ?_⟩
    have hm := M.sub_mem h hd
    rw [show a + f t - (a + d) = t • v by unfold f; abel] at hm
    exact (M.smul_mem_iff (show t ≠ 0 from ht)).mp hm
  exact ⟨d, mem_ball_self hε, hd⟩

/-- In dimension at least four a set on finitely many lines may be
translated off a given linear plane by an arbitrarily small vector. -/
theorem OnLines.translate_off_plane (hm : 4 ≤ m) {G : Set V} (hG : OnLines G)
    (v w : V) {ε : ℝ} (hε : 0 < ε) :
    ∃ d : V, ‖d‖ < ε ∧ ∀ y ∈ G, y + d ∉ Submodule.span ℝ ({v, w} : Set V) := by
  obtain ⟨S, hs, h⟩ := hG
  let := hs.to_subtype
  let M (p : S) := Submodule.span ℝ ({p.val.2, v, w} : Set V)
  let U (p : S) := {d : V | p.val.1 + d ∉ M p}
  have ho (p : S) : IsOpen (U p) :=
    ((M p).isClosed_of_finiteDimensional.preimage (continuous_const.add continuous_id)).isOpen_compl
  have hd (p : S) : Dense (U p) := by
    apply dense_translates
    have hdim : finrank ℝ (M p) ≤ 3 := by
      refine (finrank_span_le_ncard _ (by simp)).trans ?_
      exact (ncard_insert_le _ _).trans (Nat.add_le_add_right
        ((ncard_insert_le _ _).trans (by simp)) _)
    omega
  obtain ⟨d, hε', hd'⟩ := Metric.dense_iff.mp (dense_iInter_of_isOpen ho hd) 0 _ hε
  refine ⟨d, mem_ball_zero_iff.mp hε', fun y hy hbad ↦ ?_⟩
  obtain ⟨p, hp, t, rfl⟩ := h y hy
  let q : S := ⟨p, hp⟩
  have hi : Submodule.span ℝ ({v, w} : Set V) ≤ M q :=
    Submodule.span_mono (subset_insert _ _)
  have hu : p.2 ∈ M q := Submodule.subset_span (mem_insert _ _)
  apply mem_iInter.mp hd' q
  change p.1 + d ∈ M q
  rw [show p.1 + d = p.1 + t • p.2 + d - t • p.2 by abel]
  exact (M q).sub_mem (hi hbad) ((M q).smul_mem t hu)

end TopologyByExample.FixedPointIndex
