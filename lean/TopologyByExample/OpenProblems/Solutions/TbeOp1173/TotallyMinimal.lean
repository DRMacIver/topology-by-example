/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1173.Defs
public import TopologyByExample.OpenProblems.Solutions.TbeOp1173.OpenMap
public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-!
# The plane motion group is totally minimal

Every continuous surjective homomorphism `φ` from `PlaneMotion = ℂ ⋊ 𝕋` onto a Hausdorff
topological group `H` is an open map. (A Hausdorff topological group with this property is called
*totally minimal*.)

As W. Xi and M. Shlossberg report (*C-minimal topological groups*, arXiv:2010.03208, Remark 3.12
and Example 3.13), the total minimality of the Euclidean motion groups `ℝⁿ ⋊ SO(n)`, `n ≥ 2`, is
due to M. Mayer (1997, Examples 2.6(i)); T. Banakh (*Categorically closed topological groups*,
2017, Theorem 13) gives another route; and the case `n = 2` answers Question 3.10(b) of Dikranjan
and Megrelishvili. Neither Mayer's nor Banakh's paper was read; the elementary argument below is
the agents' own and may differ from theirs.

## The argument

Let `D = { g | ‖g.z‖ ≤ 1 }`, a compact set containing the rotation subgroup. By the openness
criterion `isOpenMap_of_isCompact_image_mem_nhds` it suffices to show that `φ(D)` is a
neighbourhood of `1`. Suppose not. Then every neighbourhood `W` of `1` in `H` contains `φ(g)` for
some `g` with `‖g.z‖ > 1`. The commutator of `g` with the half-turn `(0, -1)` is the translation
by `c = -2 r⁻¹ z`, of length `> 2`, and its image lies in `W⁻¹ W'`, where `W'` is a conjugate of
`W`. Since the circle is compact, every neighbourhood `V₁` of `1` contains a neighbourhood that
stays inside `V₁` under conjugation by every `φ(0, t)` (a tube-lemma argument). Hence, for a
suitable `W`, the images of the translations by `t c` lie in `V₁` for all unit `t`. Every complex
number of modulus at most `2` is a sum of two unit complex numbers, so the translation by `1` is
the product of the translations by `t c` and `u c` for some unit `t, u`, and its image lies in
`V₁ V₁`. As `V₁` can be chosen inside any given neighbourhood `V`, the image of the translation
by `1` lies in every neighbourhood of `1`, so it is `1` because `H` is Hausdorff. Then `φ` kills
every translation, so `φ(G)` is the image of the rotations, which lie in `D`; thus `φ(D) = H`,
a contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

open Topology Filter Set Function Pointwise

/-- Every complex number of modulus at most `2` is the sum of two unit complex numbers. -/
theorem exists_circle_add_eq (v : ℂ) (hv : ‖v‖ ≤ 2) : ∃ t u : Circle, (t : ℂ) + u = v := by
  set α := Complex.arg v
  set β := Real.arccos (‖v‖ / 2)
  refine ⟨Circle.exp (α + β), Circle.exp (α - β), ?_⟩
  have h1 : -1 ≤ ‖v‖ / 2 := by linarith [norm_nonneg v]
  have h2 : ‖v‖ / 2 ≤ 1 := by linarith
  rw [Circle.coe_exp, Circle.coe_exp]
  calc Complex.exp (↑(α + β) * Complex.I) + Complex.exp (↑(α - β) * Complex.I)
      = Complex.exp (α * Complex.I) *
          (Complex.exp (β * Complex.I) + Complex.exp (-β * Complex.I)) := by
        rw [mul_add, ← Complex.exp_add, ← Complex.exp_add]
        push_cast
        ring_nf
    _ = Complex.exp (α * Complex.I) * (2 * Complex.cos β) := by rw [Complex.two_cos]
    _ = ‖v‖ * Complex.exp (α * Complex.I) := by
        rw [← Complex.ofReal_cos, Real.cos_arccos h1 h2]
        push_cast
        ring
    _ = v := Complex.norm_mul_exp_arg_mul_I v

