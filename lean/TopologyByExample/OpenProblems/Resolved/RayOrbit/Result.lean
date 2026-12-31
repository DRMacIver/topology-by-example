/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RayOrbit.P

/-!
# A disconnected orbit in the remainder of the half-line

Assume a P-ultrafilter exists. Take its limit along the odd integers
in the ray. Doubling the ray moves this P-point to the hull of a
disjoint closed sequence. Since real functions are locally constant
on the orbit of a P-point, this orbit is disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.RayOrbit

open Set Filter Topology

open SetTheory Opit2Ch18To37

private abbrev H := Ici (0 : ℝ)

private noncomputable def twice : H ≃ₜ H where
  toFun x := ⟨2 * x.val, mul_nonneg (by norm_num) x.prop⟩
  invFun x := ⟨x.val / 2, div_nonneg x.prop (by norm_num)⟩
  left_inv := by intro x; ext; dsimp; ring
  right_inv := by intro x; ext; dsimp; ring
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

private noncomputable def act (h : H ≃ₜ H) : StoneCech H → StoneCech H :=
  stoneCechExtend (continuous_stoneCechUnit.comp h.continuous)

private theorem act_unit (h : H ≃ₜ H) (x : H) :
    act h (stoneCechUnit x) = stoneCechUnit (h x) :=
  stoneCechExtend_stoneCechUnit _ _

private theorem continuous_act (h : H ≃ₜ H) : Continuous (act h) :=
  continuous_stoneCechExtend _

private theorem act_inverse (h : H ≃ₜ H) (p) : act h.symm (act h p) = p := by
  suffices act h.symm ∘ act h = id by exact congrFun this p
  apply stoneCech_hom_ext ((continuous_act _).comp (continuous_act _)) continuous_id
  funext x
  simp only [Function.comp_apply, act_unit, Homeomorph.symm_apply_apply, id_eq]

private theorem act_rest (h : H ≃ₜ H) (p : Rest H) : act h p.val ∉ range stoneCechUnit := by
  rintro ⟨x, hx⟩
  exact p.prop ⟨h.symm x, by rw [← act_unit, hx, act_inverse]⟩

private noncomputable def action (h : H ≃ₜ H) : Rest H ≃ₜ Rest H where
  toFun p := ⟨act h p.val, act_rest h p⟩
  invFun p := ⟨act h.symm p.val, act_rest h.symm p⟩
  left_inv p := Subtype.ext (act_inverse h p.val)
  right_inv p := Subtype.ext (act_inverse h.symm p.val)
  continuous_toFun := ((continuous_act _).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := ((continuous_act _).comp continuous_subtypeVal).subtype_mk _

private def odd (n : ℕ) : H := ⟨2 * (n : ℝ) + 1, by rw [mem_Ici]; positivity⟩

private theorem odd_above (x : H) : ∃ m : ℕ, ∀ n ≥ m, x.val < (odd n).val := by
  obtain ⟨m, hm⟩ := exists_nat_gt x.val
  refine ⟨m, fun n hn ↦ ?_⟩
  have h : (m : ℝ) ≤ n := Nat.cast_le.mpr hn
  dsimp [odd]
  linarith [Nat.cast_nonneg (α := ℝ) n]

private theorem closed_odd (A : Set ℕ) : IsClosed (odd '' A) := by
  have hl : LocallyFinite (fun n ↦ ({odd n} : Set H)) := by
    intro x
    obtain ⟨m, hm⟩ := exists_nat_gt x.val
    refine ⟨Subtype.val ⁻¹' Iio (m : ℝ),
      (isOpen_Iio.preimage continuous_subtypeVal).mem_nhds hm, (finite_Iio m).subset ?_⟩
    rintro n ⟨_, rfl, hn⟩
    have h : (odd n).val < m := hn
    dsimp [odd] at h
    exact Nat.cast_lt.mp (show (n : ℝ) < m by linarith [Nat.cast_nonneg (α := ℝ) n])
  rw [← range_domRestrict, ← iUnion_singleton_eq_range]
  exact (hl.comp_injective (Subtype.val_injective (p := (· ∈ A)))).isClosed_iUnion
    fun _ ↦ isClosed_singleton

private theorem disjoint_odd : Disjoint (odd '' univ) (twice '' (odd '' univ)) := by
  apply disjoint_left.mpr
  rintro _ ⟨n, _, rfl⟩ ⟨_, ⟨m, _, rfl⟩, h⟩
  have he : (2 : ℝ) * (2 * (m : ℝ) + 1) = 2 * (n : ℝ) + 1 := congrArg Subtype.val h
  have : 2 * (2 * m + 1) = 2 * n + 1 := by exact_mod_cast he
  omega

theorem not_connected (hu : ExistsPPointUltrafilter) :
    ¬ BellamyHalfLineRemainderHomeoOrbitConnected := by
  obtain ⟨U, hu⟩ := hu
  let z := Ultrafilter.extend (stoneCechUnit ∘ odd) U
  have ht : Tendsto (stoneCechUnit ∘ odd) (U : Filter ℕ) (𝓝 z) :=
    ultrafilter_extend_eq_iff.mp rfl
  have hz (A : Set ℕ) (ha : A ∈ U) : z ∈ closure (stoneCechUnit '' (odd '' A)) := by
    apply mem_closure_of_tendsto ht
    filter_upwards [ha] with n hn
    exact ⟨_, ⟨n, hn, rfl⟩, rfl⟩
  have hn : z ∉ range stoneCechUnit := by
    rintro ⟨x, hx⟩
    obtain ⟨m, hm⟩ := odd_above x
    have hd : Disjoint {x} (odd '' Ici m) := by
      rw [disjoint_singleton_left]
      rintro ⟨n, h, rfl⟩
      exact lt_irrefl _ (hm n h)
    have ha : Ici m ∈ U := hu.1 (by rw [Nat.cofinite_eq_atTop]; exact Ici_mem_atTop _)
    exact disjoint_left.mp (disjoint_stoneCech_hulls isClosed_singleton (closed_odd _) hd)
      (subset_closure ⟨x, rfl, hx⟩) (hz _ ha)
  let p : Rest H := ⟨z, hn⟩
  have : LocallyCompactSpace H := isClosed_Ici.locallyCompactSpace
  have hp := lifted_p hu odd closed_odd p ht
  intro h
  refine disconnected_orbit hp (action twice) ?_ (h p)
  intro he
  have ha : z ∈ closure (stoneCechUnit '' (twice '' (odd '' univ))) := by
    rw [show z = act twice z from congrArg Subtype.val he]
    apply mem_closure_of_tendsto (((continuous_act twice).tendsto z).comp ht)
    refine Eventually.of_forall fun n ↦ ⟨_, ⟨_, ⟨n, mem_univ _, rfl⟩, rfl⟩, ?_⟩
    exact (act_unit twice _).symm
  exact disjoint_left.mp (disjoint_stoneCech_hulls (closed_odd univ)
    (twice.isClosedMap _ (closed_odd univ)) disjoint_odd) (hz _ univ_mem) ha

/-- A negative answer under CH to Bellamy's orbit question, TBE-OP-2894. -/
theorem not_connected_of_ch (ch : (Cardinal.continuum : Cardinal.{0}) = Cardinal.aleph 1) :
    ¬ BellamyHalfLineRemainderHomeoOrbitConnected :=
  not_connected (existsPPointUltrafilter_of_ch ch)

end TopologyByExample.OpenProblems.Resolved.RayOrbit
