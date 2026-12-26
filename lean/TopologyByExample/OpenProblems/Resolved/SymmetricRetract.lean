/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SymmetricCircle
public import TopologyByExample.Theorems.SparseTwin017
import Mathlib.Topology.TietzeExtension
import Mathlib.Analysis.Complex.Tietze
import Mathlib.Tactic

/-!
# Circles in rim-finite spaces are retracts

Let `Y` be a compact Hausdorff space in which every point has arbitrarily small open neighbourhoods
with finite boundary. Then each simple closed curve in `Y` is a retract of `Y`
(`exists_retraction`). So if some symmetric product of `Y` is contractible, then `Y` contains no
simple closed curve (`noSimpleClosedCurve`), as the symmetric products of the circle are not
contractible.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {Y : Type} [TopologicalSpace Y]

/-- Every point has arbitrarily small open neighbourhoods with finite boundary. -/
@[expose] public def RimFinite (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ (y : Y) (U : Set Y), U ∈ 𝓝 y → ∃ V ⊆ U, IsOpen V ∧ y ∈ V ∧ (frontier V).Finite

/-- Spaces with nets are rim-finite. -/
public theorem HasNets.rimFinite {Y : Type} [MetricSpace Y] (hY : HasNets Y) : RimFinite Y := by
  intro y U hU
  obtain ⟨ε, hε, h1⟩ := Metric.mem_nhds_iff.1 hU
  obtain ⟨Q, 𝒱, h, hQ⟩ := hY ε hε {y} (finite_singleton y)
  obtain ⟨V, hV, hyV⟩ := h.cover y (disjoint_singleton_right.1 hQ)
  refine ⟨V, fun z hz ↦ h1 (h.small V hV z hz y hyV), h.isOpen V hV, hyV, h.finite.subset ?_⟩
  intro z hz
  by_contra hzQ
  obtain ⟨V', hV', hzV'⟩ := h.cover z hzQ
  obtain ⟨x, hx, hxV⟩ := mem_closure_iff.1 hz.1 V' (h.isOpen V' hV') hzV'
  rw [h.disjoint V' hV' V hV x hx hxV, ← (h.isOpen V hV).interior_eq] at hzV'
  exact hz.2 hzV'

/-- The radial projection to the circle. -/
noncomputable def radial (z : ℂ) : Circle := Circle.exp z.arg

theorem radial_coe (z : Circle) : radial z = z := Circle.exp_arg z

theorem continuousOn_radial : ContinuousOn radial {0}ᶜ := by
  have h1 : ContinuousOn (fun z : ℂ ↦ z / ‖z‖) {0}ᶜ :=
    continuousOn_id.div (Complex.continuous_ofReal.comp continuous_norm).continuousOn
      fun z hz ↦ Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 hz)
  refine (IsInducing.continuousOn_iff (f := radial) (g := fun z : Circle ↦ (z : ℂ))
    .subtypeVal).2 (h1.congr fun z hz ↦ by
  have h2 : (‖z‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 hz)
  rw [eq_div_iff h2, mul_comm]
  exact Complex.norm_mul_exp_arg_mul_I z)

