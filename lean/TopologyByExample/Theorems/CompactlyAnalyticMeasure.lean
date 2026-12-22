/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactlyAnalyticGroupable
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Compact subsets of K-analytic spaces with large images

Let `f` be a continuous real-valued map on a K-analytic space. If the image of `f` has positive
outer measure, then so has the image of some compact subset. This is Choquet's capacitability
argument. Bounding the coordinates of the points of Baire space one at a time keeps the outer
measure above a fixed positive number, and the points satisfying all the bounds form a compact set.

In particular a K-analytic space whose compact subsets are countable has only null continuous
images in the line.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology MeasureTheory

namespace TopologyByExample.CompactlyAnalytic

variable {X : Type*} [TopologicalSpace X]

/-- The union of an upper semicontinuous family of compact sets over a compact set is compact. -/
theorem isCompact_biUnion {K : (ℕ → ℕ) → Set X} (hk : ∀ f, IsCompact (K f))
    (hu : ∀ f U, IsOpen U → K f ⊆ U → ∀ᶠ g in 𝓝 f, K g ⊆ U) {P : Set (ℕ → ℕ)}
    (hP : IsCompact P) : IsCompact (⋃ f ∈ P, K f) := by
  refine isCompact_of_finite_subcover fun {ι} U hU hc ↦ ?_
  choose! t ht using fun f (hf : f ∈ P) ↦
    (hk f).elim_finite_subcover U hU ((subset_biUnion_of_mem hf).trans hc)
  obtain ⟨s, hs, hPs⟩ := hP.elim_nhds_subcover (fun f ↦ {g | K g ⊆ ⋃ i ∈ t f, U i}) fun f hf ↦
    hu f _ (isOpen_biUnion fun i _ ↦ hU i) (ht f hf)
  classical
  refine ⟨s.biUnion t, iUnion₂_subset fun f hf x hx ↦ ?_⟩
  obtain ⟨g, hg, hgf⟩ := mem_iUnion₂.mp (hPs hf)
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hgf hx)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_biUnion.mpr ⟨g, hg, hi⟩, hxi⟩

/-- The sequences bounded by a given sequence form a compact set. -/
private theorem isCompact_bounded (G : ℕ → ℕ) : IsCompact {h : ℕ → ℕ | ∀ i, h i ≤ G i} := by
  simpa [Set.pi] using isCompact_univ_pi fun i ↦ (finite_Iic (G i)).isCompact

