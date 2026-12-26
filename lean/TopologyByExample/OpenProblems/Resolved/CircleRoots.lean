/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.Complex.Tietze
import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.MetricSpace.Basic
import TopologyByExample.OpenProblems.Resolved.CircleLogs
import Mathlib.Tactic

/-!
# Roots of maps to the circle

A closed subset `L` of `Y × [0, 1]` is said to cut the product if each neighbourhood of `L` contains
the complement of the union of two disjoint open sets which contain `Y × {0}` and `Y × {1}`. Let `Y`
be a compact metric space and let `g` be a map of `Y` to the circle. We prove: if the composition
of `g` with the projection has a continuous `m`-th root on a closed set which cuts the product,
then `g` has a continuous `m`-th root.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CircleRoots

/-- Every neighbourhood of `L` separates the bottom of the product from the top. -/
def Cuts {Y : Type*} [TopologicalSpace Y] (L : Set (Y × unitInterval)) : Prop :=
  ∀ O : Set (Y × unitInterval), IsOpen O → L ⊆ O → ∃ A B : Set (Y × unitInterval),
    IsOpen A ∧ IsOpen B ∧ Disjoint A B ∧ A ∪ B ∪ O = univ ∧ (∀ y, (y, 0) ∈ A) ∧ ∀ y, (y, 1) ∈ B

section Extension

variable {Z : Type*} [TopologicalSpace Z]

