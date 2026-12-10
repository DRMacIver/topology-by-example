/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp1121.Coordinates
public import TopologyByExample.OpenProblems.Solutions.TbeOp1121.Translates
import Mathlib.Topology.MetricSpace.Polish

/-!
# Real powers do not carry compatible precompact group structures

Problem TBE-OP-1121 (A. V. Arhangel'skii and M. Tkachenko, *Topological Groups and Related
Structures*, 2008, Open Problem 3.7.1(a)) asks whether a topological group homeomorphic to
`ℝ^τ`, for an uncountable cardinal `τ`, can be precompact. It cannot, for any nonempty index
set. Every continuous real function on a power of `ℝ` (or on a product of two such powers)
depends on countably many coordinates. For a precompact group, a Baire category argument in a
countable power, combined with countable dependence of the coordinates of the group operations,
shows that each coordinate of `a` has a finite limit along every ultrafilter on the group,
which fails along the points whose coordinates all equal `n`. Another route closes a countable
set of coordinates under the dependencies of the group operations, so that the projection to
that countable power becomes a continuous homomorphism onto a Polish, hence Raĭkov complete,
precompact and therefore compact group, which is absurd. For the question as printed the answer
follows from these standard facts; no published source recording it was found. Not claimed as
new.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1121

variable {G I : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private theorem simultaneous (e : G ≃ₜ (I → ℝ)) (hG : IsPrecompactGroup G)
    (p : Ultrafilter G) {J : Set I} (hJ : J.Countable) :
    ∃ x : G, ∀ j : J, ∃ l : ℝ, Tendsto (fun a : G => e (a * x) j.val) p (𝓝 l) := by
  classical
  let f (j : J) (z : (I → ℝ) × (I → ℝ)) := e (e.symm z.1 * e.symm z.2) j.val
  have hf (j : J) : Continuous (f j) := (continuous_apply j.val).comp
    (e.continuous.comp ((e.symm.continuous.comp continuous_fst).mul
      (e.symm.continuous.comp continuous_snd)))
  choose S hc hs using fun j => binary_dependence (hf j)
  let K := ⋃ j, S j
  have : Countable J := hJ.to_subtype
  have : Countable K := (countable_iUnion hc).to_subtype
  let split := Homeomorph.piEquivPiSubtypeProd (· ∈ K) (fun _ : I => ℝ)
  let q := Prod.fst ∘ split ∘ e
  have hq : IsOpenMap q := isOpenMap_fst.comp (split.isOpenMap.comp e.isOpenMap)
  have hqc : Continuous q := continuous_fst.comp (split.continuous.comp e.continuous)
  have hqs : Surjective q := Prod.fst_surjective.comp (split.surjective.comp e.surjective)
  let O (j : J) := boundedRegion p (fun a => e a j.val)
  have ho (j : J) : IsOpen (q '' O j) := hq _ isOpen_interior
  have hd (j : J) : Dense (q '' O j) := by
    apply dense_iff_inter_open.mpr
    intro W hW hne
    have hO := dense_boundedRegion hG p ((continuous_apply j.val).comp e.continuous)
    obtain ⟨a, ha, hb⟩ := hO.exists_mem_open (hW.preimage hqc) (hne.preimage hqs)
    exact ⟨q a, hb, a, ha, rfl⟩
  obtain ⟨v, hv⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  obtain ⟨x, hx⟩ := hqs v
  refine ⟨x, fun j => ?_⟩
  obtain ⟨y, hy, hyv⟩ := mem_iInter.mp hv j
  obtain ⟨M, hM⟩ := interior_subset hy
  have he (a : G) : e (a * y) j.val = e (a * x) j.val := by
    have hh := hs j (e a, e y) (e a, e x) (fun _ _ => rfl) (fun i hi =>
      congrFun (hyv.trans hx.symm) ⟨i, mem_iUnion.mpr ⟨j, hi⟩⟩)
    simpa [f] using hh
  let t (a : G) := e (a * x) j.val
  have hmem : Icc (-M) M ∈ p.map t := by
    apply Ultrafilter.mem_map.mpr
    filter_upwards [hM] with a ha
    change -M ≤ e (a * x) j.val ∧ e (a * x) j.val ≤ M
    rw [← he]
    exact abs_le.mp ha
  obtain ⟨l, _, hl⟩ := isCompact_Icc.ultrafilter_le_nhds' _ hmem
  exact ⟨l, hl⟩

private theorem coordinate_limit (e : G ≃ₜ (I → ℝ)) (hG : IsPrecompactGroup G)
    (p : Ultrafilter G) (i : I) : ∃ b : ℝ, Tendsto (fun a => e a i) p (𝓝 b) := by
  classical
  let f (z : (I → ℝ) × (I → ℝ)) := e (e.symm z.1 * (e.symm z.2)⁻¹) i
  have hf : Continuous f := (continuous_apply i).comp
    (e.continuous.comp ((e.symm.continuous.comp continuous_fst).mul
      (e.symm.continuous.comp continuous_snd).inv))
  obtain ⟨J, hc, hs⟩ := binary_dependence hf
  obtain ⟨x, h⟩ := simultaneous e hG p hc
  choose l hl using h
  let ext (v : J → ℝ) (k : I) := if h : k ∈ J then v ⟨k, h⟩ else 0
  have he : Continuous ext := by
    apply continuous_pi
    intro k
    by_cases hk : k ∈ J
    · simpa [ext, hk] using (continuous_apply (A := fun _ : J => ℝ) ⟨k, hk⟩)
    · simp [ext, hk, continuous_const]
  let u (a : G) (j : J) := e (a * x) j.val
  have hu : Tendsto u p (𝓝 l) := tendsto_pi_nhds.mpr hl
  have ht := (hf.comp (he.prodMk (continuous_const (y := e x)))).continuousAt.tendsto.comp hu
  refine ⟨_, ht.congr (fun a => ?_)⟩
  have hh := hs (ext (u a), e x) (e (a * x), e x) (fun k hk => by simp [ext, u, hk])
    (fun _ _ => rfl)
  simpa [f, comp_def] using hh

/-- No uncountable power of the reals is homeomorphic to a Hausdorff precompact group. -/
theorem disproved : ¬ At371GroupHomeoUncountableRealPowerPrecompact := by
  rintro ⟨I, G, _, _, hi, hg, _, ⟨e⟩⟩
  have := hg.1
  have hne : Nonempty I := by
    by_contra! h
    simp at hi
  let i := Classical.choice hne
  let s (n : ℕ) := e.symm (fun _ => (n : ℝ))
  let p := (Ultrafilter.of (atTop : Filter ℕ)).map s
  obtain ⟨b, hb⟩ := coordinate_limit e hg p i
  apply not_tendsto_atTop_of_tendsto_nhds hb
  change Tendsto (fun a : G => e a i)
    (map s (↑(Ultrafilter.of (atTop : Filter ℕ)) : Filter ℕ)) atTop
  rw [tendsto_map'_iff]
  simpa [s, comp_def] using
    (tendsto_natCast_atTop_atTop (R := ℝ)).mono_left (Ultrafilter.of_le atTop)

end TopologyByExample.OpenProblems.Solutions.TbeOp1121
