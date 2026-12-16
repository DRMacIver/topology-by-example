/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Order.LeftRightNhds
public import Mathlib.Topology.Order.MonotoneConvergence
public import Mathlib.Topology.Order.T5
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SeparationVariants

/-!
# Sequentially discrete radial and linearly ordered spaces are P-spaces

A space is *sequentially discrete* if every convergent sequence is eventually equal to its limit.
In a radial space, and in a linearly ordered space, closure points are reached along well-ordered
or monotone families, and a family of countable cofinality yields a sequence. So in a
sequentially discrete space of either kind, countably many neighbourhoods of a point have a
common neighbourhood inside them.

## Main results

* `SequentiallyDiscreteSpace.pSpace_of_radialSpace`: a radial sequentially discrete space is a
  P-space.
* `SequentiallyDiscreteSpace.pSpace_of_orderTopology`: a sequentially discrete linearly ordered
  space is a P-space.
* `SequentiallyDiscreteSpace.zeroDimensionalSpace_of_orderTopology`,
  `SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology`: such a linearly ordered
  space is zero-dimensional and totally separated.

Conversely a `T₁` P-space is sequentially discrete (`PSpace.sequentiallyDiscreteSpace`), so for
radial spaces and for linearly ordered spaces the two properties coincide.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace SequentiallyDiscreteSpace

/-! ### Radial spaces -/

/-- A radial sequentially discrete space is a P-space.

