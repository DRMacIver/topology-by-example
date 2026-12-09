/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Theorems.GridProperties

/-!
# Linear homeomorphisms of function spaces

Let `h : C_p(X) ≃ₜ C_p(Y)` be an additive and homogeneous homeomorphism (so `X` and `Y` are
`l`-equivalent). We prove two facts.

* `areUEquivalent_of_areLEquivalent`: `h` and its inverse are uniformly continuous for the
  uniformity of pointwise convergence, so `X` and `Y` are `u`-equivalent. The inverse of `h` is
  again linear, and a continuous linear map is uniformly continuous: a basic neighbourhood of `0`
  is pulled back to a set containing a basic neighbourhood of `0`, and `h f - h g = h (f - g)`.
* `pseudocompactSpace_of_areLEquivalent`: if `X` is pseudocompact, so is `Y`. This is the
  classical fact that `l`-equivalence preserves pseudocompactness (the original sources were not
  consulted). The proof given here is a standard Baire-category argument written by the agents
  and not claimed to be new: from an unbounded continuous `g` on `Y` we build tents
  `t ↦ max 0 (1 - |t|)` centred at values `a n` of `g` spaced more than `3` apart, which give a
  continuous linear map `Φ : (ℕ → ℝ) → C_p(Y)`. Pseudocompactness of `X` writes `ℕ → ℝ` as a
  countable union of the closed sets `{c | ∀ x, |h⁻¹ (Φ c) x| ≤ M}`; by the Baire category theorem
  one of them contains a cylinder, which forces `h⁻¹ (Φ eₙ) = 0` for some unit vector `eₙ`,
  although `Φ eₙ ≠ 0`. Krupski (arXiv:2211.13266, read) cites at this point Uspenskii's theorem
  that uniform homeomorphisms of function spaces preserve pseudocompactness (not read); only the
  linear case is needed here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.TkachukCpVol4

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3216

section Linear

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The pointwise sum of two continuous functions, as an element of `C_p(X)`. -/
def linAdd (f g : CpSpace X) : CpSpace X :=
  ⟨fun t => f.val t + g.val t, f.property.add g.property⟩

/-- The pointwise multiple of a continuous function, as an element of `C_p(X)`. -/
def linSmul (c : ℝ) (f : CpSpace X) : CpSpace X :=
  ⟨fun t => c * f.val t, (continuous_const : Continuous fun _ : X => c).mul f.property⟩

/-- The pointwise difference of two continuous functions, as an element of `C_p(X)`. -/
def linSub (f g : CpSpace X) : CpSpace X :=
  ⟨fun t => f.val t - g.val t, f.property.sub g.property⟩

/-- The zero function, as an element of `C_p(X)`. -/
def linZero : CpSpace X := ⟨fun _ => 0, continuous_const⟩

/-- Extensionality for `C_p(X)`. -/
theorem cp_ext {f g : CpSpace X} (h : ∀ x, f.val x = g.val x) : f = g :=
  Subtype.ext (funext h)

/-- A map `C_p(X) → C_p(Y)` is *linear* if it is additive and homogeneous. -/
def IsLinearCp (φ : CpSpace X → CpSpace Y) : Prop :=
  (∀ f g : CpSpace X, ∀ y, (φ (linAdd f g)).val y = (φ f).val y + (φ g).val y) ∧
    ∀ (c : ℝ) (f : CpSpace X) (y : Y), (φ (linSmul c f)).val y = c * (φ f).val y

/-- `IsLinearCp` is the catalogue's `IsLinearCpMap`, written with `linAdd` and `linSmul`. -/
theorem isLinearCp_iff_isLinearCpMap {φ : CpSpace X → CpSpace Y} :
    IsLinearCp φ ↔ IsLinearCpMap φ :=
  Iff.rfl

/-- A linear map sends `0` to `0`. -/
theorem IsLinearCp.map_zero {φ : CpSpace X → CpSpace Y} (hφ : IsLinearCp φ) :
    φ linZero = linZero := by
  have : (linSmul 0 linZero : CpSpace X) = linZero := cp_ext fun x => by simp [linSmul, linZero]
  refine cp_ext fun y => ?_
  rw [← this, hφ.2]
  simp [linZero]