/-- **Total minimality of `ℂ ⋊ 𝕋`.** Every continuous surjective homomorphism from the plane
motion group onto a Hausdorff topological group is an open map. -/
theorem isOpenMap_of_continuous_surjective {H : Type*} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [T2Space H] (φ : PlaneMotion →* H) (hφ : Continuous φ)
    (hs : Surjective φ) : IsOpenMap φ := by
  refine isOpenMap_of_isCompact_image_mem_nhds φ hφ (isCompact_closedBall_z 1) ?_
  by_contra hD
  set ψ : Circle → H := fun t ↦ φ (rot t) with hψdef
  have hψ : Continuous ψ := hφ.comp continuous_rot
  -- every neighbourhood of `1` contains the image of a long element
  have hi : ∀ W ∈ 𝓝 (1 : H), ∃ g : PlaneMotion, φ g ∈ W ∧ 1 < ‖g.z‖ := by
    intro W hW
    by_contra hcon
    push Not at hcon
    apply hD
    refine mem_of_superset hW fun h hh ↦ ?_
    obtain ⟨g, rfl⟩ := hs h
    exact ⟨g, hcon g hh, rfl⟩
  -- conjugation by the rotations is uniformly continuous at `1`
  have tube : ∀ V ∈ 𝓝 (1 : H),
      {h : H | ∀ t : Circle, ψ t * h * (ψ t)⁻¹ ∈ V} ∈ 𝓝 (1 : H) := by
    intro V hV
    have := (isCompact_univ (X := Circle)).eventually_forall_of_forall_eventually
      (x₀ := (1 : H)) (P := fun h t ↦ ψ t * h * (ψ t)⁻¹ ∈ V) ?_
    · filter_upwards [this] with h hh t using hh t (mem_univ t)
    intro t _
    have hc : Continuous fun p : H × Circle ↦ ψ p.2 * p.1 * (ψ p.2)⁻¹ := by fun_prop
    exact hc.continuousAt.preimage_mem_nhds (by simpa using hV)
  have hconj : ∀ (t : Circle) (z : ℂ), φ (trans (t * z)) = ψ t * φ (trans z) * (ψ t)⁻¹ := by
    intro t z
    rw [← rot_mul_trans_mul_rot_inv]
    simp [hψdef, map_mul, map_inv]
  -- the image of the translation by `1` lies in every neighbourhood of `1`
  have hii : ∀ V ∈ 𝓝 (1 : H), φ (trans 1) ∈ V := by
    intro V hV
    obtain ⟨V₁, hV₁o, hV₁1, hV₁V⟩ := exists_open_nhds_one_mul_subset hV
    have hS := tube V₁ (hV₁o.mem_nhds hV₁1)
    obtain ⟨V₃, hV₃o, hV₃1, hV₃S⟩ := exists_open_nhds_one_mul_subset hS
    have hV₂ : V₃ ∩ V₃⁻¹ ∈ 𝓝 (1 : H) :=
      inter_mem (hV₃o.mem_nhds hV₃1) (inv_mem_nhds_one H (hV₃o.mem_nhds hV₃1))
    obtain ⟨g, hgW, hg⟩ := hi _ (tube _ hV₂)
    have ha : φ g ∈ V₃ ∩ V₃⁻¹ := by simpa [hψdef, show rot 1 = 1 from rfl] using hgW 1
    have hb := hgW (-1)
    set c : ℂ := -2 * ((g.r : ℂ)⁻¹ * g.z) with hc
    have hkey : g⁻¹ * (rot (-1) * g * (rot (-1))⁻¹) = trans c := by
      ext
      · simp [hc]
        ring
      · simp
    have hcS : φ (trans c) ∈ {h : H | ∀ t : Circle, ψ t * h * (ψ t)⁻¹ ∈ V₁} := by
      rw [← hkey, map_mul, map_inv]
      refine hV₃S (Set.mul_mem_mul ha.2 ?_)
      simpa [hψdef, map_mul, map_inv] using hb.1
    have hcnorm : ‖c‖ = 2 * ‖g.z‖ := by simp [hc]
    have hc0 : c ≠ 0 := by
      intro h0
      rw [h0, norm_zero] at hcnorm
      linarith
    obtain ⟨t, u, htu⟩ := exists_circle_add_eq c⁻¹ (by
      rw [norm_inv, hcnorm]
      have : (1 : ℝ) ≤ 2 * ‖g.z‖ := by linarith
      calc (2 * ‖g.z‖)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ this
        _ ≤ 2 := by norm_num)
    have h1 : trans 1 = trans (t * c) * trans (u * c) := by
      rw [← trans_add, ← add_mul, htu, inv_mul_cancel₀ hc0]
    rw [h1, map_mul, hconj, hconj]
    exact hV₁V (Set.mul_mem_mul (hcS t) (hcS u))
  have h1 : φ (trans 1) = 1 := by
    by_contra hne
    exact hii _ (isOpen_compl_singleton.mem_nhds (Ne.symm hne)) rfl
  -- hence `φ` kills every translation
  have hrot : ∀ t : Circle, φ (trans t) = 1 := by
    intro t
    have := hconj t 1
    rw [mul_one] at this
    rw [this, h1]
    simp
  have hdisc : ∀ v : ℂ, ‖v‖ ≤ 2 → φ (trans v) = 1 := by
    intro v hv
    obtain ⟨t, u, rfl⟩ := exists_circle_add_eq v hv
    rw [trans_add, map_mul, hrot, hrot, one_mul]
  have hall : ∀ w : ℂ, φ (trans w) = 1 := by
    intro w
    obtain ⟨n, hn⟩ := exists_nat_ge (‖w‖ / 2)
    have hpos : (0 : ℝ) < n + 1 := by positivity
    have hw : w = ((n + 1 : ℕ) : ℂ) * (w / ((n + 1 : ℕ) : ℂ)) := by
      field_simp
    rw [hw, trans_nsmul, map_pow, hdisc, one_pow]
    rw [norm_div, Complex.norm_natCast, div_le_iff₀ (by exact_mod_cast hpos)]
    push_cast
    linarith
  -- so the image of `D` is everything
  apply hD
  have : φ '' {g : PlaneMotion | ‖g.z‖ ≤ 1} = univ := by
    refine eq_univ_of_forall fun h ↦ ?_
    obtain ⟨g, rfl⟩ := hs h
    refine ⟨rot g.r, by simp, ?_⟩
    conv_rhs => rw [eq_trans_mul_rot g]
    rw [map_mul, hall, one_mul]
  rw [this]
  exact univ_mem

end TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion
