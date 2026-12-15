/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Analysis.Real.Cardinality

/-!
# The reals with one ultrafilter point

Let `𝒰` be an ultrafilter on `ℝ`. The space `TopologyByExample.RealUltrafilterPoint 𝒰` is `ℝ`
with one extra point: every real is isolated, and the neighbourhoods of the extra point trace
members of `𝒰` on `ℝ`.

There are `2 ^ 2 ^ 𝔠` ultrafilters on `ℝ` but only `2 ^ 𝔠` families of subsets of `ℝ` indexed
by `ℝ`, and a family that is a base of an ultrafilter determines it. Hence some ultrafilter on
`ℝ` has no base indexed by `ℝ`. For such an ultrafilter, any basis of the space of size at most
`𝔠` would yield a base of `𝒰` indexed by `ℝ`, so the weight of the space exceeds `𝔠`.

## Main definitions

* `TopologyByExample.RealUltrafilterPoint 𝒰`: the space, a type synonym for `Option ℝ`.
* `TopologyByExample.RealUltrafilterPoint.pt`, `TopologyByExample.RealUltrafilterPoint.real`:
  its points.

## Main results

* `TopologyByExample.RealUltrafilterPoint.isOpen_iff`: the open sets.
* `TopologyByExample.RealUltrafilterPoint.isClopen_singleton_real`,
  `TopologyByExample.RealUltrafilterPoint.totallyDisconnectedSpace`: if `𝒰` is free, every real
  is a clopen point and the space is totally disconnected.
* `TopologyByExample.RealUltrafilterPoint.exists_base_of_weight`: a basis of size at most `𝔠`
  yields a base of `𝒰` indexed by `ℝ`.
* `TopologyByExample.exists_ultrafilter_no_real_base`: some ultrafilter on `ℝ` has no base
  indexed by `ℝ`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Cardinal Topology TopologicalSpace

namespace TopologyByExample

/-- `ℝ` together with one extra point, to be topologised by an ultrafilter on `ℝ`. -/
def RealUltrafilterPoint (_𝒰 : Ultrafilter ℝ) : Type := Option ℝ

namespace RealUltrafilterPoint

variable {𝒰 : Ultrafilter ℝ}

/-- The extra point. -/
def pt : RealUltrafilterPoint 𝒰 := Option.none

/-- The inclusion of `ℝ`. -/
def real (x : ℝ) : RealUltrafilterPoint 𝒰 := Option.some x

/-- The inclusion of `ℝ` is injective. -/
theorem real_injective : Function.Injective (real : ℝ → RealUltrafilterPoint 𝒰) :=
  Option.some_injective ℝ

/-- No real is the extra point. -/
theorem real_ne_pt (x : ℝ) : (real x : RealUltrafilterPoint 𝒰) ≠ pt :=
  Option.some_ne_none x

/-- The reals are isolated, and the neighbourhoods of the extra point trace members of `𝒰`. -/
instance : TopologicalSpace (RealUltrafilterPoint 𝒰) where
  IsOpen s := pt ∈ s → real ⁻¹' s ∈ 𝒰
  isOpen_univ _ := univ_mem
  isOpen_inter _ _ hs ht h := inter_mem (hs h.1) (ht h.2)
  isOpen_sUnion S hS := by
    rintro ⟨s, hsS, hs⟩
    exact mem_of_superset (hS s hsS hs) fun x hx ↦ ⟨s, hsS, hx⟩

