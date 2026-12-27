/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestTails

/-!
# Meeting every neighbourhood along a final segment

At a sufficiently late tip every neighbourhood meets every sufficiently
late member of the selected sequence. Thus the closure of a set
containing neighbourhoods along a cofinal set contains a final segment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Filter Topology

variable (D : Data)

open Space

variable {D} {e : OmegaOne ↪ D.Y}

theorem Stabilises.meet (hs : D.Stabilises e) {A : Set OmegaOne} (ha : ¬BddAbove A)
    (W : OmegaOne → Set D.Space) (hw : ∀ y ∈ A, W y ∈ 𝓝 (tip (e y))) :
    ∃ a, ∃ x : ℕ → OmegaOne, (∀ n, x n ∈ A) ∧ ∀ z, a < z →
      ∀ V ∈ 𝓝 (tip (e z) : D.Space), ∀ᶠ n in atTop, (V ∩ W (x n)).Nonempty := by
  classical
  choose! F k hp using fun y hy ↦ D.patch_subset_nhds (hw y hy)
  obtain ⟨a, x, hx, hr⟩ := hs.select ha F
  refine ⟨a, x, hx, fun z hz V hv ↦ ?_⟩
  obtain ⟨L, l, hl⟩ := D.patch_subset_nhds hv
  refine (hr z hz L).mono fun n hn ↦ ?_
  obtain ⟨p, hm, hm'⟩ := not_disjoint_iff.mp
    (mt (D.disjoint_iff (k := k (x n)) (l := l)).mp hn)
  exact ⟨p, hl hm', hp _ (hx n) hm⟩

theorem Stabilises.closure_tail (hs : D.Stabilises e) {A : Set OmegaOne} (ha : ¬BddAbove A)
    {U : Set D.Space} (ho : IsOpen U) (hu : ∀ y ∈ A, tip (e y) ∈ U) :
    ∃ a, ∀ z, a < z → tip (e z) ∈ closure U := by
  obtain ⟨a, _, _, hm⟩ := hs.meet ha (fun _ ↦ U) fun y hy ↦ ho.mem_nhds (hu y hy)
  exact ⟨a, fun z hz ↦ mem_closure_iff_nhds.mpr fun V hv ↦ (hm z hz V hv).exists.choose_spec⟩

end TopologyByExample.FiniteTests.Data
