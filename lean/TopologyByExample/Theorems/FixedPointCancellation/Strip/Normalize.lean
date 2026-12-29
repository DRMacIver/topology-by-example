/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Corners
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Affine

/-!
# Normalizing a pair of affine fixed points

Install both endpoint formulas without disturbing the other affine
germs. The coordinate chart now has a horizontal unit interval and a
prescribed upper graph, with no extra fixed points on the strip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip Lefschetz

variable {n : ℕ} {X : Type} [MetricSpace X] {J : Isotopy X}
  {e : D n → X} {S U : Set (D n)}

/-- The fixed coordinates off the chosen pair, regrouped for the strip. -/
def rest (S : Set (D n)) : Set (Space n) :=
  pairAxes n ⁻¹' (S \ {0, ((1, 0), 0)})

theorem FiniteAffine.ready (h : FiniteAffine (J.map 1) e S) (hx : 0 ∈ S)
    (hy : ((1, 0), 0) ∈ S) (hm : MapsTo (J.map 1) (e '' U) (range e))
    (hu : ∀ s ∈ Icc (0 : ℝ) 1, ((s, 0), 0) ∈ U)
    (hf : ∀ s ∈ Icc (0 : ℝ) 1, ∀ z ∈ Icc 0 (tent s), ((s, z), 0) ∉ S \ {0, ((1, 0), 0)})
    (hg : ∀ s : ℝ, s = 0 ∨ s = 1 →
      ∀ᶠ p in 𝓝 (s, 0, 0), EdgeLaw (J.map 1) (e ∘ pairAxes n) p) :
    Ready (J.map 1) (e ∘ pairAxes n) (rest S) where
  chart := h.chart.comp (pairAxes n).isOpenEmbedding
  finite := h.finite.sdiff.preimage (pairAxes n).injective.injOn
  free := hf
  laws := hg
  mapped s hs := by
    rw [range_comp, (pairAxes n).surjective.range_eq, image_univ]
    exact hm (mem_image_of_mem e (hu s hs))
  fixed p := by
    rw [Function.comp_apply, h.at_chart]
    have hx' : pairAxes n p = 0 ↔ p = (0, 0, 0) :=
      ⟨fun h ↦ (pairAxes n).injective h, fun h ↦ congrArg (pairAxes n) h⟩
    have hy' : pairAxes n p = ((1, 0), 0) ↔ p = (1, 0, 0) :=
      ⟨fun h ↦ (pairAxes n).injective h, fun h ↦ congrArg (pairAxes n) h⟩
    simp only [rest, mem_preimage, Set.mem_sdiff, mem_insert_iff, mem_singleton_iff, ← hx', ← hy']
    grind

/-- Install a negative model on the left and a positive model on the right. -/
theorem FiniteAffine.normalize [CompactSpace X] [CWComplexSpace X] (I : Index X)
    (h : FiniteAffine (J.map 1) e S) (hx : 0 ∈ S) (hy : ((1, 0), 0) ∈ S)
    (ho : IsOpen U) (hm : MapsTo (J.map 1) (e '' U) (range e))
    (hu : ∀ s ∈ Icc (0 : ℝ) 1, ((s, 0), 0) ∈ U)
    (hf : ∀ s ∈ Icc (0 : ℝ) 1, ∀ z ∈ Icc 0 (tent s), ((s, z), 0) ∉ S \ {0, ((1, 0), 0)})
    (h₁ : I.eval {e 0} ⟨J.map 1, (J.map 1).continuous⟩ = -1)
    (h₂ : I.eval {e ((1, 0), 0)} ⟨J.map 1, (J.map 1).continuous⟩ = 1) :
    ∃ J' : Isotopy X, FiniteAffine (J'.map 1) e S ∧
      MapsTo (J'.map 1) (e '' U) (range e) ∧ Ready (J'.map 1) (e ∘ pairAxes n) (rest S) := by
  have hn : ((1, 0), (0 : Sweep.V n)) ≠ (0 : D n) :=
    fun h ↦ one_ne_zero (congrArg (fun p : D n ↦ p.1.1) h)
  obtain ⟨_, _, _, hg, hr, hc⟩ := h.endpoint_path (d := .left) I hx h₁
  obtain ⟨_, _, _, hg', hr', hc'⟩ := h.endpoint_path (d := .right) I hy h₂
  obtain ⟨_, ha, he, hm', hold⟩ := hr.affine h hg ho (hu 0 ⟨le_rfl, zero_le_one⟩) hm
  obtain ⟨J', hb, he', hm'', hold'⟩ := hr'.affine ha (hg'.congr (hold _ hy hn)) ho
    (hu 1 ⟨zero_le_one, le_rfl⟩) hm'
  refine ⟨J', hb, hm'', hb.ready hx hy hm'' hu hf ?_⟩
  rintro s (rfl | rfl)
  · exact Germ.edge (d := .left) hc (he.congr (hold' _ hx hn.symm))
  · exact Germ.edge (d := .right) hc' he'

end TopologyByExample.FixedPointIndex.Cancellation
