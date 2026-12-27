/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.DowkerTransfers
import Mathlib.Topology.Metrizable.Uniformity

/-!
# Raĭkov complete groups are Dieudonné complete

The isometry group of a complete metric space `E`, with the topology of pointwise convergence, is
a closed subspace of `(E → E) × (E → E)`, by way of `g ↦ (g, g⁻¹)`. Every Hausdorff topological
group embeds in such a group: let it act by right translations on the space of its bounded left
uniformly continuous real functions. So a Raĭkov complete group has a complete compatible
uniformity. These facts are classical.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Uniformity BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Resolved.IsometryGroup

/-- Every entourage belongs to a coarser pseudometrizable uniformity. -/
theorem exists_pseudoMetric {X : Type*} [u : UniformSpace X] {U : SetRel X X} (hU : U ∈ 𝓤 X) :
    ∃ I : PseudoMetricSpace X, u ≤ I.toUniformSpace ∧ U ∈ @uniformity X I.toUniformSpace := by
  have h1 (V : {V : SetRel X X // V ∈ 𝓤 X}) :
      ∃ W : {V : SetRel X X // V ∈ 𝓤 X}, W.val.IsSymm ∧ SetRel.comp W.val W.val ⊆ V.val := by
    obtain ⟨W, hW, hs, hc⟩ := comp_symm_mem_uniformity_sets V.property
    exact ⟨⟨W, hW⟩, hs, hc⟩
  choose next hs hc using h1
  let V : ℕ → {V : SetRel X X // V ∈ 𝓤 X} := fun n ↦ next^[n] ⟨U, hU⟩
  have hV (n) : V (n + 1) = next (V n) := Function.iterate_succ_apply' _ _ _
  let l : Filter (X × X) := ⨅ n, 𝓟 (V n).val
  have hl (n) : (V n).val ∈ l := mem_iInf_of_mem n (mem_principal_self _)
  have hle : 𝓤 X ≤ l := le_iInf fun n ↦ le_principal_iff.2 (V n).property
  let v : UniformSpace X := .ofCore
    { uniformity := l
      refl := refl_le_uniformity.trans hle
      symm := tendsto_iInf.2 fun n ↦ tendsto_principal.2 <| by
        filter_upwards [hl (n + 1)] with p hp
        have h2 : (V (n + 1)).val.IsSymm := by rw [hV]; exact hs _
        have h3 : (p.2, p.1) ∈ (V (n + 1)).val := h2.symm _ _ hp
        rw [hV] at h3
        refine hc _ ⟨p.1, ?_, refl_mem_uniformity (next (V n)).property⟩
        exact h3
      comp := le_iInf fun n ↦ le_principal_iff.2 <| by
        refine mem_of_superset (mem_lift' (hl (n + 1))) ?_
        rw [hV]
        exact hc _ }
  have hv : 𝓤[v] = l := rfl
  have : (𝓤[v]).IsCountablyGenerated := by rw [hv]; infer_instance
  obtain ⟨I, hI⟩ := @UniformSpace.metrizable_uniformity X v this
  refine ⟨I, ?_, ?_⟩
  · rw [hI]
    exact hle
  · rw [hI]
    exact hl 0

section Isometry

variable {E : Type*} [MetricSpace E]

/-- An isometry together with its inverse. -/
@[expose] def pair (g : E ≃ᵢ E) : (E → E) × (E → E) := (g, g.symm)

/-- The topology of pointwise convergence on the isometry group. -/
@[implicit_reducible, expose] def pointwise : TopologicalSpace (E ≃ᵢ E) :=
  .induced pair inferInstance

attribute [local instance] pointwise

theorem isClosedEmbedding_pair : IsClosedEmbedding (pair (E := E)) := by
  refine ⟨⟨⟨rfl⟩, fun g h hgh ↦ IsometryEquiv.ext fun x ↦ congrFun (congrArg Prod.fst hgh) x⟩, ?_⟩
  have h1 : range (pair (E := E)) =
      {p : (E → E) × (E → E) | ∀ x y, dist (p.1 x) y = dist x (p.2 y)} := by
    ext p
    constructor
    · rintro ⟨g, rfl⟩ x y
      change dist (g x) y = dist x (g.symm y)
      rw [← g.dist_eq x, g.apply_symm_apply]
    · intro hp
      have h2 (x) : p.2 (p.1 x) = x := (dist_eq_zero.1 ((hp x _).symm.trans (dist_self _))).symm
      have h3 (y) : p.1 (p.2 y) = y := dist_eq_zero.1 ((hp _ y).trans (dist_self _))
      exact ⟨IsometryEquiv.mk ⟨p.1, p.2, h2, h3⟩ (.of_dist_eq fun x y ↦ by
        change dist (p.1 x) (p.1 y) = _
        rw [hp, h2]), rfl⟩
  rw [h1]
  simp only [ofPred_forall]
  exact isClosed_iInter fun x ↦ isClosed_iInter fun y ↦
    isClosed_eq (by fun_prop) (by fun_prop)

theorem continuous_eval (x : E) : Continuous fun g : E ≃ᵢ E ↦ g x :=
  (continuous_apply x).comp (continuous_fst.comp isClosedEmbedding_pair.continuous)

theorem continuous_eval_symm (x : E) : Continuous fun g : E ≃ᵢ E ↦ g.symm x :=
  (continuous_apply x).comp (continuous_snd.comp isClosedEmbedding_pair.continuous)

theorem continuous_comp_eval {T : Type*} [TopologicalSpace T] {a : T → E ≃ᵢ E} {b : T → E}
    (ha : ∀ x, Continuous fun t ↦ a t x) (hb : Continuous b) : Continuous fun t ↦ a t (b t) := by
  refine continuous_iff_continuousAt.2 fun t ↦ ?_
  refine tendsto_iff_dist_tendsto_zero.2 ?_
  have h1 : Tendsto (fun s ↦ dist (b s) (b t) + dist (a s (b t)) (a t (b t))) (𝓝 t) (𝓝 0) := by
    have h2 := (tendsto_iff_dist_tendsto_zero.1 (hb.tendsto t)).add
      (tendsto_iff_dist_tendsto_zero.1 ((ha (b t)).tendsto t))
    rwa [add_zero] at h2
  refine squeeze_zero (fun _ ↦ dist_nonneg) (fun s ↦ ?_) h1
  calc dist (a s (b s)) (a t (b t)) ≤ dist (a s (b s)) (a s (b t)) + _ := dist_triangle _ _ _
    _ = _ := by rw [(a s).dist_eq]

theorem isTopologicalGroup : IsTopologicalGroup (E ≃ᵢ E) where
  continuous_mul := isClosedEmbedding_pair.isInducing.continuous_iff.2 <| by
    refine .prodMk (continuous_pi fun x ↦ ?_) (continuous_pi fun x ↦ ?_)
    · exact continuous_comp_eval (a := fun p : (E ≃ᵢ E) × (E ≃ᵢ E) ↦ p.1) (b := fun p ↦ p.2 x)
        (fun y ↦ (continuous_eval y).comp continuous_fst)
        ((continuous_eval x).comp continuous_snd)
    · exact continuous_comp_eval (a := fun p : (E ≃ᵢ E) × (E ≃ᵢ E) ↦ p.2.symm)
        (b := fun p ↦ p.1.symm x) (fun y ↦ (continuous_eval_symm y).comp continuous_snd)
        ((continuous_eval_symm x).comp continuous_fst)
  continuous_inv := isClosedEmbedding_pair.isInducing.continuous_iff.2 <|
    .prodMk (continuous_pi continuous_eval_symm) (continuous_pi continuous_eval)

theorem t2Space : T2Space (E ≃ᵢ E) := isClosedEmbedding_pair.isEmbedding.t2Space

theorem dieudonneComplete [CompleteSpace E] : DieudonneCompleteSpace (E ≃ᵢ E) :=
  have : DieudonneCompleteSpace ((E → E) × (E → E)) := ⟨_, rfl, inferInstance⟩
  .of_closedEmbedding isClosedEmbedding_pair

end Isometry

section Translation

variable (R : Type*) [Group R] [TopologicalSpace R] [IsTopologicalGroup R]

/-- Bounded left uniformly continuous functions. -/
@[expose] def luc : Set (R →ᵇ ℝ) :=
  {f | ∀ ε > 0, ∀ᶠ u in 𝓝 (1 : R), ∀ x, dist (f (x * u)) (f x) ≤ ε}

omit [IsTopologicalGroup R] in
theorem isClosed_luc : IsClosed (luc R) := by
  refine isClosed_of_closure_subset fun f hf ε hε ↦ ?_
  obtain ⟨g, hg, hfg⟩ := Metric.mem_closure_iff.1 hf (ε / 3) (by positivity)
  filter_upwards [hg (ε / 3) (by positivity)] with u hu x
  have h1 := dist_coe_le_dist (f := f) (g := g) (x * u)
  have h2 := dist_coe_le_dist (f := f) (g := g) x
  have h3 := dist_triangle4 (f (x * u)) (g (x * u)) (g x) (f x)
  rw [dist_comm (g x)] at h3
  linarith [hu x]

variable {R}

/-- Right translation of a function. -/
@[expose] def translate (g : R) (f : luc R) : luc R :=
  ⟨f.val.compContinuous ⟨fun x ↦ x * g, by fun_prop⟩, fun ε hε ↦ by
    have h1 : Tendsto (fun u : R ↦ g⁻¹ * u * g) (𝓝 1) (𝓝 1) := by
      have : Continuous fun u : R ↦ g⁻¹ * u * g := by fun_prop
      simpa using this.tendsto 1
    filter_upwards [h1.eventually (f.property ε hε)] with u hu x
    have h2 := hu (x * g)
    rwa [show x * g * (g⁻¹ * u * g) = x * u * g by group] at h2⟩

theorem translate_apply (g : R) (f : luc R) (x : R) : (translate g f).val x = f.val (x * g) := rfl

theorem dist_translate_le (g : R) (f f' : luc R) :
    dist (translate g f) (translate g f') ≤ dist f f' :=
  (dist_le dist_nonneg).2 fun x ↦ dist_coe_le_dist (f := f.val) (g := f'.val) (x * g)

theorem translate_translate (g h : R) (f : luc R) :
    translate g (translate h f) = translate (g * h) f := by
  refine Subtype.ext (BoundedContinuousFunction.ext fun x ↦ ?_)
  simp only [translate_apply, mul_assoc]

theorem translate_one (f : luc R) : translate 1 f = f := by
  refine Subtype.ext (BoundedContinuousFunction.ext fun x ↦ ?_)
  simp only [translate_apply, mul_one]

/-- A group acts by isometries on its bounded left uniformly continuous functions. -/
@[expose] def hom : R →* (luc R ≃ᵢ luc R) where
  toFun g := IsometryEquiv.mk ⟨translate g, translate g⁻¹,
      fun f ↦ by rw [translate_translate, inv_mul_cancel, translate_one],
      fun f ↦ by rw [translate_translate, mul_inv_cancel, translate_one]⟩
    (.of_dist_eq fun f f' ↦ (dist_translate_le g f f').antisymm <| by
      have h1 := dist_translate_le g⁻¹ (translate g f) (translate g f')
      rwa [translate_translate, translate_translate, inv_mul_cancel, translate_one,
        translate_one] at h1)
  map_one' := IsometryEquiv.ext translate_one
  map_mul' g h := IsometryEquiv.ext fun f ↦ (translate_translate g h f).symm

theorem hom_apply (g : R) (f : luc R) : hom g f = translate g f := rfl

theorem continuous_translate (f : luc R) : Continuous fun g ↦ translate g f := by
  refine continuous_iff_continuousAt.2 fun g ↦ Metric.tendsto_nhds.2 fun ε hε ↦ ?_
  have h1 : Tendsto (fun h : R ↦ g⁻¹ * h) (𝓝 g) (𝓝 1) := by
    have : Continuous fun h : R ↦ g⁻¹ * h := by fun_prop
    simpa using this.tendsto g
  filter_upwards [h1.eventually (f.property (ε / 2) (by positivity))] with h hh
  refine lt_of_le_of_lt ((dist_le (by positivity)).2 fun x ↦ ?_) (half_lt_self hε)
  have h2 := hh (x * g)
  rwa [show x * g * (g⁻¹ * h) = x * h by group] at h2

/-- Bounded left uniformly continuous functions separate points from closed sets. -/
theorem exists_luc {U : Set R} (hU : U ∈ 𝓝 1) : ∃ f : luc R, f.val 1 = 0 ∧
    ∀ x, f.val x < 1 → x ∈ U := by
  let _ : UniformSpace R := IsTopologicalGroup.leftUniformSpace R
  have hu : 𝓤 R = comap (fun p : R × R ↦ p.1⁻¹ * p.2) (𝓝 1) := rfl
  have h1 : {p : R × R | p.1⁻¹ * p.2 ∈ U} ∈ 𝓤 R := by
    rw [hu]
    exact preimage_mem_comap hU
  obtain ⟨I, hle, hI⟩ := exists_pseudoMetric h1
  obtain ⟨δ, hδ, hs⟩ := (@Metric.mem_uniformity_dist R I _).1 hI
  let φ : R → ℝ := fun x ↦ min (I.dist 1 x / δ) 1
  have hd (x y : R) : dist (φ x) (φ y) ≤ I.dist x y / δ := by
    refine (abs_min_sub_min_le_max _ _ _ _).trans ?_
    rw [sub_self, abs_zero, ← sub_div, abs_div, abs_of_pos hδ]
    refine max_le (div_le_div_of_nonneg_right ?_ hδ.le) (div_nonneg (@dist_nonneg R I x y) hδ.le)
    have := @abs_dist_sub_le R I x y 1
    rwa [@dist_comm R I x 1, @dist_comm R I y 1] at this
  have key (ε : ℝ) (hε : 0 < ε) : ∀ᶠ u in 𝓝 (1 : R), ∀ x, dist (φ (x * u)) (φ x) ≤ ε := by
    have h2 : {p : R × R | I.dist p.1 p.2 < ε * δ} ∈ 𝓤 R :=
      hle ((@Metric.mem_uniformity_dist R I _).2 ⟨ε * δ, by positivity, fun _ _ h ↦ h⟩)
    rw [hu] at h2
    obtain ⟨T, hT, hTs⟩ := mem_comap.1 h2
    filter_upwards [hT] with u hu x
    have h3 : (x, x * u) ∈ {p : R × R | I.dist p.1 p.2 < ε * δ} :=
      hTs (by simpa using hu)
    rw [dist_comm]
    exact (hd _ _).trans ((div_le_iff₀ hδ).2 (le_of_lt h3))
  have hc : Continuous φ := by
    refine continuous_iff_continuousAt.2 fun x ↦ Metric.tendsto_nhds.2 fun ε hε ↦ ?_
    have h1 : Tendsto (fun h : R ↦ x⁻¹ * h) (𝓝 x) (𝓝 1) := by
      have : Continuous fun h : R ↦ x⁻¹ * h := by fun_prop
      simpa using this.tendsto x
    filter_upwards [h1.eventually (key (ε / 2) (by positivity))] with y hy
    have h2 := hy x
    rw [mul_inv_cancel_left] at h2
    linarith
  have h0 (x) : 0 ≤ φ x := le_min (div_nonneg (@dist_nonneg R I 1 x) hδ.le) zero_le_one
  refine ⟨⟨.ofNormedAddCommGroup φ hc 1 fun x ↦ ?_, key⟩, ?_, fun x hx ↦ ?_⟩
  · rw [Real.norm_of_nonneg (h0 x)]
    exact min_le_right _ _
  · change min (I.dist 1 1 / δ) 1 = 0
    rw [@dist_self R I, zero_div]
    exact min_eq_left zero_le_one
  · have h2 : I.dist 1 x < δ := by
      have h3 : φ x < 1 := hx
      rcases min_lt_iff.1 h3 with h4 | h4
      · exact (div_lt_one hδ).1 h4
      · exact absurd h4 (lt_irrefl _)
    have h3 := hs h2
    simpa using h3

attribute [local instance] pointwise

theorem isEmbedding_hom [T2Space R] : IsEmbedding (hom (R := R)) := by
  have hc : Continuous (hom (R := R)) := isClosedEmbedding_pair.isInducing.continuous_iff.2 <|
    .prodMk (continuous_pi continuous_translate)
      (continuous_pi fun f ↦ (continuous_translate f).comp continuous_inv)
  have hi : IsInducing (hom (R := R)) := by
    refine isInducing_iff_nhds.2 fun g ↦ (hc.tendsto g).le_comap.antisymm fun W hW ↦ ?_
    have h1 : (fun h ↦ g * h) ⁻¹' W ∈ 𝓝 (1 : R) :=
      (continuous_const_mul g).continuousAt (by rwa [mul_one])
    obtain ⟨f, hf, hfs⟩ := exists_luc h1
    refine mem_comap.2 ⟨{T | dist (T f) (hom g f) < 1},
      (isOpen_lt ((continuous_eval f).dist continuous_const) continuous_const).mem_nhds ?_, ?_⟩
    · change dist (hom g f) (hom g f) < 1
      rw [dist_self]
      exact one_pos
    · intro h hh
      have h2 : dist (translate h f) (translate g f) < 1 := hh
      have h3 := (dist_coe_le_dist (f := (translate h f).val) (g := (translate g f).val)
        g⁻¹).trans_lt h2
      rw [translate_apply, translate_apply, inv_mul_cancel, hf, dist_zero_right] at h3
      have h4 := hfs _ ((le_abs_self _).trans_lt h3)
      simpa using h4
  exact hi.isEmbedding

end Translation

/-- A Raĭkov complete group has a compatible complete uniformity. -/
theorem dieudonneComplete_of_raikov {R : Type*} [Group R] [TopologicalSpace R]
    (h : RaikovCompleteGroup R) : DieudonneCompleteSpace R := by
  obtain ⟨h1, h2, h3⟩ := h
  let _ : TopologicalSpace (luc R ≃ᵢ luc R) := pointwise
  have : CompleteSpace (luc R) := (isClosed_luc R).completeSpace_coe
  have := dieudonneComplete (E := luc R)
  have h4 := h3 _ hom isTopologicalGroup t2Space isEmbedding_hom
  exact .of_closedEmbedding ⟨isEmbedding_hom, h4⟩

end TopologyByExample.OpenProblems.Resolved.IsometryGroup
