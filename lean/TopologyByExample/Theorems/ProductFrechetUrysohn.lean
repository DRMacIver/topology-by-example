/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Sequences

/-!
# Products of first-countable spaces and countably compact Fréchet–Urysohn spaces

In a regular countably compact Fréchet–Urysohn space, a point in the closure of every term of a
sequence of sets is the limit of points chosen from infinitely many of these sets. So the product
of such a space with a first-countable space is Fréchet–Urysohn. No `T₁` axiom is needed.

## Main statements

* `TopologyByExample.exists_tendsto_of_forall_mem_closure`: the choice of points.
* `TopologyByExample.frechetUrysohnSpace_prod_of_countablyCompactSpace_right`,
  `TopologyByExample.frechetUrysohnSpace_prod_of_countablyCompactSpace_left`: the two products.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [FirstCountableTopology X]
  [RegularSpace Y] [CountablyCompactSpace Y] [FrechetUrysohnSpace Y]

/-- In a regular countably compact Fréchet–Urysohn space, a point in the closure of every set
`B n` is the limit of a sequence of points of sets `B (k i)` with `k i` tending to infinity. -/
theorem exists_tendsto_of_forall_mem_closure {B : ℕ → Set Y} {y : Y}
    (hy : ∀ n, y ∈ closure (B n)) :
    ∃ (k : ℕ → ℕ) (u : ℕ → Y), Tendsto k atTop atTop ∧ Tendsto u atTop (𝓝 y) ∧
      ∀ i, u i ∈ B (k i) := by
  by_cases hf : ∃ᶠ n in atTop, ∃ b ∈ B n, b ⤳ y
  · choose k hk u hu huy using frequently_atTop.1 hf
    exact ⟨k, u, tendsto_atTop_mono hk tendsto_id,
      tendsto_nhds.2 fun U hU hyU ↦ univ_mem' fun i ↦ (huy i).mem_open hU hyU, hu⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 (not_frequently.1 hf)
  -- The cluster points of sequences of points `s n ∈ B n` accumulate at `y`.
  have hP : y ∈ closure {p | ∃ s : ℕ → Y, (∀ n, s n ∈ B n) ∧ MapClusterPt p atTop s} := by
    refine mem_closure_iff_nhds.2 fun V hV ↦ ?_
    obtain ⟨C, hC, hCc, hCV⟩ := exists_mem_nhds_isClosed_subset hV
    choose s hsC hsB using fun n ↦ mem_closure_iff_nhds.1 (hy n) C hC
    obtain ⟨p, -, hp⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt s
      (Eventually.of_forall fun n ↦ mem_univ (s n))
    exact ⟨p, hCV (hCc.mem_of_mapClusterPt hp (Eventually.of_forall hsC)), s, hsB, hp⟩
  obtain ⟨p, hp, hpy⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hP
  choose s hsB hsp using hp
  have hE : y ∈ closure {z | ∃ k n, k ≤ n ∧ N ≤ n ∧ s k n = z} := by
    refine mem_closure_iff.2 fun V hV hyV ↦ ?_
    obtain ⟨k, hk⟩ := (hpy.eventually (hV.mem_nhds hyV)).exists
    obtain ⟨n, hn, hnV⟩ := ((mapClusterPt_iff_frequently.1 (hsp k) V
      (hV.mem_nhds hk)).and_eventually (eventually_ge_atTop (max k N))).exists
    exact ⟨s k n, hn, k, n, (le_max_left _ _).trans hnV, (le_max_right _ _).trans hnV, rfl⟩
  obtain ⟨z, hz, hzy⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hE
  choose k n hkn hNn hzs using hz
  refine ⟨n, z, tendsto_atTop.2 fun m ↦ ?_, hzy, fun i ↦ hzs i ▸ hsB _ _⟩
  -- Only finitely many `s k n` have `k ≤ n < m`, and none of them lies in every neighbourhood.
  have key : ∀ᶠ i in atTop, ∀ q ∈ Iio m ×ˢ Iio m, N ≤ q.2 → s q.1 q.2 ≠ z i := by
    refine (eventually_all_finite ((finite_Iio m).prod (finite_Iio m))).2 fun q _ ↦ ?_
    by_cases hq : N ≤ q.2
    · have hsy : ¬ s q.1 q.2 ⤳ y := fun h ↦ hN q.2 hq ⟨_, hsB _ _, h⟩
      obtain ⟨V, hV, hyV, hsV⟩ := not_specializes_iff_exists_open.1 hsy
      filter_upwards [hzy.eventually (hV.mem_nhds hyV)] with i hi _ h
      exact hsV (h ▸ hi)
    · exact Eventually.of_forall fun i h ↦ (hq h).elim
  filter_upwards [key] with i hi
  by_contra! h
  exact hi (k i, n i) ⟨(hkn i).trans_lt h, h⟩ (hNn i) (hzs i)

/-- The product of a first-countable space and a regular countably compact Fréchet–Urysohn space
is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_prod_of_countablyCompactSpace_right : FrechetUrysohnSpace (X × Y) := by
  refine ⟨fun A ⟨x, y⟩ hxy ↦ ?_⟩
  obtain ⟨U, hU⟩ := (𝓝 x).exists_antitone_basis
  have hB (n : ℕ) : y ∈ closure {w | ∃ u ∈ U n, (u, w) ∈ A} := by
    refine mem_closure_iff_nhds.2 fun V hV ↦ ?_
    obtain ⟨p, hp, hpA⟩ := mem_closure_iff_nhds.1 hxy _ (prod_mem_nhds (hU.mem n) hV)
    exact ⟨p.2, hp.2, p.1, hp.1, hpA⟩
  obtain ⟨k, w, hk, hw, h⟩ := exists_tendsto_of_forall_mem_closure hB
  choose u hu hA using h
  refine ⟨fun i ↦ (u i, w i), hA, Tendsto.prodMk_nhds ?_ hw⟩
  refine hU.toHasBasis.tendsto_right_iff.2 fun n _ ↦ ?_
  filter_upwards [hk.eventually_ge_atTop n] with i hi using hU.antitone hi (hu i)

/-- The product of a regular countably compact Fréchet–Urysohn space and a first-countable space
is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_prod_of_countablyCompactSpace_left : FrechetUrysohnSpace (Y × X) := by
  have := frechetUrysohnSpace_prod_of_countablyCompactSpace_right (X := X) (Y := Y)
  exact (Homeomorph.prodComm Y X).isInducing.frechetUrysohnSpace

end TopologyByExample
