/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Symmetric systems on quotients

Push the symmetric relations forward along a quotient map. For an open
set containing a whole fibre, the test for openness must work at a common
scale for all points of the fibre. This holds for finite fibres in a
symmetrizable space, and for compact fibres in a metrizable space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Develop.Symmetrizable

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem of_uniform_on_fibres {q : X → Y} (hq : IsQuotientMap q)
    (hc : ∀ y, IsClosed (q ⁻¹' {y})) (B : ℕ → X → Set X) (hr : ∀ n x, x ∈ B n x)
    (hs : ∀ n x y, y ∈ B n x → x ∈ B n y) (ha : ∀ x, Antitone fun n ↦ B n x)
    (ho : ∀ U, (∀ x ∈ U, ∃ n, B n x ⊆ U) → IsOpen U)
    (hu : ∀ U, IsOpen U → ∀ y, q ⁻¹' {y} ⊆ U → ∃ n, ∀ x ∈ q ⁻¹' {y}, B n x ⊆ U) :
    Symmetrizable Y := by
  let D (n : ℕ) (y : Y) := {z | ∃ x ∈ q ⁻¹' {y}, ∃ w ∈ B n x, q w = z}
  have hopen (U : Set Y) (hU : IsOpen U) (y : Y) (hy : y ∈ U) : ∃ n, D n y ⊆ U := by
    obtain ⟨n, hn⟩ := hu _ (hU.preimage hq.continuous) y
      (preimage_mono (singleton_subset_iff.mpr hy))
    refine ⟨n, ?_⟩
    rintro _ ⟨x, hx, w, hw, rfl⟩
    exact hn x hx hw
  refine ⟨D, ?_, ?_, ?_, ?_, fun U ↦ ⟨hopen U, ?_⟩⟩
  · intro n y
    obtain ⟨x, rfl⟩ := hq.surjective y
    exact ⟨x, rfl, x, hr n x, rfl⟩
  · rintro n y _ ⟨x, hx, w, hw, rfl⟩
    exact ⟨w, rfl, x, hs n x w hw, hx⟩
  · rintro y n m h _ ⟨x, hx, w, hw, rfl⟩
    exact ⟨x, hx, w, ha x h hw, rfl⟩
  · intro y z hyz
    by_contra hne
    have hz : IsClosed ({z} : Set Y) := hq.isClosed_preimage.mp (hc z)
    obtain ⟨n, hn⟩ := hopen _ hz.isOpen_compl y hne
    exact hn (hyz n) rfl
  · intro hU
    refine hq.isOpen_preimage.mp (ho _ fun x hx ↦ ?_)
    obtain ⟨n, hn⟩ := hU (q x) hx
    exact ⟨n, fun w hw ↦ hn ⟨x, rfl, w, hw, rfl⟩⟩

/-- The image of a symmetrizable space under a finite-to-one quotient map
is symmetrizable. -/
theorem of_finite_fibres [Symmetrizable X] {q : X → Y} (hq : IsQuotientMap q)
    (hf : ∀ y, (q ⁻¹' {y}).Finite) : Symmetrizable Y := by
  have := t1 (X := X)
  obtain ⟨B, hr, hs, ha, _, ho⟩ := Symmetrizable.out (X := X)
  refine of_uniform_on_fibres hq (fun y ↦ (hf y).isClosed) B hr hs ha
    (fun U ↦ (ho U).mpr) fun U hU y hy ↦ ?_
  have h : ∀ᶠ n in atTop, ∀ x ∈ q ⁻¹' {y}, B n x ⊆ U := by
    refine (eventually_all_finite (hf y)).mpr fun x hx ↦ ?_
    obtain ⟨m, hm⟩ := (ho U).mp hU x (hy hx)
    exact (eventually_ge_atTop m).mono fun n hn ↦ (ha x hn).trans hm
  exact h.exists

/-- The image of a metrizable space under a quotient map with compact
fibres is symmetrizable. -/
theorem of_compact_fibres [MetrizableSpace X] {q : X → Y} (hq : IsQuotientMap q)
    (hf : ∀ y, IsCompact (q ⁻¹' {y})) : Symmetrizable Y := by
  let := metrizableSpaceMetric X
  refine of_uniform_on_fibres hq (fun y ↦ (hf y).isClosed)
    (fun n x ↦ Metric.ball x (1 / (n + 1 : ℝ))) (fun n x ↦ Metric.mem_ball_self (by positivity))
    (fun _ _ _ h ↦ Metric.mem_ball'.mpr (Metric.mem_ball.mp h)) ?_ ?_ ?_
  · intro x n m h
    exact Metric.ball_subset_ball (one_div_le_one_div_of_le (by positivity)
      (by exact_mod_cast Nat.add_le_add_right h 1))
  · intro U hU
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := hU x hx
    exact Metric.nhds_basis_ball_inv_nat_succ.mem_iff.mpr ⟨n, trivial, hn⟩
  · intro U hU y hy
    obtain ⟨δ, hδ, hs⟩ := (hf y).exists_thickening_subset_open hU hy
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
    exact ⟨n, fun _ hx ↦ (Metric.ball_subset_ball hn.le).trans
      ((Metric.ball_subset_thickening hx δ).trans hs)⟩

/-- Symmetrizability is inherited by closed subspaces. -/
theorem of_isClosedEmbedding [Symmetrizable Y] {f : X → Y} (hf : IsClosedEmbedding f) :
    Symmetrizable X := by
  obtain ⟨B, hr, hs, ha, hd, ho⟩ := Symmetrizable.out (X := Y)
  refine ⟨fun n x ↦ f ⁻¹' B n (f x), fun n x ↦ hr n _, fun n x y ↦ hs n _ _,
    fun x _ _ h ↦ preimage_mono (ha _ h), fun x y h ↦ hf.injective (hd _ _ h), ?_⟩
  intro U
  rw [← isClosed_compl_iff, hf.isClosed_iff_image_isClosed, ← isOpen_compl_iff, ho]
  have hmem (x : X) : f x ∈ (f '' Uᶜ)ᶜ ↔ x ∈ U := by simp [hf.injective.mem_set_image]
  constructor
  · intro h x hx
    obtain ⟨n, hn⟩ := h _ ((hmem x).mpr hx)
    exact ⟨n, fun y hy ↦ (hmem y).mp (hn hy)⟩
  · intro h y hy
    by_cases he : y ∈ range f
    · obtain ⟨x, rfl⟩ := he
      obtain ⟨n, hn⟩ := h x ((hmem x).mp hy)
      refine ⟨n, ?_⟩
      rintro _ hz ⟨z, hzc, rfl⟩
      exact hzc (hn hz)
    obtain ⟨n, hn⟩ := (ho _).mp hf.isClosed_range.isOpen_compl y he
    exact ⟨n, hn.trans (compl_subset_compl.mpr (image_subset_range _ _))⟩

/-- A disjoint sum of symmetrizable spaces is symmetrizable. -/
theorem sigma {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    (h : ∀ i, Symmetrizable (Z i)) : Symmetrizable (Σ i, Z i) := by
  choose B hr hs ha hd ho using fun i ↦ (h i).out
  refine ⟨fun n p ↦ Sigma.mk p.1 '' B p.1 n p.2, fun n p ↦ ⟨p.2, hr _ _ _, rfl⟩,
    ?_, fun p _ _ h ↦ image_mono (ha _ _ h), ?_, ?_⟩
  · rintro n ⟨i, x⟩ _ ⟨y, hy, rfl⟩
    exact ⟨x, hs i n x y hy, rfl⟩
  · rintro ⟨i, x⟩ y hy
    obtain ⟨z, _, rfl⟩ := hy 0
    refine congrArg (Sigma.mk i) (hd i x z fun n ↦ ?_)
    exact (sigma_mk_injective.mem_set_image).mp (hy n)
  · intro U
    rw [isOpen_sigma_iff]
    constructor
    · rintro hU ⟨i, x⟩ hx
      obtain ⟨n, hn⟩ := (ho i _).mp (hU i) x hx
      exact ⟨n, image_subset_iff.mpr hn⟩
    · intro hU i
      refine (ho i _).mpr fun x hx ↦ ?_
      obtain ⟨n, hn⟩ := hU ⟨i, x⟩ hx
      exact ⟨n, image_subset_iff.mp hn⟩

/-- A point-finite cover by symmetrizable subspaces which tests openness
makes the whole space symmetrizable. -/
theorem of_pointFinite_cover {ι : Type*} (A : ι → Set X)
    (hs : ∀ i, Symmetrizable (A i)) (hc : ∀ x, ∃ i, x ∈ A i)
    (hf : ∀ x, {i | x ∈ A i}.Finite)
    (ho : ∀ U : Set X, (∀ i, IsOpen ((↑) ⁻¹' U : Set (A i))) → IsOpen U) :
    Symmetrizable X := by
  let q : (Σ i, A i) → X := fun p ↦ p.2
  have hq : IsQuotientMap q := by
    refine ⟨isCoinducing_iff.mpr fun U ↦ ?_, fun x ↦ ?_⟩
    · rw [isOpen_sigma_iff]
      exact ⟨ho U, fun hU i ↦ hU.preimage continuous_subtypeVal⟩
    · obtain ⟨i, hi⟩ := hc x
      exact ⟨⟨i, x, hi⟩, rfl⟩
  have := sigma hs
  refine of_finite_fibres hq fun x ↦ Set.Finite.of_finite_image (f := Sigma.fst) ?_ ?_
  · refine (hf x).subset ?_
    rintro _ ⟨⟨i, y, hy⟩, rfl, rfl⟩
    exact hy
  · rintro ⟨i, y⟩ hy ⟨j, z⟩ hz hij
    change i = j at hij
    subst j
    exact congrArg (Sigma.mk i) (Subtype.ext ((show y.val = x from hy).trans
      (show z.val = x from hz).symm))

end TopologyByExample.Develop.Symmetrizable
