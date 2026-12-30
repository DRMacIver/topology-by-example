/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterSelection
public import TopologyByExample.Spaces.TreePiWeights.PPoints
import all TopologyByExample.Theorems.CoverGames

/-!
# P-points and countable fan tightness at a single ultrafilter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterFan

noncomputable section

open SetTheory TreePiWeights SingleUltrafilter

variable {U : Ultrafilter ℕ}

/-- Adherence to the extra point for sets of isolated points. -/
theorem adheres {A : Set ℕ} :
    point U ∈ closure (nat U '' A) ↔ A ∈ U := by
  constructor
  · intro h
    by_contra hn
    have hc : IsClosed (nat U '' A) := isClosed_of_preimage_notMem
      (by rwa [preimage_image_eq _ nat_injective])
    rw [hc.closure_eq] at h
    obtain ⟨k, -, hk⟩ := h
    exact nat_ne_point k hk
  · intro ha
    refine mem_closure_iff.mpr fun W ho hp ↦ ?_
    obtain ⟨k, hk, hka⟩ := Filter.nonempty_of_mem (inter_mem (isOpen_iff.mp ho hp) ha)
    exact ⟨nat U k, hk, k, hka, rfl⟩

/-- Selecting from the finite intersections produces a common lower bound
modulo finite sets. -/
theorem pseudointersections (ht : FanTightness .fin (SingleUltrafilter U)) :
    Pseudointersections U := by
  intro A ha
  let D (n : ℕ) := ⋂ i ≤ n, A i
  have hd (n) : D n ∈ U := (Filter.biInter_mem (finite_Iic n)).mpr fun i _ ↦ ha i
  obtain ⟨S, hs, hf, hc⟩ := ht.out (point U) (fun n ↦ nat U '' D n)
    (fun n ↦ adheres.mpr (hd n))
  let B := nat U ⁻¹' ⋃ n, S n
  have hb : B ∈ U := by
    apply adheres.mp
    refine closure_mono ?_ hc
    intro y hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    obtain ⟨k, -, rfl⟩ := hs n hn
    exact ⟨k, hy, rfl⟩
  refine ⟨B, hb, fun n ↦ ?_⟩
  have he := (finite_Iio n).biUnion fun i _ ↦ (show (S i).Finite from hf i)
  refine (he.preimage nat_injective.injOn).subset ?_
  rintro k ⟨hk, hka⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hk
  refine mem_iUnion₂.mpr ⟨i, mem_Iio.mpr (lt_of_not_ge fun hni ↦ ?_), hi⟩
  have hki := hs i hi
  rw [← mem_preimage, preimage_image_eq _ nat_injective] at hki
  exact hka (mem_iInter₂.mp hki n hni)

/-- At row n take the small elements and those about to leave the next
row. This covers every element of the pseudointersection in row zero. -/
theorem finite_selection (hp : Pseudointersections U) (A : ℕ → Set ℕ)
    (ha : ∀ n, A n ∈ U) :
    ∃ F : ℕ → Set ℕ, (∀ n, F n ⊆ A n) ∧ (∀ n, (F n).Finite) ∧ (⋃ n, F n) ∈ U := by
  obtain ⟨B, hb, hf⟩ := hp A ha
  let F (n : ℕ) := A n ∩ (Iic n ∪ (B \ A (n + 1)))
  refine ⟨F, fun _ ↦ inter_subset_left,
    fun n ↦ ((finite_Iic n).union (hf _)).subset inter_subset_right,
    mem_of_superset (inter_mem hb (ha 0)) ?_⟩
  rintro k ⟨hk, hk0⟩
  by_contra hn
  have hm (n : ℕ) : k ∈ A n := by
    induction n with
    | zero => exact hk0
    | succ n ih =>
      exact by_contra fun he ↦ hn (mem_iUnion.mpr ⟨n, ih, .inr ⟨hk, he⟩⟩)
  exact hn (mem_iUnion.mpr ⟨k, hm k, .inl (mem_Iic.mpr le_rfl)⟩)

theorem fan (hp : Pseudointersections U) : FanTightness .fin (SingleUltrafilter U) := by
  classical
  constructor
  intro x S hs
  by_cases h : ∃ n, x ∈ S n
  · obtain ⟨n, hn⟩ := h
    exact ⟨fun i ↦ {x} ∩ S i, fun _ ↦ inter_subset_right,
      fun _ ↦ (finite_singleton _).subset inter_subset_left,
      subset_closure (mem_iUnion.mpr ⟨n, rfl, hn⟩)⟩
  have hx : x = point U := by
    by_contra hn
    obtain ⟨y, rfl, hy⟩ := mem_closure_iff.mp (hs 0) _ (isOpen_singleton_of_ne hn) rfl
    exact h ⟨0, hy⟩
  subst x
  have hm (n : ℕ) : nat U ⁻¹' S n ∈ U := by
    by_contra hn
    exact h ⟨n, (isClosed_of_preimage_notMem hn).closure_eq ▸ hs n⟩
  obtain ⟨F, hf, hfin, hmem⟩ := finite_selection hp _ hm
  refine ⟨fun i ↦ nat U '' F i, fun i ↦ image_subset_iff.mpr (hf i),
    fun i ↦ (hfin i).image _, ?_⟩
  rw [← image_iUnion]
  exact adheres.mpr hmem

/-- Fan tightness of the one-point ultrafilter extension detects P-points. -/
theorem fan_iff (hf : IsFreeUltrafilter U) :
    FanTightness .fin (SingleUltrafilter U) ↔ IsPPointUltrafilter U :=
  (Iff.intro pseudointersections fan).trans (pPoint_iff hf).symm

/-- Fan tightness detects P-points, which are the free ultrafilters containing a
common lower bound modulo finite sets for each sequence of members. -/
theorem fan_characterization (hf : IsFreeUltrafilter U) :
    (FanTightness .fin (SingleUltrafilter U) ↔ IsPPointUltrafilter U) ∧
      (IsPPointUltrafilter U ↔ Pseudointersections U) :=
  ⟨fan_iff hf, pPoint_iff hf⟩

end

end TopologyByExample.UltrafilterFan