/-- The argument of the quotient of two close maps is continuous. -/
theorem continuousOn_arg_div {S : Set Z} {f g : Z → Circle} (hf : ContinuousOn f S)
    (hg : ContinuousOn g S) (h : ∀ x ∈ S, dist (f x) (g x) < 1) :
    ContinuousOn (fun x ↦ Complex.arg (f x / g x : Circle)) S := by
  intro x hx
  have h1 : dist (f x / g x) 1 < 1 := by
    rw [CircleLogs.dist_div_one]
    exact h x hx
  have h2 : ((f x / g x : Circle) : ℂ) ∈ Complex.slitPlane := by
    left
    rw [CircleLogs.dist_eq_norm_sub] at h1
    have h3 := (Complex.abs_re_le_norm _).trans_lt h1
    rw [Complex.sub_re, Circle.coe_one, Complex.one_re, abs_lt] at h3
    linarith [h3.1]
  exact ContinuousAt.comp_continuousWithinAt (f := fun x ↦ ((f x / g x : Circle) : ℂ))
    (Complex.continuousAt_arg h2)
    (continuous_subtypeVal.continuousAt.comp_continuousWithinAt ((hf x hx).div' (hg x hx)))

variable [NormalSpace Z]

/-- A map of a closed set to the circle extends to a neighbourhood. -/
theorem exists_extend_nhds {L : Set Z} (hL : IsClosed L) {r : Z → Circle} (hr : ContinuousOn r L) :
    ∃ (O : Set Z) (z : Z → Circle), IsOpen O ∧ L ⊆ O ∧ ContinuousOn z O ∧ ∀ x ∈ L, z x = r x := by
  classical
  obtain ⟨G, hG⟩ := ContinuousMap.exists_restrict_eq hL
    (⟨fun x : L ↦ (r x : ℂ), continuous_subtypeVal.comp hr.domRestrict⟩ : C(L, ℂ))
  have hG' : ∀ x ∈ L, G x = r x := fun x hx ↦ congrArg (fun f ↦ f ⟨x, hx⟩) hG
  have hu : ∀ w : ℂ, w ≠ 0 → w / ‖w‖ ∈ Submonoid.unitSphere ℂ := fun w hw ↦ by
    refine mem_sphere_zero_iff_norm.2 ?_
    rw [norm_div, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 hw)]
  let z : Z → Circle := fun x ↦ if h : G x ≠ 0 then ⟨G x / ‖G x‖, hu _ h⟩ else 1
  have hz : ∀ x, G x ≠ 0 → (z x : ℂ) = G x / ‖G x‖ := fun x hx ↦ by
    simp [z, hx]
  refine ⟨{x | G x ≠ 0}, z, isOpen_ne_fun G.continuous continuous_const, fun x hx ↦ ?_, ?_,
    fun x hx ↦ ?_⟩
  · change G x ≠ 0
    rw [hG' x hx]
    exact Circle.coe_ne_zero _
  · refine (IsInducing.subtypeVal (t := {w | w ∈ Submonoid.unitSphere ℂ})).continuousOn_iff.2 ?_
    refine ContinuousOn.congr (f := fun x ↦ G x / ‖G x‖) ?_ fun x hx ↦ hz x hx
    exact G.continuous.continuousOn.div (by fun_prop) fun x hx ↦
      Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 hx)
  · refine Subtype.ext ?_
    have h1 : G x ≠ 0 := by
      rw [hG' x hx]
      exact Circle.coe_ne_zero _
    rw [hz x h1, hG' x hx, Circle.norm_coe, Complex.ofReal_one, div_one]

/-- A root of a map on a closed set extends to a root on a neighbourhood. -/
theorem exists_root_nhds {L : Set Z} (hL : IsClosed L) {g r : Z → Circle} (hg : Continuous g)
    (hr : ContinuousOn r L) {m : ℕ} (hm : m ≠ 0) (h : ∀ x ∈ L, r x ^ m = g x) :
    ∃ (O : Set Z) (z : Z → Circle), IsOpen O ∧ L ⊆ O ∧ ContinuousOn z O ∧
      ∀ x ∈ O, z x ^ m = g x := by
  obtain ⟨O, z, hO, hLO, hz, hzr⟩ := exists_extend_nhds hL hr
  have hd : ContinuousOn (fun x ↦ dist (g x) (z x ^ m)) O := 
    continuous_dist.comp_continuousOn (hg.continuousOn.prodMk (hz.pow m))
  refine ⟨O ∩ (fun x ↦ dist (g x) (z x ^ m)) ⁻¹' Iio 1,
    fun x ↦ z x * Circle.exp (Complex.arg (g x / z x ^ m : Circle) / m),
    hd.isOpen_inter_preimage hO isOpen_Iio, fun x hx ↦ ⟨hLO hx, ?_⟩, ?_, fun x hx ↦ ?_⟩
  · change dist (g x) (z x ^ m) < 1
    rw [hzr x hx, h x hx, dist_self]
    exact one_pos
  · refine (hz.mono inter_subset_left).mul (Circle.exp.continuous.comp_continuousOn ?_)
    exact (continuousOn_arg_div hg.continuousOn ((hz.pow m).mono inter_subset_left)
      fun x hx ↦ hx.2).div_const _
  · have hm' : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hm
    rw [mul_pow, ← Circle.exp_nsmul, nsmul_eq_mul, mul_div_cancel₀ _ hm', Circle.exp_arg,
      mul_div_cancel]

end Extension

/-- A map of a product with an interval to the circle differs by a real function from its
restriction to the bottom. -/
theorem exists_log_prod {Y : Type*} [TopologicalSpace Y] {F : Y × unitInterval → Circle}
    (hF : Continuous F) : ∃ G : Y × unitInterval → ℝ, Continuous G ∧ (∀ y, G (y, 0) = 0) ∧
      ∀ y s, F (y, s) = F (y, 0) * Circle.exp (G (y, s)) := by
  let H : C(unitInterval × Y, Circle) := ⟨fun p ↦ F (p.2, p.1) / F (p.2, 0), by fun_prop⟩
  have h0 : ∀ y, H (0, y) = Circle.exp ((ContinuousMap.const Y (0 : ℝ)) y) := fun y ↦ by
    simp [H]
  let G := Circle.isCoveringMap_exp.liftHomotopy H (ContinuousMap.const Y (0 : ℝ)) h0
  refine ⟨fun p ↦ G (p.2, p.1), by fun_prop, fun y ↦ ?_, fun y s ↦ ?_⟩
  · exact Circle.isCoveringMap_exp.liftHomotopy_zero H _ h0 y
  · have h1 := congrFun (Circle.isCoveringMap_exp.liftHomotopy_lifts H _ h0) (s, y)
    change Circle.exp (G (s, y)) = F (y, s) / F (y, 0) at h1
    rw [h1, mul_div_cancel]

section Transport

variable {Y : Type*} [TopologicalSpace Y]

/-- The points over which a compact set lies in an open set form an open set. -/
theorem isOpen_forall_mem {U : Set (Y × unitInterval)} (hU : IsOpen U) {K : Set unitInterval}
    (hK : IsCompact K) : IsOpen {y : Y | ∀ t ∈ K, (y, t) ∈ U} := by
  refine isOpen_iff_mem_nhds.2 fun y hy ↦ ?_
  obtain ⟨V, W, hV, -, hyV, hKW, h⟩ := generalized_tube_lemma (isCompact_singleton (x := y)) hK hU
    (by rintro ⟨a, t⟩ ⟨rfl, ht⟩; exact hy t ht)
  exact mem_of_superset (hV.mem_nhds (hyV rfl)) fun a ha t ht ↦ h ⟨ha, hKW ht⟩

/-- One step of the transport: a map which is defined over `U` at the height `s` is moved to the
height `s'`. -/
theorem exists_step {U V : Set (Y × unitInterval)} (hU : IsOpen U) (hV : IsOpen V)
    {z : Y × unitInterval → Circle} (hz : ContinuousOn z (U ∩ V)) {s s' : unitInterval}
    (hUV : ∀ y, (∀ t ∈ uIcc s s', (y, t) ∈ U) ∨ ∀ t ∈ uIcc s s', (y, t) ∈ V) {w v : Y → Circle}
    (hw : ContinuousOn w {y | (y, s) ∈ U}) (hv : ContinuousOn v {y | (y, s) ∈ V})
    (hwv : ∀ y, (y, s) ∈ U → (y, s) ∈ V → w y = z (y, s) * v y)
    (hzc : ∀ y, (∀ t ∈ uIcc s s', (y, t) ∈ U ∩ V) → z (y, s) = z (y, s')) :
    ∃ w' : Y → Circle, ContinuousOn w' {y | (y, s') ∈ U} ∧
      (∀ y, (∀ t ∈ uIcc s s', (y, t) ∈ U) → w' y = w y) ∧
      ∀ y, (∀ t ∈ uIcc s s', (y, t) ∈ V) → (y, s') ∈ U → w' y = z (y, s') * v y := by
  classical
  let P : Set Y := {y | ∀ t ∈ uIcc s s', (y, t) ∈ U}
  let Q : Set Y := {y | ∀ t ∈ uIcc s s', (y, t) ∈ V}
  have hP : IsOpen P := isOpen_forall_mem hU isCompact_uIcc
  have hQ : IsOpen Q := isOpen_forall_mem hV isCompact_uIcc
  let w' : Y → Circle := fun y ↦ if y ∈ P then w y else z (y, s') * v y
  have h1 : ∀ y ∈ P, w' y = w y := fun y hy ↦ by simp [w', hy]
  have h2 : ∀ y ∈ Q, (y, s') ∈ U → w' y = z (y, s') * v y := fun y hy _ ↦ by
    by_cases hyP : y ∈ P
    · rw [h1 y hyP, hwv y (hyP s left_mem_uIcc) (hy s left_mem_uIcc),
        hzc y fun t ht ↦ ⟨hyP t ht, hy t ht⟩]
    · simp [w', hyP]
  refine ⟨w', fun y hy ↦ ?_, h1, h2⟩
  rcases hUV y with hyP | hyQ
  · refine ContinuousAt.continuousWithinAt ?_
    have h3 : ContinuousAt w y := (hw y (hyP s left_mem_uIcc)).continuousAt
      ((hU.preimage (Continuous.prodMk_left s)).mem_nhds (hyP s left_mem_uIcc))
    exact h3.congr (mem_of_superset (hP.mem_nhds hyP) fun a ha ↦ (h1 a ha).symm)
  · refine ContinuousAt.continuousWithinAt ?_
    have hUy : {y | (y, s') ∈ U} ∈ 𝓝 y := (hU.preimage (Continuous.prodMk_left s')).mem_nhds hy
    have h3 : ContinuousAt v y := (hv y (hyQ s left_mem_uIcc)).continuousAt
      ((hV.preimage (Continuous.prodMk_left s)).mem_nhds (hyQ s left_mem_uIcc))
    have h4 : ContinuousAt (fun a ↦ z (a, s')) y :=
      ContinuousAt.comp (f := fun a ↦ (a, s')) (hz.continuousAt
        ((hU.inter hV).mem_nhds ⟨hy, hyQ s' right_mem_uIcc⟩)) (by fun_prop)
    exact (h4.mul h3).congr (mem_of_superset (Filter.inter_mem hUy (hQ.mem_nhds hyQ))
      fun a ha ↦ (h2 a ha.2 ha.1).symm)

theorem finite_roots {m : ℕ} (hm : m ≠ 0) (a : Circle) : {w : Circle | w ^ m = a}.Finite := by
  refine ((Polynomial.nthRoots m (a : ℂ)).toFinset.finite_toSet.preimage
    (f := ((↑) : Circle → ℂ)) Subtype.val_injective.injOn).subset fun w hw ↦ ?_
  have hw' : w ^ m = a := hw
  rw [mem_preimage, Finset.mem_coe, Multiset.mem_toFinset, Polynomial.mem_nthRoots (by omega),
    ← hw']
  exact (Circle.coe_pow w m).symm

/-- A root of a constant is constant on an interval. -/
theorem root_const {m : ℕ} (hm : m ≠ 0) {a : Circle} {f : unitInterval → Circle}
    {s s' : unitInterval} (hf : ContinuousOn f (uIcc s s')) (h : ∀ t ∈ uIcc s s', f t ^ m = a) :
    f s = f s' :=
  (finite_roots hm a).countable.isTotallyDisconnected _ (image_subset_iff.2 h)
    (isPreconnected_uIcc.image f hf) (mem_image_of_mem f left_mem_uIcc)
    (mem_image_of_mem f right_mem_uIcc)

/-- The data at the height `s`: a root `w` of `g` over `U` and a root `v` of one over `V`. -/
def State (g : Y → Circle) (m : ℕ) (U V : Set (Y × unitInterval)) (z : Y × unitInterval → Circle)
    (s : unitInterval) : Prop :=
  ∃ w v : Y → Circle, ContinuousOn w {y | (y, s) ∈ U} ∧ ContinuousOn v {y | (y, s) ∈ V} ∧
    (∀ y, (y, s) ∈ U → (y, s) ∈ V → w y = z (y, s) * v y) ∧ (∀ y, (y, s) ∈ U → w y ^ m = g y) ∧
    ∀ y, (y, s) ∈ V → v y ^ m = 1

theorem State.step {g : Y → Circle} {m : ℕ} (hm : m ≠ 0) {U V : Set (Y × unitInterval)}
    (hU : IsOpen U) (hV : IsOpen V) {z : Y × unitInterval → Circle} (hz : ContinuousOn z (U ∩ V))
    (hzg : ∀ p ∈ U ∩ V, z p ^ m = g p.1) {s s' : unitInterval}
    (hUV : ∀ y, (∀ t ∈ uIcc s s', (y, t) ∈ U) ∨ ∀ t ∈ uIcc s s', (y, t) ∈ V)
    (h : State g m U V z s) : State g m U V z s' := by
  obtain ⟨w, v, hw, hv, hwv, hwg, hv1⟩ := h
  have hzc : ∀ y, (∀ t ∈ uIcc s s', (y, t) ∈ U ∩ V) → z (y, s) = z (y, s') := fun y hy ↦
    root_const (f := fun t ↦ z (y, t)) hm (a := g y)
      (hz.comp (Continuous.prodMk_right y).continuousOn hy) fun t ht ↦ hzg _ (hy t ht)
  obtain ⟨w', hw', h1, h2⟩ := exists_step hU hV hz hUV hw hv hwv hzc
  obtain ⟨v', hv', h3, h4⟩ := exists_step (z := fun p ↦ (z p)⁻¹) hV hU
    (by rw [inter_comm]; exact hz.inv) (fun y ↦ (hUV y).symm) hv hw
    (fun y hy1 hy2 ↦ by rw [hwv y hy2 hy1, inv_mul_cancel_left])
    fun y hy ↦ by rw [hzc y fun t ht ↦ (hy t ht).symm]
  refine ⟨w', v', hw', hv', fun y hy1 hy2 ↦ ?_, fun y hy ↦ ?_, fun y hy ↦ ?_⟩
  · rcases hUV y with hy | hy
    · rw [h1 y hy, h4 y hy hy2, mul_inv_cancel_left]
    · rw [h2 y hy hy1, h3 y hy]
  · rcases hUV y with hy' | hy'
    · rw [h1 y hy', hwg y (hy' s left_mem_uIcc)]
    · rw [h2 y hy' hy, mul_pow, hv1 y (hy' s left_mem_uIcc), mul_one,
        hzg _ ⟨hy, hy' s' right_mem_uIcc⟩]
  · rcases hUV y with hy' | hy'
    · rw [h4 y hy' hy, mul_pow, hwg y (hy' s left_mem_uIcc), inv_pow,
        hzg _ ⟨hy' s' right_mem_uIcc, hy⟩, inv_mul_cancel]
    · rw [h3 y hy', hv1 y (hy' s left_mem_uIcc)]

end Transport

/-- If the composition of `g` with the projection has a root on a closed set which cuts the
product, then `g` has a root. -/
theorem exists_root {Y : Type*} [MetricSpace Y] [CompactSpace Y] {L : Set (Y × unitInterval)}
    (hL : IsClosed L) (hc : Cuts L) {g : Y → Circle} (hg : Continuous g) {m : ℕ} (hm : m ≠ 0)
    {r : Y × unitInterval → Circle} (hr : ContinuousOn r L) (h : ∀ p ∈ L, r p ^ m = g p.1) :
    ∃ R : Y → Circle, Continuous R ∧ ∀ y, R y ^ m = g y := by
  obtain ⟨O, z, hO, hLO, hz, hzg⟩ := exists_root_nhds hL (hg.comp continuous_fst) hr hm h
  obtain ⟨A, B, hA, hB, hAB, hcov, h0, h1⟩ := hc O hO hLO
  let U := A ∪ O
  let V := B ∪ O
  have hU : IsOpen U := hA.union hO
  have hV : IsOpen V := hB.union hO
  have hUVO : U ∩ V ⊆ O := by
    rintro p ⟨hp1 | hp1, hp2 | hp2⟩
    exacts [(disjoint_left.1 hAB hp1 hp2).elim, hp2, hp1, hp1]
  have hUVc : univ ⊆ ⋃ b : Bool, cond b U V := fun p _ ↦ by
    rcases hcov.ge (mem_univ p) with (hp | hp) | hp
    exacts [mem_iUnion.2 ⟨true, Or.inl hp⟩, mem_iUnion.2 ⟨false, Or.inl hp⟩,
      mem_iUnion.2 ⟨true, Or.inr hp⟩]
  obtain ⟨δ, hδ, hδU⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun b ↦ by cases b <;> assumption) hUVc
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ
  let σ : ℕ → unitInterval := fun j ↦ projIcc 0 1 zero_le_one (1 - (j : ℝ) * (1 / (N + 1)))
  have hσ : ∀ j, dist (σ j) (σ (j + 1)) < δ := fun j ↦ by
    refine lt_of_le_of_lt ?_ hN
    rw [Subtype.dist_eq]
    refine (Set.abs_projIcc_sub_projIcc (α := ℝ) zero_le_one).trans (le_of_eq ?_)
    push_cast
    rw [show 1 - (j : ℝ) * (1 / (N + 1)) - (1 - (j + 1) * (1 / (N + 1))) = 1 / (N + 1) by ring]
    exact abs_of_pos (by positivity)
  have hst : ∀ j, State g m U V z (σ j) := by
    intro j
    induction j with
    | zero =>
      have hs : σ 0 = 1 := by simp [σ]
      rw [hs]
      refine ⟨fun y ↦ z (y, 1), fun _ ↦ 1, ?_, continuousOn_const, fun y _ _ ↦ (mul_one _).symm,
        fun y hy ↦ hzg _ (hUVO ⟨hy, Or.inl (h1 y)⟩), fun _ _ ↦ one_pow m⟩
      exact hz.comp (Continuous.prodMk_left (1 : unitInterval)).continuousOn
        fun y hy ↦ hUVO ⟨hy, Or.inl (h1 y)⟩
    | succ j ih =>
      refine ih.step hm hU hV (hz.mono hUVO) (fun p hp ↦ hzg p (hUVO hp)) fun y ↦ ?_
      obtain ⟨b, hb⟩ := hδU (y, σ j) (mem_univ _)
      have hseg : ∀ t ∈ uIcc (σ j) (σ (j + 1)), (y, t) ∈ cond b U V := fun t ht ↦ hb <| by
        rw [Metric.mem_ball, Prod.dist_eq, dist_self, max_eq_right dist_nonneg, dist_comm]
        refine lt_of_le_of_lt ?_ (hσ j)
        rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq, abs_sub_comm,
          abs_sub_comm (σ j : ℝ)]
        have ht' : (t : ℝ) ∈ uIcc (σ j : ℝ) (σ (j + 1)) := by
          rcases mem_uIcc.1 ht with h | h
          exacts [mem_uIcc.2 (.inl h), mem_uIcc.2 (.inr h)]
        exact abs_sub_left_of_mem_uIcc ht'
      cases b
      exacts [Or.inr hseg, Or.inl hseg]
  have hs : σ (N + 1) = 0 := by
    have h2 : ((N : ℝ) + 1) * (1 / (N + 1)) = 1 := by field_simp
    have h3 : 1 - ((N + 1 : ℕ) : ℝ) * (1 / (N + 1)) = 0 := by
      push_cast
      rw [h2, sub_self]
    simp only [σ, h3]
    exact projIcc_left (zero_le_one' ℝ)
  obtain ⟨w, -, hw, -, -, hwg, -⟩ := hs ▸ hst (N + 1)
  have h2 : ∀ y, (y, (0 : unitInterval)) ∈ U := fun y ↦ Or.inl (h0 y)
  exact ⟨w, continuousOn_univ.1 (hw.mono fun y _ ↦ h2 y), fun y ↦ hwg y (h2 y)⟩

end TopologyByExample.OpenProblems.Resolved.CircleRoots
