/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Levels

/-!
# Testing strong selection by ordinary Fréchetness

In the presence of countable tightness a decreasing sequence of
closure problems is carried by a countable matrix. A sequence
approaching a point of the graph closure for the level topology
solves all the problems at once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Product

open CompactProducts

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {y : Y} {A : ℕ → Set (X × Y)}

/-- One ordinary sequence selection in a test product solves a countable
decreasing problem in the given product. -/
theorem FrechetTest.matrix (h : FrechetTest X) (hy : StronglyFrechetUrysohn Y)
    (ha : Antitone A) (s : ℕ → ℕ → X × Y) (hs : ∀ i j, s i j ∈ A i)
    (hc : ∀ i, (x, y) ∈ closure (range (s i))) :
    ∃ p : ℕ → X × Y, (∀ i, p i ∈ A i) ∧ Tendsto p atTop (𝓝 (x, y)) := by
  let f (i j) := (s i j).2
  let := levels f y
  let g (a : ℕ × ℕ) := ((s a.1 a.2).1, some a)
  have hg : (x, (none : D)) ∈ closure (range g) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨V, hv, W, hw, he⟩ := mem_nhds_prod_iff.mp hu
    obtain ⟨n, R, hr, hs⟩ := (mem_iff f y).mp hw
    obtain ⟨p, hp, j, rfl⟩ := mem_closure_iff_nhds.mp (hc n) _ (prod_mem_nhds hv hr)
    refine ⟨g (n, j), he ⟨hp.1, hs ⟨?_, hp.2⟩⟩, mem_range_self _⟩
    rintro i k hik
    exact (show n = i from congrArg Prod.fst (Option.some.inj hik)).le
  have := h (levels_test f y hy)
  obtain ⟨p, hp, ht⟩ := mem_closure_iff_seq_limit.mp hg
  choose a he using hp
  rw [show p = g ∘ a from (funext he).symm] at ht
  have hu : Tendsto (fun k ↦ s (a k).1 (a k).2) atTop (𝓝 (x, y)) :=
    ht.fst_nhds.prodMk_nhds ((tendsto_label f y).comp ht.snd_nhds)
  choose b hb hm using fun n ↦ ((eventually_ge_atTop n).and
    (ht.snd_nhds.eventually (late_mem f y n))).exists
  exact ⟨_, fun n ↦ ha (hm n _ _ rfl) (hs (a (b n)).1 (a (b n)).2),
    hu.comp (tendsto_atTop_mono hb tendsto_id)⟩

/-- Countable tightness is the only further requirement for a given strong partner. -/
theorem FrechetTest.prod (h : FrechetTest X) (hy : StronglyFrechetUrysohn Y)
    [ht : CountablyTightSpace (X × Y)] : StronglyFrechetUrysohn (X × Y) := by
  rintro A ⟨x, y⟩ ha hs
  choose B hb hc he using fun n ↦ ht.out _ _ (hs n)
  choose s hm using fun n ↦ (hc n).exists_eq_range
    (closure_nonempty_iff.mp ⟨(x, y), he n⟩)
  exact h.matrix hy ha s (fun i j ↦ hb i ((hm i).symm ▸ mem_range_self j))
    fun i ↦ (hm i) ▸ he i

/-- In sequential spaces with the clustering property tightness is automatic. -/
theorem FrechetTest.strong [SequentialSpace X] (h : FrechetTest X) (hl : Clusters X)
    (hy : StronglyFrechetUrysohn Y) : StronglyFrechetUrysohn (X × Y) := by
  have := sequential_of_clusters hl hy
  have : CountablyTightSpace (X × Y) := CompactHausdorff.sequential_countablyTight
  exact h.prod hy

/-- The exact test using Hausdorff partners with at most one nonisolated point. -/
theorem strong_iff [SequentialSpace X] (hl : Clusters X) :
    (∀ (Y : Type) [TopologicalSpace Y], StronglyFrechetUrysohn Y →
      StronglyFrechetUrysohn (X × Y)) ↔ FrechetTest X :=
  ⟨fun h _ hu ↦ (h D hu.strong).frechet, fun h _ _ ↦ h.strong hl⟩

/-- On these first factors, ordinary Fréchet–Urysohn products with the
test spaces imply α₄ products with every α₄ space. -/
theorem FrechetTest.four [SequentialSpace X] (h : FrechetTest X) (hl : Clusters X) :
    FourTest X :=
  four_of_strong ((strong_iff hl).mpr h)

end TopologyByExample.Alpha.Product
