/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected.AnalyticBaire
public import TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected.Effros
public import TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected.QuasiInterior
public import TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected.CompactSection
public import TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected.PathFamily

/-!
# Path connected homogeneous continua are uniformly path connected

This file proves the main result (Theorem 2.7) of J. R. Prajs, *Uniformly path connected
homogeneous continua*, Topology Proc. 48 (2016) 299–308: a compact, homogeneous, path connected
metric space `X` is uniformly path connected, in the form of the catalogue's
`IsUniformlyPathConnected` (a family of paths joining every pair of points, with a common bound on
the oscillation over the intervals `[k/n, (k+1)/n]`).

Paths are elements of `C(I, X)` with the sup metric; `pathsFrom x` is the set of paths starting at
`x`, and the destination of a path `p` is `p 1`.

## Relation to the paper

* `goodPairs x₀` is the set of pairs `(p, q)` with `p` starting at `x₀`, `p 1 = q 1`, and the
  destination map quasi-interior (within the relevant set of paths) at `p` and at `q`. It replaces
  Prajs's set `F^Λ_{x₀}` of paths `p ∗ q⁻¹`: the map `(p, q) ↦ p ∗ q⁻¹` is an isometry for the max
  metric, so we work with the pairs and the destination `(p, q) ↦ q 0`.
* `goodPairs_dest_surjective` replaces Prajs's Propositions 2.1, 2.4 and the surjectivity part of
  Proposition 2.5: we apply our version of his Theorem 1.2 to the destination maps from `x₀` and
  from `x`, with the whole path spaces as the open sets. This argument is the agents' own.
* `goodPairs_dest_nhds` is Prajs's Proposition 2.6, in pair form, following his argument (the
  Effros theorem moves the second path to start at a nearby point; Theorem 1.2 then supplies the
  new pair).
* In place of Prajs's Theorem 1.3 (an open map from a complete space onto a compact space has a
  compact section), which would need his Proposition 2.1, Lemma 2.2, Theorem 2.3 and the
  completeness part of Proposition 2.5, we use a variant (`exists_isCompact_image_eq_univ`) that
  needs openness only at the points of a set, without completeness of the set. In place of the
  Cantor fan and Kuperberg's characterization we use `upc_of_isCompact_pairs`. Both are the
  agents' own arguments.
* Prajs's Theorems 1.1 and 1.2 are replaced by `exists_isQIWithin_pair` (see the docstring of
  `UniformlyPathConnected.QuasiInterior`), with the Baire property of the images of open sets
  supplied by `UniformlyPathConnected.AnalyticBaire`, and the Effros theorem by
  `effros_pointwise`.

Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric unitInterval

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- The paths in `X` starting at `x`. -/
def pathsFrom (x : X) : Set C(I, X) := {p | p 0 = x}

/-- The destination `p 1` of a path. -/
def dest (p : C(I, X)) : X := p 1

omit [CompactSpace X] in
/-- The set of paths starting at `x` is closed. -/
theorem isClosed_pathsFrom (x : X) : IsClosed (pathsFrom x) :=
  isClosed_eq (continuous_eval_const 0) continuous_const

omit [CompactSpace X] in
/-- The destination map is continuous. -/
theorem continuous_dest : Continuous (dest : C(I, X) → X) := continuous_eval_const 1

/-- Destinations of an open set of paths from `x` form a set with the Baire property. -/
theorem baireMeasurableSet_dest_image (x : X) (U : Set C(I, X)) (hU : IsOpen U) :
    BaireMeasurableSet (dest '' (U ∩ pathsFrom x)) :=
  baireMeasurableSet_image_inter continuous_dest hU (isClosed_pathsFrom x)

/-- Pairs of paths `(p, q)` from `x₀` and from `q 0` to a common point, at which the destination
maps are quasi-interior. -/
def goodPairs (x₀ : X) : Set (C(I, X) × C(I, X)) :=
  {z | z.1 0 = x₀ ∧ z.1 1 = z.2 1 ∧ IsQIWithin dest (pathsFrom x₀) z.1 ∧
    IsQIWithin dest (pathsFrom (z.2 0)) z.2}

