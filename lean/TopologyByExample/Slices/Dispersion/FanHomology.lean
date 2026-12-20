/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.FanLoops
import TopologyByExample.Slices.Dispersion.Nat
import all TopologyByExample.Slices.Dispersion.SineLoops
import all TopologyByExample.Slices.Dispersion.TailCover
import TopologyByExample.Theorems.LeafBundle002
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.TinyBundle041

/-!
# Homology and covering properties of the shrinking bouquet

Separate the vertical star and the countably many graphs as disjoint summands.
This leaves the singular simplices unchanged. The resulting space has trivial
first homology but infinitely many path components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Function TopologicalSpace Cardinal Convexity

namespace TopologyByExample.PilotFan

open ClosedTopologistsSineCurve CWComplexes SatW1SineCurve Refinements

/-- Different graphs lie in different path components. -/
theorem infinite_zerothHomotopy : Infinite (ZerothHomotopy Space) := by
  apply Infinite.of_injective (fun i : ℕ ↦ ZerothHomotopy.mk (axis i one))
  intro i j h
  by_contra hn
  have hj : Joined (axis i one) (axis j one) := Quotient.exact h
  have hp := (joined_iff _ _).mp (hj.map (project i).continuous)
  rw [project_axis, project_other hn] at hp
  exact one_ne_zero (α := ℝ) (hp.mpr rfl)

/-- The degree-zero homology has infinite rank. -/
theorem not_finitelyGeneratedHomologySpace : ¬ FinitelyGeneratedHomologySpace Space := by
  intro h
  have := h.fg 0
  have hfg : Module.Finite ℤ (ZerothHomotopy Space →₀ ℤ) :=
    Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℤ Space)
  have := infinite_zerothHomotopy
  exact Infinite.not_finite ((Module.finite_finsupp_self_iff.mp hfg).resolve_left
    (not_subsingleton ℤ))

private abbrev H := ↥(Ioc (0 : ℝ) 1)
private abbrev Model := Vertical ⊕ (ℕ × H)

private def glue : C(Model, Space) where
  toFun := Sum.elim sectionMap fun p ↦ axis p.1 (PilotSine.graph p.2)
  continuous_toFun := continuous_sum_dom.mpr ⟨sectionMap.continuous,
    continuous_prod_of_discrete_left.mpr fun i ↦
      (axis i).continuous.comp PilotSine.graph.continuous⟩

private theorem no_axis (i : ℕ) (t : H) :
    ¬ Joined origin (project i (axis i (PilotSine.graph t))) := by
  rw [project_axis]
  exact fun h ↦ t.property.1.ne' (((joined_iff _ _).mp h).mp rfl)

private theorem glue_injective : Injective glue := by
  rintro (v | ⟨i, t⟩) (w | ⟨j, u⟩) h
  · exact congrArg Sum.inl (Subtype.ext h)
  · change sectionMap v = axis j (PilotSine.graph u) at h
    exact (no_axis j u (by rw [← h]; exact v.property j)).elim
  · change axis i (PilotSine.graph t) = sectionMap w at h
    exact (no_axis i t (by rw [h]; exact w.property i)).elim
  · change axis i (PilotSine.graph t) = axis j (PilotSine.graph u) at h
    have he : i = j := by
      by_contra hn
      apply no_axis i t
      rw [h, project_other hn]
    subst j
    have hp := congrArg (project i) h
    rw [project_axis, project_axis] at hp
    have eq : t = u := Subtype.ext (congrArg (fun x : S ↦ x.val.1) hp)
    rw [eq]

