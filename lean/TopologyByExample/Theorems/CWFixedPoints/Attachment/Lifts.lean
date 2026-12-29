/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Attachment
public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Cutoff
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Homotopy.Path
import Mathlib.Analysis.Normed.Module.Connected

/-!
# Lifting interval models through an attaching map

Suppose a finite family of local fixed sets is to be moved into an
attached cell. Each path generating such a set lifts to the attaching
sphere and lies in a contractible open set in the preceding complex.
Combine the lifts into a single map to the sphere that lifts the given
self-map near all the selected fixed points. The same neighbourhood can
be made to contract inside the old space to a single point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

/-- A path in a contractible neighbourhood admits a contraction of a whole
neighbourhood to any point joined to its initial value. -/
theorem contract_near_locus {Y : Type} [TopologicalSpace Y] [T2Space Y] [NormalSpace Y]
    {M : IntervalModel Y} (p : Y) (h : Joined (M.path 0) p)
    (hu : ∃ U : Set Y, IsOpen U ∧ range M.path ⊆ U ∧ ContractibleSpace U) :
    ∃ H : C(I × Y, Y), (∀ y, H (0, y) = y) ∧
      ∀ y ∈ M.locus, ∀ᶠ z in 𝓝 y, H (1, z) = p := by
  obtain ⟨U, ho, hs, hU⟩ := hu
  obtain ⟨q, ⟨F⟩⟩ := id_nullhomotopic U
  let x : U := ⟨M.path 0, hs (mem_range_self 0)⟩
  have hj : Joined q.val p := ((PathConnectedSpace.joined q x).map continuous_subtypeVal).trans h
  let i : C(U, Y) := ⟨Subtype.val, continuous_subtypeVal⟩
  let G : i.Homotopy (ContinuousMap.const U p) :=
    ((ContinuousMap.Homotopy.refl i).comp F).trans hj.somePath.toHomotopyConst
  have hk : M.locus ⊆ U := (image_subset_range _ _).trans hs
  obtain ⟨H, hH, hH'⟩ := localize_homotopy M.compact_locus.isClosed ho hk
    (ContinuousMap.id Y) G.toContinuousMap G.apply_zero
  refine ⟨H, hH, fun y hy ↦ ?_⟩
  filter_upwards [hH' y hy] with z hz
  obtain ⟨hz, he⟩ := hz
  exact (he 1).trans (G.apply_one _)

namespace DiskAttachment

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] {m : ℕ}
  (D : DiskAttachment m Y Z) {f : C(Y, Y)}

local notation "V" => Fin m → ℝ
local notation "S" => sphere (0 : V) 1

/-- Lifting and contraction data for moving all fixed points except those
in the retained set R into the new open cell. -/
structure Lifts (f : C(Y, Y)) (R : Set Y) where
  /-- Chosen direction in the attaching sphere. -/
  lift : C(Y, S)
  /-- Fraction of the way into the disk. -/
  depth : C(Y, I)
  /-- The contraction endpoint in the old space. -/
  point : Y
  /-- A deformation contracting the active neighbourhood. -/
  contraction : C(I × Y, Y)
  /-- The deformation starts at the identity. -/
  start : ∀ y, contraction (0, y) = y
  /-- Nothing changes near the retained fixed set. -/
  off : ∀ y ∈ R, ∀ᶠ z in 𝓝 y, depth z = 0
  /-- The depth is maximal near every other fixed point. -/
  full : ∀ y, f y = y → y ∉ R → ∀ᶠ z in 𝓝 y, depth z = 1
  /-- The chosen lift and the contraction work throughout the active neighbourhood. -/
  supported : ∀ y, depth y ≠ 0 → D.wall (lift y) = f y ∧ contraction (1, y) = point

