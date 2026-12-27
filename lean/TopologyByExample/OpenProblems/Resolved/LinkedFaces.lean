/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.Consolidated.Deep
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Krasinkiewicz
import Mathlib.Order.Zorn
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic

/-!
# Subsets of the cube on which two functions have a common zero

We consider the closed sets `Y` in the three-dimensional cube with the following property: if `g₀`
and `g₁` are continuous functions such that `gᵢ` is negative on the face `xᵢ = 0` and positive on
the face `xᵢ = 1`, then they have a common zero in `Y`. A separator between the two remaining
faces has this property, by the theorem on partitions of the cube. A minimal set with the property
is connected, because functions for two disjoint closed parts can be glued. The covering dimension
of a set with the property is greater than one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Metric

namespace TopologyByExample.OpenProblems.Resolved.DrilledSeparators

open PolishSpaces

/-- The three-dimensional cube. -/
abbrev Cube : Type := Fin 3 → unitInterval

/-- The functions are negative on the first two lower faces and positive on the upper faces. -/
def Adapted (g : Fin 2 → C(Cube, ℝ)) : Prop :=
  ∀ i : Fin 2, (∀ x : Cube, x i.castSucc = 0 → g i x < 0) ∧ ∀ x : Cube, x i.castSucc = 1 → 0 < g i x

/-- Any two adapted functions have a common zero in the set. -/
def Linked (Y : Set Cube) : Prop := ∀ g, Adapted g → ∃ x ∈ Y, ∀ i, g i x = 0

private theorem isPartitionBetween_zeros {X : Type*} [TopologicalSpace X] {g : X → ℝ}
    (hg : Continuous g) {P Q : Set X} (hP : ∀ x ∈ P, g x < 0) (hQ : ∀ x ∈ Q, 0 < g x) :
    IsPartitionBetween {x | g x = 0} P Q := by
  refine ⟨isClosed_eq hg continuous_const, {x | g x < 0}, {x | 0 < g x},
    isOpen_lt hg continuous_const, isOpen_lt continuous_const hg,
    disjoint_left.2 fun x h1 h2 ↦ lt_asymm (show g x < 0 from h1) h2, hP, hQ, ?_⟩
  ext x
  exact (ne_iff_lt_or_gt (a := g x) (b := 0)).symm

/-- A separator between the last two faces is linked. -/
theorem linked_of_separator {Z : Set Cube} (h : ∀ G : Set Cube, IsOpen G → Z ⊆ G →
    ∃ (u : C(Cube, ℝ)) (ε : ℝ), 0 < ε ∧ (∀ x ∈ {x : Cube | x 2 = 0}, u x < 0) ∧
      (∀ x ∈ {x : Cube | x 2 = 1}, 0 < u x) ∧ {x | |u x| ≤ ε} ⊆ G) : Linked Z := by
  intro g hg
  by_contra! hno
  have hcl : IsClosed {x | ∀ i, g i x = 0} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_eq (g i).continuous continuous_const
  obtain ⟨u, ε, hε, hu0, hu1, hu⟩ := h _ hcl.isOpen_compl fun x hx hx0 ↦ by
    obtain ⟨i, hi⟩ := hno x hx
    exact hi (hx0 i)
  let F : Fin 3 → C(Cube, ℝ) := Fin.snoc (α := fun _ ↦ C(Cube, ℝ)) g u
  obtain ⟨x, hx⟩ := cube_partition_nonempty_iInter 3 (fun i ↦ {x | F i x = 0}) fun i ↦ by
    refine Fin.lastCases ?_ (fun i ↦ ?_) i
    · simp only [F, Fin.snoc_last]
      exact isPartitionBetween_zeros u.continuous hu0 hu1
    · simp only [F, Fin.snoc_castSucc]
      exact isPartitionBetween_zeros (g i).continuous (hg i).1 (hg i).2
  rw [mem_iInter] at hx
  refine hu (a := x) ?_ fun i ↦ ?_
  · have : F (Fin.last 2) x = 0 := hx _
    simp only [F, Fin.snoc_last] at this
    change |u x| ≤ ε
    rw [this, abs_zero]
    exact hε.le
  · have : F i.castSucc x = 0 := hx _
    simpa only [F, Fin.snoc_castSucc] using this

