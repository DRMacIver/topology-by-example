/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFibres.Thin
import all TopologyByExample.Theorems.AlphaRigidity.Boundary
import all TopologyByExample.Spaces.PsiPartitions

/-!
# The exact trace criterion for moving rows

The only rows requiring attention have limits at distinct tips
and eventually omit their limits. These rows supply infinite
subsets of the corresponding traces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.PsiPartitions.Data

open Alpha PsiSpace

variable {I : Type} (A : Data I)

private theorem infinite_trace {p : ℕ → A.compactum} {a : I}
    (hp : Tendsto p atTop (𝓝 (A.compactTip a)))
    (hn : ∀ᶠ i in atTop, p i ≠ A.compactTip a) :
    ((Psi.ground (range A.trace) ⁻¹' range p) ∩ A.trace a).Infinite := by
  have : T2Space A.Space := A.t2Space
  intro hf
  let b : range A.trace := ⟨A.trace a, mem_range_self _⟩
  have hu := isOpen_image_coe.mpr (isOpen_basic b ∅)
  have ht := hp.eventually (hu.mem_nhds (mem_image_of_mem _ (mem_basic _ _)))
  have he := (hf.image (Psi.ground (range A.trace))).isClosed.mem_of_tendsto hp (by
    filter_upwards [hn, ht] with i hi h
    obtain ⟨u, hm, h'⟩ := h
    cases u with
    | point c =>
      obtain rfl := inr_mem_basic_iff.mp hm
      exact (hi h'.symm).elim
    | nat n =>
      exact ⟨n, ⟨⟨i, h'.symm⟩, (inl_mem_basic_iff.mp hm).1⟩, h'⟩)
  obtain ⟨n, _, he⟩ := he
  cases coe_injective he

private theorem thin_tips (h : A.Subtraces) {e : ℕ → I} (he : Injective e)
    {s : ℕ → ℕ → A.compactum} (hs : ∀ i, Tendsto (s i) atTop (𝓝 (A.compactTip (e i))))
    (ht : ∀ i, ∀ᶠ j in atTop, s i j ≠ A.compactTip (e i)) :
    ThinRows (∞ : A.compactum) s := by
  obtain ⟨D, hd, hi⟩ := h e he _ (fun _ ↦ inter_subset_right)
    (fun i ↦ A.infinite_trace (hs i) (ht i))
  exact A.thin_subtraces he hs hd (hi.mono fun _ h' ↦ Set.Infinite.mono
    (inter_subset_inter inter_subset_left Subset.rfl) h')

/-- Uniform thinning for moving limits amounts to partial separation
after arbitrary thinning of the traces. -/
theorem movingRows_iff_subtraces : MovingRows (∞ : A.compactum) ↔ A.Subtraces := by
  have : T2Space A.Space := A.t2Space
  refine ⟨A.subtraces_of_movingRows, fun h ↦ MovingRows.of_injective fun z s hi hn hz hs ↦ ?_⟩
  by_cases he : ∃ᶠ i in atTop, ∃ᶠ j in atTop, s i j = z i
  · obtain ⟨r, hr, hf⟩ := extraction_of_frequently_atTop he
    choose c hc hc' using fun i ↦ extraction_of_frequently_atTop (hf i)
    refine ⟨r, c, hr, hc, fun U hu ↦ ?_⟩
    filter_upwards [(hz.comp hr.tendsto_atTop).eventually hu] with i h j
    rwa [hc']
  obtain ⟨r, hr, hf⟩ := extraction_of_frequently_atTop (not_frequently.mp he).frequently
  have ht (i) : ∀ᶠ j in atTop, s (r i) j ≠ z (r i) := not_frequently.mp (hf i)
  have hp (i) : ∃ a, z (r i) = A.compactTip a := by
    rcases A.cases_compactum (z (r i)) with e | e | ⟨k, hk⟩
    · exact (hn _ e).elim
    · exact e
    have hu := isOpen_image_coe.mpr (isOpen_singleton_nat (𝒜 := range A.trace) k)
    rw [image_singleton, ← hk] at hu
    obtain ⟨j, hj, he⟩ := ((hs _).eventually (hu.mem_nhds rfl) |>.and (ht i)).exists
    exact (he hj).elim
  choose e he using hp
  refine ThinRows.of_comp (A.thin_tips h (e := e) ?_ ?_ ?_) hr
  · exact fun i j h' ↦ hr.injective (hi
      ((he i).trans ((congrArg A.compactTip h').trans (he j).symm)))
  · intro i
    rw [← he]
    exact hs _
  intro i
  rw [← he]
  exact ht _

end TopologyByExample.PsiPartitions.Data