omit [CompactSpace X] in
/-- In a path connected space, every point is the destination of a path from `x`. -/
theorem dest_image_pathsFrom [PathConnectedSpace X] (x : X) :
    dest '' (univ ∩ pathsFrom x) = univ := by
  refine eq_univ_of_forall fun y ↦ ?_
  obtain ⟨γ⟩ := PathConnectedSpace.joined x y
  exact ⟨γ.toContinuousMap, ⟨trivial, γ.source⟩, γ.target⟩

/-- Every point is the starting point of the second path of a good pair. -/
theorem goodPairs_dest_surjective [PathConnectedSpace X] (x₀ x : X) :
    ∃ z ∈ goodPairs x₀, z.2 0 = x := by
  have hne : (qInt (dest '' (univ ∩ pathsFrom x₀)) ∩
      qInt (dest '' (univ ∩ pathsFrom x))).Nonempty := by
    rw [dest_image_pathsFrom, dest_image_pathsFrom, qInt_univ, inter_self]
    exact ⟨x, trivial⟩
  obtain ⟨p, ⟨-, hp⟩, q, ⟨-, hq⟩, hpq, hpQ, hqQ⟩ :=
    exists_isQIWithin_pair (baireMeasurableSet_dest_image x₀)
      (baireMeasurableSet_dest_image x) isOpen_univ isOpen_univ hne
  refine ⟨(p, q), ⟨hp, hpq, hpQ, ?_⟩, hq⟩
  simpa [show q 0 = x from hq] using hqQ

