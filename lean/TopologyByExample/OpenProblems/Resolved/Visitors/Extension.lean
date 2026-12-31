/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Visitors.Approx
import Mathlib.Topology.ExtendFrom
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Extension over the compact closure of a stage

Suppose there are pairs approaching a missing point with their images
uniformly separated. Choose sequences of such pairs and interleave them.
The next stage supplies a convergent copy whose terms are as close in the
image as desired. This contradicts the separation of the original pairs.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section

open scoped _root_.OnePoint


open scoped Uniformity

variable {Z : Type} [UniformSpace Z] {f : W → Z}

private theorem near (hf : ∀ n, ContinuousOn f (level n)) {n : ℕ} {x : ℕ → W}
    (hx : ∀ j, x j ∈ level n) {p : W} (hp : p ∉ level n) (h : Tendsto x atTop (𝓝 p))
    {U : Set (Z × Z)} (hU : U ∈ 𝓤 Z) :
    ∃ c, ∀ᶠ j in atTop, (f (x j), c) ∈ U := by
  obtain ⟨V, hV, hv⟩ := comp_mem_uniformity_sets hU
  have ha (j : ℕ) : {y | (f (x j), f y) ∈ V} ∈ 𝓝[level (n + 1)] (x j) :=
    (hf _ _ (level_mono (Nat.le_succ n) (hx j))).preimage_mem_nhdsWithin
      (mem_nhds_left _ hV)
  choose B hb hb' using fun j ↦ mem_nhdsWithin_iff_exists_mem_nhds_inter.mp (ha j)
  obtain ⟨z, hz, hs⟩ := copy hx hp h B hb
  have hm : visitor n z ∈ level (n + 1) :=
    level_succ.mpr (.inr ⟨z, hz, .inl rfl⟩)
  have hn (i : ℕ) : step n z i ∈ level (n + 1) :=
    level_succ.mpr (.inr ⟨z, hz, .inr (mem_range_self i)⟩)
  have ht := (hf _ _ hm).tendsto.comp
    (tendsto_nhdsWithin_iff.mpr ⟨tends_step n hz, .of_forall hn⟩)
  refine ⟨f (visitor n z), ?_⟩
  filter_upwards [ht.eventually_mem (mem_nhds_right (f (visitor n z)) hV)] with j hj
  exact hv ⟨_, hb' j ⟨hs j, hn j⟩, hj⟩

private theorem cauchy (hf : ∀ n, ContinuousOn f (level n)) {n : ℕ} {p : W}
    (hp : p ∈ closure (level n)) : Cauchy (map f (𝓝[level n] p)) := by
  have hne := mem_closure_iff_nhdsWithin_neBot.mp hp
  by_cases hm : p ∈ level n
  · exact (hf n p hm).tendsto.cauchy_map
  refine cauchy_map_iff.mpr ⟨hne, ?_⟩
  intro V hV
  rw [← nhdsWithin_prod_eq, mem_map]
  let bad : Set (W × W) := {q | (f q.1, f q.2) ∉ V} ∩ (level n ×ˢ level n)
  by_contra h
  have hb : (p, p) ∈ closure bad := by
    refine mem_closure_iff_nhds.mpr fun B hB ↦ ?_
    by_contra he
    apply h
    refine mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr ⟨B, hB, fun q hq ↦ ?_⟩
    exact by_contra fun hn ↦ he ⟨q, hq.1, hn, hq.2⟩
  have : FrechetUrysohnSpace (W × W) := pair_frechet
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hb
  let x (j : ℕ) := if j % 2 = 0 then (u (j / 2)).1 else (u (j / 2)).2
  have hx (j : ℕ) : x j ∈ level n := by
    unfold x
    split
    · exact (hu _).2.1
    exact (hu _).2.2
  have hx' : Tendsto x atTop (𝓝 p) := by
    intro B hB
    obtain ⟨N, hN⟩ := eventually_atTop.mp (ht.eventually_mem
      (prod_mem_nhds hB hB))
    refine mem_map.mpr (mem_atTop_sets.mpr ⟨2*N, fun j hj ↦ ?_⟩)
    have hu' := hN (j/2) (by omega)
    change x j ∈ B
    unfold x
    split
    · exact hu'.1
    exact hu'.2
  obtain ⟨U, hU, hs, hv⟩ := comp_symm_of_uniformity hV
  obtain ⟨c, hc⟩ := near hf hx hm hx' hU
  obtain ⟨N, hN⟩ := eventually_atTop.mp hc
  have h₁ : (f (u N).1, c) ∈ U := by simpa [x] using hN (2*N) (by omega)
  have h₂ : (f (u N).2, c) ∈ U := by
    have he : x (2*N+1) = (u N).2 := by
      unfold x
      rw [ite_eq_right (by omega), show (2*N+1)/2 = N by omega]
    simpa [he] using hN (2*N+1) (by omega)
  exact (hu N).1 (hv ⟨_, h₁, hs h₂⟩)

theorem extend_stage [CompleteSpace Z] [T2Space Z] (hf : ∀ n, ContinuousOn f (level n))
    (n : ℕ) : ∃ g : W → Z, ContinuousOn g (closure (level n)) ∧ EqOn g f (level n) :=
  ⟨extendFrom (level n) f, continuousOn_extendFrom Subset.rfl
    (fun _ h ↦ CompleteSpace.complete (cauchy hf h)), extendFrom_extends (hf n)⟩

assert_standard_axioms extend_stage

end

end TopologyByExample.OpenProblems.Resolved.Visitors