private theorem glue_bijective_comp (n : ℕ) :
    Bijective (fun s : C(StdSimplex ℝ (Fin (n + 1)), Model) ↦ glue.comp s) := by
  refine ⟨fun _ _ h ↦ ContinuousMap.ext fun t ↦ glue_injective (ContinuousMap.congr_fun h t),
    fun σ ↦ ?_⟩
  let v₀ : StdSimplex ℝ (Fin (n + 1)) := StdSimplex.single 0
  have hj (t) : Joined (σ v₀) (σ t) := (PathConnectedSpace.joined v₀ t).map σ.continuous
  by_cases h : Joined vertex (σ v₀)
  · refine ⟨⟨fun t ↦ Sum.inl (retract (σ t)),
      continuous_inl.comp (retract.continuous.comp σ.continuous)⟩, ?_⟩
    exact ContinuousMap.ext fun t ↦ on_vertical _ (h.trans (hj t))
  obtain ⟨i, hi⟩ := exists_graph h
  have hn (t) := remains_graph hi (hj t)
  have hg (t) : (project i (σ t)).val ∈ SineCurves.graph := by
    have hp := (project i (σ t)).property
    exact mem_graph_of_pos hp ((fst_nonneg hp).lt_of_ne' fun hz ↦
      hn t ((joined_iff _ _).mpr (iff_of_true rfl hz)))
  let a (t) : H := ⟨_, (SineCurves.of_mem_graph (hg t)).1⟩
  have ha : Continuous a := (continuous_fst.comp
    (continuous_subtypeVal.comp ((project i).continuous.comp σ.continuous))).subtype_mk _
  refine ⟨⟨fun t ↦ Sum.inr (i, a t), continuous_inr.comp (continuous_const.prodMk ha)⟩, ?_⟩
  apply ContinuousMap.ext
  intro t
  have eq : PilotSine.graph (a t) = project i (σ t) :=
    Subtype.ext (Prod.ext rfl (SineCurves.of_mem_graph (hg t)).2.symm)
  exact (congrArg (axis i) eq).trans (axis_graph (hn t))

/-- The singular simplices can be computed on the separated components. -/
theorem trivialFirstHomologySpace : TrivialFirstHomologySpace Space := by
  have : ContractibleSpace H := (convex_Ioc (0 : ℝ) 1).contractibleSpace ⟨1, by norm_num⟩
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, h, _⟩ := Pilot.natSummand
  have hm : TrivialFirstHomologySpace Model := sum_trivialFirstHomology_iff.mpr
    ⟨⟨contractible_singularHomology_subsingleton ℤ le_rfl⟩,
      prod_trivialFirstHomology_iff_of_contractible_right.mpr (h.mpr trivial)⟩
  have := hm.out
  let e := singularHomologyEquivOfBijectiveComp ℤ glue glue_bijective_comp 1
  exact ⟨e.toEquiv.symm.subsingleton⟩

/-- All the axes meet at the vertex, so the bouquet is nonempty and connected. -/
instance : ConnectedSpace Space := ⟨inferInstance⟩

/-- The bouquet has the subspace topology from a metrizable countable product. -/
theorem metrizableSpace : MetrizableSpace Space := inferInstance

/-- First countability gives the convergence property. -/
theorem alphaOne : Pilot.AlphaOne Space := Pilot.alphaOne_of_firstCountable

/-- The bouquet is compact Hausdorff, hence Baire. -/
theorem baireSpace : BaireSpace Space := inferInstance

/-- Second countability gives countable π-weight. -/
theorem countablePiWeight : CountablePiWeight Space := CountablePiWeight.of_second

/-- Compactness suffices for strong paracompactness. -/
theorem stronglyParacompact : StronglyParacompactSpace Space := strong_of_paracompact

/-- Compactness suffices for subparacompactness. -/
theorem subparacompact : SubparacompactSpace Space := Pilot.subparacompact_compact

/-- A countable basis witnesses the weight bound. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  ⟨_, isBasis_countableBasis _, (le_aleph0_iff_set_countable.mpr
    (countable_countableBasis _)).trans aleph0_le_continuum⟩

/-- A closed attachment point. -/
theorem closed_vertex : IsClosed ({vertex} : Set Space) := isClosed_singleton

end TopologyByExample.PilotFan