/-- A set is open if, whenever it contains the extra point, its trace on `ℝ` belongs to `𝒰`. -/
theorem isOpen_iff {s : Set (RealUltrafilterPoint 𝒰)} : IsOpen s ↔ (pt ∈ s → real ⁻¹' s ∈ 𝒰) :=
  Iff.rfl

/-- If `𝒰` is free, every real is a clopen point. -/
theorem isClopen_singleton_real (hfree : ∀ x, ({x}ᶜ : Set ℝ) ∈ 𝒰) (x : ℝ) :
    IsClopen ({real x} : Set (RealUltrafilterPoint 𝒰)) := by
  refine ⟨⟨isOpen_iff.2 fun _ ↦ ?_⟩, isOpen_iff.2 fun h ↦ ?_⟩
  · exact mem_of_superset (hfree x) fun y hy h ↦ hy (real_injective (mem_singleton_iff.1 h))
  · exact (real_ne_pt x (mem_singleton_iff.1 h).symm).elim

/-- If `𝒰` is free, the space is totally disconnected. -/
theorem totallyDisconnectedSpace (hfree : ∀ x, ({x}ᶜ : Set ℝ) ∈ 𝒰) :
    TotallyDisconnectedSpace (RealUltrafilterPoint 𝒰) := by
  refine ⟨fun s _ hs ↦ ?_⟩
  have key : ∀ x, real x ∈ s → s ⊆ {real x} := fun x hx ↦
    hs.subset_isClopen (isClopen_singleton_real hfree x) ⟨_, hx, rfl⟩
  intro a ha b hb
  match a, b, ha, hb with
  | Option.some x, b, ha, hb => exact (key x ha hb).symm
  | Option.none, Option.some y, ha, hb => exact key y hb ha
  | Option.none, Option.none, _, _ => rfl

/-- A basis of size at most `𝔠` yields a base of `𝒰` indexed by `ℝ`. -/
theorem exists_base_of_weight (hw : WeightAtMostContinuum (RealUltrafilterPoint 𝒰)) :
    ∃ g : ℝ → Set ℝ, (∀ i, g i ∈ 𝒰) ∧ ∀ A ∈ 𝒰, ∃ i, g i ⊆ A := by
  obtain ⟨B, hB, hcard⟩ := hw.out
  let C : Set (Set (RealUltrafilterPoint 𝒰)) := {b | b ∈ B ∧ pt ∈ b}
  have hC : #C ≤ #ℝ :=
    (mk_le_mk_of_subset (s := C) (t := B) fun _ hb ↦ hb.1).trans (hcard.trans mk_real.ge)
  obtain ⟨e⟩ := (le_def C ℝ).1 hC
  obtain ⟨b₀, hb₀, hpt₀, -⟩ := hB.exists_subset_of_mem_open
    (mem_univ (pt : RealUltrafilterPoint 𝒰)) isOpen_univ
  have : Nonempty C := ⟨⟨b₀, hb₀, hpt₀⟩⟩
  refine ⟨fun i ↦ real ⁻¹' (Function.invFun e i : C).val, fun i ↦ ?_, fun A hA ↦ ?_⟩
  · exact hB.isOpen (Function.invFun e i).prop.1 (Function.invFun e i).prop.2
  · have hO : IsOpen (insert pt (real '' A) : Set (RealUltrafilterPoint 𝒰)) :=
      isOpen_iff.2 fun _ ↦ mem_of_superset hA fun x hx ↦ Or.inr ⟨x, hx, rfl⟩
    obtain ⟨b, hb, hpt, hbO⟩ := hB.exists_subset_of_mem_open (mem_insert _ _) hO
    refine ⟨e ⟨b, hb, hpt⟩, ?_⟩
    change real ⁻¹' (Function.invFun e (e ⟨b, hb, hpt⟩) : C).val ⊆ A
    rw [Function.leftInverse_invFun e.injective]
    intro x hx
    rcases hbO hx with h | ⟨y, hy, hyx⟩
    · exact (real_ne_pt x h).elim
    · exact real_injective hyx ▸ hy

end RealUltrafilterPoint

/-- Some ultrafilter on `ℝ` has no base indexed by `ℝ`. -/
theorem exists_ultrafilter_no_real_base :
    ∃ 𝒰 : Ultrafilter ℝ, ∀ g : ℝ → Set ℝ, (∀ i, g i ∈ 𝒰) → ∃ A ∈ 𝒰, ∀ i, ¬g i ⊆ A := by
  by_contra! h
  choose g hg hbase using h
  have hsub : ∀ 𝒰 𝒱 : Ultrafilter ℝ, g 𝒰 = g 𝒱 → ∀ s, s ∈ 𝒰 → s ∈ 𝒱 := fun 𝒰 𝒱 he s hs ↦ by
    obtain ⟨i, hi⟩ := hbase 𝒰 s hs
    exact mem_of_superset (by rw [he]; exact hg 𝒱 i) hi
  have hinj : Function.Injective g := fun 𝒰 𝒱 he ↦
    Ultrafilter.ext fun s ↦ ⟨hsub 𝒰 𝒱 he s, hsub 𝒱 𝒰 he.symm s⟩
  have hle := mk_le_of_injective hinj
  rw [mk_ultrafilter_of_infinite, ← power_def, mk_set, mk_real, ← power_mul,
    continuum_mul_self] at hle
  exact (cantor (2 ^ 𝔠)).not_ge hle

end TopologyByExample
