/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.GDelta.Basic
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.OrderExtra

/-!
# Linearly ordered spaces with a `Gδ` diagonal are metrizable

Lutzer's theorem: a linearly ordered space with a `Gδ` diagonal is
metrizable.

Write the diagonal as a decreasing intersection of open sets `Wₙ` of the square. For each point
`y` and each `n` choose a convex neighbourhood `Cₙ(y)` of `y` with `Cₙ(y) × Cₙ(y) ⊆ Wₙ`; the
interiors of these sets form a development. Indeed, if the `n`-th star of `x` were never inside a
neighbourhood `U` of `x`, it would contain points `zₙ ∉ U`, say infinitely many below `x`. With
`(c, x] ⊆ U`, each such `zₙ` lies at or below `c`, so by convexity `c ∈ Cₙ(yₙ)` together with `x`,
and `(x, c) ∈ Wₙ` for infinitely many, hence all, `n`; so `c = x`, a contradiction.

A linearly ordered space is monotonically normal, hence collectionwise normal, and a
collectionwise normal developable `T₁` space is metrizable by Bing's theorem.

The declarations are in the namespace `TopologyByExample.LutzerGDeltaDiagonal`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.LutzerGDeltaDiagonal

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

/-- A linearly ordered space whose diagonal is the intersection of a decreasing sequence of open
sets is developable. -/
theorem developable (W : ℕ → Set (X × X)) (hWo : ∀ n, IsOpen (W n)) (hW : Antitone W)
    (hdiag : ∀ n (y : X), (y, y) ∈ W n) (heq : ∀ x y : X, (∀ n, (x, y) ∈ W n) → x = y) :
    Develop.Developable X := by
  have hex : ∀ n (y : X), ∃ C : Set X, C ∈ 𝓝 y ∧ OrdConnected C ∧ C ×ˢ C ⊆ W n := by
    intro n y
    obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 ((hWo n).mem_nhds (hdiag n y))
    refine ⟨ordConnectedComponent (u ∩ v) y, ordConnectedComponent_mem_nhds.2 (inter_mem hu hv),
      inferInstance, ?_⟩
    exact (Set.prod_mono (ordConnectedComponent_subset.trans inter_subset_left)
      (ordConnectedComponent_subset.trans inter_subset_right)).trans huv
  choose C hCn hCc hCW using hex
  refine ⟨⟨fun n y ↦ interior (C n y), fun n y ↦ ⟨isOpen_interior,
    mem_interior_iff_mem_nhds.2 (hCn n y)⟩, fun x U hU ↦ ?_⟩⟩
  by_contra hno
  push Not at hno
  choose y hxy hsub using hno
  choose z hzC hzU using fun n ↦ not_subset.1 (hsub n)
  have hxC (n : ℕ) : x ∈ C n (y n) := interior_subset (hxy n)
  have hzC' (n : ℕ) : z n ∈ C n (y n) := interior_subset (hzC n)
  have hzx (n : ℕ) : z n ≠ x := fun h ↦ hzU n (h ▸ mem_of_mem_nhds hU)
  -- a point `c ≠ x` lying in infinitely many of the sets `C n (y n)` with `x` gives a contradiction
  have key (c : X) (hc : c ≠ x) (hfreq : ∃ᶠ n in atTop, c ∈ C n (y n)) : False := by
    refine hc (heq x c fun m ↦ ?_).symm
    obtain ⟨n, hnm, hn⟩ := hfreq.forall_exists_of_atTop m
    exact hW hnm (hCW n (y n) ⟨hxC n, hn⟩)
  by_cases hbelow : ∃ᶠ n in atTop, z n < x
  · obtain ⟨n0, -, hn0⟩ := hbelow.forall_exists_of_atTop 0
    obtain ⟨c, hcx, hcU⟩ := exists_Ioc_subset_of_mem_nhds hU ⟨z n0, hn0⟩
    refine key c hcx.ne (hbelow.mono fun n hn ↦ ?_)
    have hzc : z n ≤ c := not_lt.1 fun h ↦ hzU n (hcU ⟨h, hn.le⟩)
    exact (hCc n (y n)).out (hzC' n) (hxC n) ⟨hzc, hcx.le⟩
  · have habove : ∃ᶠ n in atTop, x < z n := by
      refine (not_frequently.1 hbelow).frequently.mono fun n hn ↦ ?_
      exact lt_of_le_of_ne (not_lt.1 hn) (hzx n).symm
    obtain ⟨n0, -, hn0⟩ := habove.forall_exists_of_atTop 0
    obtain ⟨c, hxc, hcU⟩ := exists_Ico_subset_of_mem_nhds hU ⟨z n0, hn0⟩
    refine key c hxc.ne' (habove.mono fun n hn ↦ ?_)
    have hzc : c ≤ z n := not_lt.1 fun h ↦ hzU n (hcU ⟨hn.le, h⟩)
    exact (hCc n (y n)).out (hxC n) (hzC' n) ⟨hxc.le, hzc⟩

/-- A linearly ordered space with a `Gδ` diagonal is metrizable. -/
theorem metrizableSpace (h : IsGδ (diagonal X)) : TopologicalSpace.MetrizableSpace X := by
  obtain ⟨W, hWo, hWeq⟩ := isGδ_iff_eq_iInter_nat.1 h
  let W' : ℕ → Set (X × X) := fun n ↦ ⋂ k ∈ Finset.range (n + 1), W k
  have hdev : Develop.Developable X := by
    refine developable W' (fun n ↦ isOpen_biInter_finset fun k _ ↦ hWo k)
      (fun m n hmn ↦ biInter_subset_biInter_left fun k hk ↦ ?_) (fun n y ↦ ?_) (fun x y hxy ↦ ?_)
    · simp only [Finset.coe_range, mem_Iio] at hk ⊢
      omega
    · have : (y, y) ∈ ⋂ n, W n := hWeq ▸ rfl
      exact mem_iInter₂.2 fun k _ ↦ mem_iInter.1 this k
    · have : (x, y) ∈ ⋂ n, W n := mem_iInter.2 fun k ↦
        mem_iInter₂.1 (hxy k) k (Finset.self_mem_range_succ k)
      rw [← hWeq] at this
      exact this
  have : GeneralizedOrderedSpace X :=
    generalizedOrdered_of_orderable ⟨inferInstance, inferInstance⟩
  have : MonotonicallyNormalSpace X := SatV2.monotonicallyNormal_of_generalizedOrdered
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  exact metrizable_of_collectionwise_developable

end TopologyByExample.LutzerGDeltaDiagonal
