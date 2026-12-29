/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactGroup.Charts
import TopologyByExample.Theorems.Banach.FiniteDimension
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph

/-!
# Comparing a Euclidean chart with logarithmic coordinates

A continuous injection of a neighbourhood in a normed vector space into a
finite-dimensional normed space gives an inequality of dimensions. Apply
this to a chart and the exponential and logarithm in the two directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology Function Module
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]

private theorem finrank_le_of_local_injections {X : Type*} [TopologicalSpace X]
    {x : E} {s : Set E} (hs : s ∈ 𝓝 x) {p : E → X} (hp : ContinuousOn p s) (hi : InjOn p s)
    {t : Set X} (ht : t ∈ 𝓝 (p x)) {q : C(t, F)} (hq : Injective q) :
    finrank ℝ E ≤ finrank ℝ F := by
  obtain ⟨r, hr, h⟩ := Metric.mem_nhds_iff.mp (inter_mem hs
    ((hp.continuousAt hs).preimage_mem_nhds ht))
  let e : OpenPartialHomeomorph E E := .univBall x r
  have he (v : E) : v ∈ e.source := by simp [e]
  have hm (v : E) : e v ∈ s ∩ p ⁻¹' t := h (by
    rw [← OpenPartialHomeomorph.univBall_target x hr]
    exact e.map_source (he v))
  let f : E → t := fun v ↦ ⟨p (e v), (hm v).2⟩
  have hf : Continuous f := (hp.comp_continuous (OpenPartialHomeomorph.continuous_univBall x r)
    (fun v ↦ (hm v).1)).subtype_mk _
  have hj : Injective f := fun u v huv ↦ e.injOn (he _) (he _)
    (hi (hm u).1 (hm v).1 (congrArg Subtype.val huv))
  exact (Banach.finiteDimensional_of_continuous_injective (q.continuous.comp hf) (hq.comp hj)).2

variable {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]

private def LocalInjections (a : A) (V : Type*) [TopologicalSpace V] : Prop :=
  (∃ (v : V) (p : V → A), p v = a ∧ ∃ s ∈ 𝓝 v, ContinuousOn p s ∧ InjOn p s) ∧
  ∃ t ∈ 𝓝 a, ∃ q : C(t, V), Injective q

private theorem LocalInjections.of_chart {V : Type*} [TopologicalSpace V] {a : A}
    (d : OpenPartialHomeomorph A V) (hd : a ∈ d.source) : LocalInjections a V := by
  refine ⟨⟨d a, d.symm, d.left_inv hd, d.target, d.open_target.mem_nhds (d.map_source hd),
    d.continuousOn_symm, d.symm.injOn⟩, d.source, d.open_source.mem_nhds hd,
    ⟨_, d.continuousOn.domRestrict⟩, ?_⟩
  exact fun u v h ↦ Subtype.ext (d.injOn u.property v.property h)

private theorem LocalInjections.prod {V W : Type*} [TopologicalSpace V] [TopologicalSpace W]
    {a : A} {b : B} (ha : LocalInjections a V) (hb : LocalInjections b W) :
    LocalInjections (a, b) (V × W) := by
  obtain ⟨⟨u, f, rfl, s, hs, hf, hi⟩, U, hU, p, hp⟩ := ha
  obtain ⟨⟨v, g, rfl, t, ht, hg, hj⟩, T, hT, q, hq⟩ := hb
  let e := Homeomorph.Set.prod U T
  exact ⟨⟨(u, v), Prod.map f g, rfl, s ×ˢ t, prod_mem_nhds hs ht, hf.prodMap hg,
    hi.prodMap hj⟩, U ×ˢ T, prod_mem_nhds hU hT,
    ⟨Prod.map p q ∘ e, (p.continuous.prodMap q.continuous).comp e.continuous⟩,
    (hp.prodMap hq).comp e.injective⟩

private theorem LocalInjections.le {a : A}
    (h : LocalInjections a E) (h' : LocalInjections a F) : finrank ℝ E ≤ finrank ℝ F := by
  obtain ⟨u, p, rfl, s, hs, hp, hi⟩ := h.1
  obtain ⟨t, ht, q, hq⟩ := h'.2
  exact finrank_le_of_local_injections hs hp hi ht hq

private theorem LocalInjections.eq [FiniteDimensional ℝ E] {a : A}
    (h : LocalInjections a E) (h' : LocalInjections a F) : finrank ℝ E = finrank ℝ F :=
  le_antisymm (h.le h') (h'.le h)

namespace MaltsevCompact.Lie

variable {G : Type} [TopologicalSpace G] [Group G] [CompactSpace G]
    {ι : Type} [Fintype ι] [DecidableEq ι] (R : Model G ι)

private theorem Model.localInjections : LocalInjections (1 : G) R.group.alg := by
  obtain ⟨P, hP0, hP⟩ := R.exponential
  obtain ⟨U, hU, L, hL, -⟩ := R.logarithm_near
  let s := {X : R.group.alg | localLog (NormedSpace.exp (X : Mat ι)) = X}
  have hs : s ∈ 𝓝 0 :=
    (continuous_subtypeVal.continuousAt (x := (0 : R.group.alg))).preimage_mem_nhds log_exp
  refine ⟨⟨0, P, hP0, s, hs, P.continuous.continuousOn, ?_⟩, U, hU, L, hL⟩
  intro X hX Y hY heq
  apply Subtype.ext
  exact hX.symm.trans ((congrArg localLog
    ((hP X).symm.trans ((congrArg R.ρ heq).trans (hP Y)))).trans hY)

/-- The dimension of a Euclidean chart at the identity of a compact matrix
group equals the dimension of its real Lie algebra. -/
public theorem Model.finrank_eq_of_chart (e : OpenPartialHomeomorph G F)
    (he : 1 ∈ e.source) : finrank ℝ R.group.alg = finrank ℝ F :=
  R.localInjections.eq (.of_chart e he)

/-- The same comparison after taking a product with a Euclidean chart. -/
public theorem Model.finrank_eq_of_prod_chart [FiniteDimensional ℝ E]
    {a : A} (d : OpenPartialHomeomorph A E) (hd : a ∈ d.source)
    (e : OpenPartialHomeomorph (A × G) F) (he : (a, 1) ∈ e.source) :
    finrank ℝ E + finrank ℝ R.group.alg = finrank ℝ F := by
  rw [← Module.finrank_prod]
  exact ((LocalInjections.of_chart d hd).prod R.localInjections).eq (.of_chart e he)

end MaltsevCompact.Lie

end TopologyByExample