Let `x` lie in a countable intersection `s` of open sets and in the closure of the complement of
`s`. A well-ordered subset `S` of the complement converges to `x`, so each of the open sets
contains a final segment of `S`. If these final segments have a common point, it lies in `s`.
Otherwise their starting points are cofinal in `S`, and a sequence of them converges to `x`. -/
theorem pSpace_of_radialSpace [SequentiallyDiscreteSpace X] [RadialSpace X] : PSpace X where
  isOpen_of_isGδ s hs := by
    obtain ⟨T, hTo, hTc, rfl⟩ := hs
    rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed]
    intro x hx
    by_contra hxs
    rw [mem_compl_iff, not_not] at hxs
    obtain ⟨S, _, _, _, hSA, hS⟩ := RadialSpace.out _ x hx
    have h1 : ∀ U ∈ T, ∃ a : S, ∀ b ≥ a, (b : X) ∈ U := fun U hU ↦
      eventually_atTop.1 (hS.eventually ((hTo U hU).mem_nhds (hxs U hU)))
    choose! a ha using h1
    by_cases hb : ∃ b : S, ∀ U ∈ T, a U ≤ b
    · obtain ⟨b, hb⟩ := hb
      exact hSA b.property fun U hU ↦ ha U hU b (hb U hU)
    · push Not at hb
      let C : Set S := a '' T
      have : Countable C := (hTc.image a).to_subtype
      have : Nonempty C := by
        obtain ⟨U, hU, -⟩ := hb (Classical.arbitrary S)
        exact ⟨⟨a U, mem_image_of_mem a hU⟩⟩
      have hincl : Tendsto (Subtype.val : C → S) atTop atTop :=
        tendsto_atTop_atTop_of_monotone (fun _ _ h ↦ h) fun b ↦ by
          obtain ⟨U, hU, hbU⟩ := hb b
          exact ⟨⟨a U, mem_image_of_mem a hU⟩, hbU.le⟩
      obtain ⟨u, hu⟩ := (atTop : Filter C).exists_seq_tendsto
      obtain ⟨n, hn⟩ :=
        (eventually_eq_of_tendsto _ x (hS.comp (hincl.comp hu))).exists
      have hn' : ((u n : S) : X) = x := hn
      exact hSA (u n).val.property (hn' ▸ hxs)

/-! ### Linearly ordered spaces -/

/-- In a sequentially discrete linearly ordered space, a countable intersection of left
neighbourhoods of a point is a left neighbourhood. Otherwise the left endpoints of intervals
inside them would give a monotone sequence converging to the point from below. -/
private theorem iInter_mem_nhdsLE [LinearOrder X] [OrderTopology X] [SequentiallyDiscreteSpace X]
    {f : ℕ → Set X} {x : X} (hf : ∀ n, f n ∈ 𝓝[≤] x) : ⋂ n, f n ∈ 𝓝[≤] x := by
  by_cases hx : ∃ l, l < x
  · obtain ⟨l₀, hl₀⟩ := hx
    have h1 : ∀ n, ∃ l, l < x ∧ Ioc l x ⊆ f n := fun n ↦ by
      obtain ⟨l, hl, h⟩ := (mem_nhdsLE_iff_exists_Ioc_subset' hl₀).1 (hf n)
      exact ⟨l, hl, h⟩
    choose l hlx hl using h1
    let m : ℕ → X := fun n ↦ Nat.rec (l 0) (fun k y ↦ max y (l (k + 1))) n
    have hmx : ∀ n, m n < x := fun n ↦ by
      induction n with
      | zero => exact hlx 0
      | succ k ih => exact max_lt ih (hlx (k + 1))
    have hlm : ∀ n, l n ≤ m n := fun n ↦ by
      cases n with
      | zero => exact le_rfl
      | succ k => exact le_max_right _ _
    have hmono : Monotone m := monotone_nat_of_le_succ fun n ↦ le_max_left _ _
    obtain ⟨a, hax, ha⟩ : ∃ a < x, ∀ n, l n ≤ a := by
      by_contra! hcon
      have hlub : IsLUB (range m) x := by
        refine ⟨?_, fun b hb ↦ ?_⟩
        · rintro _ ⟨n, rfl⟩
          exact (hmx n).le
        · by_contra hbx
          obtain ⟨n, hn⟩ := hcon b (not_le.1 hbx)
          exact (hn.trans_le (hlm n)).not_ge (hb ⟨n, rfl⟩)
      obtain ⟨n, hn⟩ :=
        (eventually_eq_of_tendsto _ x (tendsto_atTop_isLUB hmono hlub)).exists
      exact (hmx n).ne hn
    exact mem_of_superset (Ioc_mem_nhdsLE hax) fun y hy ↦
      mem_iInter.2 fun n ↦ hl n ⟨(ha n).trans_lt hy.1, hy.2⟩
  · refine mem_of_superset self_mem_nhdsWithin fun y hy ↦ mem_iInter.2 fun n ↦ ?_
    have hyx : y = x := le_antisymm hy (not_lt.1 fun h ↦ hx ⟨y, h⟩)
    exact hyx ▸ mem_of_mem_nhdsWithin (le_refl x) (hf n)

/-- A sequentially discrete linearly ordered space is a P-space: no point is the limit of a
strictly monotone sequence, so countably many neighbourhoods of a point contain a common
interval around it. -/
theorem pSpace_of_orderTopology [LinearOrder X] [OrderTopology X]
    [SequentiallyDiscreteSpace X] : PSpace X where
  isOpen_of_isGδ s hs := by
    obtain ⟨f, hfo, rfl⟩ := isGδ_iff_eq_iInter_nat.1 hs
    refine isOpen_iff_mem_nhds.2 fun x hx ↦ ?_
    have h : ∀ n, f n ∈ 𝓝 x := fun n ↦ (hfo n).mem_nhds (mem_iInter.1 hx n)
    have : SequentiallyDiscreteSpace Xᵒᵈ := inferInstanceAs (SequentiallyDiscreteSpace X)
    rw [← nhdsLE_sup_nhdsGE x]
    exact ⟨iInter_mem_nhdsLE fun n ↦ nhdsWithin_le_nhds (h n),
      iInter_mem_nhdsLE (X := Xᵒᵈ) (x := OrderDual.toDual x) fun n ↦ nhdsWithin_le_nhds (h n)⟩

/-- A sequentially discrete linearly ordered space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_orderTopology [LinearOrder X] [OrderTopology X]
    [SequentiallyDiscreteSpace X] : ZeroDimensionalSpace X :=
  have := pSpace_of_orderTopology (X := X)
  PSpace.zeroDimensionalSpace

/-- A sequentially discrete linearly ordered space is totally separated. -/
theorem totallySeparatedSpace_of_orderTopology [LinearOrder X] [OrderTopology X]
    [SequentiallyDiscreteSpace X] : TotallySeparatedSpace X :=
  have := pSpace_of_orderTopology (X := X)
  PSpace.totallySeparatedSpace

end SequentiallyDiscreteSpace

end TopologyByExample
