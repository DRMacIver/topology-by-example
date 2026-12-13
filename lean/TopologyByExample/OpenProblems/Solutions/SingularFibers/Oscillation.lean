/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Thin

/-!
# An oscillating coordinate on a compact connected space

Suppose a continuous coordinate is prescribed as a function of a nonnegative
parameter whenever the parameter is positive. If the parameter attains both
zero and a positive value, its zero fiber sees the whole cluster set of the
function at zero.

We use a function whose cluster set contains a nontrivial continuum, but
whose allowed values at zero have only totally disconnected weakly
infinite-dimensional compact subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.SingularFibers

open CoverTests

/-- The cube used for the auxiliary coordinates. -/
abbrev Cube := ℕ → unitInterval

/-- Data for one oscillating coordinate. A nontrivial connected set is approached
at zero. The allowed values at zero may form a larger set. -/
structure Oscillation where
  /-- Possible values over zero. -/
  H : Set Cube
  /-- Prescribed value at a positive parameter. -/
  g : ℝ → Cube
  /-- Away from zero, the prescription is continuous. -/
  cont : ContinuousOn g (Ioi 0)
  /-- The relation includes all limits. -/
  closed : IsClosed {p : ℝ × Cube | (p.1 = 0 ∧ p.2 ∈ H) ∨ (0 < p.1 ∧ p.2 = g p.1)}
  /-- A restriction on the compact subspaces of the allowed set. -/
  thin : ∀ F : Set Cube, F ⊆ H → IsCompact F → IsWeaklyInfiniteDimensional F →
    IsTotallyDisconnected F
  /-- Some nontrivial connected set occurs in the cluster set at zero. -/
  cluster : ∃ L : Set Cube, IsPreconnected L ∧ ¬ L.Subsingleton ∧
    ∀ δ : ℝ, 0 < δ → L ⊆ closure (g '' Ioo 0 δ)

namespace Oscillation

variable (o : Oscillation)

/-- The allowed pairs of a parameter and its auxiliary coordinate. -/
def Allows (t : ℝ) (z : Cube) : Prop :=
  (t = 0 ∧ z ∈ o.H) ∨ (0 < t ∧ z = o.g t)

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X]
  {d : X → ℝ} {v : X → Cube}

private theorem mem_zero_image (hd : Continuous d) (hv : Continuous v)
    (ha : ∀ x, o.Allows (d x) (v x)) {x y : X} (hx : d x = 0) (hy : 0 < d y)
    {z : Cube} (hz : ∀ δ : ℝ, 0 < δ → z ∈ closure (o.g '' Ioo 0 δ)) :
    z ∈ v '' {u | d u = 0} := by
  let f : X → ℝ × Cube := fun u ↦ (d u, v u)
  have hf : Continuous f := hd.prodMk hv
  have hm : (0, z) ∈ closure (range f) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.mp hu
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hA
    obtain ⟨_, hb, t, ⟨ht, ht'⟩, rfl⟩ :=
      mem_closure_iff_nhds.mp (hz _ (lt_min hε hy)) B hB
    obtain ⟨u, _, hu⟩ := isPreconnected_univ.intermediate_value (mem_univ x)
      (mem_univ y) hd.continuousOn (show t ∈ Icc (d x) (d y) from
        ⟨hx.trans_le ht.le, (lt_min_iff.mp ht').2.le⟩)
    have hvu : v u = o.g t := by
      have hp := ha u
      rw [hu] at hp
      exact (hp.resolve_left fun he ↦ ht.ne' he.1).2
    have htA : t ∈ A := hball (by
      rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos ht]
      exact (lt_min_iff.mp ht').1)
    exact ⟨(t, o.g t), hAB ⟨htA, hb⟩, u, Prod.ext hu hvu⟩
  obtain ⟨u, hu⟩ := (isCompact_range hf).isClosed.closure_subset hm
  exact ⟨u, congrArg Prod.fst hu, congrArg Prod.snd hu⟩

/-- A weakly infinite-dimensional compact connected space cannot cross zero if
the auxiliary coordinate separates points over zero. -/
theorem no_crossing (hw : IsWeaklyInfiniteDimensional X)
    (hd : Continuous d) (hv : Continuous v)
    (ha : ∀ x, o.Allows (d x) (v x)) (hi : InjOn v {u | d u = 0})
    {x y : X} (hx : d x = 0) (hy : 0 < d y) : False := by
  let Z := {u | d u = 0}
  have hZ : IsClosed Z := isClosed_eq hd continuous_const
  have : CompactSpace ↥Z := isCompact_iff_compactSpace.mp hZ.isCompact
  let w : Z → Cube := fun u ↦ v u
  have hc : Continuous w := hv.comp continuous_subtypeVal
  have he : IsEmbedding w :=
    (hc.isClosedEmbedding fun a b h ↦ Subtype.ext (hi a.property b.property h)).isEmbedding
  have hH : range w ⊆ o.H := by
    rintro _ ⟨u, rfl⟩
    exact ((ha u).resolve_right fun h ↦ h.1.ne' u.property).2
  have ht := o.thin _ hH (isCompact_range hc)
    ((weak_iff_of_homeomorph he.toHomeomorph).mp (weak_of_isClosed hw hZ))
  obtain ⟨L, hL, hn, hl⟩ := o.cluster
  apply hn
  refine ht L ?_ hL
  intro z hz
  obtain ⟨u, hu, rfl⟩ := o.mem_zero_image hd hv ha hx hy (fun δ hδ ↦ hl δ hδ hz)
  exact ⟨⟨u, hu⟩, rfl⟩

end Oscillation

end TopologyByExample.OpenProblems.SingularFibers
