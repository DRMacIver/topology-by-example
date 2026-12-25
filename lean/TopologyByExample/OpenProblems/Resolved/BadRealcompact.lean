/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Resolved.BernsteinLimits
import TopologyByExample.OpenProblems.Resolved.DispersionCone
import TopologyByExample.Spaces.SorgenfreyPlane
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FreeTopologicalGroupValues
import TopologyByExample.Spaces.RealExtensions

/-!
# Realcompact spaces that are not countably metacompact

The basic example consists of an uncountable set of isolated points and limits of sequences along
an ultrafilter. It is extremally disconnected and its topology is finer than that of a subset of
the real line; all of its compact sets are finite. Several spaces contain a closed copy of it:

* the free abelian topological group over it, which has a coarser metrizable topology because
  the sets of points to the left of rational numbers are open and closed;
* the metric cone over it, which has the fixed-point property;
* a union of copies of a connected space with a dispersion point, joined at that point.

The last construction, applied to the Sorgenfrey plane, gives a space that is not normal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LimitPoints

open FrontierMined RealData

/-! ### The basic space -/

/-- There is an extremally disconnected submetrizable space that is not countably metacompact. -/
public theorem op10795 : Curated100Frontier10795 := by
  obtain ⟨D, J, ⟨R⟩⟩ := exists_realData
  exact ⟨R.X, inferInstance, inferInstance, inferInstance, R.not_countablyMetacompact⟩

/-- There is an extremally disconnected realcompact space that is not countably metacompact. -/
public theorem op10794 : Curated100Frontier10794 := by
  obtain ⟨D, J, ⟨R⟩⟩ := exists_realData
  exact ⟨R.X, inferInstance, inferInstance, inferInstance, R.not_countablyMetacompact⟩

/-- There is an anticompact realcompact space that is not countably metacompact. -/
public theorem op10280 : Curated100Frontier10280 := by
  obtain ⟨D, J, ⟨R⟩⟩ := exists_realData
  exact ⟨R.X, inferInstance, Space.anticompactSpace R.sparse, inferInstance,
    R.not_countablyMetacompact⟩

/-- There is a realcompact, sequentially discrete space that is not countably metacompact. -/
public theorem op10045 : Curated100Frontier10045 := by
  obtain ⟨D, J, ⟨R⟩⟩ := exists_realData
  exact ⟨R.X, inferInstance, inferInstance, Space.sequentiallyDiscreteSpace R.sparse,
    R.not_countablyMetacompact⟩

/-- There is a realcompact space with the fixed-point property that is not countably
metacompact. -/
public theorem op8295 : Curated100Frontier8295 := by
  obtain ⟨D, J, ⟨R⟩⟩ := exists_realData
  exact ⟨HedgehogCone R.X, inferInstance, HedgehogCone.fixedPointProperty,
    HedgehogCone.realcompactSpace,
    HedgehogCone.not_countablyMetacompactSpace R.not_countablyMetacompact⟩

/-! ### Topological groups -/

private theorem not_countablyMetacompact_group {D J : Type} (R : RealData D J) :
    ¬ CountablyMetacompactSpace (FreeAbelianTopGroup R.X) := fun _ ↦
  R.not_countablyMetacompact FreeAbelianTopGroup.isClosedEmbedding_ι.countablyMetacompactSpace

/-- There is a topological group of cardinality `𝔠` that is not countably metacompact. -/
public theorem op10264 : Curated100Frontier10264 := by
  obtain ⟨D, J, ⟨R⟩⟩ := exists_realData
  have : Nonempty R.X := mk_ne_zero_iff.mp (R.mk_eq ▸ continuum_ne_zero)
  refine ⟨FreeAbelianTopGroup R.X, inferInstance, ⟨⟨inferInstance, inferInstance⟩⟩, ?_,
    not_countablyMetacompact_group R⟩
  rw [FreeAbelianTopGroup.mk_eq, R.mk_eq, max_eq_left aleph0_le_continuum]

/-- The number of generators to the left of `q`, counted with multiplicity. -/
private def countLeft {D J : Type} (R : RealData D J) (q : ℚ) :
    FreeAbelianTopGroup R.X →* Multiplicative ℤ :=
  open Classical in
  FreeAbelianTopGroup.lift fun x ↦ Multiplicative.ofAdd (if R.toReal x < q then 1 else 0)

private theorem continuous_countLeft {D J : Type} (R : RealData D J) (q : ℚ) :
    Continuous (countLeft R q) := by
  classical
  refine FreeAbelianTopGroup.continuous_lift (continuous_ofAdd.comp ?_)
  refine Continuous.if (fun x hx ↦ ?_) continuous_const continuous_const
  rw [(R.isClopen_lt q).frontier_eq] at hx
  exact hx.elim

private theorem countLeft_apply {D J : Type} (R : RealData D J) (q : ℚ)
    (g : FreeAbelianTopGroup R.X) : Multiplicative.toAdd (countLeft R q g) =
      (FreeAbelianTopGroup.toFinsupp g).toAdd.sum fun x n ↦
        open Classical in n • (if R.toReal x < q then (1 : ℤ) else 0) := rfl

