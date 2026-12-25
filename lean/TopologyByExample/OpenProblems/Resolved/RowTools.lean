/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TkachukCpVol4

/-!
# Rows of linear homeomorphisms between function spaces

A continuous linear map from `C_p(X)` to `C_p(Y)` is given by a matrix with finitely supported
rows. We prove what we need about these matrices for a linear homeomorphism: the matrices of the map
and of its inverse are inverse to each other; the rows along a convergent sequence are bounded, and
their supports do not run through a locally finite family of open sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function Filter

namespace TopologyByExample.OpenProblems.Resolved.MutualClosed

open TopologyByExample.CpLinear

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The value of a finitely supported row at a function. -/
@[expose] def pair (r : X →₀ ℝ) (f : X → ℝ) : ℝ := ∑ x ∈ r.support, r x * f x

/-- The family `a` consists of the rows of a linear map from `C_p(X)` to `C_p(Y)`. -/
@[expose] def IsRows (a : Y → X →₀ ℝ) : Prop :=
  ∀ f : X → ℝ, Continuous f → Continuous fun y ↦ pair (a y) f

omit [TopologicalSpace X] in
theorem pair_eq_sum {r : X →₀ ℝ} {f : X → ℝ} {s : Finset X} (h : ∀ x ∉ s, r x * f x = 0) :
    pair r f = ∑ x ∈ s, r x * f x := by
  classical
  have h1 : pair r f = ∑ x ∈ r.support ∪ s, r x * f x :=
    Finset.sum_subset Finset.subset_union_left fun x _ hx ↦ by
      rw [Finsupp.notMem_support_iff.1 hx, zero_mul]
  exact h1.trans (Finset.sum_subset Finset.subset_union_right fun x _ hx ↦ h x hx).symm

omit [TopologicalSpace X] in
theorem pair_eq_single {r : X →₀ ℝ} {f : X → ℝ} {x : X} (h : ∀ x' ∈ r.support, x' ≠ x → f x' = 0) :
    pair r f = r x * f x := by
  rw [pair_eq_sum (s := {x}), Finset.sum_singleton]
  intro x' hx'
  by_cases h1 : x' ∈ r.support
  · rw [h x' h1 (by simpa using hx'), mul_zero]
  · rw [Finsupp.notMem_support_iff.1 h1, zero_mul]

/-- Bump functions in completely regular spaces. -/
theorem exists_bump [T35Space X] {x : X} {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ z, |f z| ≤ 1) ∧ (∀ z ∉ U, f z = 0) ∧ ∀ᶠ z in 𝓝 x, f z = 1 := by
  obtain ⟨g, hg, h0, h1⟩ := CompletelyRegularSpace.completely_regular_isOpen x (interior U)
    isOpen_interior (mem_interior_iff_mem_nhds.2 hU)
  have hg' : Continuous fun z ↦ (g z : ℝ) := continuous_subtypeVal.comp hg
  refine ⟨fun z ↦ min 1 (2 * (1 - (g z : ℝ))), by fun_prop, fun z ↦ ?_, fun z hz ↦ ?_, ?_⟩
  · have h2 := (g z).property.1
    have h3 := (g z).property.2
    exact abs_le.2 ⟨by have := le_min zero_le_one (by linarith : 0 ≤ 2 * (1 - (g z : ℝ))); linarith,
      min_le_left _ _⟩
  · have h2 : g z = 1 := h1 fun h ↦ hz (interior_subset h)
    simp [h2]
  · have h2 : ∀ᶠ z in 𝓝 x, (g z : ℝ) < 1 / 2 :=
      hg'.continuousAt.eventually_lt continuousAt_const (by rw [h0]; norm_num)
    filter_upwards [h2] with z hz
    exact min_eq_left (by linarith)

/-- Bump functions which vanish at given points. -/
theorem exists_bump_finset [T35Space X] {x : X} {U : Set X} (hU : U ∈ 𝓝 x) (s : Finset X) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ z ∉ U, f z = 0) ∧ f x = 1 ∧ ∀ z ∈ s, z ≠ x → f z = 0 := by
  classical
  have h1 : U ∩ (↑(s.erase x))ᶜ ∈ 𝓝 x :=
    inter_mem hU ((s.erase x).finite_toSet.isClosed.isOpen_compl.mem_nhds (by simp))
  obtain ⟨f, hf, -, h0, h2⟩ := exists_bump h1
  exact ⟨f, hf, fun z hz ↦ h0 z fun h ↦ hz h.1, h2.self_of_nhds, fun z hz hzx ↦
    h0 z fun h ↦ h.2 (by simp [hz, hzx])⟩