/-- A linear map preserves differences. -/
theorem IsLinearCp.map_sub {φ : CpSpace X → CpSpace Y} (hφ : IsLinearCp φ) (f g : CpSpace X)
    (y : Y) : (φ (linSub f g)).val y = (φ f).val y - (φ g).val y := by
  have : linAdd (linSub f g) g = f := cp_ext fun x => by simp [linAdd, linSub]
  have h2 := hφ.1 (linSub f g) g y
  rw [this] at h2
  linarith

/-- The inverse of a linear bijection of function spaces is linear. -/
theorem IsLinearCp.symm {e : CpSpace X ≃ CpSpace Y} (he : IsLinearCp e) : IsLinearCp e.symm := by
  constructor
  · intro f g x
    have : e (linAdd (e.symm f) (e.symm g)) = linAdd f g :=
      cp_ext fun y => by rw [he.1]; simp [linAdd]
    rw [← this, Equiv.symm_apply_apply]
    rfl
  · intro c f x
    have : e (linSmul c (e.symm f)) = linSmul c f :=
      cp_ext fun y => by rw [he.2]; simp [linSmul]
    rw [← this, Equiv.symm_apply_apply]
    rfl

/-- Finitely many positive reals have a positive lower bound. -/
theorem exists_pos_le_finset {ι : Type*} (I : Finset ι) {r : ι → ℝ} (hr : ∀ i, 0 < r i) :
    ∃ δ > 0, ∀ i ∈ I, δ ≤ r i := by
  classical
  induction I using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | insert a s _ ih =>
    obtain ⟨δ, hδ, h⟩ := ih
    refine ⟨min δ (r a), lt_min hδ (hr a), fun i hi => ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (h i hi)