/-- The destination of the second path is open at every good pair (Prajs, Proposition 2.6). -/
theorem goodPairs_dest_nhds (hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) (x₀ : X)
    {z : C(I, X) × C(I, X)} (hz : z ∈ goodPairs x₀) {ε : ℝ} (hε : 0 < ε) :
    (fun w : C(I, X) × C(I, X) ↦ w.2 0) '' (ball z ε ∩ goodPairs x₀) ∈ 𝓝 (z.2 0) := by
  obtain ⟨p, q⟩ := z
  obtain ⟨hp0, hpq, hpQ, hqQ⟩ := hz
  simp only at hp0 hpq hpQ hqQ ⊢
  set c := q 0 with hc
  have hε2 : 0 < ε / 2 := half_pos hε
  -- the open set `W` of destinations reachable near `p`
  set W := qInt (dest '' (ball p (ε / 2) ∩ pathsFrom x₀)) with hW
  have hpW : q 1 ∈ W := hpq ▸ hpQ _ isOpen_ball (mem_ball_self hε2)
  obtain ⟨η₀, hη₀, hη₀W⟩ := Metric.isOpen_iff.1 (isOpen_qInt _) _ hpW
  set η := min η₀ (ε / 2)
  have hη : 0 < η := lt_min hη₀ hε2
  obtain ⟨δ, hδ, hδh⟩ := effros_pointwise hX c hη
  refine Filter.mem_of_superset (ball_mem_nhds c hδ) fun c' hc' ↦ ?_
  obtain ⟨h, hhc, hhη⟩ := hδh c' (mem_ball.1 hc')
  set r : C(I, X) := h.toContinuousMap.comp q with hr
  have hr0 : r 0 = c' := by simp [hr, ← hc, hhc]
  have hrq : dist r q < η := (ContinuousMap.dist_lt_iff hη).2 fun t ↦ hhη (q t)
  have hrW : dest r ∈ W := hη₀W (by
    change dist (h (q 1)) (q 1) < η₀
    exact (hhη (q 1)).trans_le (min_le_left _ _))
  -- quasi-interiority transported by `h`
  have hrQ : IsQIWithin dest (pathsFrom c') r := by
    refine IsQIWithin.transport (f := dest) (C := pathsFrom c)
      (ψ := fun s : C(I, X) ↦ h.toContinuousMap.comp s)
      (ContinuousMap.continuous_postcomp _).continuousOn ?_ h ?_ rfl hqQ
    · intro s hs
      simp only [pathsFrom, mem_ofPred_eq] at hs ⊢
      simp [hs, hhc]
    · intro s _
      rfl
  have hrV : dest r ∈ qInt (dest '' (ball r (ε / 2) ∩ pathsFrom c')) :=
    hrQ _ isOpen_ball (mem_ball_self hε2)
  obtain ⟨p', ⟨hp'U, hp'0⟩, q', ⟨hq'V, hq'0⟩, hp'q', hp'Q, hq'Q⟩ :=
    exists_isQIWithin_pair (baireMeasurableSet_dest_image x₀)
      (baireMeasurableSet_dest_image c') isOpen_ball isOpen_ball ⟨dest r, hrW, hrV⟩
  have hq'0' : q' 0 = c' := hq'0
  refine ⟨(p', q'), ⟨?_, ⟨hp'0, hp'q', hp'Q, by simpa [hq'0'] using hq'Q⟩⟩, hq'0'⟩
  rw [mem_ball, Prod.dist_eq]
  refine max_lt ((mem_ball.1 hp'U).trans (half_lt_self hε)) ?_
  calc dist q' q ≤ dist q' r + dist r q := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add (mem_ball.1 hq'V) (hrq.trans_le (min_le_right _ _))
    _ = ε := add_halves ε

/-- **Prajs's theorem** (Topology Proc. 48 (2016), Theorem 2.7), in the catalogue's form: a
nonempty compact, homogeneous, path connected metric space is uniformly path connected. -/
theorem uniformlyPathConnected_of_homogeneous {X : Type*} [MetricSpace X] [CompactSpace X]
    [Nonempty X] [PathConnectedSpace X] (hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) :
    ∃ F : Set (C(unitInterval, X)),
      (∀ x y : X, ∃ f ∈ F, f 0 = x ∧ f 1 = y) ∧
      ∀ ε : ℝ, 0 < ε → ∃ n : ℕ, 0 < n ∧ ∀ f ∈ F, ∀ k : Fin n, ∀ s t : unitInterval,
        (k.val : ℝ) / (n : ℝ) ≤ s.val → s.val ≤ ((k.val + 1 : ℕ) : ℝ) / (n : ℝ) →
        (k.val : ℝ) / (n : ℝ) ≤ t.val → t.val ≤ ((k.val + 1 : ℕ) : ℝ) / (n : ℝ) →
        dist (f s) (f t) < ε := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  have hsurj : (fun w : C(I, X) × C(I, X) ↦ w.2 0) '' goodPairs x₀ = univ :=
    eq_univ_of_forall fun x ↦ (goodPairs_dest_surjective x₀ x).imp fun z hz ↦ hz
  obtain ⟨K, hK, hKS, hKsurj⟩ := exists_isCompact_image_eq_univ
    ((continuous_eval_const 0).comp continuous_snd) hsurj
    fun z hz r hr ↦ goodPairs_dest_nhds hX x₀ hz hr
  have hcl : closure (goodPairs x₀) ⊆ {z : C(I, X) × C(I, X) | z.1 0 = x₀ ∧ z.1 1 = z.2 1} :=
    closure_minimal (fun z hz ↦ ⟨hz.1, hz.2.1⟩)
      ((isClosed_eq ((continuous_eval_const 0).comp continuous_fst) continuous_const).inter
        (isClosed_eq ((continuous_eval_const 1).comp continuous_fst)
          ((continuous_eval_const 1).comp continuous_snd)))
  refine upc_of_isCompact_pairs x₀ K hK (fun z hz ↦ hcl (hKS hz)) fun x ↦ ?_
  obtain ⟨z, hzK, hz⟩ := (hKsurj.symm ▸ mem_univ x : x ∈ _ '' K)
  exact ⟨z, hzK, hz⟩

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected
