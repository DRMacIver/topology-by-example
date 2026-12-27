/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Affine.AddTorsorBases
public import Mathlib.Analysis.Normed.Operator.Compact.Basic
public import Mathlib.Analysis.Convex.GaugeRescale
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Tactic.Linarith

/-!
# A compact convex body from a coercive graph

Above an open sublevel set take the strict epigraph cut off at the same
height. Apply a compact injective operator to the space coordinates and
leave the height unchanged. The closure is compact and convex and contains
a copy of the graph. Its affine dimension is infinite if the starting
space has infinite dimension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter Bornology Metric

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Every bounded nonempty open convex subset of a real normed space
is homeomorphic to that space. -/
theorem homeomorph_bounded_open_convex {U : Set E} (ho : IsOpen U) (hc : Convex ℝ U)
    (hn : U.Nonempty) (hb : IsBounded U) : Nonempty (E ≃ₜ U) := by
  obtain ⟨e, he, -, -⟩ := exists_homeomorph_image_interior_closure_frontier_eq_unitBall
    hc (ho.interior_eq.symm ▸ hn) hb
  rw [ho.interior_eq] at he
  exact ⟨(Homeomorph.unitBall (E := E)).trans ((e.image U).trans (.setCongr he)).symm⟩

/-- A set containing an injective linear image of a nonempty open subset
of an infinite-dimensional space has infinite affine dimension. -/
theorem infinite_vectorSpan_of_open_image {W : Type*} [AddCommGroup W] [Module ℝ W]
    {L : E →ₗ[ℝ] W} (hl : Function.Injective L)
    (hi : ¬ FiniteDimensional ℝ E) {U : Set E} (ho : IsOpen U) (hn : U.Nonempty)
    {K : Set W} (hs : L '' U ⊆ K) : ¬ FiniteDimensional ℝ (vectorSpan ℝ K) := by
  have h : vectorSpan ℝ U = ⊤ :=
    (AffineSubspace.affineSpan_eq_top_iff_vectorSpan_eq_top_of_nonempty ℝ E E hn).mp
      (ho.affineSpan_eq_top hn)
  have hr : L.range ≤ vectorSpan ℝ K := by
    have he : Submodule.map L (vectorSpan ℝ U) = vectorSpan ℝ (L '' U) :=
      L.toAffineMap.map_vectorSpan
    rw [h, Submodule.map_top] at he
    exact he.le.trans (vectorSpan_mono ℝ hs)
  intro hK
  let f := L.codRestrict (vectorSpan ℝ K) (fun x ↦ hr (LinearMap.mem_range_self L x))
  exact hi (FiniteDimensional.of_injective f (fun _ _ hxy ↦ hl (congrArg Subtype.val hxy)))

theorem infinite_prod_left (hi : ¬ FiniteDimensional ℝ E) (F : Type*)
    [AddCommGroup F] [Module ℝ F] : ¬ FiniteDimensional ℝ (E × F) := by
  intro h
  exact hi (FiniteDimensional.of_injective (LinearMap.inl ℝ E F)
    (fun _ _ he ↦ congrArg Prod.fst he))

namespace ConvexModel

/-- The strict epigraph below a chosen height. -/
def strip (p : E → ℝ) (r : ℝ) : Set (E × ℝ) :=
  {z | p z.1 < z.2 ∧ z.2 < r}

/-- Apply the given operator leaving the height unchanged. -/
noncomputable def lift (J : E →L[ℝ] F) : (E × ℝ) →L[ℝ] F × ℝ :=
  J.prodMap (.id ℝ ℝ)

/-- The compact closure used for the graph model. -/
noncomputable def body (J : E →L[ℝ] F) (p : E → ℝ) (r : ℝ) : Set (F × ℝ) :=
  closure (lift J '' strip p r)

variable {p : E → ℝ} {r : ℝ} {J : E →L[ℝ] F}

theorem lift_injective (hj : Function.Injective J) : Function.Injective (lift J) :=
  fun _ _ h ↦ Prod.ext (hj (congrArg Prod.fst h)) (congrArg (Prod.snd (α := F)) h)

omit [NormedSpace ℝ E] in
theorem strip_open (hp : Continuous p) : IsOpen (strip p r) :=
  (isOpen_lt (hp.comp continuous_fst) continuous_snd).inter (isOpen_lt continuous_snd
    continuous_const)

theorem strip_convex (hc : ConvexOn ℝ univ p) : Convex ℝ (strip p r) := by
  have h : Convex ℝ {z : E × ℝ | p z.1 < z.2} := by
    simpa only [mem_univ, true_and] using hc.convex_strict_epigraph
  exact h.inter ((convex_Iio r).linear_preimage (LinearMap.snd ℝ E ℝ))

omit [NormedSpace ℝ E] in
theorem strip_nonempty (hr : p 0 < r) : (strip p r).Nonempty := by
  obtain ⟨t, ht, ht'⟩ := exists_between hr
  exact ⟨(0, t), ht, ht'⟩

theorem body_convex (hc : ConvexOn ℝ univ p) : Convex ℝ (body J p r) :=
  ((strip_convex hc).linear_image (lift J).toLinearMap).closure

theorem body_compact (hj : IsCompactOperator J) (hn : ∀ x, ‖x‖ ≤ p x) :
    IsCompact (body J p r) := by
  have hk := IsCompactOperator.isCompact_closure_image_closedBall (f := J.toLinearMap) hj r
  have hs : lift J '' strip p r ⊆ closure (J '' closedBall 0 r) ×ˢ Icc 0 r := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨subset_closure ⟨x.1, mem_closedBall_zero_iff.mpr
      ((hn _).trans (hx.1.trans hx.2).le), rfl⟩,
      (norm_nonneg _).trans ((hn _).trans hx.1.le), hx.2.le⟩
  exact (hk.prod isCompact_Icc).of_isClosed_subset isClosed_closure
    (closure_minimal hs (hk.isClosed.prod isClosed_Icc))

theorem body_infinite (hi : ¬ FiniteDimensional ℝ E) (hj : Function.Injective J)
    (hp : Continuous p) (hr : p 0 < r) :
    ¬ FiniteDimensional ℝ (vectorSpan ℝ (body J p r)) :=
  infinite_vectorSpan_of_open_image (L := (lift J).toLinearMap) (lift_injective hj)
    (infinite_prod_left hi ℝ) (strip_open hp) (strip_nonempty hr) subset_closure

theorem graph_mem {x : E} (hx : p x < r) : (J x, p x) ∈ body J p r := by
  have h : Tendsto (fun t ↦ (J x, t)) (𝓝[>] (p x)) (𝓝 (J x, p x)) :=
    tendsto_const_nhds.prodMk_nhds nhdsWithin_le_nhds
  apply mem_closure_of_tendsto h
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (gt_mem_nhds hx)]
    with t ht ht'
  exact ⟨(x, t), ⟨ht, ht'⟩, rfl⟩

/-- The sublevel graph in its compact model. -/
def graph (J : E →L[ℝ] F) (p : E → ℝ) (r : ℝ) :
    {x // p x < r} → body J p r := fun x ↦ ⟨(J x.val, p x.val), graph_mem x.property⟩

theorem graph_embedding (he : IsEmbedding (fun x ↦ (J x, p x))) :
    IsEmbedding (graph J p r) := IsEmbedding.subtypeVal.of_comp_iff.mp
  (he.comp IsEmbedding.subtypeVal)

theorem disjoint_graph (hj : Function.Injective J) {x : body J p r}
    (hx : x.val ∈ lift J '' strip p r) : x ∉ range (graph J p r) := by
  rintro ⟨a, rfl⟩
  obtain ⟨b, hb, he⟩ := hx
  have he' : b = (a.val, p a.val) := lift_injective hj he
  exact (lt_irrefl (p a.val)) ((he' ▸ hb : (a.val, p a.val) ∈ strip p r).1)

end ConvexModel

end TopologyByExample.Banach