private theorem countLeft_injective {D J : Type} (R : RealData D J) :
    Function.Injective fun g q ↦ countLeft R q g := by
  classical
  intro g h hgh
  have h1 (q : ℚ) : countLeft R q (g * h⁻¹) = 1 := by
    rw [map_mul, map_inv, show countLeft R q g = countLeft R q h from congrFun hgh q,
      mul_inv_cancel]
  let u : R.X →₀ ℤ := (FreeAbelianTopGroup.toFinsupp (g * h⁻¹)).toAdd
  by_contra hne
  have hu : u ≠ 0 := fun h0 ↦ hne (mul_inv_eq_one.mp
    ((map_eq_one_iff _ FreeAbelianTopGroup.toFinsupp.injective).mp
      (Multiplicative.toAdd.injective h0)))
  obtain ⟨x, hx, hmin⟩ := u.support.exists_min_image R.toReal (Finsupp.support_nonempty_iff.mpr hu)
  let T : Set ℝ := R.toReal '' (u.support.erase x : Finset R.X)
  have hT : Tᶜ ∈ 𝓝 (R.toReal x) := by
    refine ((Finset.finite_toSet _).image _).isClosed.isOpen_compl.mem_nhds ?_
    rintro ⟨y, hy, hyx⟩
    exact (Finset.mem_erase.mp hy).1 (R.toReal_injective hyx)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hT
  obtain ⟨q, hxq, hq⟩ := exists_rat_btwn (lt_add_of_pos_right (R.toReal x) hε)
  have h2 := countLeft_apply R q (g * h⁻¹)
  rw [h1 q] at h2
  have h3 : (u.sum fun y n ↦ n • (if R.toReal y < q then (1 : ℤ) else 0)) = u x := by
    rw [Finsupp.sum, Finset.sum_eq_single x]
    · simp [hxq]
    · intro y hy hyx
      have h4 : ¬ R.toReal y < q := by
        intro h5
        refine @hball (R.toReal y) ?_ ⟨y, Finset.mem_erase.mpr ⟨hyx, hy⟩, rfl⟩
        rw [Metric.mem_ball, Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr (hmin y hy))]
        linarith
      simp [h4]
    · exact fun h ↦ (h hx).elim
  exact Finsupp.mem_support_iff.mp hx (h3.symm.trans h2.symm)

/-- There is a submetrizable topological group that is not countably metacompact. -/
public theorem op9486 : Curated100Frontier9486 := by
  obtain ⟨D, J, ⟨R⟩⟩ := exists_realData
  refine ⟨FreeAbelianTopGroup R.X, inferInstance, ⟨⟨inferInstance, inferInstance⟩⟩, ?_,
    not_countablyMetacompact_group R⟩
  exact RealExtension.submetrizableSpace_of_continuous_injective
    (continuous_pi (continuous_countLeft R)) (countLeft_injective R)

/-! ### Dispersion points -/

private theorem not_countablyMetacompact_fan {D J : Type} (R : RealData D J) :
    ¬ CountablyMetacompactSpace (DispersionCone.Fan R.X) := fun _ ↦ by
  obtain ⟨f, hf⟩ := DispersionCone.exists_isClosedEmbedding (Y := R.X)
  exact R.not_countablyMetacompact hf.countablyMetacompactSpace

/-- There is a realcompact space with a dispersion point that is not countably metacompact. -/
public theorem op8523 : Curated100Frontier8523 := by
  obtain ⟨D, J, ⟨R⟩⟩ := exists_realData
  exact ⟨DispersionCone.Fan R.X, inferInstance, DispersionCone.hasDispersionPoint,
    DispersionCone.realcompactSpace, not_countablyMetacompact_fan R⟩

/-- There is a realcompact space with a dispersion point that is not countably paracompact. -/
public theorem op8557 : Curated100Frontier8557 := by
  obtain ⟨X, t, h1, h2, h3⟩ := op8523
  exact ⟨X, t, h1, h2, fun _ ↦ h3 inferInstance⟩

/-- There is a realcompact space with a dispersion point that is not metacompact. -/
public theorem op8743 : Curated100Frontier8743 := by
  obtain ⟨X, t, h1, h2, h3⟩ := op8523
  exact ⟨X, t, h1, h2, fun _ ↦ h3 inferInstance⟩

/-- There is a realcompact biconnected space that is not countably metacompact. -/
public theorem op9030 : Curated100Frontier9030 := by
  obtain ⟨X, t, h1, h2, h3⟩ := op8523
  exact ⟨X, t, inferInstance, h2, h3⟩

/-- There is a realcompact space with a dispersion point that is not normal. -/
public theorem op8709 : Curated100Frontier8709 := by
  have : RealcompactSpace SorgenfreyLine := realcompactSpace_of_lindelofSpace
  obtain ⟨f, hf⟩ := DispersionCone.exists_isClosedEmbedding (Y := SorgenfreyLine × SorgenfreyLine)
  exact ⟨DispersionCone.Fan (SorgenfreyLine × SorgenfreyLine), inferInstance,
    DispersionCone.hasDispersionPoint, DispersionCone.realcompactSpace,
    fun _ ↦ SorgenfreyLine.not_normalSpace_prod hf.normalSpace⟩

end TopologyByExample.OpenProblems.Resolved.LimitPoints