/-- A closed linked set contains a connected one. -/
theorem exists_connected {Z : Set Cube} (hZ : IsClosed Z) (hL : Linked Z) :
    ∃ X ⊆ Z, IsClosed X ∧ IsPreconnected X ∧ Linked X := by
  obtain ⟨X, hXZ, ⟨hXc, hXl⟩, hmin⟩ := zorn_superset_nonempty {Y : Set Cube | IsClosed Y ∧ Linked Y}
    (fun c hc hch hcn ↦ by
      refine ⟨⋂₀ c, ⟨isClosed_sInter fun Y hY ↦ (hc hY).1, fun g hg ↦ ?_⟩,
        fun Y hY ↦ sInter_subset_of_mem hY⟩
      have hcl : IsClosed {x | ∀ i, g i x = 0} := by
        simp only [ofPred_forall]
        exact isClosed_iInter fun i ↦ isClosed_eq (g i).continuous continuous_const
      have := hcn.to_subtype
      obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (fun Y : c ↦ Y.val ∩ {x | ∀ i, g i x = 0}) (fun Y Y' ↦ by
          rcases hch.total Y.property Y'.property with h | h
          · exact ⟨Y, subset_rfl, inter_subset_inter_left _ h⟩
          · exact ⟨Y', inter_subset_inter_left _ h, subset_rfl⟩)
        (fun Y ↦ (hc Y.property).2 g hg)
        (fun Y ↦ ((hc Y.property).1.inter hcl).isCompact)
        (fun Y ↦ (hc Y.property).1.inter hcl)
      rw [mem_iInter] at hx
      exact ⟨x, mem_sInter.2 fun Y hY ↦ (hx ⟨Y, hY⟩).1, (hx ⟨_, hcn.some_mem⟩).2⟩) Z ⟨hZ, hL⟩
  refine ⟨X, hXZ, hXc, ?_, hXl⟩
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed hXc]
  intro u v hu hv hXuv huv
  by_contra! hcon
  have hpart : ∀ w : Set Cube, IsClosed w → ¬ X ⊆ w → ∃ g, Adapted g ∧
      ∀ x ∈ X ∩ w, ∃ i, g i x ≠ 0 :=
    fun w hw hXw ↦ by
      by_contra! hno
      exact hXw ((hmin (y := X ∩ w) ⟨hXc.inter hw, hno⟩ inter_subset_left).trans inter_subset_right)
  obtain ⟨g, hg, hgu⟩ := hpart u hu hcon.1
  obtain ⟨k, hk, hkv⟩ := hpart v hv hcon.2
  obtain ⟨φ, hφ0, hφ1, hφ⟩ := exists_continuous_zero_one_of_isClosed hu hv huv
  obtain ⟨x, hx, hx0⟩ := hXl (fun i ↦ ⟨fun x ↦ (1 - φ x) * g i x + φ x * k i x, by fun_prop⟩)
    fun i ↦ ⟨fun x hx ↦ by
      have h1 := (hg i).1 x hx
      have h2 := (hk i).1 x hx
      simp only [ContinuousMap.coe_mk]
      rcases (hφ x).1.eq_or_lt with h | h
      · rw [← h]; linarith
      · nlinarith [mul_neg_of_pos_of_neg h h2, (hφ x).2], fun x hx ↦ by
      have h1 := (hg i).2 x hx
      have h2 := (hk i).2 x hx
      simp only [ContinuousMap.coe_mk]
      rcases (hφ x).1.eq_or_lt with h | h
      · rw [← h]; linarith
      · nlinarith [mul_pos h h2, (hφ x).2]⟩
  simp only [ContinuousMap.coe_mk] at hx0
  rcases hXuv hx with h | h
  · obtain ⟨i, hi⟩ := hgu x ⟨hx, h⟩
    have := hx0 i
    rw [show φ x = 0 from hφ0 h] at this
    exact hi (by linarith)
  · obtain ⟨i, hi⟩ := hkv x ⟨hx, h⟩
    have := hx0 i
    rw [show φ x = 1 from hφ1 h] at this
    exact hi (by linarith)

/-- A partition is the zero set of a function which is negative on one side only. -/
private theorem exists_function {L P Q : Set Cube} (h : IsPartitionBetween L P Q)
    (hP : P.Nonempty) (hQ : Q.Nonempty) : ∃ g : C(Cube, ℝ), (∀ x ∈ P, g x < 0) ∧
      (∀ x ∈ Q, 0 < g x) ∧ ∀ x, g x = 0 → x ∈ L := by
  obtain ⟨-, U, V, hU, hV, hUV, hPU, hQV, hc⟩ := h
  have hneg : ∀ x ∈ U, infDist x Uᶜ > 0 ∧ infDist x Vᶜ = 0 := fun x hx ↦
    ⟨(hU.isClosed_compl.notMem_iff_infDist_pos
      ⟨_, fun h ↦ disjoint_left.1 hUV h (hQV hQ.some_mem)⟩).1 fun h ↦ h hx,
      infDist_zero_of_mem (disjoint_left.1 hUV hx)⟩
  have hpos : ∀ x ∈ V, infDist x Vᶜ > 0 ∧ infDist x Uᶜ = 0 := fun x hx ↦
    ⟨(hV.isClosed_compl.notMem_iff_infDist_pos
      ⟨_, fun h ↦ disjoint_left.1 hUV (hPU hP.some_mem) h⟩).1 fun h ↦ h hx,
      infDist_zero_of_mem fun h ↦ disjoint_left.1 hUV h hx⟩
  refine ⟨⟨fun x ↦ infDist x Vᶜ - infDist x Uᶜ,
    (continuous_infDist_pt _).sub (continuous_infDist_pt _)⟩, fun x hx ↦ ?_, fun x hx ↦ ?_,
    fun x hx ↦ ?_⟩
  · have := hneg x (hPU hx)
    simp only [ContinuousMap.coe_mk]
    linarith
  · have := hpos x (hQV hx)
    simp only [ContinuousMap.coe_mk]
    linarith
  · simp only [ContinuousMap.coe_mk] at hx
    by_contra hxL
    rcases (hc.ge hxL : x ∈ U ∪ V) with h | h
    · linarith [hneg x h]
    · linarith [hpos x h]

