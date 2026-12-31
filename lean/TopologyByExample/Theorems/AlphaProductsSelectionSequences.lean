/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectionBaire
public import TopologyByExample.Theorems.AlphaPerturbations
public import TopologyByExample.Theorems.AlphaGroupSelection
import all TopologyByExample.Theorems.AlphaPerturbations
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Amalgamating sequences with sequentially continuous group operations

The perturbation method of Tsaban and Zdomskyy needs multiplication and
division only along sequences, as does the argument for the sequential
closure of a set in an α₄ group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.SemitopologicalGroups

variable {G : Type*} [TopologicalSpace G]

/-- Transport convergence by checking sequences of distinct indices. -/
private theorem carry {S : Set ℕ} {a b w : ℕ → G} {x y z : G}
    (hi : InjOn a S) (ha : Converges x (a '' S)) (hb : Tendsto b atTop (𝓝 y))
    (h : ∀ φ : ℕ → ℕ, Tendsto (a ∘ φ) atTop (𝓝 x) → Tendsto (b ∘ φ) atTop (𝓝 y) →
      Tendsto (w ∘ φ) atTop (𝓝 z)) : Converges z (w '' S) := by
  intro U hu
  suffices (S \ w ⁻¹' U).Finite from (this.image w).subset (by
    rintro _ ⟨⟨i, hi, rfl⟩, hn⟩
    exact ⟨i, ⟨hi, hn⟩, rfl⟩)
  by_contra hn
  obtain ⟨φ, hφ, hm⟩ := choose_distinct (fun _ ↦ S \ w ⁻¹' U) (fun _ ↦ hn)
  have ht : Tendsto φ atTop atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact hφ.tendsto_cofinite
  have he : Tendsto (a ∘ φ) atTop (𝓝 x) := by
    rw [← Nat.cofinite_eq_atTop]
    intro V hv
    have hinj : Injective (a ∘ φ) := fun i j e ↦ hφ (hi (hm i).1 (hm j).1 e)
    exact mem_cofinite.mpr (((ha V hv).preimage hinj.injOn).subset fun i h ↦
      ⟨mem_image_of_mem _ (hm i).1, h⟩)
  obtain ⟨i, hi⟩ := ((h φ he (hb.comp ht)).eventually_mem hu).exists
  exact (hm i).2 hi

variable [Group G]

/-- Sequential division suffices for the collapse of α₁.₅ to α₁. -/
theorem SeqDivision.one (h : SeqDivision G) [hh : Space .half G] : Space .one G := by
  constructor
  intro x s hs _
  obtain ⟨t, hi, _, ht⟩ := tendsto_of_infinite (hs 0).2.2 (hs 0).2.1
  obtain ⟨z, R, hd, hz, heq, hc⟩ := copies x s hs
  have hi' (a : G) : Injective (fun j ↦ a * t j) :=
    fun _ _ he ↦ hi (mul_left_cancel he)
  obtain ⟨w, hw, hm⟩ := choose_distinct
    (fun k ↦ (fun j ↦ z k * t j) '' Ici k)
    (fun k ↦ (Ici_infinite k).image (hi' _).injOn)
  choose j hj hjw using hm
  have ht' : Tendsto (t ∘ j) atTop (𝓝 x) := ht.comp
    (tendsto_atTop_mono (fun k ↦ show k ≤ j k from hj k) tendsto_id)
  have conv (n : ℕ) : Converges (x * x) (w '' R n) := by
    refine carry (hz n) (hc n) ht' fun φ hp hq ↦ ?_
    simpa only [comp_def, hjw] using h.mul hp hq
  have sub (i n : ℕ) (hin : i ≤ n) : s i ⊆ z '' R n := by
    rw [heq]
    exact fun _ hy ↦ mem_iUnion₂.mpr ⟨i, hin, hy⟩
  have inf (n : ℕ) : (R n).Infinite := .of_image z ((hs n).2.1.mono (sub n n le_rfl))
  obtain ⟨A, -, -, -, hA, hit⟩ := hh.out _ (fun n ↦ w '' R n)
    (fun n ↦ ⟨(to_countable _).image _, (inf n).image hw.injOn, conv n⟩)
    (fun _ _ _ hne ↦ disjoint_image_of_injective hw (hd hne))
  have hrec : Converges x (z '' (w ⁻¹' A)) := by
    have hc' : Converges (x * x) (w '' (w ⁻¹' A)) :=
      fun U hu ↦ (hA U hu).subset (sdiff_subset_sdiff_left (image_preimage_subset _ _))
    refine carry hw.injOn hc' ht' fun φ hp hq ↦ ?_
    simpa only [comp_def, ← hjw, mul_div_cancel_right] using h hp hq
  let B := (⋃ i, s i) ∩ z '' (w ⁻¹' A)
  have large (i : ℕ) : (s i \ B).Finite := by
    change {n | (w '' R n \ A).Finite}.Infinite at hit
    obtain ⟨n, hn, hin⟩ := hit.exists_notMem_finite (finite_Iio i)
    refine (((show (w '' R n \ A).Finite from hn).preimage hw.injOn).image z).subset ?_
    rintro b ⟨hb, hb'⟩
    obtain ⟨k, hk, rfl⟩ := sub i n (not_lt.mp hin) hb
    exact ⟨k, ⟨mem_image_of_mem _ hk, fun h ↦ hb' ⟨mem_iUnion.mpr ⟨i, hb⟩, k, h, rfl⟩⟩, rfl⟩
  exact ⟨B, inter_subset_left, (countable_iUnion fun i ↦ (hs i).1).mono inter_subset_left,
    ((hs 0).2.1.sdiff (large 0)).mono (fun y (h : y ∈ s 0 \ (s 0 \ B)) ↦
      by_contra fun hn ↦ h.2 ⟨h.1, hn⟩),
    fun U hu ↦ (hrec U hu).subset (sdiff_subset_sdiff_left inter_subset_right), large⟩

/-- With sequential division, sequentiality and α₄ imply the Fréchet property. -/
theorem SeqDivision.frechet (h : SeqDivision G) [SequentialSpace G] [Space .four G] :
    FrechetUrysohnSpace G := by
  suffices hs : ∀ A : Set G, IsSeqClosed (seqClosure A) from
    ⟨fun A _ ha ↦ closure_minimal subset_seqClosure (hs A).isClosed ha⟩
  intro A p x hp hx
  choose s hs ht using hp
  have hd (n) : Tendsto (fun j ↦ s n j / p n) atTop (𝓝 1) := by
    simpa using h (ht n) (tendsto_const_nhds (x := p n))
  obtain ⟨i, j, hi, hj⟩ := sequence_diagonal hd
  refine ⟨fun n ↦ s (i n) (j n), fun _ ↦ hs _ _, ?_⟩
  simpa using h.mul hj (hx.comp hi.tendsto_atTop)

end TopologyByExample.Alpha.SemitopologicalGroups
