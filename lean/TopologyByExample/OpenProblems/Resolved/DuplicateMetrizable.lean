/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Spaces.BetaNatClusterClosure
import TopologyByExample.Theorems.DuplicateCovering

/-!
# Joint metrizability on compacta and the double function space

There is an uncountable countably compact subspace `Z` of `βℕ` all of whose compact subsets are
finite. The Alexandroff duplicate `X` of `Z` has the same property, so the discrete topology on `X`
witnesses that `X` is jointly metrizable on compacta. For `z ∈ Z` evaluate a function at the
isolated copy of `z` and subtract its value at the other copy. By countable compactness these
evaluations converge to zero in `C_p(C_p(X))` along the cofinite filter on `Z`. Together with zero
they form a compact set which is the one-point compactification of an uncountable discrete space,
and which is therefore not metrizable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DuplicateMetrizable

/-- The uncountable countably compact space with finite compact subsets. -/
abbrev Z : Type := BetaNatClusterClosure.Space

/-- Its Alexandroff duplicate. -/
abbrev X : Type := AlexandroffDuplicate Z

open AlexandroffDuplicate

private theorem uncountable_Z : ¬ (univ : Set Z).Countable := by
  rw [← le_aleph0_iff_set_countable, mk_univ, BetaNatClusterClosure.mk_space, not_le]
  exact aleph0_lt_continuum

private theorem t35 : T35Space X := by
  have : CompletelyRegularSpace X := completelyRegularSpace_iff.mpr inferInstance
  exact { }

private theorem jcm : QagtPartQ3.IsJCMSpace X := by
  have h : AnticompactSpace X :=
    AlexandroffDuplicate.anticompactSpace_iff.mpr BetaNatClusterClosure.anticompactSpace
  refine ⟨⊥, ?_, fun K hK ↦ ⟨?_, ?_⟩⟩
  · let : TopologicalSpace X := ⊥
    have : DiscreteTopology X := ⟨rfl⟩
    infer_instance
  · have : Finite K := (h.finite_of_isCompact K hK).to_subtype
    exact @continuous_of_discreteTopology K _ _ X ⊥ _
  · rw [continuous_iff_le_induced]
    exact induced_mono bot_le

/-- The difference of the values at the two copies of a point. -/
private noncomputable def ev (z : Z) : CpSpace (CpSpace X) :=
  ⟨fun f ↦ f.val (outer z) - f.val (inner z), ((continuous_apply _).comp continuous_subtypeVal).sub
    ((continuous_apply _).comp continuous_subtypeVal)⟩

/-- The zero function on the function space. -/
private noncomputable def zero : CpSpace (CpSpace X) := ⟨fun _ ↦ 0, continuous_const⟩

private theorem ev_ne (z : Z) : ev z ≠ zero := by
  classical
  intro h
  have hc : Continuous (({outer z} : Set X).indicator (1 : X → ℝ)) :=
    (isClopen_singleton_outer z).continuous_indicator continuous_one
  have := congrFun (congrArg Subtype.val h) ⟨_, hc⟩
  simp [ev, zero] at this

private theorem tendsto_ev : Tendsto ev cofinite (𝓝 zero) := by
  refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun f ↦ ?_)
  rw [Metric.tendsto_nhds]
  intro ε hε
  rw [eventually_cofinite]
  by_contra hinf
  have := BetaNatClusterClosure.countablyCompactSpace
  obtain ⟨z, -, hz⟩ := (CountablyCompactSpace.isCountablyCompact_univ
    (E := Z)).exists_accPt_of_infinite (subset_univ _) hinf
  have h1 : f.val ⁻¹' Metric.ball (f.val (inner z)) (ε / 2) ∈ 𝓝 (inner z) :=
    f.property.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (half_pos hε))
  obtain ⟨W, hW, hWs⟩ := mem_nhds_inner_iff.mp h1
  obtain ⟨y, ⟨hyW, hy⟩, hyz⟩ := accPt_iff_nhds.mp hz W hW
  have h2 := hWs (outer y) hyW (by simpa using hyz)
  have h3 := hWs (inner y) hyW (by simp)
  refine hy ?_
  rw [mem_preimage, Metric.mem_ball, Real.dist_eq, abs_lt] at h2 h3
  change dist (f.val (outer y) - f.val (inner y)) 0 < ε
  rw [Real.dist_eq, sub_zero, abs_lt]
  constructor <;> linarith [h2.1, h2.2, h3.1, h3.2]

/-- In a metrizable space, no uncountable family of points different from `y` converges to `y` along
the cofinite filter. -/
private theorem no_metric {Y : Type} [TopologicalSpace Y] [MetrizableSpace Y] {e : Z → Y} {y : Y}
    (hne : ∀ z, e z ≠ y) (he : Tendsto e cofinite (𝓝 y)) : False := by
  have h4 := he.countable_compl_preimage_ker
  rw [ker_nhds] at h4
  exact uncountable_Z (h4.mono fun z _ ↦ hne z)

/-- A convergent family together with its limit, as a family in a subspace. -/
private theorem tendsto_sub {Y : Type} [TopologicalSpace Y] {e : Z → Y} {y : Y}
    (he : Tendsto e cofinite (𝓝 y)) :
    Tendsto (fun z ↦ (⟨e z, Or.inr ⟨z, rfl⟩⟩ : (insert y (range e) : Set Y))) cofinite
      (𝓝 ⟨y, Or.inl rfl⟩) := tendsto_subtype_rng.mpr he

private theorem not_jcm : ¬ QagtPartQ3.IsJCMSpace (CpSpace (CpSpace X)) := by
  have hK := tendsto_ev.isCompact_insert_range_of_cofinite
  have hs := tendsto_sub tendsto_ev
  intro ⟨m, hm, h⟩
  exact @no_metric _ m hm _ _ ev_ne ((@Continuous.tendsto _ _ (@instTopologicalSpaceSubtype _ _
    (instTopologicalSpaceCpSpace (CpSpace X))) m _ (h _ hK).1 _).comp hs)

/-- TBE-OP-3163: there is a Tychonoff space which is jointly metrizable on compacta and whose
double function space is not. -/
public theorem op3163 : ¬ QagtPartQ3.TkachukJcmImpliesCpCpJcm :=
  fun h ↦ not_jcm (h X t35 jcm)

end TopologyByExample.OpenProblems.Resolved.DuplicateMetrizable
