/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.SparseTwin013
import all TopologyByExample.Theorems.CpFan

/-!
# Fréchet–Urysohn products with first-countable spaces

In a Fréchet–Urysohn space with countable strong fan tightness, a point in the closure of every
term of a sequence of sets is the limit of points chosen from sets of the sequence with indices
tending to infinity. So the product of such a space with a first-countable space is
Fréchet–Urysohn, and so is the uniform-height cone over it.

## Main statements

* `TopologyByExample.FanTightness.exists_tendsto`: the choice of points.
* `TopologyByExample.FanTightness.frechetUrysohnSpace_prod_right`,
  `TopologyByExample.FanTightness.frechetUrysohnSpace_prod_left`: the two products.
* `TopologyByExample.FanTightness.frechetUrysohnSpace_uniformCone`: the cone.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

namespace FanTightness

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- In a Fréchet–Urysohn space with countable strong fan tightness, a point in the closure of
every set `B n` is the limit of a sequence of points of sets `B (k i)` with `k i` tending to
infinity. -/
theorem exists_tendsto [FrechetUrysohnSpace Y] (hY : FanTightness .one Y) {B : ℕ → Set Y} {y : Y}
    (hy : ∀ n, y ∈ closure (B n)) :
    ∃ (k : ℕ → ℕ) (u : ℕ → Y), Tendsto k atTop atTop ∧ Tendsto u atTop (𝓝 y) ∧
      ∀ i, u i ∈ B (k i) := by
  by_cases hf : ∃ᶠ n in atTop, ∃ b ∈ B n, b ⤳ y
  · choose k hk u hu huy using frequently_atTop.1 hf
    exact ⟨k, u, tendsto_atTop_mono hk tendsto_id,
      tendsto_nhds.2 fun U hU hyU ↦ univ_mem' fun i ↦ (huy i).mem_open hU hyU, hu⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 (not_frequently.1 hf)
  obtain ⟨T, hTB, hT, hyT⟩ := hY.out y (fun n ↦ B (N + n)) fun n ↦ hy _
  choose b hb using hT
  have hyb : y ∈ closure (range b) := by
    refine closure_mono (iUnion_subset fun n ↦ ?_) hyT
    rw [hb]
    exact singleton_subset_iff.2 (mem_range_self n)
  obtain ⟨z, hz, hzy⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hyb
  choose k hk using hz
  have hbB (n : ℕ) : b n ∈ B (N + n) := hTB n (hb n ▸ mem_singleton _)
  refine ⟨fun i ↦ N + k i, z, tendsto_atTop_mono (fun i ↦ Nat.le_add_left _ _)
    (tendsto_atTop.2 fun m ↦ ?_), hzy, fun i ↦ hk i ▸ hbB _⟩
  -- None of the first `m` chosen points lies in every neighbourhood of `y`.
  have key : ∀ᶠ i in atTop, ∀ n ∈ Iio m, b n ≠ z i := by
    refine (eventually_all_finite (finite_Iio m)).2 fun n _ ↦ ?_
    have hs : ¬ b n ⤳ y := fun h ↦ hN _ (Nat.le_add_right N n) ⟨_, hbB n, h⟩
    obtain ⟨V, hV, hyV, hbV⟩ := not_specializes_iff_exists_open.1 hs
    filter_upwards [hzy.eventually (hV.mem_nhds hyV)] with i hi h
    exact hbV (h ▸ hi)
  filter_upwards [key] with i hi
  by_contra! h
  exact hi (k i) h (hk i)

/-- The product of a first-countable space and a Fréchet–Urysohn space with countable strong fan
tightness is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_prod_right [FirstCountableTopology X] [FrechetUrysohnSpace Y]
    (hY : FanTightness .one Y) : FrechetUrysohnSpace (X × Y) := by
  refine ⟨fun A ⟨x, y⟩ hxy ↦ ?_⟩
  obtain ⟨U, hU⟩ := (𝓝 x).exists_antitone_basis
  have hB (n : ℕ) : y ∈ closure {w | ∃ u ∈ U n, (u, w) ∈ A} := by
    refine mem_closure_iff_nhds.2 fun V hV ↦ ?_
    obtain ⟨p, hp, hpA⟩ := mem_closure_iff_nhds.1 hxy _ (prod_mem_nhds (hU.mem n) hV)
    exact ⟨p.2, hp.2, p.1, hp.1, hpA⟩
  obtain ⟨k, w, hk, hw, h⟩ := hY.exists_tendsto hB
  choose u hu hA using h
  refine ⟨fun i ↦ (u i, w i), hA, Tendsto.prodMk_nhds ?_ hw⟩
  refine hU.toHasBasis.tendsto_right_iff.2 fun n _ ↦ ?_
  filter_upwards [hk.eventually_ge_atTop n] with i hi using hU.antitone hi (hu i)

/-- The product of a Fréchet–Urysohn space with countable strong fan tightness and a
first-countable space is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_prod_left [FirstCountableTopology X] [FrechetUrysohnSpace Y]
    (hY : FanTightness .one Y) : FrechetUrysohnSpace (Y × X) :=
  have := frechetUrysohnSpace_prod_right (X := X) hY
  (Homeomorph.prodComm Y X).isInducing.frechetUrysohnSpace

/-- The uniform-height cone over a Fréchet–Urysohn space with countable strong fan tightness is
Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_uniformCone [FrechetUrysohnSpace X] (hX : FanTightness .one X) :
    FrechetUrysohnSpace (UniformCone X) := by
  refine ⟨fun A z hz ↦ ?_⟩
  cases z with
  | none =>
    -- The apex has a countable neighbourhood base of strips.
    have h (n : ℕ) : ∃ p ∈ A, UniformCone.height p < 1 / ((n : ℝ) + 1) := by
      obtain ⟨p, hp, hpA⟩ := mem_closure_iff_nhds.1 hz _
        (UniformCone.strip_mem_nhds (X := X) (Nat.one_div_pos_of_nat (n := n)))
      exact ⟨p, hpA, hp⟩
    choose p hpA hp using h
    refine ⟨p, hpA, fun U hU ↦ ?_⟩
    obtain ⟨ε, hε, hεU⟩ := UniformCone.exists_strip_subset hU
    have ht := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
    exact (ht.eventually_lt_const hε).mono fun n hn ↦ hεU ((hp n).trans hn)
  | some q =>
    have := frechetUrysohnSpace_prod_left (X := ConeHeight) hX
    have hq : q ∈ closure (UniformCone.of ⁻¹' A) := by
      rw [← UniformCone.isOpenEmbedding_of.isOpenMap.preimage_closure_eq_closure_preimage
        UniformCone.continuous_of]
      exact hz
    obtain ⟨u, hu, huq⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hq
    exact ⟨UniformCone.of ∘ u, hu, (UniformCone.continuous_of.tendsto q).comp huq⟩

end FanTightness

end TopologyByExample
