/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import Mathlib.Topology.Algebra.Order.Field
import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1
import TopologyByExample.OpenProblems.Resolved.RecentProgress2
import Mathlib.Analysis.Real.Hyperreal

/-!
# The affine group of an ordered field

Let `K` be an ordered field with the order topology. The affine group `K ⋊ Kˣ` is a minimal
Hausdorff group. It is Raĭkov complete if the additive group of `K` is complete. If each sequence of
positive elements of `K` has a positive lower bound, then all `G_δ` sets of the group are
open, although the disjoint open sets of all pairs `(b, a)` with `b > 0` and with `b < 0` both have
the neutral element in their closures; so the group is not a Moscow space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.AffineOrdered

variable (K : Type) [Field K]

/-- The affine group: pairs of a translation and a dilation. -/
def Aff := K × {x : K // x ≠ 0}

variable {K}

instance : Group (Aff K) where
  one := (0, ⟨1, one_ne_zero⟩)
  mul x y := (x.1 + x.2.val * y.1, ⟨x.2.val * y.2.val, mul_ne_zero x.2.property y.2.property⟩)
  inv x := (-(x.2.val⁻¹ * x.1), ⟨x.2.val⁻¹, inv_ne_zero x.2.property⟩)
  mul_assoc x y z := by
    apply Prod.ext
    · change (x.1 + x.2.val * y.1) + (x.2.val * y.2.val) * z.1 =
        x.1 + x.2.val * (y.1 + y.2.val * z.1)
      ring
    · exact Subtype.ext (mul_assoc ..)
  one_mul x := by
    apply Prod.ext
    · change 0 + 1 * x.1 = x.1
      rw [one_mul, zero_add]
    · exact Subtype.ext (one_mul _)
  mul_one x := by
    apply Prod.ext
    · change x.1 + x.2.val * 0 = x.1
      rw [mul_zero, add_zero]
    · exact Subtype.ext (mul_one _)
  inv_mul_cancel x := by
    apply Prod.ext
    · exact neg_add_cancel _
    · exact Subtype.ext (inv_mul_cancel₀ x.2.property)

theorem mul_fst (x y : Aff K) : (x * y).1 = x.1 + x.2.val * y.1 := rfl

theorem mul_snd (x y : Aff K) : (x * y).2.val = x.2.val * y.2.val := rfl

theorem inv_fst (x : Aff K) : (x⁻¹).1 = -(x.2.val⁻¹ * x.1) := rfl

theorem inv_snd (x : Aff K) : (x⁻¹).2.val = x.2.val⁻¹ := rfl

theorem one_fst : (1 : Aff K).1 = 0 := rfl

theorem one_snd : (1 : Aff K).2.val = 1 := rfl

section Topology

variable [TopologicalSpace K]

instance : TopologicalSpace (Aff K) := inferInstanceAs (TopologicalSpace (K × {x : K // x ≠ 0}))

/-- The group is a product as a space. -/
def coords : Aff K ≃ₜ K × {x : K // x ≠ 0} := Homeomorph.refl _

theorem continuous_fst' : Continuous fun x : Aff K ↦ x.1 :=
  continuous_fst (X := K) (Y := {x : K // x ≠ 0})

theorem continuous_snd' : Continuous fun x : Aff K ↦ x.2.val :=
  continuous_subtypeVal.comp (continuous_snd (X := K) (Y := {x : K // x ≠ 0}))

theorem tendsto_iff {α : Type*} {l : Filter α} {u : α → Aff K} {x : Aff K} :
    Tendsto u l (𝓝 x) ↔ Tendsto (fun i ↦ (u i).1) l (𝓝 x.1) ∧
      Tendsto (fun i ↦ (u i).2.val) l (𝓝 x.2.val) := by
  refine ⟨fun h ↦ ⟨(continuous_fst'.tendsto x).comp h, (continuous_snd'.tendsto x).comp h⟩,
    fun ⟨h1, h2⟩ ↦ ?_⟩
  exact h1.prodMk_nhds (tendsto_subtype_rng.2 h2)

instance [IsTopologicalRing K] [ContinuousInv₀ K] : IsTopologicalGroup (Aff K) where
  continuous_mul := by
    have b : Continuous (fun x : Aff K ↦ x.1) := continuous_fst'
    have a : Continuous (fun x : Aff K ↦ x.2.val) := continuous_snd'
    exact ((b.comp continuous_fst).add
      ((a.comp continuous_fst).mul (b.comp continuous_snd))).prodMk
        (((a.comp continuous_fst).mul (a.comp continuous_snd)).subtype_mk _)
  continuous_inv := by
    have b : Continuous (fun x : Aff K ↦ x.1) := continuous_fst'
    have a : Continuous (fun x : Aff K ↦ x.2.val) := continuous_snd'
    have ai := a.inv₀ (fun x ↦ x.2.property)
    exact (ai.mul b).neg.prodMk (ai.subtype_mk _)

instance [T2Space K] : T2Space (Aff K) := inferInstanceAs (T2Space (K × {x : K // x ≠ 0}))

end Topology

variable [LinearOrder K] [IsStrictOrderedRing K] [TopologicalSpace K] [OrderTopology K]

theorem not_discrete : ¬ DiscreteTopology K := by
  intro hd
  obtain ⟨r, hr, hs⟩ := (nhds_basis_abs_sub_lt (0 : K)).mem_iff.mp
    ((isOpen_discrete ({0} : Set K)).mem_nhds (mem_singleton (0 : K)))
  have hp : 0 < r / 2 := half_pos hr
  have bad : r / 2 = 0 := hs (a := r / 2) (by
    change |r / 2 - 0| < r
    rw [sub_zero, abs_of_pos hp]
    exact half_lt_self hr)
  exact hp.ne' bad

/-- The affine group is minimal. -/
theorem isMinimalGroup : IsMinimalGroup (Aff K) :=
  Solutions.TbeOp4194.proved K inferInstance not_discrete
    continuous_add continuous_neg continuous_mul
    (fun _ hx ↦ (continuousAt_inv₀ hx).continuousWithinAt)
    (Solutions.TbeOp3286.ordered_strict K) (Aff K) coords inferInstance (fun _ _ ↦ ⟨rfl, rfl⟩)

/-- Completeness of the additive group, in terms of filters. -/
def Complete (K : Type) [Field K] [TopologicalSpace K] : Prop :=
  ∀ F : Filter K, F.NeBot → Tendsto (fun p : K × K ↦ p.2 - p.1) (F ×ˢ F) (𝓝 0) → ∃ x, F ≤ 𝓝 x

theorem tendsto_bdd_mul {α : Type*} {l : Filter α} {u v : α → K} {c : K} (hc : 0 < c)
    (hu : ∀ᶠ i in l, |u i| ≤ c) (hv : Tendsto v l (𝓝 0)) :
    Tendsto (fun i ↦ u i * v i) l (𝓝 0) := by
  refine (nhds_basis_abs_sub_lt (0 : K)).tendsto_right_iff.2 fun ε hε ↦ ?_
  filter_upwards [hu, (nhds_basis_abs_sub_lt (0 : K)).tendsto_right_iff.1 hv (ε / c)
    (div_pos hε hc)] with i h1 h2
  have h2' : |v i| < ε / c := by simpa using h2
  change |u i * v i - 0| < ε
  rw [sub_zero, abs_mul]
  calc |u i| * |v i| ≤ c * |v i| := mul_le_mul_of_nonneg_right h1 (abs_nonneg _)
    _ < c * (ε / c) := mul_lt_mul_of_pos_left h2' hc
    _ = ε := mul_div_cancel₀ ε hc.ne'

/-- The affine group of a complete field is Raĭkov complete. -/
theorem isRaikovCompleteGroup (hK : Complete K) : IsRaikovCompleteGroup (Aff K) := by
  refine ⟨inferInstance, inferInstance, fun H _ _ φ _ _ hφ ↦ isClosed_of_closure_subset
    fun h hh ↦ ?_⟩
  let F : Filter (Aff K) := comap φ (𝓝 h)
  have hF : F.NeBot := comap_neBot_iff_frequently.2 (mem_closure_iff_frequently.1 hh)
  have hFh : Tendsto φ F (𝓝 h) := tendsto_comap
  have h1 : Tendsto (fun p : Aff K × Aff K ↦ p.1⁻¹ * p.2) (F ×ˢ F) (𝓝 1) := by
    rw [hφ.isInducing.nhds_eq_comap, map_one, tendsto_comap_iff]
    have := (hFh.comp tendsto_fst).inv.mul (hFh.comp (tendsto_snd (f := F) (g := F)))
    rw [inv_mul_cancel] at this
    exact this.congr fun p ↦ by simp
  obtain ⟨h2, h3⟩ := tendsto_iff.1 h1
  have h2' : Tendsto (fun p : Aff K × Aff K ↦ p.1.2.val⁻¹ * (p.2.1 - p.1.1)) (F ×ˢ F) (𝓝 0) :=
    h2.congr fun p ↦ by rw [mul_fst, inv_fst, inv_snd]; ring
  have h3' : Tendsto (fun p : Aff K × Aff K ↦ p.1.2.val⁻¹ * p.2.2.val - 1) (F ×ˢ F) (𝓝 0) := by
    have := h3.sub_const 1
    rw [one_snd, sub_self] at this
    exact this
  -- the dilations are bounded, and bounded away from zero
  obtain ⟨x₀, hx₀⟩ : ∃ x₀ : Aff K, ∀ᶠ y in F, |x₀.2.val⁻¹ * y.2.val - 1| < 1 / 2 := by
    have h4 := (nhds_basis_abs_sub_lt (0 : K)).tendsto_right_iff.1 h3' (1 / 2) one_half_pos
    obtain ⟨x, hx⟩ := h4.curry.exists
    exact ⟨x, hx.mono fun y hy ↦ by simpa using hy⟩
  have ha₀ : 0 < |x₀.2.val| := abs_pos.2 x₀.2.property
  have hdiff : ∀ᶠ y in F, |y.2.val - x₀.2.val| < |x₀.2.val| / 2 := hx₀.mono fun y hy ↦ by
    have : y.2.val - x₀.2.val = x₀.2.val * (x₀.2.val⁻¹ * y.2.val - 1) := by
      field_simp [x₀.2.property]
    rw [this, abs_mul]
    calc |x₀.2.val| * _ < |x₀.2.val| * (1 / 2) := mul_lt_mul_of_pos_left hy ha₀
      _ = |x₀.2.val| / 2 := by ring
  have hbdd : ∀ᶠ p : Aff K × Aff K in F ×ˢ F, |p.1.2.val| ≤ 2 * |x₀.2.val| :=
    (tendsto_fst (f := F) (g := F)).eventually (p := fun y ↦ |y.2.val| ≤ 2 * |x₀.2.val|)
      (hdiff.mono fun y hy ↦ by
        have := abs_sub_abs_le_abs_sub y.2.val x₀.2.val
        linarith)
  have h5 : Tendsto (fun p : Aff K × Aff K ↦ p.2.1 - p.1.1) (F ×ˢ F) (𝓝 0) :=
    (tendsto_bdd_mul (by positivity) hbdd h2').congr fun p ↦ by
      rw [mul_inv_cancel_left₀ p.1.2.property]
  have h6 : Tendsto (fun p : Aff K × Aff K ↦ p.2.2.val - p.1.2.val) (F ×ˢ F) (𝓝 0) :=
    (tendsto_bdd_mul (by positivity) hbdd h3').congr fun p ↦ by
      rw [mul_sub, mul_inv_cancel_left₀ p.1.2.property, mul_one]
  obtain ⟨b, hb⟩ := hK (map (fun x : Aff K ↦ x.1) F) inferInstance (by
    rw [prod_map_map_eq, tendsto_map'_iff]
    exact h5)
  obtain ⟨a, ha⟩ := hK (map (fun x : Aff K ↦ x.2.val) F) inferInstance (by
    rw [prod_map_map_eq, tendsto_map'_iff]
    exact h6)
  have ha' : Tendsto (fun x : Aff K ↦ x.2.val) F (𝓝 a) := ha
  have ha0 : a ≠ 0 := by
    rintro rfl
    have h7 : |(0 : K) - x₀.2.val| ≤ |x₀.2.val| / 2 :=
      le_of_tendsto ((ha'.sub_const _).abs) (hdiff.mono fun _ h ↦ h.le)
    rw [zero_sub, abs_neg] at h7
    linarith
  have h8 : Tendsto id F (𝓝 ((b, ⟨a, ha0⟩) : Aff K)) := tendsto_iff.2 ⟨hb, ha'⟩
  exact ⟨_, tendsto_nhds_unique ((hφ.continuous.tendsto _).comp h8) hFh⟩

/-- Sequences of positive elements have positive lower bounds. -/
def Uncountable' (K : Type) [Field K] [LinearOrder K] : Prop :=
  ∀ r : ℕ → K, (∀ n, 0 < r n) → ∃ δ, 0 < δ ∧ ∀ n, δ < r n

/-- All `G_δ` sets of the affine group are open. -/
theorem isPSpace (hK : Uncountable' K) : IsPSpace (Aff K) := by
  have h1 : IsPSpace K := by
    intro U hU
    refine isOpen_iff_mem_nhds.2 fun x hx ↦ ?_
    choose r hr hsub using fun n ↦ (nhds_basis_abs_sub_lt x).mem_iff.1
      ((hU n).mem_nhds (mem_iInter.1 hx n))
    obtain ⟨δ, hδ, small⟩ := hK r hr
    exact (nhds_basis_abs_sub_lt x).mem_iff.2
      ⟨δ, hδ, fun y hy ↦ mem_iInter.2 fun n ↦ hsub n (lt_trans hy (small n))⟩
  exact Solutions.TbeOp3286.prod_p h1 (Solutions.TbeOp3286.induced_p
    (f := (Subtype.val : {x : K // x ≠ 0} → K)) ⟨rfl⟩ h1)

/-- The affine group over the hyperreal numbers is minimal, but it is not a Moscow space. -/
theorem op3583 : ¬ RecentProgress2.ArhangelskiiMinimalGroupIsMoscow := by
  intro h
  have hP : IsPSpace (Aff Hyperreal) := isPSpace Solutions.TbeOp3286.common_radius
  have key : ∀ ε : Hyperreal, 0 < ε → ∃ x : Hyperreal, (0 < x ∧ |x - 0| < ε) ∧ |-x - 0| < ε :=
    fun ε hε ↦ ⟨ε / 2, ⟨half_pos hε, by
      rw [sub_zero, abs_of_pos (half_pos hε)]
      exact half_lt_self hε⟩, by
      rw [sub_zero, abs_neg, abs_of_pos (half_pos hε)]
      exact half_lt_self hε⟩
  have hcont : Continuous fun x : Hyperreal ↦ ((x, ⟨1, one_ne_zero⟩) : Aff Hyperreal) :=
    continuous_id.prodMk continuous_const
  have hU : IsOpen {x : Aff Hyperreal | 0 < x.1} := isOpen_lt continuous_const continuous_fst'
  have hV : IsOpen {x : Aff Hyperreal | x.1 < 0} := isOpen_lt continuous_fst' continuous_const
  have h1 : (1 : Aff Hyperreal) ∈ closure {x : Aff Hyperreal | 0 < x.1} := by
    refine mem_closure_iff_nhds.2 fun W hW ↦ ?_
    obtain ⟨ε, hε, hεW⟩ := (nhds_basis_abs_sub_lt (0 : Hyperreal)).mem_iff.1
      (hcont.continuousAt (x := 0) hW)
    obtain ⟨x, ⟨hx, hx'⟩, -⟩ := key ε hε
    exact ⟨_, hεW hx', hx⟩
  obtain ⟨P, hPG, h1P, hPU⟩ := h (Aff Hyperreal) inferInstance inferInstance isMinimalGroup _
    hU
    1 h1
  have hPo : IsOpen P := by
    obtain ⟨T, hT, hTc, rfl⟩ := hPG
    rcases T.eq_empty_or_nonempty with rfl | hne
    · simp
    · obtain ⟨u, rfl⟩ := hTc.exists_eq_range hne
      rw [sInter_range]
      exact hP u fun n ↦ hT _ ⟨n, rfl⟩
  obtain ⟨ε, hε, hεW⟩ := (nhds_basis_abs_sub_lt (0 : Hyperreal)).mem_iff.1
    (hcont.continuousAt (x := 0) (hPo.mem_nhds h1P))
  obtain ⟨x, ⟨hx, -⟩, hx'⟩ := key ε hε
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.1 (hPU (hεW hx')) _
    (hV.mem_nhds (show -x < 0 from neg_neg_of_pos hx))
  exact lt_asymm (show y.1 < 0 from hy) hy'

end TopologyByExample.OpenProblems.Resolved.AffineOrdered
