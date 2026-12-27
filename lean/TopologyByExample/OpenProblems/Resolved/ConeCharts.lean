/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SymmetricCharts
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Tactic

/-!
# Euclidean points of cones

The cone over a compact Hausdorff space `Y` is the one-point compactification of `Y × [0, 1)`. It is
contractible (`contractibleSpace_cone`). The cone has a flow which moves each point outside the base
to the apex. So the apex lies in the closure of each nonempty open and closed subset of the set of
the `n`-Euclidean points (`apex_mem_closure`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval OnePoint

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {Y : Type} [TopologicalSpace Y]

/-- The quotient map from the cylinder to the cone. -/
noncomputable def toCone (p : Y × I) : OnePoint (Y × Ico (0 : ℝ) 1) :=
  if h : (p.2 : ℝ) < 1 then ((p.1, ⟨p.2, p.2.property.1, h⟩) : Y × Ico (0 : ℝ) 1) else ∞

omit [TopologicalSpace Y] in
theorem toCone_of_lt {p : Y × I} (h : (p.2 : ℝ) < 1) :
    toCone p = ((p.1, ⟨p.2, p.2.property.1, h⟩) : Y × Ico (0 : ℝ) 1) := dite_eq_left h

omit [TopologicalSpace Y] in
theorem toCone_of_eq {p : Y × I} (h : p.2 = 1) : toCone p = ∞ :=
  dite_eq_right (by rw [h]; simp)

theorem continuous_toCone : Continuous (toCone (Y := Y)) := by
  refine continuous_iff_continuousAt.2 fun p ↦ ?_
  by_cases h : (p.2 : ℝ) < 1
  · have ho : IsOpen {q : Y × I | (q.2 : ℝ) < 1} := isOpen_lt (by fun_prop) continuous_const
    have h1 : ContinuousOn (toCone (Y := Y)) {q | (q.2 : ℝ) < 1} := by
      rw [continuousOn_iff_continuous_domRestrict]
      have h2 : Continuous fun q : {q : Y × I | (q.2 : ℝ) < 1} ↦
          (((q.val.1, ⟨q.val.2, q.val.2.property.1, q.property⟩) : Y × Ico (0 : ℝ) 1) :
            OnePoint (Y × Ico (0 : ℝ) 1)) := by
        refine continuous_coe.comp (.prodMk (by fun_prop) (.subtype_mk (by fun_prop) _))
      exact h2.congr fun q ↦ (toCone_of_lt q.property).symm
    exact h1.continuousAt (ho.mem_nhds h)
  · have h1 : p.2 = 1 := Subtype.ext (le_antisymm p.2.property.2 (not_lt.1 h))
    rw [ContinuousAt, toCone_of_eq h1, hasBasis_nhds_infty.tendsto_right_iff]
    rintro K ⟨-, hK⟩
    have h2 : IsCompact ((fun q : Y × Ico (0 : ℝ) 1 ↦ (q.2 : ℝ)) '' K) :=
      hK.image (by fun_prop)
    have h3 : (p.2 : ℝ) ∈ ((fun q : Y × Ico (0 : ℝ) 1 ↦ (q.2 : ℝ)) '' K)ᶜ := by
      rintro ⟨q, -, hq⟩
      dsimp only at hq
      rw [h1] at hq
      exact q.2.property.2.ne hq
    have h4 : Continuous fun q : Y × I ↦ (q.2 : ℝ) := by fun_prop
    filter_upwards [h4.continuousAt.preimage_mem_nhds (h2.isClosed.isOpen_compl.mem_nhds h3)]
      with q hq
    by_cases h5 : (q.2 : ℝ) < 1
    · rw [toCone_of_lt h5]
      exact Or.inl ⟨_, fun h6 ↦ hq ⟨_, h6, rfl⟩, rfl⟩
    · exact Or.inr (toCone_of_eq (Subtype.ext (le_antisymm q.2.property.2 (not_lt.1 h5))))

/-- The cone over a compact Hausdorff space is contractible. -/
public theorem contractibleSpace_cone [CompactSpace Y] [T2Space Y] [Nonempty Y] :
    ContractibleSpace (OnePoint (Y × Ico (0 : ℝ) 1)) := by
  classical
  have : LocallyCompactSpace (Ico (0 : ℝ) 1) :=
    isLocallyClosed_Ico.locallyCompactSpace
  have hsurj : Function.Surjective (toCone (Y := Y)) := by
    intro x
    induction x using OnePoint.rec with
    | infty => exact ⟨(Classical.arbitrary Y, 1), toCone_of_eq rfl⟩
    | coe x => exact ⟨(x.1, ⟨x.2, x.2.property.1, x.2.property.2.le⟩),
        toCone_of_lt x.2.property.2⟩
  let push : I × (Y × I) → Y × I := fun p ↦ (p.2.1, σ (σ p.1 * σ p.2.2))
  have hpush : Continuous push := by fun_prop
  let H : I × OnePoint (Y × Ico (0 : ℝ) 1) → OnePoint (Y × Ico (0 : ℝ) 1) := fun p ↦
    toCone (push (p.1, Function.surjInv hsurj p.2))
  have hH : ∀ p : I × (Y × I), H (p.1, toCone p.2) = toCone (push p) := by
    rintro ⟨t, y, s⟩
    have h1 := Function.surjInv_eq hsurj (toCone (y, s))
    dsimp only [H]
    generalize Function.surjInv hsurj (toCone (y, s)) = z at h1 ⊢
    by_cases hs : (s : ℝ) < 1
    · by_cases hz : (z.2 : ℝ) < 1
      · rw [toCone_of_lt (p := (y, s)) hs, toCone_of_lt hz, OnePoint.coe_eq_coe, Prod.mk.injEq,
          Subtype.mk.injEq] at h1
        rw [show z = (y, s) from Prod.ext h1.1 (Subtype.ext h1.2)]
      · rw [toCone_of_lt (p := (y, s)) hs, toCone_of_eq (Subtype.ext (le_antisymm z.2.property.2
          (not_lt.1 hz)))] at h1
        exact (OnePoint.infty_ne_coe _ h1).elim
    · have hs1 : s = 1 := Subtype.ext (le_antisymm s.property.2 (not_lt.1 hs))
      subst hs1
      by_cases hz : (z.2 : ℝ) < 1
      · rw [toCone_of_lt hz, toCone_of_eq rfl] at h1
        exact (OnePoint.coe_ne_infty _ h1).elim
      · have hz1 : z.2 = 1 := Subtype.ext (le_antisymm z.2.property.2 (not_lt.1 hz))
        rw [toCone_of_eq (by simp [push, hz1]), toCone_of_eq (by simp [push])]
  have hq : IsQuotientMap (Prod.map id (toCone (Y := Y)) : I × (Y × I) → _) :=
    IsClosedMap.isQuotientMap (continuous_id.prodMap continuous_toCone).isClosedMap
      (continuous_id.prodMap continuous_toCone) (Function.surjective_id.prodMap hsurj)
  have hHc : Continuous H := by
    rw [hq.continuous_iff]
    exact (continuous_toCone.comp hpush).congr fun p ↦ (hH p).symm
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨∞, ⟨⟨⟨H, hHc⟩, fun x ↦ ?_, fun x ↦ ?_⟩⟩⟩
  · obtain ⟨p, rfl⟩ := hsurj x
    exact (hH (0, p)).trans (by simp [push])
  · obtain ⟨p, rfl⟩ := hsurj x
    exact (hH (1, p)).trans (toCone_of_eq (by simp [push]))

/-- The homeomorphism `s ↦ s ^ a` of `[0, 1)`. -/
noncomputable def powHomeo (a : ℝ) (ha : 0 < a) : Ico (0 : ℝ) 1 ≃ₜ Ico (0 : ℝ) 1 where
  toFun s := ⟨(s : ℝ) ^ a, Real.rpow_nonneg s.property.1 a,
    Real.rpow_lt_one s.property.1 s.property.2 ha⟩
  invFun s := ⟨(s : ℝ) ^ a⁻¹, Real.rpow_nonneg s.property.1 _,
    Real.rpow_lt_one s.property.1 s.property.2 (inv_pos.2 ha)⟩
  left_inv s := Subtype.ext (Real.rpow_rpow_inv s.property.1 ha.ne')
  right_inv s := Subtype.ext (Real.rpow_inv_rpow s.property.1 ha.ne')
  continuous_toFun := .subtype_mk (continuous_subtypeVal.rpow_const fun _ ↦ Or.inr ha.le) _
  continuous_invFun :=
    .subtype_mk (continuous_subtypeVal.rpow_const fun _ ↦ Or.inr (inv_pos.2 ha).le) _

/-- The apex of a cone lies in the closure of each nonempty open and closed subset of the set of the
Euclidean points. -/
public theorem apex_mem_closure {E : Type} [TopologicalSpace E] {n : ℕ}
    (h : E ≃ₜ OnePoint (Y × Ico (0 : ℝ) 1)) {U U' : Set E} (hU : IsOpen U) (hU' : IsOpen U')
    (hd : Disjoint U U') (hc : euc n E ⊆ U ∪ U') (hUe : U ⊆ euc n E) (hne : U.Nonempty) :
    h.symm ∞ ∈ closure U := by
  by_cases h0 : h.symm ∞ ∈ U
  · exact subset_closure h0
  -- a point of `U` outside the base
  obtain ⟨y, s, hs0, hs1, hsU⟩ : ∃ (y : Y) (s : I), 0 < (s : ℝ) ∧ (s : ℝ) < 1 ∧
      h.symm (toCone (y, s)) ∈ U := by
    obtain ⟨p, hp⟩ := hne
    obtain ⟨x, rfl⟩ := h.symm.surjective p
    induction x using OnePoint.rec with
    | infty => exact (h0 hp).elim
    | coe x =>
      obtain ⟨y, s, hs⟩ := x
      rcases hs.1.eq_or_lt with rfl | hs0
      · have h1 : Continuous fun t : I ↦ h.symm (toCone (y, t)) :=
          h.symm.continuous.comp (continuous_toCone.comp (by fun_prop))
        have h2 : (fun t : I ↦ h.symm (toCone (y, t))) ⁻¹' U ∈ 𝓝 0 :=
          (hU.preimage h1).mem_nhds (by
            rw [mem_preimage, toCone_of_lt (by simp)]
            exact hp)
        obtain ⟨ε, hε, h3⟩ := Metric.mem_nhds_iff.1 h2
        let t : I := ⟨min (ε / 2) (1 / 2), by positivity, (min_le_right _ _).trans (by norm_num)⟩
        have ht0 : (0 : ℝ) < t := lt_min (by positivity) (by norm_num)
        refine ⟨y, t, ht0, (min_le_right _ _).trans_lt (by norm_num), h3 ?_⟩
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, Icc.coe_zero, sub_zero, abs_of_pos ht0]
        exact (min_le_left _ _).trans_lt (by linarith)
      · refine ⟨y, ⟨s, hs.1, hs.2.le⟩, hs0, hs.2, ?_⟩
        rw [toCone_of_lt hs.2]
        exact hp
  let c : ℝ → I := fun a ↦ projIcc 0 1 zero_le_one ((s : ℝ) ^ a)
  have hc1 : Continuous c := continuous_projIcc.comp (Real.continuous_const_rpow hs0.ne')
  have hc2 : ∀ a ∈ Ioc (0 : ℝ) 1, (c a : ℝ) = (s : ℝ) ^ a := fun a ha ↦ by
    dsimp only [c]
    rw [projIcc_of_mem zero_le_one ⟨Real.rpow_nonneg hs0.le a,
      (Real.rpow_lt_one hs0.le hs1 ha.1).le⟩]
  let γ : ℝ → E := fun a ↦ h.symm (toCone (y, c a))
  have hγ : Continuous γ :=
    h.symm.continuous.comp (continuous_toCone.comp (continuous_const.prodMk hc1))
  have h1 : γ '' Ioc 0 1 ⊆ euc n E := by
    rintro _ ⟨a, ha, rfl⟩
    let e : E ≃ₜ E := (h.trans
      ((Homeomorph.refl Y).prodCongr (powHomeo a ha.1)).onePointCongr).trans h.symm
    have h2 := map_mem_euc e (hUe hsU)
    convert h2 using 1
    refine congrArg h.symm ?_
    have h3 : (c a : ℝ) < 1 := by
      rw [hc2 a ha]
      exact Real.rpow_lt_one hs0.le hs1 ha.1
    change _ = ((Homeomorph.refl Y).prodCongr (powHomeo a ha.1)).onePointCongr
      (h (h.symm (toCone (y, s))))
    rw [h.apply_symm_apply, toCone_of_lt (p := (y, s)) hs1, toCone_of_lt (p := (y, c a)) h3]
    refine congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (hc2 a ha)))
  have h2 : γ '' Ioc 0 1 ⊆ U := by
    refine (isPreconnected_Ioc.image _ hγ.continuousOn).subset_left_of_subset_union hU hU' hd
      (h1.trans hc) ⟨γ 1, ⟨1, by simp, rfl⟩, ?_⟩
    have h3 : c 1 = s := Subtype.ext (by rw [hc2 1 (by simp), Real.rpow_one])
    dsimp only [γ]
    rwa [h3]
  have h3 : γ 0 = h.symm ∞ := by
    have h4 : c 0 = 1 := by simp [c]
    dsimp only [γ]
    rw [h4, toCone_of_eq rfl]
  rw [← h3]
  refine mem_closure_of_tendsto (hγ.continuousAt.continuousWithinAt (s := Ioi 0)) ?_
  filter_upwards [Ioc_mem_nhdsGT (zero_lt_one' ℝ)] with a ha using h2 ⟨a, ha, rfl⟩

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
