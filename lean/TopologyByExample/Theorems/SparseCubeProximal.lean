/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubePowers
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Coordinate truncation and a winning proximal strategy

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.SparseCube

namespace Model

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y]
    (M : Model X D Y)

/-- Retain an arbitrary set of coordinates and set the others to zero. -/
def Truncates := ∀ (x : X) (S : Set D), S.indicator (M.f x) ∈ range M.f

/-- Coordinate truncation is preserved by countable products. -/
theorem product_truncates {J : Type} [Countable J] {Z I : J → Type}
    [∀ j, TopologicalSpace (Z j)] {L : ∀ j, Model (Z j) (I j) Y}
    (h : ∀ j, (L j).Truncates) : (product L).Truncates := by
  intro x S
  choose y hy using fun j ↦ h j (x j) (Sigma.mk j ⁻¹' S)
  refine ⟨y, funext ?_⟩
  rintro ⟨j, d⟩
  exact congrFun (hy j) d

/-- Enumerate the nonzero coordinates of a point by increasing finite sets. -/
theorem monitor (x : X) : ∃ T : ℕ → Set D, (∀ n, (T n).Finite) ∧
    ∀ d ∈ support (M.f x), ∀ᶠ n in atTop, d ∈ T n := by
  have := (M.small x).to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (support (M.f x))
  refine ⟨fun n ↦ Subtype.val '' (e ⁻¹' Iic n),
    fun n ↦ ((finite_Iic n).preimage he.injOn).image _, ?_⟩
  intro d hd
  filter_upwards [eventually_ge_atTop (e ⟨d, hd⟩)] with n hn
  exact ⟨⟨d, hd⟩, hn, rfl⟩

/-- Play increasingly accurate tests on finite parts of all previous supports.
A common point of the balls gives a limit after truncation. -/
theorem proximal [PseudoMetrizableSpace Y] (h : M.Truncates) : ProximalSpace X := by
  let _ := pseudoMetrizableSpacePseudoMetric Y
  choose T ht hs using M.monitor
  obtain ⟨r, -, hr, hl⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  let U (n : ℕ) (t : Fin n → X) := ⋃ k, T (t k) n
  let E (n : ℕ) (t : Fin n → X) :=
    ⋂ d ∈ U n t, {p : (D → Y) × (D → Y) | dist (p.1 d) (p.2 d) < r n}
  have he (n t) : E n t ∈ uniformity (D → Y) := by
    refine (biInter_mem (finite_iUnion fun _ ↦ ht _ _)).mpr fun d _ ↦ ?_
    exact (Pi.uniformContinuous_proj (fun _ : D ↦ Y) d)
      (Metric.uniformity_basis_dist.mem_of_mem (hr n))
  refine ⟨(inferInstance : UniformSpace (D → Y)).comap M.f,
    M.embedding.isInducing.eq_induced.symm, fun n t ↦ Prod.map M.f M.f ⁻¹' E n t,
    fun n t ↦ preimage_mem_comap (he n t), fun s _ z hz ↦ ?_⟩
  let S := ⋃ k, support (M.f (s k))
  obtain ⟨y, hy⟩ := h z S
  refine ⟨y, M.embedding.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun d ↦ ?_)⟩
  rw [hy]
  by_cases hd : d ∈ S
  · obtain ⟨k, hk⟩ := mem_iUnion.mp hd
    rw [indicator_of_mem hd]
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    filter_upwards [eventually_gt_atTop k, hs (s k) d hk,
      hl.eventually (gt_mem_nhds hε)] with n hn hm hε'
    exact lt_trans (mem_iInter₂.mp (hz n) d (mem_iUnion.mpr ⟨⟨k, hn⟩, hm⟩)) hε'
  rw [indicator_of_notMem hd]
  exact tendsto_const_nhds.congr fun n ↦ Eq.symm (by_contra fun hn ↦
    hd (mem_iUnion.mpr ⟨n, hn⟩))

end Model

end TopologyByExample.SparseCube