/-- Rows whose support meets an open set form an open set. -/
theorem IsRows.eventually_meets [T35Space X] {a : Y → X →₀ ℝ} (ha : IsRows a) {y : Y} {x : X}
    (hx : a y x ≠ 0) {U : Set X} (hU : U ∈ 𝓝 x) : ∀ᶠ y' in 𝓝 y, ∃ x' ∈ U, a y' x' ≠ 0 := by
  obtain ⟨f, hf, h0, h1, h2⟩ := exists_bump_finset hU (a y).support
  have h3 : pair (a y) f ≠ 0 := by rwa [pair_eq_single h2, h1, mul_one]
  filter_upwards [(ha f hf).continuousAt.eventually_ne h3] with y' hy'
  obtain ⟨x', -, h4⟩ := Finset.exists_ne_zero_of_sum_ne_zero hy'
  exact ⟨x', by_contra fun h ↦ h4 (by rw [h0 x' h, mul_zero]), left_ne_zero_of_mul h4⟩

/-- The supports of the rows along a convergent sequence do not run through a locally finite
family. -/
theorem IsRows.not_locallyFinite [T35Space X] {a : Y → X →₀ ℝ} (ha : IsRows a) {u : ℕ → Y} {y : Y}
    (hu : Tendsto u atTop (𝓝 y)) {x : ℕ → X} (hx : ∀ n, a (u n) (x n) ≠ 0) {U : ℕ → Set X}
    (hU : ∀ n, U n ∈ 𝓝 (x n)) (hf : LocallyFinite U) : False := by
  classical
  choose f hfc hf0 hf1 hf2 using fun n ↦ exists_bump_finset (hU n) (a (u n)).support
  have hsupp (n : ℕ) : support (f n) ⊆ U n := fun z hz ↦ by_contra fun h ↦ hz (hf0 n z h)
  have hlf : LocallyFinite fun n ↦ support (f n) := hf.subset hsupp
  let F (c : ℕ → ℝ) (z : X) : ℝ := ∑ᶠ n, c n * f n z
  have hfin (z : X) : {n | f n z ≠ 0}.Finite := hlf.point_finite z
  have hFs (c : ℕ → ℝ) (z : X) : F c z = ∑ n ∈ (hfin z).toFinset, c n * f n z :=
    finsum_eq_sum_of_support_subset _ fun n hn ↦ by
      simpa using right_ne_zero_of_mul hn
  have hFc (c : ℕ → ℝ) : Continuous (F c) :=
    continuous_finsum (fun n ↦ continuous_const.mul (hfc n))
      (hlf.subset fun n z hz ↦ right_ne_zero_of_mul hz)
  have hcont (n : ℕ) : Continuous fun c ↦ pair (a (u n)) (F c) := by
    refine continuous_finsetSum _ fun z _ ↦ continuous_const.mul ?_
    simp only [hFs]
    exact continuous_finsetSum _ fun m _ ↦ (continuous_apply m).mul continuous_const
  let A (m : ℕ) : Set (ℕ → ℝ) := ⋂ n, {c | |pair (a (u n)) (F c)| ≤ m}
  have hA (m : ℕ) : IsClosed (A m) :=
    isClosed_iInter fun n ↦ isClosed_le (hcont n).abs continuous_const
  have hcov : ⋃ m, A m = univ := eq_univ_of_forall fun c ↦ by
    have h1 := (((ha _ (hFc c)).tendsto y).comp hu).abs.bddAbove_range
    obtain ⟨C, hC⟩ := h1
    obtain ⟨m, hm⟩ := exists_nat_ge C
    exact mem_iUnion.2 ⟨m, mem_iInter.2 fun n ↦ (hC (mem_range_self n)).trans hm⟩
  obtain ⟨m, c, hc⟩ := nonempty_interior_of_iUnion_of_closed hA hcov
  rw [mem_interior_iff_mem_nhds, nhds_pi, Filter.mem_pi] at hc
  obtain ⟨I, hI, t, ht, hsub⟩ := hc
  obtain ⟨n, hn⟩ := hI.exists_notMem
  have h1 (r : ℝ) : |pair (a (u n)) (F c) + r * a (u n) (x n)| ≤ m := by
    have h2 : update c n (c n + r) ∈ A m := hsub fun k hk ↦ by
      have h2 : k ≠ n := fun h ↦ hn (by rwa [h] at hk)
      rw [update_of_ne h2]
      exact mem_of_mem_nhds (ht k)
    have h3 (z : X) : F (update c n (c n + r)) z = F c z + r * f n z := by
      rw [hFs, hFs]
      by_cases h4 : f n z = 0
      · rw [h4, mul_zero, add_zero]
        refine Finset.sum_congr rfl fun k hk ↦ ?_
        have h5 : k ≠ n := fun h ↦ by simp [h, h4] at hk
        rw [update_of_ne h5]
      · have h5 : n ∈ (hfin z).toFinset := by simpa using h4
        rw [← Finset.add_sum_erase _ _ h5, ← Finset.add_sum_erase _ (fun k ↦ c k * f k z) h5,
          update_self, Finset.sum_congr rfl fun k hk ↦ by
            rw [update_of_ne (Finset.ne_of_mem_erase hk)]]
        ring
    have h4 : pair (a (u n)) (F (update c n (c n + r))) =
        pair (a (u n)) (F c) + r * a (u n) (x n) := by
      have h5 : pair (a (u n)) (f n) = a (u n) (x n) := by
        rw [pair_eq_single (hf2 n), hf1, mul_one]
      rw [← h5]
      simp only [pair, h3, Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun z _ ↦ by ring
    rw [← h4]
    exact mem_iInter.1 h2 n
  have h2 := h1 ((m + 1 + |pair (a (u n)) (F c)|) / a (u n) (x n))
  rw [div_mul_cancel₀ _ (hx n)] at h2
  have h3 := (abs_le.1 h2).2
  linarith [neg_abs_le (pair (a (u n)) (F c))]

/-- The rows along a convergent sequence are bounded. -/
theorem IsRows.exists_bound [T35Space X] {a : Y → X →₀ ℝ} (ha : IsRows a) {u : ℕ → Y} {y : Y}
    (hu : Tendsto u atTop (𝓝 y)) : ∃ C : ℝ, ∀ n, ∑ x ∈ (a (u n)).support, |a (u n) x| ≤ C :=
  Solutions.TbeOp0449.rows_bound (fun f ↦ ⟨fun y ↦ pair (a y) f.val, ha _ f.property⟩) a
    (fun _ _ ↦ rfl) u fun f ↦ by
      obtain ⟨C, hC⟩ := ((f.property.tendsto y).comp hu).abs.bddAbove_range
      exact ⟨C, fun n ↦ hC (mem_range_self n)⟩

/-- The rows of a linear homeomorphism and of its inverse are inverse matrices. -/
theorem exists_rows [T35Space X] [T35Space Y] (h : LEquivalent X Y) :
    ∃ (a : Y → X →₀ ℝ) (c : X → Y →₀ ℝ), IsRows a ∧ IsRows c ∧
      (∀ x, ∑ y ∈ (c x).support, c x y * a y x = 1) ∧
      ∀ y, ∑ x ∈ (a y).support, a y x * c x y = 1 := by
  obtain ⟨e, he1, he2⟩ := h
  have hl : IsLinearCp e := ⟨he1, he2⟩
  have hl' : IsLinearCp e.symm := by
    constructor
    · intro f g y
      have h1 : e.symm (linAdd f g) = linAdd (e.symm f) (e.symm g) := by
        rw [e.symm_apply_eq]
        refine Subtype.ext (funext fun x ↦ ?_)
        refine Eq.trans ?_ (hl.1 _ _ x).symm
        simp [linAdd]
      rw [h1]
      rfl
    · intro r f y
      have h1 : e.symm (linSmul r f) = linSmul r (e.symm f) := by
        rw [e.symm_apply_eq]
        refine Subtype.ext (funext fun x ↦ ?_)
        refine Eq.trans ?_ (hl.2 _ _ x).symm
        simp [linSmul]
      rw [h1]
      rfl
  obtain ⟨a, ha⟩ := Solutions.TbeOp0449.has_rows e e.continuous hl
  obtain ⟨c, hc⟩ := Solutions.TbeOp0449.has_rows e.symm e.symm.continuous hl'
  have key {P Q : Type} [TopologicalSpace P] [TopologicalSpace Q] [T35Space P]
      (g : {f : P → ℝ // Continuous f} ≃ₜ {f : Q → ℝ // Continuous f}) (a : Q → P →₀ ℝ)
      (c : P → Q →₀ ℝ) (ha : ∀ f y, (g f).val y = ∑ x ∈ (a y).support, a y x * f.val x)
      (hc : ∀ f y, (g.symm f).val y = ∑ x ∈ (c y).support, c y x * f.val x) (x : P) :
      ∑ y ∈ (c x).support, c x y * a y x = 1 := by
    classical
    obtain ⟨f, hf, -, h1, h2⟩ := exists_bump_finset (univ_mem : univ ∈ 𝓝 x)
      ((c x).support.biUnion fun y ↦ (a y).support)
    have h3 := hc (g ⟨f, hf⟩) x
    rw [g.symm_apply_apply] at h3
    change f x = _ at h3
    rw [h1] at h3
    rw [h3]
    refine Finset.sum_congr rfl fun y hy ↦ ?_
    rw [ha]
    refine congrArg _ (Eq.symm ((pair_eq_single (r := a y) (f := f) (x := x) fun x' hx' h ↦
      h2 x' (Finset.mem_biUnion.2 ⟨y, hy, hx'⟩) h).trans ?_))
    rw [h1, mul_one]
  exact ⟨a, c, fun f hf ↦ (e ⟨f, hf⟩).property.congr fun y ↦ ha ⟨f, hf⟩ y,
    fun f hf ↦ (e.symm ⟨f, hf⟩).property.congr fun y ↦ hc ⟨f, hf⟩ y, key e a c ha hc,
    key e.symm c a hc ha⟩

end TopologyByExample.OpenProblems.Resolved.MutualClosed