private theorem lift_model [PathConnectedSpace S] {M : IntervalModel Y}
    (s : S) (hr : M.Realized f)
    (hl : ∃ b : C(I, S), ∀ t, D.wall (b t) = M.path t) :
    ∃ H : C(I × Y, S), (∀ y, H (0, y) = s) ∧
      ∀ y ∈ M.locus, ∀ᶠ z in 𝓝 y, D.wall (H (1, z)) = f z := by
  obtain ⟨b, hb⟩ := hl
  obtain ⟨c, -, hc⟩ := hr
  let G : (ContinuousMap.const Y (b 0)).Homotopy (b.comp (clamp.comp c)) :=
    ⟨⟨fun p ↦ b (p.1 * clamp (c p.2)), by fun_prop⟩,
      fun x ↦ congrArg b (zero_mul _), fun x ↦ congrArg b (one_mul _)⟩
  let F := ((PathConnectedSpace.somePath s (b 0)).toHomotopyConst).trans G
  refine ⟨F.toContinuousMap, F.apply_zero, fun y hy ↦ ?_⟩
  filter_upwards [hc y hy] with z hz
  exact (congrArg D.wall (F.apply_one z)).trans ((hb _).trans hz.symm)

variable [T2Space Y] [NormalSpace Y]

/-- Combine local lifting data for finitely many disjoint interval models. -/
theorem lifts_of_models (hm : 2 ≤ m) {ι : Type} [Finite ι]
    (M : ι → IntervalModel Y)
    (hd : Pairwise fun i j ↦ Disjoint (M i).locus (M j).locus)
    (hr : ∀ i, (M i).Realized f)
    (hl : ∀ i, ∃ b : C(I, S), ∀ t, D.wall (b t) = (M i).path t)
    (hu : ∀ i, ∃ U : Set Y, IsOpen U ∧ range (M i).path ⊆ U ∧ ContractibleSpace U)
    {R : Set Y} (hR : IsClosed R) (hdis : ∀ i, Disjoint (M i).locus R)
    (hcov : ∀ y, f y = y → y ∉ R → ∃ i, y ∈ (M i).locus) :
    Nonempty (D.Lifts f R) := by
  classical
  let := Fintype.ofFinite ι
  have hd' : 1 < Module.rank ℝ V := by
    rw [rank_fin_fun]
    exact_mod_cast hm
  have : PathConnectedSpace S := isPathConnected_iff_pathConnectedSpace.mp
    (isPathConnected_sphere hd' _ zero_le_one)
  let s : S := Classical.arbitrary S
  have hk (i : ι) : IsClosed (M i).locus := (M i).compact_locus.isClosed
  choose L hL hL' using fun i ↦ D.lift_model s (hr i) (hl i)
  obtain ⟨Q, -, hQ⟩ := combine_homotopies Finset.univ hk hd (ContinuousMap.const Y s) L hL
  let q : C(Y, S) := ⟨fun y ↦ Q (1, y), by fun_prop⟩
  have hj (i : ι) : Joined ((M i).path 0) (D.wall s) := by
    obtain ⟨b, hb⟩ := hl i
    rw [← hb]
    exact (PathConnectedSpace.joined (b 0) s).map D.wall.continuous
  choose P hP hP' using fun i ↦ contract_near_locus _ (hj i) (hu i)
  obtain ⟨H, hH, hH'⟩ := combine_homotopies Finset.univ hk hd (ContinuousMap.id Y) P hP
  let W := {y | D.wall (q y) = f y ∧ H (1, y) = D.wall s} \ R
  have hsub : (⋃ i, (M i).locus) ⊆ interior W := by
    intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    have hn : y ∉ R := disjoint_left.mp (hdis i) hi
    apply mem_interior_iff_mem_nhds.mpr
    filter_upwards [hQ i (Finset.mem_univ _) y hi, hL' i y hi,
      hH' i (Finset.mem_univ _) y hi, hP' i y hi, hR.isOpen_compl.mem_nhds hn]
      with z hq hl' hh hp hz
    exact ⟨⟨(congrArg D.wall (hq 1)).trans hl', (hh 1).trans hp⟩, hz⟩
  obtain ⟨d, hd₁, hd₀⟩ := plateau (isClosed_iUnion_of_finite hk) isOpen_interior hsub
  refine ⟨⟨q, d, D.wall s, H, hH, ?_, ?_, ?_⟩⟩
  · exact fun y hy ↦ hd₀ y (fun h ↦ (interior_subset h).2 hy)
  · exact fun y hy hn ↦ hd₁ _ (mem_iUnion.mpr (hcov y hy hn))
  · intro y hy
    have h : y ∈ interior W := by
      by_contra hn
      exact hy (hd₀ y hn).self_of_nhds
    exact (interior_subset h).1

end DiskAttachment

end TopologyByExample.FixedPointIndex