theorem exists_finite_frontier (hY : RimFinite Y) {K U : Set Y}
    (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ W ⊆ U, IsOpen W ∧ K ⊆ W ∧ (frontier W).Finite := by
  choose V hVU hVo hyV hV using fun y : K ↦ hY y U (hU.mem_nhds (hKU y.property))
  obtain ⟨T, hT⟩ := hK.elim_finite_subcover V hVo fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, hyV _⟩
  have ho : IsOpen (⋃ y ∈ T, V y) := isOpen_iUnion fun y ↦ isOpen_iUnion fun _ ↦ hVo y
  refine ⟨⋃ y ∈ T, V y, iUnion₂_subset fun y _ ↦ hVU y, ho, hT, ?_⟩
  refine (T.finite_toSet.biUnion fun y _ ↦ hV y).subset fun z hz ↦ ?_
  rw [frontier, ho.interior_eq, T.closure_biUnion] at hz
  obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.1 hz.1
  refine mem_iUnion₂.2 ⟨y, hy, hzy, fun h ↦ hz.2 (mem_iUnion₂.2 ⟨y, hy, ?_⟩)⟩
  rwa [(hVo y).interior_eq] at h

/-- A circle in a compact rim-finite space is a retract. -/
public theorem exists_retraction [CompactSpace Y] [T2Space Y] (hY : RimFinite Y) {e : Circle → Y}
    (he : Continuous e) (hi : Function.Injective e) :
    ∃ r : Y → Circle, Continuous r ∧ ∀ z, r (e z) = z := by
  classical
  have he' : IsClosedEmbedding e := he.isClosedEmbedding hi
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension' he'
    (⟨fun z ↦ (z : ℂ), continuous_subtypeVal⟩ : C(Circle, ℂ))
  have hg' : ∀ z, g (e z) = z := fun z ↦ congrFun hg z
  have hU : IsOpen {y | g y ≠ 0} := isOpen_ne_fun g.continuous continuous_const
  obtain ⟨U', hU'o, hSU', hU'⟩ := normal_exists_closure_subset he'.isClosed_range hU
    (by rintro _ ⟨z, rfl⟩; rw [mem_ofPred_eq, hg']; exact Circle.coe_ne_zero z)
  obtain ⟨W, hWU', hWo, hSW, hW⟩ := exists_finite_frontier hY he'.isClosed_range.isCompact hU'o hSU'
  have hWg : ∀ y ∈ closure W, g y ≠ 0 := fun y hy ↦ hU' (closure_mono hWU' hy)
  have : Finite (frontier W) := hW.to_subtype
  obtain ⟨θ, hθ⟩ := ContinuousMap.exists_restrict_eq isClosed_frontier
    (⟨fun y ↦ (g y).arg, continuous_of_discreteTopology⟩ : C(frontier W, ℝ))
  have hθ' : ∀ y ∈ frontier W, θ y = (g y).arg := fun y hy ↦ DFunLike.congr_fun hθ ⟨y, hy⟩
  refine ⟨W.piecewise (fun y ↦ radial (g y)) fun y ↦ Circle.exp (θ y),
    continuous_piecewise (fun y hy ↦ ?_) ?_ ?_, fun z ↦ ?_⟩
  · rw [hθ' y hy, radial]
  · exact continuousOn_radial.comp g.continuous.continuousOn hWg
  · exact (Circle.exp.continuous.comp θ.continuous).continuousOn
  · rw [piecewise_eq_of_mem _ _ _ (hSW (mem_range_self z)), hg', radial_coe]

/-- A compact rim-finite space with a contractible symmetric product contains no simple closed
curve. -/
public theorem noSimpleClosedCurve [CompactSpace Y] [T2Space Y] (hY : RimFinite Y) {n : ℕ}
    [NeZero n] [ContractibleSpace (SymmetricProductSpace Y n)] : NoSimpleClosedCurve Y := by
  intro e hi
  obtain ⟨r, hr, hre⟩ := exists_retraction hY e.continuous hi
  refine not_contractibleSpace_circle (n := n) ?_
  rw [contractible_iff_id_nullhomotopic]
  let R : C(SymmetricProductSpace Y n, SymmetricProductSpace Circle n) :=
    ⟨_, continuous_map hr⟩
  let S : C(SymmetricProductSpace Circle n, SymmetricProductSpace Y n) :=
    ⟨_, continuous_map e.continuous⟩
  have h1 : (ContinuousMap.id (SymmetricProductSpace Y n)).Nullhomotopic :=
    id_nullhomotopic _
  convert (h1.comp_left S).comp_right R using 1
  ext1 A
  refine pts_injective ?_
  change _ = r '' (e '' pts A)
  rw [image_image]
  simp [hre]

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
