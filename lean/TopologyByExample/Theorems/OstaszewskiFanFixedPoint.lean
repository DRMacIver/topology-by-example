/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OstaszewskiFan
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# Fixed points in the compact fan

Follow the image of the ray through the image of the apex. Before
the first visit to the apex its image must stay on that ray, even when
the base is only totally path disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OstaszewskiFan

open OnePoint
open scoped unitInterval

variable {X : Type*}

/-- Parametrize one complete ray, from the apex to its outer endpoint. -/
noncomputable def ray (x : X) (t : I) : Fan X := fold (↑x, t)

@[simp] theorem ray_zero (x : X) : ray x 0 = ∞ := fold_zero _

@[simp] theorem ray_full (x : X) (t : Height) : ray x (full t) = ↑(x, t) := fold_full x t

variable [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]

theorem closed_ray (x : X) : IsClosedEmbedding (ray x) := by
  refine (continuous_fold.comp (continuous_const.prodMk continuous_id)).isClosedEmbedding ?_
  intro s t h
  change ray x s = ray x t at h
  rcases cases_time s with rfl | ⟨u, rfl⟩ <;> rcases cases_time t with rfl | ⟨v, rfl⟩
  · rfl
  · simp at h
  · simp at h
  · rw [ray_full, ray_full] at h
    exact congrArg full (congrArg Prod.snd (OnePoint.coe_injective h))

variable [TotallyPathDisconnectedSpace X]

omit [T2Space X] [WeaklyLocallyCompactSpace X] in
/-- As long as the image of the initial segment misses the apex,
its base coordinate cannot change. -/
private theorem before (g : I → Fan X) (hg : Continuous g) {x : X} {s : Height}
    (h0 : g 0 = ↑(x, s)) {t : I} (ht : ∀ u ≤ t, g u ≠ ∞) :
    g t ∈ range (ray x) := by
  have hp (u : I) : ∃ p : X × Height, (↑p : Fan X) = g (u * t) := by
    obtain h | ⟨p, h⟩ := (OnePoint.exists (p := fun z ↦ z = g (u * t))).mp ⟨_, rfl⟩
    · exact (ht _ unitInterval.mul_le_right h.symm).elim
    · exact ⟨p, h⟩
  choose p hp using hp
  have hc : Continuous p := by
    rw [OnePoint.isOpenEmbedding_coe.isEmbedding.continuous_iff]
    have he : ((↑) : X × Height → Fan X) ∘ p = fun u ↦ g (u * t) := funext hp
    rw [he]
    exact hg.comp (continuous_id.mul continuous_const)
  have he : (p 0).1 = (p 1).1 := TotallyPathDisconnectedSpace.eq_of_joined _ _
    ⟨⟨⟨_, hc.fst⟩, rfl, rfl⟩⟩
  have hstart : p 0 = (x, s) := OnePoint.coe_injective (by rw [hp, zero_mul, h0])
  have hx : x = (p 1).1 := by rwa [hstart] at he
  exact ⟨full (p 1).2, by rw [ray_full, hx]; simpa only [one_mul] using hp 1⟩

/-- A path beginning on one ray and evaluated up to its first visit to the
apex has a continuous height in that ray. An intermediate value gives the
required coincidence. -/
private theorem coincidence (g : I → Fan X) (hg : Continuous g) {x : X} {s : Height}
    (h0 : g 0 = ↑(x, s)) : ∃ t, g t = ray x t := by
  let D := insert 1 (g ⁻¹' {∞})
  have hc : IsClosed D := by
    rw [show D = {1} ∪ g ⁻¹' {∞} from insert_eq _ _]
    exact isClosed_singleton.union (isClosed_singleton.preimage hg)
  obtain ⟨a, ha⟩ := hc.isCompact.exists_isLeast (insert_nonempty _ _)
  have hpos : 0 < a := by
    apply unitInterval.pos_iff_ne_zero.mpr
    rintro rfl
    exact ha.1.elim zero_ne_one fun h ↦ OnePoint.coe_ne_infty _ (h0.symm.trans h)
  have hs : Iio a ⊆ g ⁻¹' range (ray x) := by
    intro t ht
    apply before g hg h0
    intro u hu e
    exact (lt_of_le_of_lt hu (mem_Iio.1 ht)).not_ge (ha.2 (Or.inr e))
  have hh : Iic a ⊆ g ⁻¹' range (ray x) := by
    rw [← closure_Iio' (show (Iio a).Nonempty from ⟨0, hpos⟩)]
    exact closure_minimal hs ((closed_ray x).isClosed_range.preimage hg)
  have lift (t : Iic a) : ∃ v, ray x v = g t := hh t.property
  choose v hv using lift
  have hcont : Continuous v := by
    rw [(closed_ray x).isEmbedding.continuous_iff]
    have he : ray x ∘ v = g ∘ Subtype.val := funext hv
    rw [he]
    exact hg.comp continuous_subtypeVal
  let b : Iic a := ⟨a, self_mem_Iic⟩
  have hend : v b ≤ b.val := by
    rcases ha.1 with h | h
    · exact (show v b ≤ (1 : I) from unitInterval.le_one').trans_eq (Eq.symm h)
    · have hzero : v b = 0 := (closed_ray x).injective
        ((hv b).trans ((show g a = ∞ from h).trans (ray_zero x).symm))
      rw [hzero]
      exact unitInterval.nonneg'
  have : PreconnectedSpace (Iic a) := Subtype.preconnectedSpace isPreconnected_Iic
  obtain ⟨t, -, he⟩ := isPreconnected_univ.intermediate_value₂
    (mem_univ (⟨0, hpos.le⟩ : Iic a)) (mem_univ b)
    continuous_subtypeVal.continuousOn hcont.continuousOn unitInterval.nonneg' hend
  exact ⟨t, (hv t).symm.trans (congrArg (ray x) he.symm)⟩

/-- The compact fan over a totally path disconnected space has the
fixed-point property. -/
theorem fixedPoint : FixedPointProperty (Fan X) := by
  constructor
  intro f hf
  cases h : f ∞ with
  | none => exact ⟨∞, h⟩
  | some p =>
    have h0 : (f ∘ ray p.1) 0 = ↑(p.1, p.2) := by rw [comp_apply, ray_zero]; exact h
    obtain ⟨t, ht⟩ := coincidence _ (hf.comp (closed_ray p.1).continuous) h0
    exact ⟨ray p.1 t, ht⟩

end TopologyByExample.OstaszewskiFan
