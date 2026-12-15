/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.OpenProblems.Solutions.KorovinOrbits.Product

/-!
# A locally relatively compact, sequentially discrete, non-CDH space (TBE-OP-10886)

The Stone–Čech compactification `βℕ = Ultrafilter ℕ` is compact, hence locally relatively compact,
and extremally disconnected and Hausdorff, hence sequentially discrete. It is not countable dense
homogeneous: the principal ultrafilters form a countable dense set of isolated points, and adding
one free ultrafilter gives a countable dense set containing a non-isolated point, so no
autohomeomorphism carries the first set onto the second.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10886

/-- The ultrafilter extending the cofinite filter is not principal. -/
theorem of_cofinite_notMem_range_pure :
    Ultrafilter.of (cofinite : Filter ℕ) ∉ range (pure : ℕ → Ultrafilter ℕ) := by
  rintro ⟨n, hn⟩
  have h1 : ({n}ᶜ : Set ℕ) ∈ Ultrafilter.of (cofinite : Filter ℕ) :=
    Ultrafilter.of_le _ (mem_cofinite.mpr (by simp))
  rw [← hn] at h1
  exact (Ultrafilter.mem_pure.mp h1) rfl

/-- `βℕ` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace (Ultrafilter ℕ) := by
  rintro ⟨h⟩
  set p := Ultrafilter.of (cofinite : Filter ℕ)
  have hd : Dense (range (pure : ℕ → Ultrafilter ℕ)) := denseRange_pure
  obtain ⟨f, hf⟩ := h (range pure) (insert p (range pure)) (countable_range _) hd
    ((countable_range _).insert p) (hd.mono (subset_insert _ _))
  have hpmem : p ∈ f '' range pure := hf ▸ mem_insert _ _
  obtain ⟨_, ⟨n, rfl⟩, hfn⟩ := hpmem
  have hopen : IsOpen ({p} : Set (Ultrafilter ℕ)) := by
    have := f.isOpenMap _ (KorovinOrbits.isOpen_singleton_pure n)
    rwa [image_singleton, hfn] at this
  obtain ⟨_, rfl, m, hm⟩ := hd.inter_open_nonempty _ hopen (singleton_nonempty p)
  exact of_cofinite_notMem_range_pure ⟨m, hm⟩

/-- `TBE-OP-10886` has a positive answer, witnessed by `βℕ`. -/
theorem curated100Frontier10886 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10886 := by
  have := StoneCechNaturals.extremallyDisconnected
  exact ⟨Ultrafilter ℕ, inferInstance, inferInstance,
    SequentiallyDiscreteSpace.of_extremallyDisconnected, not_countableDenseHomogeneousSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10886
