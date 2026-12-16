/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness

/-!
# Isolated reals with countably many copies of countably supported ultrafilters

The points are the reals, which are isolated, together with countably many copies `filt p k`
(`k : ℕ`) of each free ultrafilter `p` on `ℝ` that contains a countable set. A neighbourhood of
`filt p k` is the point itself together with a member of `p`.

* Closure points of a set lie in the closure of a countable part of it, because each ultrafilter
  contains a countable set.
* A sequence converging to `filt p k` and not eventually equal to it would make `p` contain two
  disjoint sets of values, or a single value.
* The cover by the sets `{level ≤ n}` (all reals together with the copies with index at most `n`)
  has no point-finite open refinement: uncountably many reals see only refinement members with
  index at most some `m`, and a free ultrafilter on a countable set of these reals gives a point
  `filt p (m + 1)` whose covering member must contain one of them.

The space is `TopologyByExample.UltraCopies`; its properties are in the namespace of the same
name.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Free ultrafilters on `ℝ` that contain a countable set. -/
def CountableFreeUltrafilter : Type :=
  {p : Ultrafilter ℝ // (∃ C : Set ℝ, C.Countable ∧ C ∈ p) ∧ ∀ d : ℝ, ({d}ᶜ : Set ℝ) ∈ p}

/-- The points of the space: isolated reals and indexed copies of ultrafilter points. -/
inductive UltraCopies
  /-- An isolated real. -/
  | core : ℝ → UltraCopies
  /-- The `k`-th copy of an ultrafilter point. -/
  | filt : CountableFreeUltrafilter → ℕ → UltraCopies

namespace UltraCopies

/-- The topology: a set is open when its trace on the reals belongs to the ultrafilter of each of
its ultrafilter points. -/
instance instTopologicalSpace : TopologicalSpace UltraCopies where
  IsOpen U := ∀ q k, filt q k ∈ U → core ⁻¹' U ∈ q.val
  isOpen_univ q k _ := by simp only [preimage_univ]; exact univ_mem
  isOpen_inter U V hU hV q k h := by
    rw [preimage_inter]
    exact inter_mem (hU q k h.1) (hV q k h.2)
  isOpen_sUnion S hS q k h := by
    obtain ⟨U, hUS, hU⟩ := h
    exact mem_of_superset (hS U hUS q k hU) (preimage_mono (subset_sUnion_of_mem hUS))

lemma isOpen_iff {U : Set UltraCopies} :
    IsOpen U ↔ ∀ q k, filt q k ∈ U → core ⁻¹' U ∈ q.val := Iff.rfl

/-- The basic neighbourhood of `filt q k` with trace `B`. -/
def nbhd (q : CountableFreeUltrafilter) (k : ℕ) (B : Set ℝ) : Set UltraCopies :=
  {y | y = filt q k ∨ ∃ d ∈ B, y = core d}

lemma isOpen_nbhd (q : CountableFreeUltrafilter) (k : ℕ) {B : Set ℝ} (hB : B ∈ q.val) :
    IsOpen (nbhd q k B) := by
  rw [isOpen_iff]
  rintro q' k' (h | ⟨d, -, h⟩)
  · cases h
    refine mem_of_superset hB fun d hd ↦ Or.inr ⟨d, hd, rfl⟩
  · cases h

lemma core_mem_nbhd_iff {q : CountableFreeUltrafilter} {k : ℕ} {B : Set ℝ} {d : ℝ} :
    core d ∈ nbhd q k B ↔ d ∈ B := by
  simp [nbhd]

lemma isOpen_singleton_core (d : ℝ) : IsOpen ({core d} : Set UltraCopies) := by
  rw [isOpen_iff]
  rintro q k h
  cases h

/-- The space has countable tightness. -/
theorem countablyTightSpace : CountablyTightSpace UltraCopies := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.mpr hxA, countable_singleton x, subset_closure rfl⟩
  rw [mem_closure_iff] at hx
  rcases x with d | ⟨q, k⟩
  · obtain ⟨y, hy, hyA⟩ := hx _ (isOpen_singleton_core d) rfl
    rw [mem_singleton_iff.mp hy] at hyA
    exact absurd hyA hxA
  have hT : core ⁻¹' A ∈ q.val := by
    by_contra hT
    rw [← Ultrafilter.compl_mem_iff_notMem] at hT
    obtain ⟨y, hy, hyA⟩ := hx _ (isOpen_nbhd q k hT) (Or.inl rfl)
    rcases hy with rfl | ⟨d, hd, rfl⟩
    · exact hxA hyA
    · exact hd hyA
  obtain ⟨C, hCc, hCq⟩ := q.property.left
  refine ⟨core '' (C ∩ core ⁻¹' A), ?_, (hCc.mono inter_subset_left).image _, ?_⟩
  · rintro _ ⟨d, ⟨-, hd⟩, rfl⟩
    exact hd
  rw [mem_closure_iff]
  intro o ho hxo
  obtain ⟨d, hdo, hdC, hdA⟩ :=
    q.val.nonempty_of_mem (inter_mem (isOpen_iff.mp ho q k hxo) (inter_mem hCq hT))
  exact ⟨core d, hdo, d, ⟨hdC, hdA⟩, rfl⟩

/-- The space is sequentially discrete. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace UltraCopies := by
  refine ⟨fun u x hu ↦ ?_⟩
  rcases x with d | ⟨q, k⟩
  · exact hu ((isOpen_singleton_core d).mem_nhds rfl)
  set x := filt q k with hx
  by_contra hne
  rw [not_eventually] at hne
  -- the values of `u` off `x` in any set hit infinitely often have trace in `q`
  have key : ∀ R : Set UltraCopies, {n | u n ≠ x ∧ u n ∈ R}.Infinite →
      core ⁻¹' R ∈ q.val := by
    intro R hR
    by_contra hT
    rw [← Ultrafilter.compl_mem_iff_notMem] at hT
    have hev := hu ((isOpen_nbhd q k hT).mem_nhds (Or.inl rfl))
    obtain ⟨n, ⟨hn, hnR⟩, hnW⟩ :=
      ((Nat.frequently_atTop_iff_infinite.mpr hR).and_eventually hev).exists
    rcases hnW with h | ⟨d, hd, hdn⟩
    · exact hn h
    · rw [hdn] at hnR; exact hd hnR
  have hN : {n | u n ≠ x}.Infinite := Nat.frequently_atTop_iff_infinite.mp hne
  by_cases hR : (u '' {n | u n ≠ x}).Finite
  · -- some value is taken infinitely often
    have hcover : {n | u n ≠ x} ⊆ ⋃ y ∈ u '' {n | u n ≠ x}, {n | u n ≠ x ∧ u n ∈ ({y} : Set _)} :=
      fun n hn ↦ mem_biUnion (mem_image_of_mem u hn) ⟨hn, rfl⟩
    obtain ⟨y, -, hy⟩ : ∃ y ∈ u '' {n | u n ≠ x},
        {n | u n ≠ x ∧ u n ∈ ({y} : Set _)}.Infinite := by
      by_contra h
      push Not at h
      exact hN ((hR.biUnion fun y hy ↦ h y hy).subset hcover)
    have hq := key _ hy
    rcases y with d | ⟨q', k'⟩
    · have : core ⁻¹' ({core d} : Set UltraCopies) = {d} := by ext; simp
      rw [this] at hq
      have := q.val.empty_notMem
      rw [← inter_compl_self ({d} : Set ℝ)] at this
      exact this (inter_mem hq (q.property.right d))
    · have : core ⁻¹' ({filt q' k'} : Set UltraCopies) = ∅ := by ext; simp
      rw [this] at hq
      exact q.val.empty_notMem hq
  · -- split the infinite set of values into two infinite halves
    rw [Set.not_finite] at hR
    let e := hR.natEmbedding
    let R₁ : Set UltraCopies := range fun j : ℕ ↦ (e (2 * j) : UltraCopies)
    let R₂ : Set UltraCopies := range fun j : ℕ ↦ (e (2 * j + 1) : UltraCopies)
    have hinf : ∀ f : ℕ → ℕ, Function.Injective f →
        {n | u n ≠ x ∧ u n ∈ range fun j ↦ (e (f j) : UltraCopies)}.Infinite := by
      intro f hf
      refine Set.Infinite.of_image u (Set.Infinite.mono ?_ (infinite_range_of_injective
        (Subtype.val_injective.comp (e.injective.comp hf))))
      rintro _ ⟨j, rfl⟩
      obtain ⟨n, hn, hne⟩ := (e (f j)).property
      exact ⟨n, ⟨hn, j, hne.symm⟩, hne⟩
    have h₁ := key R₁ (hinf (fun j ↦ 2 * j) fun a b h ↦ by simpa using h)
    have h₂ := key R₂ (hinf (fun j ↦ 2 * j + 1) fun a b h ↦ by simpa using h)
    obtain ⟨d, ⟨a, ha⟩, ⟨b, hb⟩⟩ := q.val.nonempty_of_mem (inter_mem h₁ h₂)
    have := e.injective (Subtype.ext (ha.trans hb.symm))
    omega

/-- The level of a point: `0` for reals and `k` for `filt q k`. -/
def level : UltraCopies → ℕ
  | core _ => 0
  | filt _ k => k

lemma isOpen_level_le (n : ℕ) : IsOpen {y : UltraCopies | level y ≤ n} := by
  rw [isOpen_iff]
  intro q k _
  exact mem_of_superset univ_mem fun d _ ↦ Nat.zero_le n

/-- The space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace UltraCopies := by
  rintro ⟨h⟩
  obtain ⟨V, hVo, hVc, hfin, hVr⟩ := h (range fun n ↦ {y : UltraCopies | level y ≤ n})
    (countable_range _) (by rintro _ ⟨n, rfl⟩; exact isOpen_level_le n)
    (eq_univ_of_forall fun y ↦ ⟨_, ⟨level y, rfl⟩, le_refl (level y)⟩)
  have hidx' : ∀ v : V, ∃ n, (v : Set UltraCopies) ⊆ {y | level y ≤ n} := fun v ↦ by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hVr v v.property
    exact ⟨n, hn⟩
  choose idx hidx using hidx'
  let M : ℝ → ℕ := fun d ↦ (hfin (core d)).toFinset.sup idx
  obtain ⟨m, hm⟩ : ∃ m, (M ⁻¹' {m}).Infinite := by
    by_contra hcon
    push Not at hcon
    refine not_countable_univ (α := ℝ) ?_
    have : (univ : Set ℝ) = ⋃ m, M ⁻¹' {m} := by ext d; simp
    rw [this]
    exact countable_iUnion fun m ↦ (hcon m).countable
  let em : ℕ ↪ (M ⁻¹' {m}) := Set.Infinite.natEmbedding _ hm
  let C : Set ℝ := range fun j ↦ (em j : ℝ)
  have hCc : C.Countable := countable_range _
  have hCinf : C.Infinite :=
    infinite_range_of_injective (Subtype.val_injective.comp em.injective)
  have hCM : C ⊆ M ⁻¹' {m} := by
    rintro _ ⟨j, rfl⟩
    exact (em j).property
  have : (cofinite ⊓ 𝓟 C).NeBot := by
    rw [← frequently_iff_neBot]
    exact Filter.frequently_cofinite_iff_infinite.mpr hCinf
  let p := Ultrafilter.of (cofinite ⊓ 𝓟 C)
  have hpC : C ∈ p := Ultrafilter.of_le _ (mem_inf_of_right (mem_principal_self C))
  have hpfree : ∀ d : ℝ, ({d}ᶜ : Set ℝ) ∈ p := fun d ↦
    Ultrafilter.of_le _ (mem_inf_of_left (finite_singleton d).compl_mem_cofinite)
  let q : CountableFreeUltrafilter := ⟨p, ⟨C, hCc, hpC⟩, hpfree⟩
  obtain ⟨v, hvV, hxv⟩ : filt q (m + 1) ∈ ⋃₀ V := hVc ▸ mem_univ _
  have hlev : m + 1 ≤ idx ⟨v, hvV⟩ := hidx ⟨v, hvV⟩ hxv
  obtain ⟨d, hdv, hdC⟩ :=
    p.nonempty_of_mem (inter_mem (isOpen_iff.mp (hVo v hvV) q (m + 1) hxv) hpC)
  have hle : idx ⟨v, hvV⟩ ≤ M d :=
    Finset.le_sup ((hfin (core d)).mem_toFinset.mpr hdv)
  have hMd : M d = m := hCM hdC
  omega

end UltraCopies

end TopologyByExample