/-- The covering dimension of a linked set is greater than one. -/
theorem not_coveringDimLe_one {X : Set Cube} (h : Linked X) : ¬ OpenProblems.CoveringDimLe 1 X := by
  intro hdim
  have hco : ∀ i, Continuous fun y : Cube ↦ (y i : ℝ) := fun i ↦
    continuous_subtypeVal.comp (continuous_apply i)
  have hface : ∀ i (c : unitInterval), IsClosed {y : Cube | y i = c} := fun i c ↦
    isClosed_eq (continuous_apply i) continuous_const
  let lo : Fin 2 → Set Cube := fun i ↦ {y | (y i.castSucc : ℝ) ≤ 1 / 4}
  let hi : Fin 2 → Set Cube := fun i ↦ {y | 3 / 4 ≤ (y i.castSucc : ℝ)}
  obtain ⟨P, hP, hPe⟩ :=
    OpenProblems.Solutions.Deep1PolishHighDimTD.exists_empty_iInter_partitions_of_coveringDimLe
      (DimBasic.coveringDimLe_iff.1 hdim) (fun i ↦ Subtype.val ⁻¹' lo i)
      (fun i ↦ Subtype.val ⁻¹' hi i)
      (fun i ↦ ⟨(isClosed_le (hco _) continuous_const).preimage continuous_subtypeVal,
        (isClosed_le continuous_const (hco _)).preimage continuous_subtypeVal,
        disjoint_left.2 fun x h1 h2 ↦ by
          have h1' : (x.val i.castSucc : ℝ) ≤ 1 / 4 := h1
          have h2' : 3 / 4 ≤ (x.val i.castSucc : ℝ) := h2
          linarith⟩)
  have hL : ∀ i : Fin 2, ∃ L : Set Cube,
      IsPartitionBetween L {y | y i.castSucc = 0} {y | y i.castSucc = 1} ∧
      (Subtype.val ⁻¹' L : Set X) ⊆ P i := fun i ↦
    WobblingLines.exists_partition_extension (N₀ := {y | (y i.castSucc : ℝ) < 1 / 4})
      (N₁ := {y | 3 / 4 < (y i.castSucc : ℝ)}) (hface _ _) (hface _ _)
      (isOpen_lt (hco _) continuous_const) (isOpen_lt continuous_const (hco _))
      (fun y hy ↦ by
        have : y i.castSucc = 0 := hy
        change (y i.castSucc : ℝ) < 1 / 4
        rw [this]; norm_num)
      (fun y hy ↦ by
        have : y i.castSucc = 1 := hy
        change 3 / 4 < (y i.castSucc : ℝ)
        rw [this]; norm_num)
      (fun y hy ↦ le_of_lt (show (y i.castSucc : ℝ) < 1 / 4 from hy))
      (fun y hy ↦ le_of_lt (show 3 / 4 < (y i.castSucc : ℝ) from hy))
      (disjoint_left.2 fun y h1 h2 ↦
        zero_ne_one ((show y i.castSucc = 0 from h1).symm.trans h2)) (hP i)
  choose L hLp hLP using hL
  choose g hg0 hg1 hgL using fun i ↦ exists_function (hLp i) ⟨fun _ ↦ 0, rfl⟩ ⟨fun _ ↦ 1, rfl⟩
  obtain ⟨x, hx, hx0⟩ := h g fun i ↦ ⟨hg0 i, hg1 i⟩
  have hmem : (⟨x, hx⟩ : X) ∈ ⋂ i, P i := mem_iInter.2 fun i ↦ hLP i (hgL i x (hx0 i))
  rw [hPe] at hmem
  exact hmem

end TopologyByExample.OpenProblems.Resolved.DrilledSeparators