/-- A continuous linear map of function spaces is uniformly continuous for the uniformity of
pointwise convergence. -/
theorem IsLinearCp.isPointwiseUniformContinuous {φ : CpSpace X → CpSpace Y} (hφ : IsLinearCp φ)
    (hc : Continuous φ) : IsPointwiseUniformContinuous φ := by
  intro F ε hε
  let W : Set (CpSpace Y) := {k | ∀ y ∈ F, |k.val y| < ε}
  have hW : IsOpen W := by
    have : W = ⋂ y ∈ F, {k : CpSpace Y | |k.val y| < ε} := by ext; simp [W]
    rw [this]
    refine isOpen_biInter_finset fun y _ => isOpen_lt ?_ continuous_const
    exact continuous_abs.comp ((continuous_apply y).comp continuous_subtypeVal)
  have h0 : φ ⁻¹' W ∈ 𝓝 (linZero : CpSpace X) := by
    refine hc.continuousAt.preimage_mem_nhds (hW.mem_nhds ?_)
    intro y _
    rw [hφ.map_zero]
    simpa [linZero] using hε
  obtain ⟨t, ht, hts⟩ : ∃ t ∈ 𝓝 (fun _ : X => (0 : ℝ)),
      (Subtype.val : CpSpace X → X → ℝ) ⁻¹' t ⊆ φ ⁻¹' W :=
    (nhds_induced (Subtype.val : {f : X → ℝ // Continuous f} → X → ℝ) linZero ▸ h0 :)
  rw [nhds_pi, Filter.mem_pi'] at ht
  obtain ⟨I, u, hu, hIu⟩ := ht
  have hu' : ∀ i, ∃ δ > 0, Metric.ball (0 : ℝ) δ ⊆ u i := fun i =>
    Metric.mem_nhds_iff.1 (by simpa [linZero] using hu i)
  choose r hr hru using hu'
  obtain ⟨δ, hδ, hδle⟩ := exists_pos_le_finset I hr
  refine ⟨I, δ, hδ, fun f g hfg y hy => ?_⟩
  have hmem : linSub f g ∈ φ ⁻¹' W := by
    apply hts
    apply hIu
    intro i hi
    apply hru i
    simpa [linSub, Real.dist_eq] using (hfg i hi).trans_le (hδle i hi)
  have := hmem y hy
  rwa [hφ.map_sub] at this

/-- Linear homeomorphisms of function spaces are uniform homeomorphisms: `l`-equivalent spaces
are `u`-equivalent. -/
theorem areUEquivalent_of_areLEquivalent {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : AreLEquivalent X Y) : AreUEquivalent X Y := by
  obtain ⟨h, hl⟩ := h
  have hlin : IsLinearCp h.toEquiv := hl
  exact ⟨h.toEquiv, hlin.isPointwiseUniformContinuous h.continuous,
    hlin.symm.isPointwiseUniformContinuous h.symm.continuous⟩

end Linear

section Pseudocompact

variable {Y : Type*} [TopologicalSpace Y]

/-- The tent function `t ↦ max 0 (1 - |t|)`, supported in `[-1, 1]` with value `1` at `0`. -/
noncomputable def tent (t : ℝ) : ℝ := max 0 (1 - |t|)

/-- The tent function is continuous. -/
theorem continuous_tent : Continuous tent :=
  continuous_const.max (continuous_const.sub continuous_abs)

/-- The tent function takes the value `1` at `0`. -/
theorem tent_zero : tent 0 = 1 := by simp [tent]

/-- The tent function vanishes outside `(-1, 1)`. -/
theorem abs_lt_one_of_tent_ne_zero {t : ℝ} (h : tent t ≠ 0) : |t| < 1 := by
  by_contra h'
  exact h (max_eq_left (by linarith))

omit [TopologicalSpace Y] in
/-- An unbounded-above function takes values spaced more than `3` apart. -/
theorem exists_spaced (g : Y → ℝ) (hunb : ∀ M, ∃ y, M < g y) :
    ∃ p : ℕ → Y, ∀ m n, m ≠ n → 3 < |g (p m) - g (p n)| := by
  choose q hq using hunb
  let p : ℕ → Y := fun n => Nat.rec (q 0) (fun _ y => q (g y + 3)) n
  have hstep : ∀ n, g (p n) + 3 < g (p (n + 1)) := fun n => hq _
  have hmono : ∀ m n, m < n → g (p m) + 3 < g (p n) := by
    intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => exact hstep m
    | succ n _ ih => linarith [hstep n]
  refine ⟨p, fun m n hmn => ?_⟩
  rcases lt_or_gt_of_ne hmn with h | h
  · have := hmono m n h
    rw [abs_sub_comm, abs_of_pos (by linarith)]
    linarith
  · have := hmono n m h
    rw [abs_of_pos (by linarith)]
    linarith

/-- If the points `a n` are spaced more than `3` apart, at most one tent `tent (s - a n)` is
nonzero at a given `s`. -/
theorem exists_single_index {a : ℕ → ℝ} (ha : ∀ m n, m ≠ n → 3 < |a m - a n|) (s : ℝ) :
    ∃ n₀, ∀ n ≠ n₀, tent (s - a n) = 0 := by
  by_cases h : ∃ n, |s - a n| < 1
  · obtain ⟨n₀, hn₀⟩ := h
    refine ⟨n₀, fun n hn => ?_⟩
    by_contra hne
    obtain ⟨h1, h2⟩ := abs_lt.1 (abs_lt_one_of_tent_ne_zero hne)
    obtain ⟨h3, h4⟩ := abs_lt.1 hn₀
    rcases lt_abs.1 (ha n n₀ hn) with h5 | h5 <;> linarith
  · push Not at h
    exact ⟨0, fun n _ => by_contra fun hne => (h n).not_gt (abs_lt_one_of_tent_ne_zero hne)⟩

/-- The sum `∑ₙ cₙ · tent (g y - a n)` of tents centred at the points `a n`. -/
noncomputable def tentSum (g : Y → ℝ) (a : ℕ → ℝ) (c : ℕ → ℝ) (y : Y) : ℝ :=
  ∑ᶠ n, c n * tent (g y - a n)

omit [TopologicalSpace Y] in
/-- At each point the sum of tents reduces to a single term. -/
theorem tentSum_eq (g : Y → ℝ) {a : ℕ → ℝ} (ha : ∀ m n, m ≠ n → 3 < |a m - a n|) (y : Y) :
    ∃ n₀, ∀ c, tentSum g a c y = c n₀ * tent (g y - a n₀) := by
  obtain ⟨n₀, hn₀⟩ := exists_single_index ha (g y)
  exact ⟨n₀, fun c => finsum_eq_single _ n₀ fun n hn => by simp [hn₀ n hn]⟩

/-- A sum of tents composed with a continuous function is continuous. -/
theorem continuous_tentSum {g : Y → ℝ} (hg : Continuous g) {a : ℕ → ℝ}
    (ha : ∀ m n, m ≠ n → 3 < |a m - a n|) (c : ℕ → ℝ) : Continuous (tentSum g a c) := by
  refine continuous_finsum (fun n => continuous_const.mul
    (continuous_tent.comp (hg.sub continuous_const))) fun y₀ => ?_
  refine ⟨g ⁻¹' Metric.ball (g y₀) (1 / 2),
    hg.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num)), ?_⟩
  refine Set.Subsingleton.finite fun m hm n hn => ?_
  obtain ⟨y₁, hy₁s, hy₁⟩ := hm
  obtain ⟨y₂, hy₂s, hy₂⟩ := hn
  by_contra hmn
  rw [Function.mem_support] at hy₁s hy₂s
  obtain ⟨h1, h2⟩ := abs_lt.1 (abs_lt_one_of_tent_ne_zero (right_ne_zero_of_mul hy₁s))
  obtain ⟨h3, h4⟩ := abs_lt.1 (abs_lt_one_of_tent_ne_zero (right_ne_zero_of_mul hy₂s))
  rw [mem_preimage, Metric.mem_ball, Real.dist_eq] at hy₁ hy₂
  obtain ⟨h5, h6⟩ := abs_lt.1 hy₁
  obtain ⟨h7, h8⟩ := abs_lt.1 hy₂
  rcases lt_abs.1 (ha m n hmn) with h9 | h9 <;> linarith

omit [TopologicalSpace Y] in
/-- Each value of a sum of tents depends continuously on the coefficients. -/
theorem continuous_tentSum_apply (g : Y → ℝ) {a : ℕ → ℝ} (ha : ∀ m n, m ≠ n → 3 < |a m - a n|)
    (y : Y) : Continuous fun c => tentSum g a c y := by
  obtain ⟨n₀, hn₀⟩ := tentSum_eq g ha y
  simp_rw [hn₀]
  exact (continuous_apply n₀).mul continuous_const

/-- Pseudocompactness is preserved by linear homeomorphisms of function spaces: if `X` is
pseudocompact and `l`-equivalent to `Y`, then `Y` is pseudocompact. -/
theorem pseudocompactSpace_of_areLEquivalent {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] [PseudocompactSpace X] (h : AreLEquivalent X Y) :
    PseudocompactSpace Y := by
  obtain ⟨h, hl⟩ := h
  have hlin : IsLinearCp h.toEquiv := hl
  have hlin' : IsLinearCp h.toEquiv.symm := hlin.symm
  have key : ∀ g : Y → ℝ, Continuous g → ∃ M, ∀ y, g y ≤ M := by
    intro g hg
    by_contra hcon
    push Not at hcon
    obtain ⟨p, hp⟩ := exists_spaced g hcon
    set a : ℕ → ℝ := fun n => g (p n) with ha_def
    have ha : ∀ m n, m ≠ n → 3 < |a m - a n| := hp
    let Φ : (ℕ → ℝ) → CpSpace Y := fun c => ⟨tentSum g a c, continuous_tentSum hg ha c⟩
    have hΦc : Continuous Φ :=
      (continuous_pi fun y => continuous_tentSum_apply g ha y).subtype_mk _
    let Ψ : (ℕ → ℝ) → CpSpace X := fun c => h.toEquiv.symm (Φ c)
    have hΨx : ∀ x, Continuous fun c => (Ψ c).val x := fun x =>
      (continuous_apply x).comp (continuous_subtypeVal.comp (h.symm.continuous.comp hΦc))
    have hbdd : ∀ c, ∃ M : ℕ, ∀ x, |(Ψ c).val x| ≤ M := by
      intro c
      obtain ⟨⟨A, hA⟩, ⟨B, hB⟩⟩ :=
        PseudocompactSpace.bddAbove_and_bddBelow_range (X := X) ⟨(Ψ c).val, (Ψ c).property⟩
      obtain ⟨M, hM⟩ := exists_nat_ge (max A (-B))
      refine ⟨M, fun x => abs_le.2 ⟨?_, ?_⟩⟩
      · have := hB ⟨x, rfl⟩
        simp only [ContinuousMap.coe_mk] at this
        linarith [le_max_right A (-B)]
      · have := hA ⟨x, rfl⟩
        simp only [ContinuousMap.coe_mk] at this
        linarith [le_max_left A (-B)]
    let Fm : ℕ → Set (ℕ → ℝ) := fun M => {c | ∀ x, |(Ψ c).val x| ≤ M}
    have hFc : ∀ M, IsClosed (Fm M) := fun M => by
      have : Fm M = ⋂ x, {c | |(Ψ c).val x| ≤ M} := by ext; simp [Fm]
      rw [this]
      exact isClosed_iInter fun x => isClosed_le (continuous_abs.comp (hΨx x)) continuous_const
    have hU : ⋃ M, Fm M = univ := eq_univ_of_forall fun c => mem_iUnion.2 (hbdd c)
    obtain ⟨M, c₀, hc₀⟩ := nonempty_interior_of_iUnion_of_closed hFc hU
    have hnhds : interior (Fm M) ∈ 𝓝 c₀ := isOpen_interior.mem_nhds hc₀
    rw [nhds_pi, Filter.mem_pi'] at hnhds
    obtain ⟨I, t, ht, hIt⟩ := hnhds
    obtain ⟨N, hN⟩ := Infinite.exists_notMem_finset I
    have hin : ∀ s : ℝ, Function.update c₀ N s ∈ Fm M := fun s =>
      interior_subset (hIt fun i hi => by
        rw [Function.update_of_ne (fun hiN : i = N => hN (hiN ▸ hi))]
        exact mem_of_mem_nhds (ht i))
    let e : ℕ → ℝ := Pi.single N 1
    have hlinΦ : ∀ s, Φ (Function.update c₀ N s) = linAdd (Φ c₀) (linSmul (s - c₀ N) (Φ e)) := by
      intro s
      refine cp_ext fun y => ?_
      obtain ⟨n₀, hn₀⟩ := tentSum_eq g ha y
      change tentSum g a _ y = tentSum g a c₀ y + (s - c₀ N) * tentSum g a e y
      rw [hn₀, hn₀, hn₀]
      by_cases hn : n₀ = N
      · subst hn
        simp [e]
        ring
      · simp [e, hn]
    have hΨe : ∀ x, (Ψ e).val x = 0 := by
      intro x
      by_contra hv
      set v := (Ψ e).val x
      have hupd := hin (c₀ N + (2 * M + 1) / v) x
      have hc := interior_subset hc₀ x
      have hsplit : (Ψ (Function.update c₀ N (c₀ N + (2 * M + 1) / v))).val x =
          (Ψ c₀).val x + (2 * M + 1) := by
        change (h.toEquiv.symm (Φ _)).val x = _
        rw [hlinΦ, hlin'.1, hlin'.2]
        congr 1
        field_simp
        ring
      rw [hsplit] at hupd
      obtain ⟨h1, h2⟩ := abs_le.1 hupd
      obtain ⟨h3, h4⟩ := abs_le.1 hc
      linarith
    have hΦe : Φ e = linZero := by
      have h0 : h.toEquiv.symm (Φ e) = linZero := cp_ext hΨe
      rw [← hlin.map_zero, ← h0, Equiv.apply_symm_apply]
    have h1 : (Φ e).val (p N) = 1 := by
      change ∑ᶠ n, e n * tent (g (p N) - a n) = 1
      rw [finsum_eq_single _ N fun n hn => by simp [e, hn]]
      simp [e, a, tent_zero]
    rw [hΦe] at h1
    simp [linZero] at h1
  refine ⟨fun f => ⟨?_, ?_⟩⟩
  · obtain ⟨M, hM⟩ := key f f.continuous
    exact ⟨M, by rintro _ ⟨y, rfl⟩; exact hM y⟩
  · obtain ⟨M, hM⟩ := key (fun y => -f y) f.continuous.neg
    refine ⟨-M, ?_⟩
    rintro _ ⟨y, rfl⟩
    have := hM y
    linarith

end Pseudocompact

end TopologyByExample.OpenProblems.Solutions.TbeOp3216
