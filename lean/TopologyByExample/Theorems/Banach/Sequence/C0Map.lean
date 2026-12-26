/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Miljutin
public import TopologyByExample.Theorems.Banach.Sequence.Mass
public import Mathlib.Analysis.Normed.Module.Normalize

/-!
# A norm-preserving map from ℓ¹ to c₀

Replace each coordinate norm by the total mass truncated at that level,
retaining the direction. Off any finite set, convergence in c₀ requires
uniform control of small coordinates. We express this with a product filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology NormedSpace
open scoped lp ZeroAtInfty

namespace TopologyByExample.Banach

open BanachCK

variable {ι V α : Type*} [NormedAddCommGroup V] {l : Filter α}

/-- Each coordinate distance is dominated by the sup distance. -/
theorem dist_c0_apply_le [TopologicalSpace ι] (x y : C₀(ι, V)) (i : ι) :
    dist (x i) (y i) ≤ dist x y := by
  rw [dist_eq_norm, dist_eq_norm]
  exact C0.norm_apply_le (x - y) i

/-- Sup-norm convergence in a c₀ sum consists of pointwise convergence together
with eventual uniform smallness off finite sets. -/
theorem tendsto_c0_iff [TopologicalSpace ι] [DiscreteTopology ι]
    {f : α → C₀(ι, V)} {x : C₀(ι, V)} :
    Tendsto f l (𝓝 x) ↔ (∀ i, Tendsto (fun a ↦ f a i) l (𝓝 (x i))) ∧
      Tendsto (fun z : α × ι ↦ f z.1 z.2) (l ×ˢ cofinite) (𝓝 0) := by
  constructor
  · intro hf
    have hd := tendsto_iff_dist_tendsto_zero.mp hf
    refine ⟨fun i ↦ tendsto_iff_dist_tendsto_zero.mpr
      (squeeze_zero (fun _ ↦ dist_nonneg) (fun a ↦ dist_c0_apply_le (f a) x i) hd), ?_⟩
    apply ((C0.tendsto_cofinite x).comp tendsto_snd).congr_dist
    have h' : Tendsto (fun a ↦ dist x (f a)) l (𝓝 0) := by
      simpa only [dist_self] using (tendsto_const_nhds (x := x)).dist hf
    exact squeeze_zero (fun _ ↦ dist_nonneg) (fun z ↦ dist_c0_apply_le x (f z.1) z.2)
      (h'.comp tendsto_fst)
  rintro ⟨hc, ht⟩
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have hh : Tendsto (fun z : α × ι ↦ dist (f z.1 z.2) (x z.2)) (l ×ˢ cofinite) (𝓝 0) := by
    simpa only [dist_self, Function.comp_apply] using
      ht.dist ((C0.tendsto_cofinite x).comp tendsto_snd)
  have hε' := half_pos hε
  obtain ⟨P, hP, Q, hQ, h⟩ := eventually_prod_iff.mp (hh.eventually_lt_const hε')
  have hfin : {i | ¬ Q i}.Finite := eventually_cofinite.mp hQ
  have hs : ∀ᶠ a in l, ∀ i ∈ {i | ¬ Q i}, dist (f a i) (x i) < ε / 2 :=
    hfin.eventually_all.mpr fun i _ ↦ Metric.tendsto_nhds.mp (hc i) _ hε'
  filter_upwards [hP, hs] with a ha hsmall
  apply lt_of_le_of_lt _ (half_lt_self hε)
  rw [dist_eq_norm]
  refine (C0.norm_le hε'.le).mpr fun i ↦ ?_
  change ‖f a i - x i‖ ≤ ε / 2
  rw [← dist_eq_norm]
  by_cases hi : Q i
  · exact (h ha hi).le
  · exact (hsmall i hi).le

variable [NormedSpace ℝ V]

/-- Continuity of a variable radius times a unit direction. At zero direction
it is enough for the limiting radius to vanish. -/
theorem tendsto_smul_normalize {f : α → ℝ} {g : α → V} {r : ℝ} {v : V}
    (hf : Tendsto f l (𝓝 r)) (hg : Tendsto g l (𝓝 v)) (h : v = 0 → r = 0) :
    Tendsto (fun a ↦ f a • normalize (g a)) l (𝓝 (r • normalize v)) := by
  by_cases hv : v = 0
  · have hr := h hv
    rw [hr, zero_smul, tendsto_zero_iff_norm_tendsto_zero]
    rw [hr] at hf
    refine squeeze_zero (fun _ ↦ norm_nonneg _) (fun a ↦ ?_)
      (tendsto_zero_iff_norm_tendsto_zero.mp hf)
    by_cases ha : g a = 0
    · rw [ha, normalize_zero_eq_zero, smul_zero, norm_zero]
      exact norm_nonneg _
    · rw [norm_smul, norm_normalize ha, mul_one]
  exact hf.smul ((hg.norm.inv₀ (norm_ne_zero_iff.mpr hv)).smul hg)

private theorem tendsto_stretch {f : α → ℓ¹(ι, V)} {g : α → V}
    {x : ℓ¹(ι, V)} {v : V} (hf : Tendsto f l (𝓝 x)) (hg : Tendsto g l (𝓝 v)) :
    Tendsto (fun a ↦ truncatedMass (f a) ‖g a‖ • normalize (g a)) l
      (𝓝 (truncatedMass x ‖v‖ • normalize v)) :=
  tendsto_smul_normalize ((continuous_truncatedMass.tendsto _).comp (hf.prodMk_nhds hg.norm))
    hg (fun h ↦ by rw [h, norm_zero, truncatedMass_zero])

variable [TopologicalSpace ι] [DiscreteTopology ι]

/-- Rescale the coordinates using their truncated masses. -/
def massMap (x : ℓ¹(ι, V)) : C₀(ι, V) :=
  C0.ofCofinite (fun i ↦ levelMass x i • normalize (x i)) (by
    have hx : Tendsto x cofinite (𝓝 0) :=
      tendsto_zero_iff_norm_tendsto_zero.mpr (hasSum_norm_one x).summable.tendsto_cofinite_zero
    simpa only [levelMass, normalize_zero_eq_zero, smul_zero] using
      tendsto_stretch (tendsto_const_nhds (x := x)) hx)

/-- Formula for the mass map at a coordinate. -/
theorem massMap_apply (x : ℓ¹(ι, V)) (i : ι) :
    massMap x i = levelMass x i • normalize (x i) := rfl

/-- Each transformed coordinate has norm equal to the truncated mass. -/
theorem norm_massMap_apply (x : ℓ¹(ι, V)) (i : ι) : ‖massMap x i‖ = levelMass x i := by
  rw [massMap_apply]
  by_cases hi : x i = 0
  · rw [(levelMass_eq_zero_iff x i).mpr hi, zero_smul, norm_zero]
  have h := (norm_nonneg _).trans (norm_apply_le_levelMass x i)
  rw [norm_smul, norm_normalize hi, mul_one, Real.norm_of_nonneg h]

@[simp]
theorem massMap_apply_eq_zero_iff (x : ℓ¹(ι, V)) (i : ι) : massMap x i = 0 ↔ x i = 0 := by
  rw [← norm_eq_zero (E := V) (a := massMap x i), norm_massMap_apply, levelMass_eq_zero_iff]

@[simp]
theorem normalize_massMap_apply (x : ℓ¹(ι, V)) (i : ι) :
    normalize (massMap x i) = normalize (x i) := by
  by_cases hi : x i = 0
  · rw [(massMap_apply_eq_zero_iff x i).mpr hi, hi]
  rw [massMap_apply, normalize_smul_of_pos
    ((norm_pos_iff.mpr hi).trans_le (norm_apply_le_levelMass x i)), normalize_normalize]

/-- The mass map is continuous for the ℓ¹ and supremum norms. -/
theorem continuous_massMap : Continuous (massMap (ι := ι) (V := V)) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ (tendsto_c0_iff).mpr ⟨fun i ↦ ?_, ?_⟩
  · exact tendsto_stretch tendsto_id ((lp.evalCLM ℝ (fun _ : ι ↦ V) 1 i).continuous.tendsto x)
  have hx : Tendsto x cofinite (𝓝 0) :=
    tendsto_zero_iff_norm_tendsto_zero.mpr (hasSum_norm_one x).summable.tendsto_cofinite_zero
  have ht : Tendsto (fun z : ℓ¹(ι, V) × ι ↦ z.1 z.2) (𝓝 x ×ˢ cofinite) (𝓝 0) := by
    apply (hx.comp tendsto_snd).congr_dist
    refine squeeze_zero (fun _ ↦ dist_nonneg) (fun z ↦ ?_)
      (((continuous_const.dist continuous_id).tendsto' x 0 (dist_self x)).comp tendsto_fst)
    change dist (x z.2) (z.1 z.2) ≤ dist x z.1
    rw [dist_eq_norm, dist_eq_norm]
    exact lp.norm_apply_le_norm one_ne_zero (x - z.1) z.2
  simpa only [normalize_zero_eq_zero, smul_zero, massMap_apply, levelMass] using
    tendsto_stretch tendsto_fst ht

end TopologyByExample.Banach
