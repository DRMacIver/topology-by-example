/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledClosedSets
public import TopologyByExample.Theorems.StrongFrechetUltrafilter

/-!
# Strong Fréchet selection for the labelled closed sets

An ultrafilter concentrating on a member of the maximal almost-disjoint
family is controlled by the cofinite traces there. Otherwise use a
positive pseudointersection and the slicing property of the labelling.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LabelledClosed

open MADSlicing

variable {A : ℕ → Set Point} {x : Point} {p : Ultrafilter Point}

private theorem infinite_mem (hp : (p : Filter Point) ≤ cofinite)
    {U : Set Point} (hu : U ∈ p) : U.Infinite := by
  intro hf
  obtain ⟨_, h, hn⟩ := Filter.nonempty_of_mem
    (inter_mem hu (hp hf.compl_mem_cofinite) : U ∩ Uᶜ ∈ (p : Filter Point))
  exact hn h

private theorem positive_mem (hp : (p : Filter Point) ≤ cofinite)
    (hm : ∀ M ∈ labelledFamily.family, M ∉ p) {U : Set Point} (hu : U ∈ p) :
    Positive labelledFamily.family U := by
  intro hf
  have ha : ∀ᶠ y in (p : Filter Point), ∀ M ∈ support labelledFamily.family U, y ∉ M :=
    (eventually_all_finite hf).mpr fun M h ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hm M h.1)
  have he : U \ ⋃₀ support labelledFamily.family U ∈ p := by
    filter_upwards [hu, ha] with y hy hn
    exact ⟨hy, fun ⟨M, hM, h⟩ ↦ hn M hM h⟩
  exact infinite_mem hp he (almostSubset_sUnion_support labelledFamily.maximal U)

private theorem select_on {M : Set Point} (ha : ∀ n, (M ∩ A n).Infinite)
    (hm : ∀ U : Set Point, IsOpen U → x ∈ U → (M \ U).Finite) :
    ∃ f : ℕ → Point, (∀ n, f n ∈ A n) ∧ Tendsto f atTop (𝓝 x) := by
  have he (n : ℕ) : ∃ y ∈ M ∩ A n, n < (y : ℕ) := by
    obtain ⟨y, hy, hn⟩ := ((ha n).sdiff (finite_Iic n)).nonempty
    exact ⟨y, hy, lt_of_not_ge hn⟩
  choose f hf hg using he
  refine ⟨f, fun n ↦ (hf n).2, tendsto_nhds.mpr fun U ho hu ↦ ?_⟩
  obtain ⟨k, hk⟩ := (show (M \ U : Set ℕ).Finite from hm U ho hu).bddAbove
  exact (eventually_ge_atTop k).mono fun n hn ↦ by_contra fun h ↦
    (hg n).not_ge ((hk ⟨(hf n).1, h⟩).trans hn)

/-- At every point a decreasing sequence admits a convergent selection. -/
theorem stronglyFrechet : StronglyFrechetUrysohn Point := by
  intro A x hd hx
  obtain ⟨p, hp, ha⟩ := StronglyFrechetUrysohn.ultrafilter_rows hd hx
  rcases p.le_cofinite_or_eq_pure with hfree | ⟨y, rfl⟩
  · by_cases hm : ∃ M ∈ labelledFamily.family, M ∈ p
    · obtain ⟨M, hm, hpM⟩ := hm
      refine select_on (M := M) (fun n ↦ infinite_mem hfree (inter_mem hpM (ha n)))
        fun U ho hu ↦ ?_
      have hit := infinite_mem hfree (inter_mem hpM (hp (ho.mem_nhds hu)))
      obtain ⟨y, ⟨hy, hy'⟩, hn⟩ := (hit.sdiff (finite_singleton (0 : ℕ))).nonempty
      exact missed_of_hit hm ho hy' hn hy
    push Not at hm
    have hpos (n : ℕ) := positive_mem hfree hm (ha n)
    obtain ⟨S, hs, he⟩ := positivePCollection_of_maximal labelledFamily.maximal A hd hpos
    obtain ⟨B, hb, hi⟩ := (labelledFamily.captures 1 S (subset_univ _) hs).nonempty
    have ha' (n : ℕ) : (B ∩ A n).Infinite :=
      (support_mono_almost (𝒜 := labelledFamily.family) (he n)
        (show B ∈ support labelledFamily.family S from ⟨hb.1, hi⟩)).2
    exact select_on ha' fun _ ho hu ↦ missed_of_avoids
      ((Alpha.Slice.pair (m := 0) (n := 1) zero_ne_one).orthogonal B hb) ho ⟨_, hu⟩
  exact ⟨fun _ ↦ y, ha, tendsto_nhds.mpr fun U ho hu ↦ Eventually.of_forall
    fun _ ↦ hp (ho.mem_nhds hu)⟩

end TopologyByExample.LabelledClosed
