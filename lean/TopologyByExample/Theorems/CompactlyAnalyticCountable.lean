/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactlyAnalyticGroupable
import Mathlib.Topology.MetricSpace.Polish

/-!
# K-analytic spaces in which countable sets are closed

Let `K` be an upper semicontinuous family of compact sets indexed by Baire space, and suppose that
all countable subsets of the space are closed. Then `K g` is contained in `K f` for all `g` close
to `f`: otherwise there are points outside `K f` in `K g` for `g` arbitrarily close to `f`, and a
sequence of them has a closed range whose complement contains `K f`. Baire space is Lindelöf, so
countably many of the sets `K f` cover the space. Each of them is finite.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CompactlyAnalytic

variable {X : Type*} [TopologicalSpace X]

/-- A K-analytic space in which all countable sets are closed is countable. -/
theorem countable_of_countableSetsClosed [CountableSetsClosed X] (h : CompactlyAnalytic X) :
    Countable X := by
  obtain ⟨K, hk, hu, hc⟩ := h
  have hloc (f : ℕ → ℕ) : {g | K g ⊆ K f} ∈ 𝓝 f := by
    by_contra hf
    obtain ⟨g, hg, hgf⟩ : ∃ g : ℕ → ℕ → ℕ, Tendsto g atTop (𝓝 f) ∧ ∀ n, ¬K (g n) ⊆ K f :=
      exists_seq_forall_of_frequently (l := 𝓝 f) (p := fun g ↦ ¬K g ⊆ K f)
        (by simpa [Filter.Frequently, Filter.Eventually] using hf)
    choose x hx hxf using fun n ↦ not_subset.mp (hgf n)
    have h := hg.eventually (hu f (range x)ᶜ
      (CountableSetsClosed.out _ (countable_range x)).isOpen_compl (by
      rintro _ hy ⟨n, rfl⟩
      exact hxf n hy))
    obtain ⟨n, hn⟩ := h.exists
    exact hn (hx n) ⟨n, rfl⟩
  obtain ⟨t, ht, hcov⟩ := TopologicalSpace.countable_cover_nhds hloc
  refine countable_univ_iff.mp ((ht.biUnion fun f _ ↦
    (CountableSetsClosed.finite (hk f).isCountablyCompact).countable).mono fun x _ ↦ ?_)
  obtain ⟨g, hg⟩ := hc x
  obtain ⟨f, hf, hgf⟩ := mem_iUnion₂.mp (hcov.ge (mem_univ g))
  exact mem_biUnion hf (hgf hg)

end TopologyByExample.CompactlyAnalytic
