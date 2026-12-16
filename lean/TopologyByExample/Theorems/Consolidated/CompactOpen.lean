/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ApproximatesLinearOn
public import TopologyByExample.Theorems.Connectedness.Bundle01

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.CompactOpen`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CompactOpenPush.lean
section _Consolidated_001

/-!
# Push homeomorphisms and a composition test for compact-open homeomorphism groups

In a real Banach space `E`, for `R > 0` and `‖v‖ < R`, the map
`z ↦ z + max 0 (1 - ‖z - c‖ / R) • v` differs from the identity by a contraction, so it is a
homeomorphism (`CompactOpenPush.push`). It sends `c` to `c + v`, fixes every point outside the
open ball `ball c R` and maps that ball into itself.

`CompactOpenPush.not_compactOpenHomeoGroup_of_comp_escape` is a composition test at the identity:
if for every compact set `K` and every open neighbourhood `V` of a point `x` there are two
homeomorphisms which on `K` either fix a point or move it inside `V`, and whose composite moves a
point of a fixed compact set `L` out of a fixed open set `U ⊇ L`, then composition is not
continuous for the compact-open topology. Short standard arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.CompactOpenPush

section Weight

variable {E : Type*} [NormedAddCommGroup E]

/-- The weight of the push towards `c + v` at `z`: `1` at `c`, `0` outside `ball c R`. -/
noncomputable def weight (c : E) (R : ℝ) (z : E) : ℝ := max (1 - ‖z - c‖ / R) 0

theorem weight_nonneg (c : E) (R : ℝ) (z : E) : 0 ≤ weight c R z := le_max_right _ _

theorem weight_eq_zero {c : E} {R : ℝ} (hR : 0 < R) {z : E} (hz : R ≤ ‖z - c‖) :
    weight c R z = 0 := by
  have : 1 - ‖z - c‖ / R ≤ 0 := by
    rw [sub_nonpos, le_div_iff₀ hR]
    linarith
  exact max_eq_right this

theorem weight_self (c : E) {R : ℝ} (hR : 0 < R) : weight c R c = 1 := by
  have := hR
  simp [weight]

theorem weight_of_lt {c : E} {R : ℝ} (hR : 0 < R) {z : E} (hz : ‖z - c‖ < R) :
    weight c R z = 1 - ‖z - c‖ / R := by
  refine max_eq_left ?_
  rw [sub_nonneg, div_le_one hR]
  exact hz.le

theorem abs_weight_sub_le (c : E) {R : ℝ} (hR : 0 < R) (z w : E) :
    |weight c R z - weight c R w| ≤ ‖z - w‖ / R := by
  have h1 : |(1 - ‖z - c‖ / R) - (1 - ‖w - c‖ / R)| ≤ ‖z - w‖ / R := by
    have : (1 - ‖z - c‖ / R) - (1 - ‖w - c‖ / R) = (‖w - c‖ - ‖z - c‖) / R := by ring
    rw [this, abs_div, abs_of_pos hR]
    gcongr
    calc |‖w - c‖ - ‖z - c‖| ≤ ‖(w - c) - (z - c)‖ := abs_norm_sub_norm_le _ _
      _ = ‖z - w‖ := by rw [norm_sub_rev]; congr 1; abel
  exact (abs_max_sub_max_le_abs _ _ _).trans h1

end Weight

section Push

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The underlying map of the push homeomorphism. -/
noncomputable def pushFun (c : E) (R : ℝ) (v : E) (z : E) : E := z + weight c R z • v

theorem lipschitz_sub {c : E} {R : ℝ} (hR : 0 < R) (v : E) :
    LipschitzWith (‖v‖ / R).toNNReal
      (pushFun c R v - ⇑(ContinuousLinearEquiv.refl ℝ E : E →L[ℝ] E)) := by
  refine LipschitzWith.of_dist_le_mul fun z w ↦ ?_
  rw [Real.coe_toNNReal _ (div_nonneg (norm_nonneg _) hR.le), dist_eq_norm, dist_eq_norm]
  have he : (pushFun c R v - ⇑(ContinuousLinearEquiv.refl ℝ E : E →L[ℝ] E)) z -
      (pushFun c R v - ⇑(ContinuousLinearEquiv.refl ℝ E : E →L[ℝ] E)) w =
      (weight c R z - weight c R w) • v := by
    simp only [Pi.sub_apply, ContinuousLinearEquiv.coe_coe, ContinuousLinearEquiv.refl_apply,
      pushFun, sub_smul]
    abel
  rw [he, norm_smul, Real.norm_eq_abs]
  calc |weight c R z - weight c R w| * ‖v‖ ≤ ‖z - w‖ / R * ‖v‖ := by
        gcongr
        exact abs_weight_sub_le c hR z w
    _ = ‖v‖ / R * ‖z - w‖ := by ring

theorem approximatesLinearOn {c : E} {R : ℝ} (hR : 0 < R) (v : E) :
    ApproximatesLinearOn (pushFun c R v) (ContinuousLinearEquiv.refl ℝ E : E →L[ℝ] E) univ
      (‖v‖ / R).toNNReal :=
  (lipschitz_sub hR v).lipschitzOnWith.approximatesLinearOn

theorem constant_lt {R : ℝ} (hR : 0 < R) {v : E} (hv : ‖v‖ < R) :
    Subsingleton E ∨ ((‖v‖ / R).toNNReal : NNReal) <
      ‖((ContinuousLinearEquiv.refl ℝ E).symm : E →L[ℝ] E)‖₊⁻¹ := by
  rcases subsingleton_or_nontrivial E with h | h
  · exact Or.inl h
  · right
    have h1 : ‖((ContinuousLinearEquiv.refl ℝ E).symm : E →L[ℝ] E)‖₊ = 1 := by
      ext
      simp [ContinuousLinearEquiv.refl_symm]
    rw [h1, inv_one, Real.toNNReal_lt_one, div_lt_one hR]
    exact hv

variable [CompleteSpace E]

/-- The push homeomorphism: it sends `c` to `c + v`, is the identity outside `ball c R` and maps
`ball c R` into itself. -/
noncomputable def push (c : E) {R : ℝ} (hR : 0 < R) (v : E) (hv : ‖v‖ < R) : E ≃ₜ E :=
  (approximatesLinearOn (c := c) hR v).toHomeomorph (pushFun c R v) (constant_lt hR hv)

variable (c : E) {R : ℝ} (hR : 0 < R) (v : E) (hv : ‖v‖ < R)

theorem push_apply (z : E) : push c hR v hv z = pushFun c R v z := rfl

theorem push_center : push c hR v hv c = c + v := by
  simp [push_apply, pushFun, weight_self c hR]

theorem push_of_le {z : E} (hz : R ≤ ‖z - c‖) : push c hR v hv z = z := by
  simp [push_apply, pushFun, weight_eq_zero hR hz]

theorem push_mem_ball {z : E} (hz : ‖z - c‖ < R) : ‖push c hR v hv z - c‖ < R := by
  rw [push_apply, pushFun, weight_of_lt hR hz]
  have hw0 : 0 ≤ 1 - ‖z - c‖ / R := by rw [sub_nonneg, div_le_one hR]; exact hz.le
  calc ‖z + (1 - ‖z - c‖ / R) • v - c‖ = ‖(z - c) + (1 - ‖z - c‖ / R) • v‖ := by
        congr 1; abel
    _ ≤ ‖z - c‖ + (1 - ‖z - c‖ / R) * ‖v‖ := by
        refine (norm_add_le _ _).trans ?_
        rw [norm_smul, Real.norm_of_nonneg hw0]
    _ < R := by
        have h1 : (1 - ‖z - c‖ / R) * ‖v‖ ≤ (1 - ‖z - c‖ / R) * R :=
          mul_le_mul_of_nonneg_left hv.le hw0
        have h2 : (1 - ‖z - c‖ / R) * R = R - ‖z - c‖ := by field_simp
        rcases eq_or_lt_of_le hw0 with h | h
        · have : ‖z - c‖ = R := by
            have := h.symm
            rw [sub_eq_zero, eq_comm, div_eq_one_iff_eq hR.ne'] at this
            exact this
          exact absurd hz (by rw [this]; exact lt_irrefl _)
        · have h3 : (1 - ‖z - c‖ / R) * ‖v‖ < (1 - ‖z - c‖ / R) * R :=
            mul_lt_mul_of_pos_left hv h
          linarith

/-- The push either fixes a point or moves it inside `ball c R`. -/
theorem push_eq_or_mem (z : E) :
    push c hR v hv z = z ∨ (‖z - c‖ < R ∧ ‖push c hR v hv z - c‖ < R) := by
  rcases lt_or_ge ‖z - c‖ R with h | h
  · exact Or.inr ⟨h, push_mem_ball c hR v hv h⟩
  · exact Or.inl (push_of_le c hR v hv h)

theorem push_symm_of_le {z : E} (hz : R ≤ ‖z - c‖) : (push c hR v hv).symm z = z := by
  rw [Homeomorph.symm_apply_eq, push_of_le c hR v hv hz]

/-- The inverse push either fixes a point or moves it inside `ball c R`. -/
theorem push_symm_eq_or_mem (z : E) :
    (push c hR v hv).symm z = z ∨
      (‖z - c‖ < R ∧ ‖(push c hR v hv).symm z - c‖ < R) := by
  rcases lt_or_ge ‖z - c‖ R with h | h
  · refine Or.inr ⟨h, ?_⟩
    by_contra! h'
    have := push_of_le c hR v hv h'
    rw [Homeomorph.apply_symm_apply] at this
    rw [this] at h
    exact absurd h (not_lt.2 h')
  · exact Or.inl (push_symm_of_le c hR v hv h)

end Push

section Test

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- Composition test at the identity. Let `L` be compact and `U ⊇ L` open. If for each compact
`K` and each open neighbourhood `V` of `x` there are homeomorphisms `f` and `g`, each fixing the
points of `K` or moving them inside `V`, with `g (f a) ∉ U` for some `a ∈ L`, then composition is
not continuous for the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_comp_escape (x : X) {L U : Set X} (hL : IsCompact L)
    (hU : IsOpen U) (hLU : L ⊆ U)
    (H : ∀ K V : Set X, IsCompact K → IsOpen V → x ∈ V → ∃ f g : X ≃ₜ X,
      (∀ y ∈ K, f y = y ∨ y ∈ V ∧ f y ∈ V) ∧ (∀ y ∈ K, g y = y ∨ y ∈ V ∧ g y ∈ V) ∧
        ∃ a ∈ L, g (f a) ∉ U) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let B := Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f L U}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hL hU).preimage continuous_induced_dom
  have hc := ho.preimage h.continuous_comp
  rw [isOpen_prod_iff] at hc
  obtain ⟨A, D, hA, hD, ha, hd', sub⟩ :=
    hc (Homeomorph.refl X) (Homeomorph.refl X) (fun y hy ↦ hLU hy)
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp (hA.inter hD)
  have hi : Homeomorph.refl X ∈ A ∩ D := ⟨ha, hd'⟩
  rw [← he] at hi
  obtain ⟨K, V, hK, hV, hxV, test⟩ := HomeoGroups.compactOpenControl x hs hi
  obtain ⟨f, g, hf, hg, a, haL, haU⟩ := H K V hK hV hxV
  have hfA : f ∈ A ∩ D := by rw [← he]; exact test f hf
  have hgD : g ∈ A ∩ D := by rw [← he]; exact test g hg
  have hfg : (f.trans g).toContinuousMap ∈ {u : C(X, X) | MapsTo u L U} :=
    sub (show (f, g) ∈ A ×ˢ D from ⟨hfA.1, hgD.2⟩)
  exact haU (hfg haL)

end Test

end TopologyByExample.OpenProblems.Solutions.CompactOpenPush

end
end _Consolidated_001
