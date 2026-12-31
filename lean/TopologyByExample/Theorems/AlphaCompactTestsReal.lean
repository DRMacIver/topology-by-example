/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Ultrafilter
import all TopologyByExample.Theorems.SparseTwin085

/-!
# A countable base from a realcompact punctured space

An ultrafilter on the punctured space converging to the missing point
cannot be bounded along every continuous real coordinate. One coordinate
therefore supplies countably many open sets covering the punctured space
whose complements all belong to the ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- An ultrafilter without a limit on a realcompact space escapes every
bounded interval in one continuous real coordinate. -/
private theorem escapes_real [RealcompactSpace X] (p : Ultrafilter X)
    (h : ∀ x : X, ¬ (p : Filter X) ≤ 𝓝 x) :
    ∃ f : C(X, ℝ), ∀ n : ℕ, f ⁻¹' Ioo (-(n : ℝ)) n ∉ p := by
  by_contra! hn
  have hev (f : C(X, ℝ)) : ∃ r : ℝ, Tendsto f (p : Filter X) (𝓝 r) := by
    obtain ⟨n, hn⟩ := hn f
    have hmem : Icc (-(n : ℝ)) n ∈ p.map f :=
      mem_of_superset (show Ioo (-(n : ℝ)) n ∈ p.map f from hn) Ioo_subset_Icc_self
    obtain ⟨r, -, hr⟩ := isCompact_Icc.ultrafilter_le_nhds' (p.map f) hmem
    exact ⟨r, hr⟩
  choose l hl using hev
  have ht : Tendsto (realEvaluation (X := X)) (p : Filter X) (𝓝 l) := tendsto_pi_nhds.mpr hl
  have he := RealcompactSpace.isClosedEmbedding_realEvaluation (X := X)
  obtain ⟨y, rfl⟩ := he.isClosed_range.mem_of_tendsto ht
    (Eventually.of_forall fun _ ↦ mem_range_self _)
  have hy : Tendsto (@id X) (p : Filter X) (𝓝 y) := he.tendsto_nhds_iff.mpr ht
  exact h y (by simpa only [Tendsto, map_id] using hy)

/-- Realcompactness off the limit gives an increasing open cover of the
punctured space by sets outside the ultrafilter. -/
private theorem punctured_cover [T2Space X] {x : X} {p : Ultrafilter X}
    (hr : RealcompactSpace ({x}ᶜ : Set X)) (hp : (p : Filter X) ≤ 𝓝 x)
    (hx : {x} ∉ p) : ∃ U : ℕ → Set X, Monotone U ∧ (∀ n, IsOpen (U n)) ∧
      (∀ n, (U n)ᶜ ∈ p) ∧ ∀ y ≠ x, ∃ n, y ∈ U n := by
  let Y := ({x}ᶜ : Set X)
  let j : Y → X := Subtype.val
  have hi : Function.Injective j := Subtype.val_injective
  have hj : range j ∈ p := by
    rw [show range j = Y from Subtype.range_coe]
    exact Ultrafilter.compl_mem_iff_notMem.mpr hx
  let q := p.comap hi hj
  have hq : Tendsto j (q : Filter Y) (𝓝 x) := (map_comap_le : map j (q : Filter Y) ≤ p).trans hp
  have hn (y : Y) : ¬ (q : Filter Y) ≤ 𝓝 y := fun h ↦
    y.property (tendsto_nhds_unique ((continuous_subtypeVal.tendsto y).mono_left h) hq)
  obtain ⟨f, hf⟩ := escapes_real q hn
  let U (n : ℕ) := j '' (f ⁻¹' Ioo (-(n : ℝ)) n)
  refine ⟨U, ?_, fun n ↦ isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap _
    (isOpen_Ioo.preimage f.continuous), ?_, ?_⟩
  · intro m n hmn
    have h : (m : ℝ) ≤ n := Nat.cast_le.mpr hmn
    exact image_mono (preimage_mono (Ioo_subset_Ioo (neg_le_neg h) h))
  · intro n
    exact Ultrafilter.compl_mem_iff_notMem.mpr (fun h ↦ hf n ((p.mem_comap hi hj).mpr h))
  intro y hy
  let z : Y := ⟨y, hy⟩
  obtain ⟨n, hn⟩ := exists_nat_gt |f z|
  exact ⟨n, z, abs_lt.mp hn, rfl⟩

/-- For an ultrafilter containing a relatively compact set, realcompactness
of the punctured space gives a decreasing countable base for a filter
contained in it and converging to the same point. -/
theorem base_of_realcompact_puncture [T2Space X] {x : X} {p : Ultrafilter X}
    (hr : RealcompactSpace ({x}ᶜ : Set X)) (hp : (p : Filter X) ≤ 𝓝 x)
    {V : Set X} (hv : WayBelowOpen V univ) (hpv : V ∈ p) :
    ∃ B : ℕ → Set X, Antitone B ∧ (∀ n, B n ∈ p) ∧ ∀ W ∈ 𝓝 x, ∃ n, B n ⊆ W := by
  by_cases hx : {x} ∈ p
  · exact ⟨fun _ ↦ {x}, antitone_const, fun _ ↦ hx, fun _ hw ↦
      ⟨0, singleton_subset_iff.mpr (mem_of_mem_nhds hw)⟩⟩
  obtain ⟨U, hm, ho, hu, hcov⟩ := punctured_cover hr hp hx
  refine ⟨fun n ↦ V \ U n, fun _ _ h ↦ sdiff_subset_sdiff_right (hm h),
    fun n ↦ inter_mem hpv (hu n), ?_⟩
  intro W hw
  obtain ⟨P, hpw, hop, hxp⟩ := mem_nhds_iff.mp hw
  let G (n : ℕ) := P ∪ U n
  have hG : univ ⊆ ⋃₀ range G := by
    intro y _
    by_cases hy : y = x
    · exact mem_sUnion.mpr ⟨_, mem_range_self 0, Or.inl (hy.symm ▸ hxp)⟩
    obtain ⟨n, hn⟩ := hcov y hy
    exact mem_sUnion.mpr ⟨_, mem_range_self n, Or.inr hn⟩
  obtain ⟨F, hf, hfin, hs⟩ := hv.2 (range G)
    (by rintro _ ⟨n, rfl⟩; exact hop.union (ho n)) hG
  have := hfin.to_subtype
  choose i hi using fun A : F ↦ hf A.property
  obtain ⟨n, hn⟩ := (finite_range i).bddAbove
  refine ⟨n, fun y hy ↦ ?_⟩
  obtain ⟨A, ha, hya⟩ := mem_sUnion.mp (hs hy.1)
  have he : y ∈ G (i ⟨A, ha⟩) := (hi ⟨A, ha⟩).symm ▸ hya
  exact hpw (he.resolve_right fun h ↦ hy.2 (hm (hn (mem_range_self ⟨A, ha⟩)) h))

end TopologyByExample.Alpha