/-- An open set containing all sequences bounded by `G` contains those whose first `k` terms are
bounded by `G`, for some `k`. -/
private theorem exists_prefix_subset {G : ℕ → ℕ} {W : Set (ℕ → ℕ)} (hW : IsOpen W)
    (h : {h | ∀ i, h i ≤ G i} ⊆ W) : ∃ k, {h | ∀ i < k, h i ≤ G i} ⊆ W := by
  by_contra! hn
  choose p hp hpW using fun k ↦ not_subset.mp (hn k)
  obtain ⟨q, hq, φ, hφ, hlim⟩ := (isCompact_bounded G).tendsto_subseq
    (x := fun k i ↦ min (p k i) (G i))
    fun k i ↦ min_le_right _ _
  have hlim' : Tendsto (p ∘ φ) atTop (𝓝 q) := by
    rw [tendsto_pi_nhds] at hlim ⊢
    refine fun i ↦ (hlim i).congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    exact min_eq_left (hp _ i (hn.trans_le (hφ.id_le n)))
  obtain ⟨n, hn⟩ := (hlim'.eventually (hW.mem_nhds (h hq))).exists
  exact hpW _ hn

/-- A continuous real-valued map on a K-analytic space whose image is not null maps some compact
set onto a set that is not null. -/
theorem exists_isCompact_volume_image_ne_zero (h : CompactlyAnalytic X) {f : X → ℝ}
    (hf : Continuous f) (hr : volume (range f) ≠ 0) :
    ∃ C, IsCompact C ∧ volume (f '' C) ≠ 0 := by
  obtain ⟨K, hk, hu, hc⟩ := h
  let A (k : ℕ) (g : ℕ → ℕ) : Set ℝ := f '' ⋃ h ∈ {h : ℕ → ℕ | ∀ i < k, h i ≤ g i}, K h
  obtain ⟨c, hc₀, hcr⟩ := exists_between (pos_iff_ne_zero.mpr hr)
  have step (k : ℕ) (g : ℕ → ℕ) (hg : c < volume (A k g)) :
      ∃ m, c < volume (A (k + 1) (Function.update g k m)) := by
    have he : A k g = ⋃ m, A (k + 1) (Function.update g k m) := by
      refine Subset.antisymm ?_ (iUnion_subset fun m ↦ ?_)
      · rintro _ ⟨x, hx, rfl⟩
        obtain ⟨h, hh, hx⟩ := mem_iUnion₂.mp hx
        refine mem_iUnion.mpr ⟨h k, mem_image_of_mem f (mem_iUnion₂.mpr ⟨h, fun i hi ↦ ?_, hx⟩)⟩
        rcases (Nat.lt_succ_iff_lt_or_eq.mp hi) with hi | rfl
        · rw [Function.update_of_ne hi.ne]
          exact hh i hi
        · simp
      · refine image_mono (biUnion_subset_biUnion_left fun h hh i hi ↦ ?_)
        simpa [Function.update_of_ne hi.ne] using hh i (hi.trans k.lt_succ_self)
    have hm : Monotone fun m ↦ A (k + 1) (Function.update g k m) := fun m n hmn ↦
      image_mono (biUnion_subset_biUnion_left fun h hh i hi ↦
        (hh i hi).trans (Function.update_mono hmn i))
    rw [he, hm.measure_iUnion] at hg
    exact lt_iSup_iff.mp hg
  choose! m hm using step
  let s : ℕ → ℕ → ℕ := fun k ↦ Nat.rec 0 (fun k g ↦ Function.update g k (m k g)) k
  have hs (k : ℕ) : c < volume (A k (s k)) := by
    induction k with
    | zero =>
      refine hcr.trans_eq (congrArg _ (Subset.antisymm ?_ (image_subset_range _ _)))
      rintro _ ⟨x, rfl⟩
      obtain ⟨h, hx⟩ := hc x
      exact mem_image_of_mem f (mem_iUnion₂.mpr ⟨h, by simp, hx⟩)
    | succ k ih => exact hm k _ ih
  let G : ℕ → ℕ := fun i ↦ s (i + 1) i
  have hG (k i : ℕ) (hi : i < k) : s k i = G i := by
    induction k with
    | zero => omega
    | succ k ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      · exact (Function.update_of_ne hi.ne _ _).trans (ih hi)
      · rfl
  refine ⟨_, isCompact_biUnion hk hu (isCompact_bounded G), (hc₀.trans_le ?_).ne'⟩
  rw [Set.measure_eq_iInf_isOpen]
  refine le_iInf₂ fun V hV ↦ le_iInf fun ho ↦ ?_
  have hW : IsOpen {h | K h ⊆ f ⁻¹' V} := isOpen_iff_mem_nhds.mpr fun h hh ↦
    hu h _ (ho.preimage hf) hh
  obtain ⟨k, hkW⟩ := exists_prefix_subset hW fun h hh ↦
    (subset_biUnion_of_mem (u := K) hh).trans (image_subset_iff.mp hV)
  refine (hs k).le.trans (measure_mono (image_subset_iff.mpr (iUnion₂_subset fun h hh ↦ hkW ?_)))
  exact fun i hi ↦ (hh i hi).trans_eq (hG k i hi)

/-- A continuous real-valued map on a K-analytic space with countable compact sets has a null
image. -/
theorem volume_range_eq_zero (h : CompactlyAnalytic X) (hX : ∀ C : Set X, IsCompact C → C.Countable)
    {f : X → ℝ} (hf : Continuous f) : volume (range f) = 0 := by
  by_contra hr
  obtain ⟨C, hC, h₀⟩ := h.exists_isCompact_volume_image_ne_zero hf hr
  exact h₀ (((hX C hC).image f).measure_zero _)

end TopologyByExample.CompactlyAnalytic
