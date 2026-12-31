/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import Mathlib.Analysis.Normed.Module.HahnBanach
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Topology.ContinuousMap.ZeroAtInfty
public import Mathlib.Probability.ProductMeasure
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
public import Mathlib.Data.Set.Finite.List

/-!
# A compactum covered by two closed Radon--Nikodym compacta need not be Radon--Nikodym

We construct a compact Hausdorff space `K` which is the union of two closed Radon--Nikodym compact
subspaces and is not Radon--Nikodym compact.

`K` is the one-point compactification of a resolution: isolated Cantor fibres indexed by
`ℕ × ℕ × ℝ × ℝ`, and intervals `[0, 1]` indexed by an almost disjoint family which meets every
countable colouring of the fibres. The fibres attached to an interval map to the endpoints of
base-four subintervals. The obstruction to the Asplund property of `K` follows from Baire category
on the fibres and a chain of small base-four intervals. Each of the two pieces keeps only the fibres
of one colour of base-four digits; the interval can then be reparametrised by the distribution
function of a Cantor measure using the other digits, so that the relevant subintervals are short.
A closed span of functions in a weighted supremum norm, whose separable subspaces embed into
`c₀`, gives the Asplund space.

The method of simultaneous choices, the resolution and the chain obstruction are those of
A. Avilés and P. Koszmider, *A continuous image of a Radon–Nikodým compact space which is not
Radon–Nikodým*, arXiv:1112.4152, sections 3 to 5.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace MeasureTheory
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress2
open scoped ENNReal unitInterval ZeroAtInfty

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0608

/-! ### Separable duals -/

/-- A map which is bounded below transfers separability of the dual backwards. -/
theorem separableSpace_dual_of_boundedBelow {E F : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F] (T : E →L[ℝ] F) {C : ℝ}
    (hC : ∀ x, ‖x‖ ≤ C * ‖T x‖) [SeparableSpace (StrongDual ℝ F)] :
    SeparableSpace (StrongDual ℝ E) := by
  have hinj : Injective T := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    have := hC x
    rw [hx, norm_zero, mul_zero] at this
    exact norm_le_zero_iff.mp this
  let R : StrongDual ℝ F → StrongDual ℝ E := fun ψ => ψ.comp T
  have hR : Continuous R := ((ContinuousLinearMap.compL ℝ E F ℝ).flip T).continuous
  have hsurj : Surjective R := by
    intro φ
    let e := LinearEquiv.ofInjective T.toLinearMap hinj
    let φ₀ : StrongDual ℝ (LinearMap.range T.toLinearMap) :=
      (φ.toLinearMap.comp e.symm.toLinearMap).mkContinuous (‖φ‖ * max C 0) (by
        intro y
        obtain ⟨x, rfl⟩ := e.surjective y
        have hx : e.symm (e x) = x := e.symm_apply_apply x
        simp only [LinearMap.coe_comp, LinearEquiv.coe_toLinearMap, ContinuousLinearMap.coe_coe,
          Function.comp_apply, hx]
        refine (φ.le_opNorm x).trans ?_
        rw [mul_assoc]
        refine mul_le_mul_of_nonneg_left ((hC x).trans ?_) (norm_nonneg _)
        exact mul_le_mul_of_nonneg_right (le_max_left _ _) (norm_nonneg _))
    obtain ⟨g, hg, -⟩ := exists_extension_norm_eq _ φ₀
    refine ⟨g, ?_⟩
    ext x
    have h := hg (e x)
    have hx : φ₀ (e x) = φ x := by
      change φ (e.symm (e x)) = φ x
      rw [e.symm_apply_apply]
    rw [hx] at h
    exact h
  exact hsurj.denseRange.separableSpace hR

/-- The dual of `c₀` over a countable set is separable. -/
theorem separableSpace_dual_c0 (N : Type*) [Countable N] [TopologicalSpace N]
    [DiscreteTopology N] : SeparableSpace (StrongDual ℝ C₀(N, ℝ)) := by
  classical
  let δ : N → C₀(N, ℝ) := fun n =>
    { toFun := Pi.single n 1
      continuous_toFun := continuous_of_discreteTopology
      zero_at_infty' := by
        rw [cocompact_eq_cofinite]
        refine tendsto_nhds_of_eventually_eq ?_
        exact (eventually_cofinite_ne n).mono fun m hm => Pi.single_eq_of_ne hm _ }
  have hδ : ∀ n m, δ n m = if m = n then 1 else 0 := fun n m => Pi.single_apply n (1 : ℝ) m
  have hnorm : ∀ (f : C₀(N, ℝ)) (r : ℝ), 0 ≤ r → (∀ n, |f n| ≤ r) → ‖f‖ ≤ r := by
    intro f r hr h
    rw [← ZeroAtInftyContinuousMap.norm_toBCF_eq_norm]
    exact (BoundedContinuousFunction.norm_le hr).mpr h
  have happly : ∀ (f : C₀(N, ℝ)) n, |f n| ≤ ‖f‖ := by
    intro f n
    rw [← ZeroAtInftyContinuousMap.norm_toBCF_eq_norm]
    exact f.toBCF.norm_coe_le_norm n
  let ev : N → StrongDual ℝ C₀(N, ℝ) := fun n =>
    LinearMap.mkContinuous
      { toFun := fun f => f n
        map_add' := fun _ _ => rfl
        map_smul' := fun _ _ => rfl } 1 (fun f => by
          rw [one_mul]
          exact happly f n)
  have hev : ∀ n f, ev n f = f n := fun _ _ => rfl
  have hevn : ∀ n, ‖ev n‖ ≤ 1 := fun n => LinearMap.mkContinuous_norm_le _ zero_le_one _
  have hsum : ∀ (s : Finset N) (c : N → ℝ) (m : N),
      (∑ n ∈ s, c n • δ n) m = if m ∈ s then c m else 0 := by
    intro s c m
    have hap : (∑ n ∈ s, c n • δ n) m = ∑ n ∈ s, c n * δ n m := by
      induction s using Finset.induction_on with
      | empty => simp
      | insert a s ha ih =>
        rw [Finset.sum_insert ha, Finset.sum_insert ha, ← ih]
        rfl
    rw [hap]
    simp only [hδ, mul_ite, mul_one, mul_zero]
    exact Finset.sum_ite_eq s m c
  have hdense : Dense (Submodule.span ℝ (range δ) : Set C₀(N, ℝ)) := by
    intro f
    rw [Metric.mem_closure_iff]
    intro ε hε
    have hfin : {n | ε / 2 ≤ |f n|}.Finite := by
      have h := zero_at_infty f
      rw [cocompact_eq_cofinite] at h
      have h2 := Metric.tendsto_nhds.mp h (ε / 2) (by positivity)
      rw [eventually_cofinite] at h2
      refine h2.subset fun n hn => ?_
      simpa [Real.dist_eq] using hn
    refine ⟨∑ n ∈ hfin.toFinset, f n • δ n, ?_, ?_⟩
    · exact Submodule.sum_mem _ fun n _ =>
        Submodule.smul_mem _ _ (Submodule.subset_span (mem_range_self n))
    rw [dist_eq_norm]
    refine lt_of_le_of_lt (hnorm _ (ε / 2) (by positivity) fun m => ?_) (by linarith)
    change |f m - (∑ n ∈ hfin.toFinset, f n • δ n) m| ≤ ε / 2
    rw [hsum]
    split_ifs with hm
    · rw [sub_self, abs_zero]
      positivity
    · rw [sub_zero]
      rw [hfin.mem_toFinset] at hm
      exact (not_le.mp hm).le
  have key : ∀ ψ : StrongDual ℝ C₀(N, ℝ),
      ψ ∈ closure (Submodule.span ℝ (range ev) : Set (StrongDual ℝ C₀(N, ℝ))) := by
    intro ψ
    let c : N → ℝ := fun n => ψ (δ n)
    have hc : ∀ s : Finset N, ∑ n ∈ s, |c n| ≤ ‖ψ‖ := by
      intro s
      let sg : N → ℝ := fun n => if 0 ≤ c n then 1 else -1
      have h1 : ψ (∑ n ∈ s, sg n • δ n) = ∑ n ∈ s, |c n| := by
        rw [map_sum]
        refine Finset.sum_congr rfl fun n _ => ?_
        rw [map_smul, smul_eq_mul]
        change sg n * c n = |c n|
        simp only [sg]
        split_ifs with h
        · rw [one_mul, abs_of_nonneg h]
        · rw [neg_one_mul, abs_of_neg (not_le.mp h)]
      have h2 : ‖∑ n ∈ s, sg n • δ n‖ ≤ 1 := by
        refine hnorm _ 1 zero_le_one fun m => ?_
        rw [hsum]
        split_ifs with hm
        · simp only [sg]
          split_ifs <;> simp
        · simp
      calc ∑ n ∈ s, |c n| = ψ (∑ n ∈ s, sg n • δ n) := h1.symm
        _ ≤ ‖ψ (∑ n ∈ s, sg n • δ n)‖ := le_abs_self _
        _ ≤ ‖ψ‖ * ‖∑ n ∈ s, sg n • δ n‖ := ψ.le_opNorm _
        _ ≤ ‖ψ‖ * 1 := mul_le_mul_of_nonneg_left h2 (norm_nonneg _)
        _ = ‖ψ‖ := mul_one _
    have hcs : Summable fun n => |c n| :=
      summable_of_sum_le (fun _ => abs_nonneg _) hc
    have hs : Summable fun n => c n • ev n := by
      refine Summable.of_norm_bounded hcs fun n => ?_
      rw [norm_smul, Real.norm_eq_abs]
      exact mul_le_of_le_one_right (abs_nonneg _) (hevn n)
    have heq : ψ = ∑' n, c n • ev n := by
      refine ContinuousLinearMap.ext_on hdense ?_
      rintro _ ⟨m, rfl⟩
      have h := (ContinuousLinearMap.apply ℝ ℝ (δ m)).map_tsum hs
      simp only [ContinuousLinearMap.apply_apply] at h
      rw [h, tsum_eq_single m]
      · change c m = c m * δ m m
        rw [hδ, ite_eq_left rfl, mul_one]
      · intro n hn
        change c n * δ m n = 0
        rw [hδ, ite_eq_right hn, mul_zero]
    rw [heq]
    refine mem_closure_of_tendsto hs.hasSum (Eventually.of_forall fun s => ?_)
    exact Submodule.sum_mem _ fun n _ =>
      Submodule.smul_mem _ _ (Submodule.subset_span (mem_range_self n))
  have hsep : IsSeparable (Submodule.span ℝ (range ev) : Set (StrongDual ℝ C₀(N, ℝ))) :=
    (countable_range ev).isSeparable.span
  refine isSeparable_univ_iff.mp (hsep.closure.mono fun ψ _ => key ψ)

/-- A normed space with countably many coordinates which vanish at infinity and control the norm
has a separable dual. -/
theorem separableSpace_dual_of_coords {E N : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [Countable N] (τ : N → E →ₗ[ℝ] ℝ) {C D : ℝ} (hC : 0 ≤ C) (hτ : ∀ n x, |τ n x| ≤ C * ‖x‖)
    (h0 : ∀ x, Tendsto (fun n => τ n x) cofinite (𝓝 0))
    (hbelow : ∀ x M, (∀ n, |τ n x| ≤ M) → 0 ≤ M → ‖x‖ ≤ D * M) :
    SeparableSpace (StrongDual ℝ E) := by
  let : TopologicalSpace N := ⊥
  have : DiscreteTopology N := ⟨rfl⟩
  let T₀ : E →ₗ[ℝ] C₀(N, ℝ) :=
    { toFun := fun x =>
        { toFun := fun n => τ n x
          continuous_toFun := continuous_of_discreteTopology
          zero_at_infty' := by
            rw [cocompact_eq_cofinite]
            exact h0 x }
      map_add' := fun x y => by
        ext n
        exact map_add (τ n) x y
      map_smul' := fun r x => by
        ext n
        exact map_smul (τ n) r x }
  have hT : ∀ x, ‖T₀ x‖ ≤ C * ‖x‖ := by
    intro x
    rw [← ZeroAtInftyContinuousMap.norm_toBCF_eq_norm]
    exact (BoundedContinuousFunction.norm_le (by positivity)).mpr fun n => hτ n x
  have := separableSpace_dual_c0 N
  refine separableSpace_dual_of_boundedBelow (T₀.mkContinuous C hT) (C := D) fun x => ?_
  refine hbelow x _ (fun n => ?_) (norm_nonneg _)
  change |T₀ x n| ≤ ‖T₀ x‖
  rw [← ZeroAtInftyContinuousMap.norm_toBCF_eq_norm]
  exact (T₀ x).toBCF.norm_coe_le_norm n

/-! ### Simultaneous choices -/

/-- Names of the fibres: a base-four interval and a point of the plane. -/
abbrev A : Type := (ℕ × ℕ) × (ℝ × ℝ)

theorem exists_family : ∃ (B : Type) (C : B → Set A) (ψ : B → ℕ × ℕ → List Bool),
    (∀ b, (C b).Countable) ∧ (∀ b b', b ≠ b' → (C b ∩ C b').Finite) ∧
    ∀ s : A → List Bool, ∃ b, ∀ t, {a | a ∈ C b ∧ a.1 = t ∧ s a = ψ b t}.Infinite := by
  classical
  let B := {F : (ℕ × ℕ) × List Bool × ℕ → Option (ℝ × ℝ) //
    ∀ t (z : ℝ × ℝ), ∃ u, z ∈ closure {y | ∃ n, F (t, u, n) = some y}}
  have hB : Cardinal.mk B ≤ Cardinal.mk ℝ := by
    refine (Cardinal.mk_subtype_le _).trans ?_
    rw [Cardinal.mk_arrow, Cardinal.mk_real]
    simp only [Cardinal.lift_uzero, Cardinal.mk_option, Cardinal.mk_prod, Cardinal.mk_real,
      Cardinal.mk_eq_aleph0, Cardinal.continuum_mul_self]
    rw [Cardinal.add_one_eq Cardinal.aleph0_le_continuum, Cardinal.continuum_power_aleph0]
  obtain ⟨code⟩ := Cardinal.le_def _ _ |>.mp hB
  have hz : ∀ F : B, ∃ w : ℝ, ∀ i y, F.val i = some y → y ≠ (code F, w) := by
    intro F
    have hc : {w : ℝ | ∃ i, F.val i = some (code F, w)}.Countable := by
      have : {w : ℝ | ∃ i, F.val i = some (code F, w)} ⊆
          ⋃ i, {w : ℝ | F.val i = some (code F, w)} := by
        rintro w ⟨i, hi⟩
        exact mem_iUnion.mpr ⟨i, hi⟩
      refine (countable_iUnion fun i => ?_).mono this
      refine Set.Subsingleton.countable fun w hw w' hw' => ?_
      exact (Prod.mk.inj (Option.some.inj (hw.symm.trans hw'))).2
    obtain ⟨w, hw⟩ : ∃ w, w ∉ {w : ℝ | ∃ i, F.val i = some (code F, w)} := by
      by_contra h
      push Not at h
      exact Cardinal.not_countable_real (hc.mono fun w _ => h w)
    refine ⟨w, fun i y hy h => hw ⟨i, ?_⟩⟩
    rw [hy, h]
  choose w hw using hz
  let z : B → ℝ × ℝ := fun F => (code F, w F)
  have hψ : ∀ (F : B) t, ∃ u, z F ∈ closure {y | ∃ n, F.val (t, u, n) = some y} :=
    fun F t => F.property t (z F)
  choose ψ hψ using hψ
  let row : ℕ → ℕ × ℕ := fun j => Nat.unpair (Nat.unpair j).1
  have hy : ∀ (F : B) (j : ℕ), ∃ y, (∃ n, F.val (row j, ψ F (row j), n) = some y) ∧
      dist (z F) y < 1 / ((j : ℝ) + 1) := by
    intro F j
    exact Metric.mem_closure_iff.mp (hψ F (row j)) _ (by positivity)
  choose y hy hyd using hy
  have hne : ∀ F j, y F j ≠ z F := by
    intro F j
    obtain ⟨n, hn⟩ := hy F j
    exact hw F _ _ hn
  have htend : ∀ F, Tendsto (y F) atTop (𝓝 (z F)) := by
    intro F
    rw [tendsto_iff_dist_tendsto_zero]
    refine squeeze_zero (fun _ => dist_nonneg) (fun j => ?_)
      tendsto_one_div_add_atTop_nhds_zero_nat
    rw [dist_comm]
    exact (hyd F j).le
  let C : B → Set A := fun F => range fun j => (row j, y F j)
  refine ⟨B, C, ψ, fun F => countable_range _, ?_, ?_⟩
  · intro F F' hFF
    have hzz : z F ≠ z F' := fun h => hFF (code.injective (Prod.mk.inj h).1)
    have hd : 0 < dist (z F) (z F') / 2 := half_pos (dist_pos.mpr hzz)
    have h1 : ∀ G : B, {j | ¬ dist (y G j) (z G) < dist (z F) (z F') / 2}.Finite := by
      intro G
      have := Metric.tendsto_nhds.mp (htend G) _ hd
      rwa [← Nat.cofinite_eq_atTop, eventually_cofinite] at this
    refine (((h1 F).image fun j => (row j, y F j)).union
      ((h1 F').image fun j => (row j, y F' j))).subset ?_
    rintro a ⟨⟨j, hj⟩, ⟨k, hk⟩⟩
    have hjk : y F j = y F' k := (Prod.mk.inj (hj.trans hk.symm)).2
    by_cases h : dist (y F j) (z F) < dist (z F) (z F') / 2
    · refine Or.inr ⟨k, fun h' => ?_, hk⟩
      rw [← hjk] at h'
      have := dist_triangle_left (z F) (z F') (y F j)
      linarith
    · exact Or.inl ⟨j, h, hj⟩
  · intro s
    have hD : ∀ (t : ℕ × ℕ) (u : List Bool), ∃ f : ℕ → Option (ℝ × ℝ),
        (∀ n v, f n = some v → s (t, v) = u) ∧
        {v | s (t, v) = u} ⊆ closure {v | ∃ n, f n = some v} := by
      intro t u
      obtain ⟨D, hDsub, hDc, hDd⟩ :=
        (IsSeparable.of_separableSpace {v : ℝ × ℝ | s (t, v) = u}).exists_countable_dense_subset
      obtain rfl | hne := D.eq_empty_or_nonempty
      · exact ⟨fun _ => none, fun n v h => (Option.some_ne_none v h.symm).elim,
          hDd.trans (by simp)⟩
      · obtain ⟨f, hf⟩ := hDc.exists_eq_range hne
        refine ⟨fun n => some (f n), fun n v h => ?_, hDd.trans (closure_mono fun v hv => ?_)⟩
        · rw [← Option.some.inj h]
          exact hDsub (hf ▸ mem_range_self n)
        · rw [hf] at hv
          obtain ⟨n, rfl⟩ := hv
          exact ⟨n, rfl⟩
    choose f hf hfd using hD
    let F : B := ⟨fun i => f i.1 i.2.1 i.2.2, fun t v => ⟨s (t, v), hfd t _ rfl⟩⟩
    refine ⟨F, fun t => ?_⟩
    let J : Set ℕ := range fun k => Nat.pair (Nat.pair t.1 t.2) k
    have hJ : J.Infinite := infinite_range_of_injective fun k k' h => (Nat.pair_eq_pair.mp h).2
    have hrow : ∀ j ∈ J, row j = t := by
      rintro _ ⟨k, rfl⟩
      simp [row, Nat.unpair_pair]
    have hinf : (y F '' J).Infinite := by
      intro hfin
      have hzn : z F ∉ y F '' J := by
        rintro ⟨j, -, hj⟩
        exact hne F j hj
      have h1 : ∀ᶠ j in atTop, y F j ∈ (y F '' J)ᶜ :=
        htend F (hfin.isClosed.isOpen_compl.mem_nhds hzn)
      obtain ⟨n, hn⟩ := eventually_atTop.mp h1
      obtain ⟨j, hjJ, hj⟩ := hJ.exists_gt n
      exact hn j hj.le ⟨j, hjJ, rfl⟩
    refine (hinf.image (f := fun v => ((t, v) : A)) fun v _ v' _ h =>
      (Prod.mk.inj h).2).mono ?_
    rintro _ ⟨_, ⟨j, hj, rfl⟩, rfl⟩
    refine ⟨⟨j, show (row j, y F j) = (t, y F j) by rw [hrow j hj]⟩, rfl, ?_⟩
    obtain ⟨n, hn⟩ := hy F j
    rw [hrow j hj] at hn
    exact hf _ _ _ _ hn

/-! ### Cylinders -/

/-- The Cantor space. -/
abbrev Cantor : Type := ℕ → Bool

/-- The word `u` followed by zeros. -/
def pt (u : List Bool) : Cantor := fun i => u.getD i false

/-- The cylinder of a word. -/
def cyl (s : List Bool) : Set Cantor := {c | ∀ i < s.length, c i = pt s i}

theorem isClopen_cyl (s : List Bool) : IsClopen (cyl s) := by
  have : cyl s = ⋂ i ∈ Set.Iio s.length, (fun c : Cantor => c i) ⁻¹' {pt s i} := by
    ext c
    simp [cyl]
  rw [this]
  exact (Set.finite_Iio _).isClopen_biInter fun i _ =>
    (isClopen_discrete _).preimage (continuous_apply i)

theorem pt_append_false (u : List Bool) : pt (u ++ [false]) = pt u := by
  funext i
  simp only [pt, List.getD_eq_getElem?_getD]
  rcases lt_trichotomy i u.length with h | h | h
  · rw [List.getElem?_append_left h]
  · subst h
    simp
  · rw [List.getElem?_eq_none (by simp; omega), List.getElem?_eq_none h.le]

theorem pt_append_true_of_ne (u : List Bool) {i : ℕ} (h : i ≠ u.length) :
    pt (u ++ [true]) i = pt u i := by
  simp only [pt, List.getD_eq_getElem?_getD]
  rcases lt_or_gt_of_ne h with h | h
  · rw [List.getElem?_append_left h]
  · rw [List.getElem?_eq_none (by simp; omega), List.getElem?_eq_none h.le]

theorem pt_append_true_length (u : List Bool) : pt (u ++ [true]) u.length = true := by
  simp [pt]

theorem pt_length (u : List Bool) : pt u u.length = false := by
  simp [pt]

theorem mem_cyl_append_true (u : List Bool) : pt (u ++ [true]) ∈ cyl (u ++ [true]) :=
  fun _ _ => rfl

theorem notMem_cyl_append_true (u : List Bool) : pt u ∉ cyl (u ++ [true]) := by
  intro h
  have := h u.length (by simp)
  rw [pt_length, pt_append_true_length] at this
  exact Bool.false_ne_true this

theorem mem_cyl_iff_of_length_le {s u : List Bool} (h : s.length ≤ u.length) :
    pt u ∈ cyl s ↔ pt (u ++ [true]) ∈ cyl s := by
  refine forall₂_congr fun i hi => ?_
  rw [pt_append_true_of_ne u (by omega)]

theorem mem_cyl_true_iff_of_ne {u v : List Bool} (h : u ≠ v) :
    pt u ∈ cyl (v ++ [true]) ↔ pt (u ++ [true]) ∈ cyl (v ++ [true]) := by
  rcases lt_trichotomy v.length u.length with hl | hl | hl
  · exact mem_cyl_iff_of_length_le (by simp; omega)
  · refine iff_of_false (fun hm => ?_) (fun hm => h ?_)
    · have := hm v.length (by simp)
      rw [pt_append_true_length, hl, pt_length] at this
      exact Bool.false_ne_true this
    · refine List.ext_getElem hl.symm fun i hi hi' => ?_
      have := hm i (by simp; omega)
      rw [pt_append_true_of_ne u (by omega), pt_append_true_of_ne v (by omega)] at this
      simpa [pt, hi, hi'] using this
  · have hv : pt (v ++ [true]) v.length = true := pt_append_true_length v
    refine iff_of_false (fun hm => ?_) (fun hm => ?_)
    · have := hm v.length (by simp)
      rw [hv] at this
      rw [pt, List.getD_eq_getElem?_getD, List.getElem?_eq_none hl.le] at this
      exact Bool.false_ne_true this
    · have := hm v.length (by simp)
      rw [hv, pt_append_true_of_ne u (by omega)] at this
      rw [pt, List.getD_eq_getElem?_getD, List.getElem?_eq_none hl.le] at this
      exact Bool.false_ne_true this

/-- The first `m` bits of a point. -/
def word (c : Cantor) (m : ℕ) : List Bool := List.ofFn fun i : Fin m => c i

theorem pt_word {c : Cantor} {m i : ℕ} (h : i < m) : pt (word c m) i = c i := by
  simp [pt, word, h]

theorem mem_cyl_word (c : Cantor) (m : ℕ) : c ∈ cyl (word c m) := by
  intro i hi
  rw [pt_word (by simpa [word] using hi)]

theorem dense_range_pt : DenseRange pt := by
  intro c
  have : Tendsto (fun m => pt (word c m)) atTop (𝓝 c) := by
    rw [tendsto_pi_nhds]
    intro i
    refine tendsto_nhds_of_eventually_eq ?_
    filter_upwards [eventually_gt_atTop i] with m hm
    exact pt_word hm
  exact mem_closure_of_tendsto this (Eventually.of_forall fun m => mem_range_self _)

/-! ### Base-four intervals -/

/-- The pairs which name an actual base-four interval. -/
def Valid (t : ℕ × ℕ) : Prop := 1 ≤ t.1 ∧ t.2 < 4 ^ t.1

instance (t : ℕ × ℕ) : Decidable (Valid t) :=
  inferInstanceAs (Decidable (1 ≤ t.1 ∧ t.2 < 4 ^ t.1))

/-- The left endpoint. -/
noncomputable def lo (t : ℕ × ℕ) : I :=
  projIcc 0 1 zero_le_one (if Valid t then (t.2 : ℝ) / 4 ^ t.1 else 0)

/-- The right endpoint. -/
noncomputable def hi (t : ℕ × ℕ) : I :=
  projIcc 0 1 zero_le_one (if Valid t then ((t.2 : ℝ) + 1) / 4 ^ t.1 else 0)

/-- The colour of an interval: whether its last digit is at least two. -/
def col (t : ℕ × ℕ) : Bool := decide (2 ≤ t.2 % 4)

/-! ### Changes of scale -/

/-- The properties of a change of scale which compresses the intervals of colour `i`. -/
structure Scale (i : Bool) (ψ : ℕ × ℕ → List Bool) where
  /-- The function. -/
  h : I → ℝ
  cont : Continuous h
  strict : StrictMono h
  zero : h 0 = 0
  one : 1 / 2 ≤ h 1
  le_one : h 1 ≤ 1
  short : ∀ t, col t = i → 2 ^ (ψ t).length * (h (hi t) - h (lo t)) ≤ 1

/-- A fair bit. -/
noncomputable def fairBit : Measure Bool :=
  (2⁻¹ : ℝ≥0∞) • Measure.dirac true + (2⁻¹ : ℝ≥0∞) • Measure.dirac false

instance : IsProbabilityMeasure fairBit :=
  ⟨by simp [fairBit, ENNReal.inv_two_add_inv_two]⟩

theorem fairBit_singleton (b : Bool) : fairBit {b} = 2⁻¹ := by
  cases b <;> simp [fairBit]

/-- A fair coin sequence. -/
noncomputable def coin : Measure Cantor :=
  Measure.infinitePi fun _ => fairBit

instance : IsProbabilityMeasure coin := by
  unfold coin
  infer_instance

theorem coin_singleton (c : Cantor) : coin {c} = 0 := by
  have hle : ∀ n : ℕ, coin {c} ≤ (2⁻¹ : ℝ≥0∞) ^ n := by
    intro n
    have hsub : ({c} : Set Cantor) ⊆ Set.pi (Finset.range n) fun k => {c k} := by
      intro x hx k _
      rw [mem_singleton_iff.mp hx]
      rfl
    refine (measure_mono hsub).trans (le_of_eq ?_)
    unfold coin
    rw [Measure.infinitePi_pi _ fun k _ => measurableSet_singleton _]
    simp [fairBit_singleton]
  have ht := ENNReal.tendsto_pow_atTop_nhds_zero_of_lt_one
    (r := (2⁻¹ : ℝ≥0∞)) (by norm_num)
  exact le_antisymm (ge_of_tendsto' ht hle) zero_le

/-- The smallest allowed digit for colour `i`, chosen of the other colour. -/
def base (i : Bool) : ℕ := if i then 0 else 2

/-- The random digit. -/
def digit (i : Bool) (ω : Cantor) (k : ℕ) : ℕ := base i + (ω k).toNat

/-- The base-four number with the digits from position `d`. -/
noncomputable def tail (i : Bool) (ω : Cantor) (d : ℕ) : ℝ :=
  ∑' k, (digit i ω (k + d) : ℝ) * (1 / 4) ^ (k + 1)

/-- The integer formed by the first `d` digits. -/
def head (i : Bool) (ω : Cantor) : ℕ → ℕ
  | 0 => 0
  | d + 1 => 4 * head i ω d + digit i ω d

theorem digit_le (i : Bool) (ω : Cantor) (k : ℕ) : digit i ω k ≤ base i + 1 := by
  unfold digit
  cases ω k <;> simp

theorem base_le_digit (i : Bool) (ω : Cantor) (k : ℕ) : base i ≤ digit i ω k :=
  Nat.le_add_right _ _

theorem hasSum_quarter : HasSum (fun k : ℕ => (1 / 4 : ℝ) ^ (k + 1)) (1 / 3) := by
  have h := (hasSum_geometric_of_lt_one (r := (1 / 4 : ℝ)) (by norm_num) (by norm_num)).mul_left
    (1 / 4)
  have e : (1 / 4 : ℝ) * (1 - 1 / 4)⁻¹ = 1 / 3 := by norm_num
  rw [e] at h
  simpa only [pow_succ'] using h

theorem summable_tail (i : Bool) (ω : Cantor) (d : ℕ) :
    Summable fun k => (digit i ω (k + d) : ℝ) * (1 / 4) ^ (k + 1) := by
  refine Summable.of_nonneg_of_le (fun _ => by positivity) (fun k => ?_)
    (hasSum_quarter.summable.mul_left 3)
  refine mul_le_mul_of_nonneg_right ?_ (by positivity)
  have : digit i ω (k + d) ≤ 3 := by
    refine (digit_le _ _ _).trans ?_
    unfold base
    split_ifs <;> omega
  exact_mod_cast this

theorem tail_bounds (i : Bool) (ω : Cantor) (d : ℕ) :
    (base i : ℝ) / 3 ≤ tail i ω d ∧ tail i ω d ≤ ((base i : ℝ) + 1) / 3 := by
  constructor
  · have h := hasSum_quarter.mul_left (base i : ℝ)
    rw [mul_one_div] at h
    refine hasSum_le (fun k => ?_) h (summable_tail i ω d).hasSum
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast base_le_digit i ω _) (by positivity)
  · have h := hasSum_quarter.mul_left ((base i : ℝ) + 1)
    rw [mul_one_div] at h
    refine hasSum_le (fun k => ?_) (summable_tail i ω d).hasSum h
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast digit_le i ω _) (by positivity)

theorem tail_succ (i : Bool) (ω : Cantor) (d : ℕ) :
    4 * tail i ω d = digit i ω d + tail i ω (d + 1) := by
  unfold tail
  rw [(summable_tail i ω d).tsum_eq_zero_add, mul_add, ← tsum_mul_left]
  congr 1
  · rw [zero_add, zero_add, pow_one]
    ring
  · refine tsum_congr fun k => ?_
    rw [Nat.add_right_comm k 1 d, Nat.add_assoc k d 1, pow_succ (1 / 4 : ℝ) (k + 1)]
    ring

theorem pow_mul_tail (i : Bool) (ω : Cantor) (d : ℕ) :
    4 ^ d * tail i ω 0 = head i ω d + tail i ω d := by
  induction d with
  | zero => simp [head]
  | succ d ih =>
    rw [pow_succ', mul_assoc, ih, mul_add, tail_succ]
    simp only [head, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat]
    ring

theorem tail_zero_injective (i : Bool) : Injective fun ω => tail i ω 0 := by
  intro ω ω' h
  replace h : tail i ω 0 = tail i ω' 0 := h
  have key : ∀ d, head i ω d = head i ω' d ∧ tail i ω d = tail i ω' d := by
    intro d
    induction d with
    | zero => exact ⟨rfl, h⟩
    | succ d ih =>
      have h1 := tail_succ i ω d
      have h2 := tail_succ i ω' d
      rw [ih.2] at h1
      have b1 := tail_bounds i ω (d + 1)
      have b2 := tail_bounds i ω' (d + 1)
      have hd : digit i ω d = digit i ω' d := by
        have e : (digit i ω d : ℝ) - digit i ω' d = tail i ω' (d + 1) - tail i ω (d + 1) := by
          linarith
        have l1 : (digit i ω d : ℝ) < digit i ω' d + 1 := by linarith [b1.1, b2.2]
        have l2 : (digit i ω' d : ℝ) < digit i ω d + 1 := by linarith [b2.1, b1.2]
        have n1 : digit i ω d < digit i ω' d + 1 := by exact_mod_cast l1
        have n2 : digit i ω' d < digit i ω d + 1 := by exact_mod_cast l2
        omega
      refine ⟨by simp only [head, ih.1, hd], ?_⟩
      rw [hd] at h1
      linarith
  funext d
  have h1 := tail_succ i ω d
  have h2 := tail_succ i ω' d
  rw [(key d).2, (key (d + 1)).2] at h1
  have : digit i ω d = digit i ω' d := by
    have : (digit i ω d : ℝ) = digit i ω' d := by linarith
    exact_mod_cast this
  unfold digit at this
  revert this
  cases ω d <;> cases ω' d <;> simp

/-- The eventually constant sequences. -/
def eventuallyConstant : Set Cantor := {ω | ∃ d b, ∀ k ≥ d, ω k = b}

theorem countable_eventuallyConstant : eventuallyConstant.Countable := by
  have : eventuallyConstant ⊆ ⋃ d : ℕ, range fun p : (Fin d → Bool) × Bool =>
      fun k => if h : k < d then p.1 ⟨k, h⟩ else p.2 := by
    rintro ω ⟨d, b, h⟩
    refine mem_iUnion.mpr ⟨d, (fun k => ω k, b), ?_⟩
    funext k
    dsimp only
    split_ifs with hk
    · rfl
    · exact (h k (not_lt.mp hk)).symm
  exact (countable_iUnion fun d => countable_range _).mono this

theorem tail_mem_Ioo {i : Bool} {ω : Cantor} (hω : ω ∉ eventuallyConstant) (d : ℕ) :
    0 < tail i ω d ∧ tail i ω d < 1 := by
  have hex : ∀ b : Bool, ∃ k, ω (k + d) = b := by
    intro b
    by_contra h
    push Not at h
    refine hω ⟨d, !b, fun k hk => ?_⟩
    have := h (k - d)
    rw [Nat.sub_add_cancel hk] at this
    revert this
    cases ω k <;> cases b <;> simp
  cases i
  · refine ⟨lt_of_lt_of_le (by norm_num [base]) (tail_bounds false ω d).1, ?_⟩
    obtain ⟨k, hk⟩ := hex false
    have h := hasSum_quarter.mul_left (3 : ℝ)
    rw [mul_one_div, div_self (by norm_num : (3 : ℝ) ≠ 0)] at h
    refine hasSum_lt (i := k) (fun j => ?_) ?_ (summable_tail false ω d).hasSum h
    · refine mul_le_mul_of_nonneg_right ?_ (by positivity)
      have : digit false ω (j + d) ≤ 3 := digit_le false ω (j + d)
      exact_mod_cast this
    · refine mul_lt_mul_of_pos_right ?_ (by positivity)
      have : digit false ω (k + d) < 3 := by simp [digit, base, hk]
      exact_mod_cast this
  · refine ⟨?_, lt_of_le_of_lt (tail_bounds true ω d).2 (by norm_num [base])⟩
    obtain ⟨k, hk⟩ := hex true
    refine (summable_tail true ω d).tsum_pos (fun _ => by positivity) k ?_
    have : digit true ω (k + d) = 1 := by simp [digit, base, hk]
    rw [this]
    positivity

/-- The point of the Cantor set with colour `i` in the interval named by `v`. -/
noncomputable def point (i : Bool) (v : ℕ × ℕ) (ω : Cantor) : ℝ :=
  (((v.2 % 4 ^ v.1 : ℕ) : ℝ) + tail i ω 0) / 4 ^ v.1

theorem measurable_point (i : Bool) (v : ℕ × ℕ) : Measurable (point i v) := by
  have : Continuous fun ω => tail i ω 0 := by
    unfold tail
    refine continuous_tsum (fun k => ?_) (hasSum_quarter.summable.mul_left 3) fun k ω => ?_
    · refine Continuous.mul ?_ continuous_const
      have hd : Continuous fun b : Bool => ((base i + b.toNat : ℕ) : ℝ) :=
        continuous_of_discreteTopology
      exact hd.comp (continuous_apply (k + 0))
    · rw [Real.norm_of_nonneg (by positivity)]
      refine mul_le_mul_of_nonneg_right ?_ (by positivity)
      have : digit i ω (k + 0) ≤ 3 := by
        refine (digit_le _ _ _).trans ?_
        unfold base
        split_ifs <;> omega
      exact_mod_cast this
  exact ((continuous_const.add this).div_const _).measurable

theorem point_injective (i : Bool) (v : ℕ × ℕ) : Injective (point i v) := by
  intro ω ω' h
  refine tail_zero_injective i ?_
  unfold point at h
  rw [div_left_inj₀ (by positivity)] at h
  exact add_left_cancel h

theorem point_mem (i : Bool) (v : ℕ × ℕ) (ω : Cantor) : point i v ω ∈ Icc (0 : ℝ) 1 := by
  have h := tail_bounds i ω 0
  have h0 : 0 ≤ tail i ω 0 := le_trans (by positivity) h.1
  have h1 : tail i ω 0 ≤ 1 := by
    refine h.2.trans ?_
    unfold base
    split_ifs <;> norm_num
  have hJ : ((v.2 % 4 ^ v.1 : ℕ) : ℝ) + 1 ≤ 4 ^ v.1 := by
    exact_mod_cast Nat.succ_le_of_lt (Nat.mod_lt v.2 (pow_pos (by norm_num : 0 < 4) v.1))
  unfold point
  refine ⟨by positivity, ?_⟩
  rw [div_le_one (by positivity)]
  linarith

theorem prefix_of_point_mem {i : Bool} {v t : ℕ × ℕ} {ω : Cantor} (hω : ω ∉ eventuallyConstant)
    (hcol : col t = i) (hmem : point i v ω ∈ Ioc ((t.2 : ℝ) / 4 ^ t.1) ((t.2 + 1) / 4 ^ t.1)) :
    t.1 ≤ v.1 ∧ t.2 = (v.2 % 4 ^ v.1) / 4 ^ (v.1 - t.1) := by
  obtain ⟨m, j⟩ := v
  obtain ⟨n, k⟩ := t
  unfold point at hmem
  dsimp only at hmem ⊢
  set J := j % 4 ^ m with hJ
  have h4 : ∀ a : ℕ, (0 : ℝ) < 4 ^ a := fun a => by positivity
  have hA : (k : ℝ) < 4 ^ n * (((J : ℝ) + tail i ω 0) / 4 ^ m) := by
    have := mul_lt_mul_of_pos_left hmem.1 (h4 n)
    rwa [mul_div_cancel₀ _ (h4 n).ne'] at this
  have hB : 4 ^ n * (((J : ℝ) + tail i ω 0) / 4 ^ m) ≤ k + 1 := by
    have := mul_le_mul_of_nonneg_left hmem.2 (h4 n).le
    rwa [mul_div_cancel₀ _ (h4 n).ne'] at this
  have key : ∀ (Q : ℕ) (r : ℝ), 0 < r → r < 1 →
      4 ^ n * (((J : ℝ) + tail i ω 0) / 4 ^ m) = Q + r → k = Q := by
    intro Q r r0 r1 e
    rw [e] at hA hB
    have l1 : (k : ℝ) < Q + 1 := by linarith
    have l2 : (Q : ℝ) < k + 1 := by linarith
    have n1 : k < Q + 1 := by exact_mod_cast l1
    have n2 : Q < k + 1 := by exact_mod_cast l2
    omega
  have htail := tail_mem_Ioo (i := i) hω
  by_cases hnm : n ≤ m
  · refine ⟨hnm, ?_⟩
    set q := 4 ^ (m - n) with hq
    have hqpos : 0 < q := pow_pos (by norm_num) _
    have hpow : (4 : ℝ) ^ m = 4 ^ n * q := by
      rw [hq]
      push_cast
      rw [← pow_add, Nat.add_sub_cancel' hnm]
    have hqr : (0 : ℝ) < q := by exact_mod_cast hqpos
    refine key (J / q) ((((J % q : ℕ) : ℝ) + tail i ω 0) / q) ?_ ?_ ?_
    · exact div_pos (add_pos_of_nonneg_of_pos (Nat.cast_nonneg _) (htail 0).1) hqr
    · rw [div_lt_one hqr]
      have : ((J % q : ℕ) : ℝ) + 1 ≤ q := by
        exact_mod_cast Nat.succ_le_of_lt (Nat.mod_lt J hqpos)
      linarith [(htail 0).2]
    · have hdm : (J : ℝ) = q * (J / q : ℕ) + (J % q : ℕ) := by
        exact_mod_cast (Nat.div_add_mod J q).symm
      rw [hpow]
      conv_lhs => rw [hdm]
      field_simp
      ring
  · exfalso
    obtain ⟨d, rfl⟩ : ∃ d, n = m + (d + 1) := ⟨n - m - 1, by omega⟩
    have hk : k = 4 ^ (d + 1) * J + head i ω (d + 1) := by
      refine key _ (tail i ω (d + 1)) (htail _).1 (htail _).2 ?_
      have e : (4 : ℝ) ^ (m + (d + 1)) * (((J : ℝ) + tail i ω 0) / 4 ^ m) =
          4 ^ (d + 1) * J + 4 ^ (d + 1) * tail i ω 0 := by
        rw [pow_add]
        field_simp
      rw [e, pow_mul_tail]
      push_cast
      ring
    have hmod : k % 4 = digit i ω d % 4 := by
      rw [hk]
      simp only [head, pow_succ']
      rw [mul_assoc]
      omega
    unfold col at hcol
    dsimp only at hcol
    rw [hmod] at hcol
    unfold digit base at hcol
    cases i <;> cases h : ω d <;> simp [h] at hcol

theorem measureReal_Iic_sub (μ : Measure ℝ) [IsFiniteMeasure μ] {x y : ℝ} (h : x ≤ y) :
    μ.real (Iic y) - μ.real (Iic x) = μ.real (Ioc x y) := by
  have := measureReal_union (μ := μ) (Iic_disjoint_Ioc le_rfl : Disjoint (Iic x) (Ioc x y))
    measurableSet_Ioc
  rw [Iic_union_Ioc_eq_Iic h] at this
  linarith

theorem continuous_measureReal_Iic (μ : Measure ℝ) [IsFiniteMeasure μ] [NullSingletonClass μ] :
    Continuous fun x => μ.real (Iic x) := by
  have hint : ∀ a b : ℝ, IntervalIntegrable (fun _ : ℝ => (1 : ℝ)) μ a b := fun _ _ =>
    intervalIntegrable_const
  have h := intervalIntegral.continuous_primitive hint 0
  have e : (fun x => μ.real (Iic x)) =
      fun x => μ.real (Iic 0) + ∫ _ in (0 : ℝ)..x, (1 : ℝ) ∂μ := by
    funext x
    rcases le_total 0 x with hx | hx
    · rw [intervalIntegral.integral_of_le hx, setIntegral_const, smul_eq_mul, mul_one,
        ← measureReal_Iic_sub μ hx]
      ring
    · rw [intervalIntegral.integral_of_ge hx, setIntegral_const, smul_eq_mul, mul_one,
        ← measureReal_Iic_sub μ hx]
      ring
  rw [e]
  exact continuous_const.add h

theorem exists_scale (i : Bool) (ψ : ℕ × ℕ → List Bool) : Nonempty (Scale i ψ) := by
  classical
  let κ : ℕ × ℕ → ℝ := fun v => (1 / 2) ^ (Nat.pair v.1 v.2 + 1)
  let P : ℕ × ℕ → ℝ := fun v => ∏ n ∈ Finset.range v.1,
    (1 / 2) ^ (ψ (n + 1, (v.2 % 4 ^ v.1) / 4 ^ (v.1 - (n + 1)))).length
  let w : ℕ × ℕ → ℝ := fun v => κ v * P v
  have hκ0 : ∀ v, 0 < κ v := fun v => by positivity
  have hP0 : ∀ v, 0 < P v := fun v => Finset.prod_pos fun _ _ => by positivity
  have hw0 : ∀ v, 0 < w v := fun v => mul_pos (hκ0 v) (hP0 v)
  have hhalf : ∀ n : ℕ, (1 / 2 : ℝ) ^ n ≤ 1 := fun n => pow_le_one₀ (by norm_num) (by norm_num)
  have hP1 : ∀ v, P v ≤ 1 := fun v =>
    Finset.prod_le_one₀ (fun _ _ => by positivity) fun _ _ => hhalf _
  have hκs : HasSum κ 1 := by
    have h : HasSum (fun n : ℕ => (1 / 2 : ℝ) ^ (n + 1)) 1 := by
      have h := hasSum_geometric_two.mul_left (1 / 2 : ℝ)
      have e : (1 / 2 : ℝ) * 2 = 1 := by norm_num
      rw [e] at h
      simpa only [pow_succ'] using h
    exact (Nat.pairEquiv.hasSum_iff (f := fun n : ℕ => (1 / 2 : ℝ) ^ (n + 1))).mpr h
  have hκE : ∑' v, ENNReal.ofReal (κ v) = 1 := by
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun v => (hκ0 v).le) hκs.summable, hκs.tsum_eq,
      ENNReal.ofReal_one]
  let μ : Measure ℝ := Measure.sum fun v => ENNReal.ofReal (w v) • coin.map (point i v)
  have hμ : ∀ s, MeasurableSet s →
      μ s = ∑' v, ENNReal.ofReal (w v) * coin (point i v ⁻¹' s) := by
    intro s hs
    rw [Measure.sum_apply _ hs]
    refine tsum_congr fun v => ?_
    rw [smul_apply, Measure.map_apply (measurable_point i v) hs, smul_eq_mul]
  have hle : ∀ s, MeasurableSet s → μ s ≤ 1 := by
    intro s hs
    rw [hμ s hs, ← hκE]
    refine tsum_le_tsum fun v => ?_
    calc ENNReal.ofReal (w v) * coin (point i v ⁻¹' s) ≤ ENNReal.ofReal (w v) * 1 :=
          mul_le_mul_right prob_le_one _
      _ ≤ ENNReal.ofReal (κ v) := by
          rw [mul_one]
          exact ENNReal.ofReal_le_ofReal (mul_le_of_le_one_right (hκ0 v).le (hP1 v))
  have : IsFiniteMeasure μ :=
    ⟨lt_of_le_of_lt (hle univ MeasurableSet.univ) ENNReal.one_lt_top⟩
  have : NullSingletonClass μ := by
    refine ⟨fun x => ?_⟩
    rw [hμ _ (measurableSet_singleton x), tsum_eq_zero_iff]
    intro v
    have hs : (point i v ⁻¹' {x}).Subsingleton := fun a ha b hb =>
      point_injective i v (ha.trans hb.symm)
    have : coin (point i v ⁻¹' {x}) = 0 := by
      obtain h | ⟨c, h⟩ := hs.eq_empty_or_singleton
      · rw [h, measure_empty]
      · rw [h, coin_singleton]
    rw [this, mul_zero]
  let F : ℝ → ℝ := fun x => μ.real (Iic x)
  have hFsub : ∀ x y, x ≤ y → F y - F x = μ.real (Ioc x y) := fun _ _ h =>
    measureReal_Iic_sub μ h
  have hFc : Continuous F := continuous_measureReal_Iic μ
  have hF0 : F 0 = 0 := by
    have h1 : μ (Iic 0) = 0 := by
      have h2 : μ (Iio 0) = 0 := by
        rw [hμ _ measurableSet_Iio, tsum_eq_zero_iff]
        intro v
        have : point i v ⁻¹' Iio 0 = ∅ := by
          refine eq_empty_of_forall_notMem fun ω hω => ?_
          exact absurd (point_mem i v ω).1 (not_le.mpr hω)
        rw [this, measure_empty, mul_zero]
      rw [← Iio_union_right]
      exact measure_union_null h2 (measure_singleton 0)
    simp [F, measureReal_def, h1]
  have hstrict : ∀ x y : ℝ, 0 ≤ x → x < y → y ≤ 1 → F x < F y := by
    intro x y hx hxy hy
    obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt (2 / (y - x)) (by norm_num : (1 : ℝ) < 4)
    have h4 : (0 : ℝ) < 4 ^ m := by positivity
    rw [div_lt_iff₀ (sub_pos.mpr hxy)] at hm
    set j := ⌊x * 4 ^ m⌋₊ + 1 with hj
    have hj1 : x * 4 ^ m < j := by
      rw [hj]
      push_cast
      exact Nat.lt_floor_add_one _
    have hj2 : (j : ℝ) + 1 < y * 4 ^ m := by
      have := Nat.floor_le (mul_nonneg hx h4.le)
      rw [hj]
      push_cast
      nlinarith
    have hjm : j < 4 ^ m := by
      have : (j : ℝ) < 4 ^ m := by
        have : y * 4 ^ m ≤ 1 * 4 ^ m := mul_le_mul_of_nonneg_right hy h4.le
        linarith
      exact_mod_cast this
    have hpre : point i (m, j) ⁻¹' Ioc x y = univ := by
      refine eq_univ_of_forall fun ω => ?_
      have h := tail_bounds i ω 0
      have h0 : 0 ≤ tail i ω 0 := le_trans (by positivity) h.1
      have h1 : tail i ω 0 ≤ 1 := by
        refine h.2.trans ?_
        unfold base
        split_ifs <;> norm_num
      simp only [mem_preimage, point, Nat.mod_eq_of_lt hjm, mem_Ioc]
      rw [lt_div_iff₀ h4, div_le_iff₀ h4]
      constructor <;> linarith
    have hpos : μ (Ioc x y) ≠ 0 := by
      rw [hμ _ measurableSet_Ioc, Ne, tsum_eq_zero_iff, not_forall]
      refine ⟨(m, j), ?_⟩
      rw [hpre, measure_univ, mul_one, ENNReal.ofReal_eq_zero, not_le]
      exact hw0 _
    have : 0 < μ.real (Ioc x y) := ENNReal.toReal_pos hpos (measure_ne_top _ _)
    have := hFsub x y hxy.le
    linarith
  have hF1 : 1 / 2 ≤ F 1 := by
    have hw00 : w (0, 0) = 1 / 2 := by
      simp [w, κ, P, Nat.pair]
    have h : ENNReal.ofReal (1 / 2) ≤ μ (Iic 1) := by
      rw [hμ _ measurableSet_Iic]
      refine le_trans (le_of_eq ?_) (le_tsum _ (0, 0))
      have : point i (0, 0) ⁻¹' Iic 1 = univ :=
        eq_univ_of_forall fun ω => (point_mem i (0, 0) ω).2
      rw [this, measure_univ, mul_one, hw00]
    have := ENNReal.toReal_mono (measure_ne_top _ _) h
    rwa [ENNReal.toReal_ofReal (by norm_num)] at this
  have hF2 : F 1 ≤ 1 := by
    have := ENNReal.toReal_mono ENNReal.one_ne_top (hle (Iic 1) measurableSet_Iic)
    simpa [F, measureReal_def] using this
  have hshort : ∀ t, col t = i → 2 ^ (ψ t).length * (F (hi t) - F (lo t)) ≤ 1 := by
    intro t ht
    by_cases hv : Valid t
    swap
    · simp [hi, lo, hv]
    have h4 : (0 : ℝ) < 4 ^ t.1 := by positivity
    have hlt : ((t.2 : ℝ) + 1) / 4 ^ t.1 ≤ 1 := by
      rw [div_le_one h4]
      exact_mod_cast Nat.succ_le_of_lt hv.2
    have hle' : (t.2 : ℝ) / 4 ^ t.1 ≤ (t.2 + 1) / 4 ^ t.1 :=
      div_le_div_of_nonneg_right (by linarith) h4.le
    have hlo : (lo t : ℝ) = (t.2 : ℝ) / 4 ^ t.1 := by
      rw [lo, ite_eq_left hv, projIcc_of_mem]
      exact ⟨by positivity, hle'.trans hlt⟩
    have hhi : (hi t : ℝ) = ((t.2 : ℝ) + 1) / 4 ^ t.1 := by
      rw [hi, ite_eq_left hv, projIcc_of_mem]
      exact ⟨by positivity, hlt⟩
    rw [hlo, hhi, hFsub _ _ hle']
    have h : μ (Ioc ((t.2 : ℝ) / 4 ^ t.1) ((t.2 + 1) / 4 ^ t.1)) ≤
        ENNReal.ofReal ((1 / 2) ^ (ψ t).length) := by
      rw [hμ _ measurableSet_Ioc]
      calc _ ≤ ∑' v, ENNReal.ofReal (κ v) * ENNReal.ofReal ((1 / 2) ^ (ψ t).length) := by
            refine tsum_le_tsum fun v => ?_
            by_cases hp : t.1 ≤ v.1 ∧ t.2 = (v.2 % 4 ^ v.1) / 4 ^ (v.1 - t.1)
            · have hPle : P v ≤ (1 / 2) ^ (ψ t).length := by
                have hmem : t.1 - 1 ∈ Finset.range v.1 := by
                  rw [Finset.mem_range]
                  have := hv.1
                  omega
                have e : t.1 - 1 + 1 = t.1 := Nat.sub_add_cancel hv.1
                have htv : (t.1 - 1 + 1, (v.2 % 4 ^ v.1) / 4 ^ (v.1 - (t.1 - 1 + 1))) = t := by
                  rw [e, ← hp.2]
                simp only [P]
                rw [← Finset.mul_prod_erase _ _ hmem, htv]
                exact mul_le_of_le_one_right (by positivity)
                  (Finset.prod_le_one₀ (fun _ _ => by positivity) fun _ _ => hhalf _)
              refine (mul_le_mul_right prob_le_one _).trans ?_
              rw [mul_one, ← ENNReal.ofReal_mul (hκ0 v).le]
              exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left hPle (hκ0 v).le)
            · have : coin (point i v ⁻¹'
                  Ioc ((t.2 : ℝ) / 4 ^ t.1) ((t.2 + 1) / 4 ^ t.1)) = 0 := by
                refine measure_mono_null (t := eventuallyConstant) (fun ω hω => ?_) ?_
                · by_contra hc
                  exact hp (prefix_of_point_mem hc ht hω)
                · have hn : ∀ x ∈ eventuallyConstant, coin {x} = 0 := fun x _ => coin_singleton x
                  have := (measure_biUnion_null_iff (μ := coin)
                    (s := fun x : Cantor => ({x} : Set Cantor))
                    countable_eventuallyConstant).mpr hn
                  rwa [biUnion_of_singleton] at this
              rw [this, mul_zero]
              exact zero_le
        _ = ENNReal.ofReal ((1 / 2) ^ (ψ t).length) := by
            rw [ENNReal.tsum_mul_right, hκE, one_mul]
    have := ENNReal.toReal_mono ENNReal.ofReal_ne_top h
    rw [ENNReal.toReal_ofReal (by positivity)] at this
    calc (2 : ℝ) ^ (ψ t).length * μ.real (Ioc ((t.2 : ℝ) / 4 ^ t.1) ((t.2 + 1) / 4 ^ t.1))
        ≤ 2 ^ (ψ t).length * (1 / 2) ^ (ψ t).length :=
          mul_le_mul_of_nonneg_left this (by positivity)
      _ = 1 := by
          rw [← mul_pow]
          norm_num
  exact ⟨{
    h := fun x => F x
    cont := hFc.comp continuous_subtypeVal
    strict := fun x y h => hstrict x y x.property.1 h y.property.2
    zero := hF0
    one := hF1
    le_one := hF2
    short := hshort }⟩

/-! ### The space -/

section Space

variable {B : Type} (C : B → Set A) (ψ : B → ℕ × ℕ → List Bool)

/-- The points: Cantor fibres and interval fibres. -/
def Pt (_C : B → Set A) (_ψ : B → ℕ × ℕ → List Bool) : Type := (A × Cantor) ⊕ (B × I)

/-- A point of a Cantor fibre. -/
def cpt (a : A) (c : Cantor) : Pt C ψ := Sum.inl (a, c)

/-- A point of an interval fibre. -/
def ipt (b : B) (v : I) : Pt C ψ := Sum.inr (b, v)

open Classical in
/-- The value on a Cantor fibre of the map into the interval of `b`. -/
noncomputable def pmap (b : B) (a : A) (c : Cantor) : I :=
  if c ∈ cyl (ψ b a.1 ++ [true]) then hi a.1 else lo a.1

theorem continuous_pmap (b : B) (a : A) : Continuous (pmap ψ b a) := by
  classical
  refine continuous_if (fun c hc => ?_) continuousOn_const continuousOn_const
  have e : {c | c ∈ cyl (ψ b a.1 ++ [true])} = cyl (ψ b a.1 ++ [true]) := rfl
  rw [e, (isClopen_cyl _).frontier_eq] at hc
  exact hc.elim

instance : TopologicalSpace (Pt C ψ) where
  IsOpen U := (∀ a, IsOpen {c | cpt C ψ a c ∈ U}) ∧
    ∀ b v, ipt C ψ b v ∈ U → ∃ O : Set I, IsOpen O ∧ v ∈ O ∧ (∀ w ∈ O, ipt C ψ b w ∈ U) ∧
      ∃ F : Set A, F.Finite ∧ ∀ a ∈ C b, a ∉ F → ∀ c, pmap ψ b a c ∈ O → cpt C ψ a c ∈ U
  isOpen_univ := ⟨fun _ => isOpen_univ, fun _ _ _ =>
    ⟨univ, isOpen_univ, mem_univ _, fun _ _ => mem_univ _, ∅, finite_empty,
      fun _ _ _ _ _ => mem_univ _⟩⟩
  isOpen_inter := by
    rintro U V ⟨hU, hU'⟩ ⟨hV, hV'⟩
    refine ⟨fun a => (hU a).inter (hV a), fun b v hv => ?_⟩
    obtain ⟨O, hO, hvO, hOU, F, hF, hFU⟩ := hU' b v hv.1
    obtain ⟨O', hO', hvO', hOV, F', hF', hFV⟩ := hV' b v hv.2
    refine ⟨O ∩ O', hO.inter hO', ⟨hvO, hvO'⟩, fun w hw => ⟨hOU w hw.1, hOV w hw.2⟩,
      F ∪ F', hF.union hF', fun a ha haF c hc => ?_⟩
    exact ⟨hFU a ha (fun h => haF (Or.inl h)) c hc.1,
      hFV a ha (fun h => haF (Or.inr h)) c hc.2⟩
  isOpen_sUnion := by
    intro S hS
    constructor
    · intro a
      have : {c | cpt C ψ a c ∈ ⋃₀ S} = ⋃ U ∈ S, {c | cpt C ψ a c ∈ U} := by
        ext c
        simp
      rw [this]
      exact isOpen_biUnion fun U hU => (hS U hU).1 a
    · rintro b v ⟨U, hU, hv⟩
      obtain ⟨O, hO, hvO, hOU, F, hF, hFU⟩ := (hS U hU).2 b v hv
      exact ⟨O, hO, hvO, fun w hw => ⟨U, hU, hOU w hw⟩, F, hF,
        fun a ha haF c hc => ⟨U, hU, hFU a ha haF c hc⟩⟩

theorem isOpen_pt_iff {U : Set (Pt C ψ)} : IsOpen U ↔ (∀ a, IsOpen {c | cpt C ψ a c ∈ U}) ∧
    ∀ b v, ipt C ψ b v ∈ U → ∃ O : Set I, IsOpen O ∧ v ∈ O ∧ (∀ w ∈ O, ipt C ψ b w ∈ U) ∧
      ∃ F : Set A, F.Finite ∧ ∀ a ∈ C b, a ∉ F → ∀ c, pmap ψ b a c ∈ O → cpt C ψ a c ∈ U :=
  Iff.rfl

theorem continuous_cpt (a : A) : Continuous (cpt C ψ a) :=
  continuous_def.mpr fun _ hU => ((isOpen_pt_iff C ψ).mp hU).1 a

theorem cpt_inj {a a' : A} {c c' : Cantor} : cpt C ψ a c = cpt C ψ a' c' ↔ a = a' ∧ c = c' :=
  Sum.inl_injective.eq_iff.trans Prod.mk_inj

theorem ipt_inj {b b' : B} {v v' : I} : ipt C ψ b v = ipt C ψ b' v' ↔ b = b' ∧ v = v' :=
  Sum.inr_injective.eq_iff.trans Prod.mk_inj

theorem cpt_ne_ipt (a : A) (c : Cantor) (b : B) (v : I) : cpt C ψ a c ≠ ipt C ψ b v :=
  Sum.inl_ne_inr

theorem isOpen_image_cpt (a : A) {s : Set Cantor} (hs : IsOpen s) : IsOpen (cpt C ψ a '' s) := by
  refine (isOpen_pt_iff C ψ).mpr ⟨fun a' => ?_, fun b v h => ?_⟩
  · by_cases ha : a = a'
    · subst ha
      have : {c | cpt C ψ a c ∈ cpt C ψ a '' s} = s := by
        ext c
        refine ⟨?_, fun hc => ⟨c, hc, rfl⟩⟩
        rintro ⟨c', hc', e⟩
        rwa [← ((cpt_inj C ψ).mp e).2]
      rwa [this]
    · have : {c | cpt C ψ a' c ∈ cpt C ψ a '' s} = ∅ := by
        refine eq_empty_of_forall_notMem fun c => ?_
        rintro ⟨c', -, e⟩
        exact ha ((cpt_inj C ψ).mp e).1
      rw [this]
      exact isOpen_empty
  · obtain ⟨c, -, e⟩ := h
    exact (cpt_ne_ipt C ψ _ _ _ _ e).elim

/-- The basic neighbourhood over an open subset of an interval fibre, avoiding some fibres. -/
def box (b : B) (O : Set I) (F : Set A) : Set (Pt C ψ) :=
  {x | (∃ v ∈ O, x = ipt C ψ b v) ∨
    ∃ a ∈ C b, a ∉ F ∧ ∃ c, pmap ψ b a c ∈ O ∧ x = cpt C ψ a c}

theorem ipt_mem_box {b b' : B} {v : I} {O : Set I} {F : Set A} :
    ipt C ψ b' v ∈ box C ψ b O F ↔ b' = b ∧ v ∈ O := by
  constructor
  · rintro (⟨w, hw, e⟩ | ⟨a, -, -, c, -, e⟩)
    · obtain ⟨rfl, rfl⟩ := (ipt_inj C ψ).mp e
      exact ⟨rfl, hw⟩
    · exact (cpt_ne_ipt C ψ _ _ _ _ e.symm).elim
  · rintro ⟨rfl, hv⟩
    exact Or.inl ⟨v, hv, rfl⟩

theorem cpt_mem_box {b : B} {a : A} {c : Cantor} {O : Set I} {F : Set A} :
    cpt C ψ a c ∈ box C ψ b O F ↔ a ∈ C b ∧ a ∉ F ∧ pmap ψ b a c ∈ O := by
  constructor
  · rintro (⟨w, -, e⟩ | ⟨a', ha', haF, c', hc', e⟩)
    · exact (cpt_ne_ipt C ψ _ _ _ _ e).elim
    · obtain ⟨rfl, rfl⟩ := (cpt_inj C ψ).mp e
      exact ⟨ha', haF, hc'⟩
  · rintro ⟨ha, haF, hc⟩
    exact Or.inr ⟨a, ha, haF, c, hc, rfl⟩

theorem isOpen_box (b : B) {O : Set I} (hO : IsOpen O) {F : Set A} (hF : F.Finite) :
    IsOpen (box C ψ b O F) := by
  classical
  refine (isOpen_pt_iff C ψ).mpr ⟨fun a => ?_, fun b' v h => ?_⟩
  · by_cases h : a ∈ C b ∧ a ∉ F
    · have : {c | cpt C ψ a c ∈ box C ψ b O F} = pmap ψ b a ⁻¹' O := by
        ext c
        simp [cpt_mem_box, h.1, h.2]
      rw [this]
      exact hO.preimage (continuous_pmap ψ b a)
    · have : {c | cpt C ψ a c ∈ box C ψ b O F} = ∅ := by
        refine eq_empty_of_forall_notMem fun c hc => h ?_
        have := (cpt_mem_box C ψ).mp hc
        exact ⟨this.1, this.2.1⟩
      rw [this]
      exact isOpen_empty
  · obtain ⟨rfl, hv⟩ := (ipt_mem_box C ψ).mp h
    exact ⟨O, hO, hv, fun w hw => (ipt_mem_box C ψ).mpr ⟨rfl, hw⟩, F, hF,
      fun a ha haF c hc => (cpt_mem_box C ψ).mpr ⟨ha, haF, hc⟩⟩

theorem isCompact_box (b : B) : IsCompact (box C ψ b univ ∅) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov => ?_
  have h1 : ∀ v : I, ∃ i, ipt C ψ b v ∈ U i := fun v =>
    mem_iUnion.mp (hcov ((ipt_mem_box C ψ).mpr ⟨rfl, mem_univ v⟩))
  choose j hj using h1
  have h2 := fun v => ((isOpen_pt_iff C ψ).mp (hU (j v))).2 b v (hj v)
  choose O hO hvO hOU F hF hFU using h2
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover O hO fun v _ =>
    mem_iUnion.mpr ⟨v, hvO v⟩
  have hFs : (⋃ v ∈ s, F v).Finite := s.finite_toSet.biUnion fun v _ => hF v
  have h3 : ∀ a ∈ C b, ∃ t : Finset ι, cpt C ψ a '' univ ⊆ ⋃ i ∈ t, U i := by
    intro a ha
    refine (isCompact_univ.image (continuous_cpt C ψ a)).elim_finite_subcover U hU ?_
    rintro _ ⟨c, -, rfl⟩
    exact hcov ((cpt_mem_box C ψ).mpr ⟨ha, notMem_empty _, mem_univ _⟩)
  choose! t ht using h3
  have hFC : ((⋃ v ∈ s, F v) ∩ C b).Finite := hFs.inter_of_left _
  refine ⟨s.image j ∪ hFC.toFinset.biUnion t, fun x hx => ?_⟩
  rcases hx with ⟨v, -, rfl⟩ | ⟨a, ha, -, c, -, rfl⟩
  · obtain ⟨v', hv', hv⟩ := mem_iUnion₂.mp (hs (mem_univ v))
    exact mem_iUnion₂.mpr ⟨j v', Finset.mem_union_left _ (Finset.mem_image_of_mem j hv'),
      hOU v' v hv⟩
  · by_cases haF : a ∈ ⋃ v ∈ s, F v
    · obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (ht a ha ⟨c, mem_univ _, rfl⟩)
      refine mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ ?_, hx⟩
      exact Finset.mem_biUnion.mpr ⟨a, hFC.mem_toFinset.mpr ⟨haF, ha⟩, hi⟩
    · obtain ⟨v', hv', hv⟩ := mem_iUnion₂.mp (hs (mem_univ (pmap ψ b a c)))
      exact mem_iUnion₂.mpr ⟨j v', Finset.mem_union_left _ (Finset.mem_image_of_mem j hv'),
        hFU v' a ha (fun h => haF (mem_iUnion₂.mpr ⟨v', hv', h⟩)) c hv⟩

/-! ### Functions on the space -/

/-- A function which is continuous on the fibres and eventually agrees with its values on the
interval fibres is continuous. -/
theorem continuous_of_fibres {f : Pt C ψ → ℝ} (h1 : ∀ a, Continuous fun c => f (cpt C ψ a c))
    (h2 : ∀ b, Continuous fun v => f (ipt C ψ b v))
    (h3 : ∀ b, ∃ F : Set A, F.Finite ∧ ∀ a ∈ C b, a ∉ F → ∀ c,
      f (cpt C ψ a c) = f (ipt C ψ b (pmap ψ b a c))) : Continuous f := by
  refine continuous_def.mpr fun N hN => (isOpen_pt_iff C ψ).mpr
    ⟨fun a => hN.preimage (h1 a), fun b v hv => ?_⟩
  obtain ⟨F, hF, h⟩ := h3 b
  refine ⟨(fun v => f (ipt C ψ b v)) ⁻¹' N, hN.preimage (h2 b), hv, fun _ hw => hw, F, hF,
    fun a ha haF c hc => ?_⟩
  change f (cpt C ψ a c) ∈ N
  rw [h a ha haF c]
  exact hc

/-- The generators: cylinders in the Cantor fibres, and two functions for each interval. -/
abbrev Gen (B : Type) : Type := (A × List Bool) ⊕ (B × Bool)

variable (H : B → I → ℝ)

open Classical in
/-- The generating functions. -/
noncomputable def fn : Gen B → Pt C ψ → ℝ
  | .inl (a0, s), .inl p => if p.1 = a0 ∧ p.2 ∈ cyl s then 1 else 0
  | .inl _, .inr _ => 0
  | .inr (b0, false), .inl p => if p.1 ∈ C b0 then 1 else 0
  | .inr (b0, false), .inr q => if q.1 = b0 then 1 else 0
  | .inr (b0, true), .inl p => if p.1 ∈ C b0 then H b0 (pmap ψ b0 p.1 p.2) else 0
  | .inr (b0, true), .inr q => if q.1 = b0 then H b0 q.2 else 0

open Classical in
theorem fn_cyl_cpt (a0 : A) (s : List Bool) (a : A) (c : Cantor) :
    fn C ψ H (.inl (a0, s)) (cpt C ψ a c) = if a = a0 ∧ c ∈ cyl s then 1 else 0 := by
  unfold fn cpt
  rfl

theorem fn_cyl_ipt (a0 : A) (s : List Bool) (b : B) (v : I) :
    fn C ψ H (.inl (a0, s)) (ipt C ψ b v) = 0 := by
  unfold fn ipt
  rfl

open Classical in
theorem fn_one_cpt (b0 : B) (a : A) (c : Cantor) :
    fn C ψ H (.inr (b0, false)) (cpt C ψ a c) = if a ∈ C b0 then 1 else 0 := by
  unfold fn cpt
  rfl

open Classical in
theorem fn_one_ipt (b0 b : B) (v : I) :
    fn C ψ H (.inr (b0, false)) (ipt C ψ b v) = if b = b0 then 1 else 0 := by
  unfold fn ipt
  rfl

open Classical in
theorem fn_scale_cpt (b0 : B) (a : A) (c : Cantor) :
    fn C ψ H (.inr (b0, true)) (cpt C ψ a c) =
      if a ∈ C b0 then H b0 (pmap ψ b0 a c) else 0 := by
  unfold fn cpt
  rfl

open Classical in
theorem fn_scale_ipt (b0 b : B) (v : I) :
    fn C ψ H (.inr (b0, true)) (ipt C ψ b v) = if b = b0 then H b0 v else 0 := by
  unfold fn ipt
  rfl

theorem continuous_fn_cpt (hH : ∀ b, Continuous (H b)) (g : Gen B) (a : A) :
    Continuous fun c => fn C ψ H g (cpt C ψ a c) := by
  classical
  rcases g with ⟨a0, s⟩ | ⟨b0, _ | _⟩
  · simp only [fn_cyl_cpt]
    by_cases ha : a = a0
    · simp only [ha, true_and]
      refine continuous_if (fun c hc => ?_) continuousOn_const continuousOn_const
      have e : {c | c ∈ cyl s} = cyl s := rfl
      rw [e, (isClopen_cyl _).frontier_eq] at hc
      exact hc.elim
    · simp only [ha, false_and, ite_false]
      exact continuous_const
  · simp only [fn_one_cpt]
    exact continuous_const
  · simp only [fn_scale_cpt]
    split_ifs
    · exact (hH b0).comp (continuous_pmap ψ b0 a)
    · exact continuous_const

variable (hC : ∀ b b', b ≠ b' → (C b ∩ C b').Finite)
include hC

theorem continuous_fn (hH : ∀ b, Continuous (H b)) (g : Gen B) : Continuous (fn C ψ H g) := by
  classical
  refine continuous_of_fibres C ψ (continuous_fn_cpt C ψ H hH g) (fun b => ?_) fun b => ?_
  · rcases g with ⟨a0, s⟩ | ⟨b0, _ | _⟩
    · simp only [fn_cyl_ipt]
      exact continuous_const
    · simp only [fn_one_ipt]
      exact continuous_const
    · simp only [fn_scale_ipt]
      split_ifs
      · exact hH b0
      · exact continuous_const
  · rcases g with ⟨a0, s⟩ | ⟨b0, j⟩
    · refine ⟨{a0}, finite_singleton _, fun a _ ha c => ?_⟩
      rw [fn_cyl_cpt, fn_cyl_ipt, ite_eq_right fun h => ha h.1]
    by_cases hb : b = b0
    · subst hb
      refine ⟨∅, finite_empty, fun a ha _ c => ?_⟩
      cases j
      · rw [fn_one_cpt, fn_one_ipt, ite_eq_left ha, ite_eq_left rfl]
      · rw [fn_scale_cpt, fn_scale_ipt, ite_eq_left ha, ite_eq_left rfl]
    · refine ⟨C b ∩ C b0, hC b b0 hb, fun a ha haF c => ?_⟩
      have ha0 : a ∉ C b0 := fun h => haF ⟨ha, h⟩
      cases j
      · rw [fn_one_cpt, fn_one_ipt, ite_eq_right ha0, ite_eq_right hb]
      · rw [fn_scale_cpt, fn_scale_ipt, ite_eq_right ha0, ite_eq_right hb]

omit hC

theorem exists_fn_ne_zero (x : Pt C ψ) : ∃ g, fn C ψ H g x ≠ 0 := by
  classical
  rcases x with ⟨a, c⟩ | ⟨b, v⟩
  · refine ⟨.inl (a, []), ?_⟩
    change fn C ψ H _ (cpt C ψ a c) ≠ 0
    rw [fn_cyl_cpt, ite_eq_left ⟨rfl, fun i hi => absurd hi (Nat.not_lt_zero i)⟩]
    exact one_ne_zero
  · refine ⟨.inr (b, false), ?_⟩
    change fn C ψ H _ (ipt C ψ b v) ≠ 0
    rw [fn_one_ipt, ite_eq_left rfl]
    exact one_ne_zero

theorem eq_of_fn_eq (hH : ∀ b, Injective (H b)) {x y : Pt C ψ}
    (h : ∀ g, fn C ψ H g x = fn C ψ H g y) : x = y := by
  classical
  have hnil : ∀ c : Cantor, c ∈ cyl [] := fun c i hi => absurd hi (Nat.not_lt_zero i)
  have mixed : ∀ (a : A) (c : Cantor) (b : B) (v : I),
      (∀ g, fn C ψ H g (cpt C ψ a c) = fn C ψ H g (ipt C ψ b v)) → False := by
    intro a c b v h
    have := h (.inl (a, []))
    rw [fn_cyl_cpt, fn_cyl_ipt, ite_eq_left ⟨rfl, hnil c⟩] at this
    exact one_ne_zero this
  rcases x with ⟨a, c⟩ | ⟨b, v⟩ <;> rcases y with ⟨a', c'⟩ | ⟨b', v'⟩
  · change cpt C ψ a c = cpt C ψ a' c'
    change ∀ g, fn C ψ H g (cpt C ψ a c) = fn C ψ H g (cpt C ψ a' c') at h
    have key : ∀ s, c ∈ cyl s → a' = a ∧ c' ∈ cyl s := by
      intro s hs
      have := h (.inl (a, s))
      rw [fn_cyl_cpt, fn_cyl_cpt, ite_eq_left ⟨rfl, hs⟩] at this
      by_contra hn
      rw [ite_eq_right hn] at this
      exact one_ne_zero this
    refine (cpt_inj C ψ).mpr ⟨(key [] (hnil c)).1.symm, funext fun n => ?_⟩
    have := (key _ (mem_cyl_word c (n + 1))).2 n (by simp [word])
    rw [pt_word (Nat.lt_succ_self n)] at this
    exact this.symm
  · exact (mixed a c b' v' h).elim
  · exact (mixed a' c' b v fun g => (h g).symm).elim
  · change ipt C ψ b v = ipt C ψ b' v'
    change ∀ g, fn C ψ H g (ipt C ψ b v) = fn C ψ H g (ipt C ψ b' v') at h
    have h1 := h (.inr (b, false))
    rw [fn_one_ipt, fn_one_ipt, ite_eq_left rfl] at h1
    have hb : b' = b := by
      by_contra hn
      rw [ite_eq_right hn] at h1
      exact one_ne_zero h1
    subst hb
    have h2 := h (.inr (b', true))
    rw [fn_scale_ipt, fn_scale_ipt, ite_eq_left rfl, ite_eq_left rfl] at h2
    rw [hH b' h2]

theorem exists_compact_support (g : Gen B) :
    ∃ Q : Set (Pt C ψ), IsCompact Q ∧ ∀ x ∉ Q, fn C ψ H g x = 0 := by
  classical
  rcases g with ⟨a0, s⟩ | ⟨b0, j⟩
  · refine ⟨cpt C ψ a0 '' univ, isCompact_univ.image (continuous_cpt C ψ a0), fun x hx => ?_⟩
    rcases x with ⟨a, c⟩ | ⟨b, v⟩
    · change fn C ψ H _ (cpt C ψ a c) = 0
      refine (fn_cyl_cpt C ψ H a0 s a c).trans (ite_eq_right fun h => hx ?_)
      exact ⟨c, mem_univ _, by rw [← h.1]; rfl⟩
    · exact fn_cyl_ipt C ψ H a0 s b v
  · refine ⟨box C ψ b0 univ ∅, isCompact_box C ψ b0, fun x hx => ?_⟩
    rcases x with ⟨a, c⟩ | ⟨b, v⟩
    · have ha : a ∉ C b0 := fun ha =>
        hx ((cpt_mem_box C ψ (c := c)).mpr ⟨ha, notMem_empty _, mem_univ _⟩)
      change fn C ψ H _ (cpt C ψ a c) = 0
      cases j
      · rw [fn_one_cpt, ite_eq_right ha]
      · rw [fn_scale_cpt, ite_eq_right ha]
    · have hb : b ≠ b0 := fun hb => hx ((ipt_mem_box C ψ (v := v)).mpr ⟨hb, mem_univ _⟩)
      change fn C ψ H _ (ipt C ψ b v) = 0
      cases j
      · rw [fn_one_ipt, ite_eq_right hb]
      · rw [fn_scale_ipt, ite_eq_right hb]

include hC in
theorem t2Space_pt (hH : ∀ b, Continuous (H b)) (hHi : ∀ b, Injective (H b)) :
    T2Space (Pt C ψ) :=
  T2Space.of_injective_continuous (f := fun x g => fn C ψ H g x)
    (fun _ _ h => eq_of_fn_eq C ψ H hHi fun g => congrFun h g)
    (continuous_pi fun g => continuous_fn C ψ H hC hH g)

theorem weaklyLocallyCompactSpace_pt : WeaklyLocallyCompactSpace (Pt C ψ) := by
  refine ⟨fun x => ?_⟩
  rcases x with ⟨a, c⟩ | ⟨b, v⟩
  · refine ⟨cpt C ψ a '' univ, isCompact_univ.image (continuous_cpt C ψ a), ?_⟩
    exact (isOpen_image_cpt C ψ a isOpen_univ).mem_nhds ⟨c, mem_univ _, rfl⟩
  · refine ⟨box C ψ b univ ∅, isCompact_box C ψ b, ?_⟩
    exact (isOpen_box C ψ b isOpen_univ finite_empty).mem_nhds
      ((ipt_mem_box C ψ (v := v)).mpr ⟨rfl, mem_univ _⟩)

/-! ### The two closed pieces -/

/-- The points of the piece of colour `i`. -/
def OnSide (i : Bool) : Pt C ψ → Prop
  | .inl p => col p.1.1 = i
  | .inr _ => True

/-- The closed piece of colour `i` of the compactification. -/
def side (i : Bool) : Set (OnePoint (Pt C ψ)) :=
  ((↑) '' {x : Pt C ψ | ¬ OnSide C ψ i x})ᶜ

theorem coe_mem_side {i : Bool} {x : Pt C ψ} :
    (x : OnePoint (Pt C ψ)) ∈ side C ψ i ↔ OnSide C ψ i x := by
  unfold side
  rw [mem_compl_iff, OnePoint.coe_injective.mem_set_image]
  exact not_not

theorem isClosed_side (i : Bool) : IsClosed (side C ψ i) := by
  refine (OnePoint.isOpen_image_coe.mpr ?_).isClosed_compl
  refine isOpen_iff_forall_mem_open.mpr fun x hx => ?_
  rcases x with ⟨a, c⟩ | ⟨b, v⟩
  · refine ⟨cpt C ψ a '' univ, ?_, isOpen_image_cpt C ψ a isOpen_univ, c, mem_univ _, rfl⟩
    rintro _ ⟨c', -, rfl⟩
    exact hx
  · exact (hx trivial).elim

theorem side_union : side C ψ true ∪ side C ψ false = univ := by
  refine eq_univ_of_forall fun x => ?_
  induction x using OnePoint.rec with
  | infty =>
    refine Or.inl ?_
    rintro ⟨y, -, h⟩
    exact OnePoint.coe_ne_infty y h
  | coe x =>
    rw [mem_union, coe_mem_side, coe_mem_side]
    rcases x with ⟨a, c⟩ | ⟨b, v⟩
    · change col a.1 = true ∨ col a.1 = false
      cases col a.1 <;> simp
    · exact Or.inl trivial

/-! ### The Asplund space of a piece -/

section Asplund

variable (i : Bool) (S : ∀ b, Scale i (ψ b))

/-- The changes of scale. -/
abbrev hs : B → I → ℝ := fun b => (S b).h

theorem scale_nonneg (b : B) (v : I) : 0 ≤ (S b).h v := by
  have := (S b).strict.monotone (show (0 : I) ≤ v from v.property.1)
  rwa [(S b).zero] at this

theorem scale_le (b : B) (v : I) : (S b).h v ≤ (S b).h 1 :=
  (S b).strict.monotone v.property.2

theorem scale_one_pos (b : B) : 0 < (S b).h 1 := lt_of_lt_of_le (by norm_num) (S b).one

theorem lo_le_hi (t : ℕ × ℕ) : lo t ≤ hi t := by
  refine monotone_projIcc _ ?_
  split_ifs
  · exact div_le_div_of_nonneg_right (by linarith) (by positivity)
  · exact le_rfl

theorem pmap_pt_of_ne (b : B) (a : A) {u : List Bool} (h : u ≠ ψ b a.1) :
    pmap ψ b a (pt u) = pmap ψ b a (pt (u ++ [true])) := by
  classical
  unfold pmap
  simp only [mem_cyl_true_iff_of_ne h]

theorem pmap_pt_self (b : B) (a : A) : pmap ψ b a (pt (ψ b a.1)) = lo a.1 := by
  classical
  exact ite_eq_right (notMem_cyl_append_true _)

theorem pmap_pt_true (b : B) (a : A) : pmap ψ b a (pt (ψ b a.1 ++ [true])) = hi a.1 := by
  classical
  exact ite_eq_left (mem_cyl_append_true _)

include S in
theorem abs_weighted_diff (b : B) (a : A) (ha : col a.1 = i) (u : List Bool) :
    |2 ^ u.length * ((S b).h (pmap ψ b a (pt u)) - (S b).h (pmap ψ b a (pt (u ++ [true]))))|
      ≤ 1 := by
  by_cases h : u = ψ b a.1
  · subst h
    rw [pmap_pt_self, pmap_pt_true, abs_mul, abs_of_nonneg (by positivity), abs_sub_comm,
      abs_of_nonneg (sub_nonneg.mpr ((S b).strict.monotone (lo_le_hi a.1)))]
    exact (S b).short a.1 ha
  · rw [pmap_pt_of_ne ψ b a h, sub_self, mul_zero, abs_zero]
    exact zero_le_one

/-- The index set of the ambient `ℓ^∞` space. -/
abbrev Coord : Type := Pt C ψ ⊕ (A × List Bool)

open Classical in
/-- The vector of values and weighted differences of a generator. -/
noncomputable def gfun (g : Gen B) : Coord C ψ → ℝ
  | .inl x => if OnSide C ψ i x then fn C ψ (hs ψ i S) g x else 0
  | .inr (a, u) => if col a.1 = i then 2 ^ u.length *
      (fn C ψ (hs ψ i S) g (cpt C ψ a (pt u)) -
        fn C ψ (hs ψ i S) g (cpt C ψ a (pt (u ++ [true])))) else 0

open Classical in
theorem gfun_cpt (g : Gen B) (a : A) (c : Cantor) :
    gfun C ψ i S g (.inl (cpt C ψ a c)) =
      if col a.1 = i then fn C ψ (hs ψ i S) g (cpt C ψ a c) else 0 := by
  unfold gfun
  exact ite_congr rfl (fun _ => rfl) fun _ => rfl

theorem gfun_ipt (g : Gen B) (b : B) (v : I) :
    gfun C ψ i S g (.inl (ipt C ψ b v)) = fn C ψ (hs ψ i S) g (ipt C ψ b v) := by
  classical
  unfold gfun
  exact ite_eq_left (show OnSide C ψ i (ipt C ψ b v) from trivial)

open Classical in
theorem gfun_diff (g : Gen B) (a : A) (u : List Bool) :
    gfun C ψ i S g (.inr (a, u)) = if col a.1 = i then 2 ^ u.length *
      (fn C ψ (hs ψ i S) g (cpt C ψ a (pt u)) -
        fn C ψ (hs ψ i S) g (cpt C ψ a (pt (u ++ [true])))) else 0 := rfl

theorem fn_mem (g : Gen B) (x : Pt C ψ) : |fn C ψ (hs ψ i S) g x| ≤ 1 := by
  classical
  have key : ∀ b v, |(S b).h v| ≤ 1 := fun b v => by
    rw [abs_of_nonneg (scale_nonneg ψ i S b v)]
    exact (scale_le ψ i S b v).trans (S b).le_one
  rcases g with ⟨a0, s⟩ | ⟨b0, _ | _⟩ <;> rcases x with ⟨a, c⟩ | ⟨b, v⟩
  · change |fn C ψ (hs ψ i S) _ (cpt C ψ a c)| ≤ 1
    rw [fn_cyl_cpt]
    split_ifs <;> simp
  · change |fn C ψ (hs ψ i S) _ (ipt C ψ b v)| ≤ 1
    rw [fn_cyl_ipt, abs_zero]
    exact zero_le_one
  · change |fn C ψ (hs ψ i S) _ (cpt C ψ a c)| ≤ 1
    rw [fn_one_cpt]
    split_ifs <;> simp
  · change |fn C ψ (hs ψ i S) _ (ipt C ψ b v)| ≤ 1
    rw [fn_one_ipt]
    split_ifs <;> simp
  · change |fn C ψ (hs ψ i S) _ (cpt C ψ a c)| ≤ 1
    rw [fn_scale_cpt]
    split_ifs
    · exact key _ _
    · simp
  · change |fn C ψ (hs ψ i S) _ (ipt C ψ b v)| ≤ 1
    rw [fn_scale_ipt]
    split_ifs
    · exact key _ _
    · simp

theorem cyl_diff_eq_zero (a0 : A) {s u : List Bool} (h : s.length ≤ u.length) (a : A) :
    fn C ψ (hs ψ i S) (.inl (a0, s)) (cpt C ψ a (pt u)) -
      fn C ψ (hs ψ i S) (.inl (a0, s)) (cpt C ψ a (pt (u ++ [true]))) = 0 := by
  classical
  rw [fn_cyl_cpt, fn_cyl_cpt, sub_eq_zero]
  simp only [mem_cyl_iff_of_length_le h]

theorem gfun_bounded (g : Gen B) : ∃ M, ∀ γ, ‖gfun C ψ i S g γ‖ ≤ M := by
  classical
  have hx : ∀ x : Pt C ψ, ‖gfun C ψ i S g (.inl x)‖ ≤ 1 := by
    intro x
    unfold gfun
    dsimp only
    split_ifs
    · exact fn_mem C ψ i S g x
    · simp
  have hd : ∃ M : ℝ, ∀ a u, ‖gfun C ψ i S g (.inr (a, u))‖ ≤ M := by
    rcases g with ⟨a0, s⟩ | ⟨b0, j⟩
    · refine ⟨2 ^ s.length * 2, fun a u => ?_⟩
      rw [gfun_diff]
      split_ifs
      swap
      · rw [norm_zero]
        positivity
      rcases le_or_gt s.length u.length with h | h
      · rw [cyl_diff_eq_zero C ψ i S a0 h, mul_zero, norm_zero]
        positivity
      rw [norm_mul, Real.norm_of_nonneg (by positivity : (0 : ℝ) ≤ 2 ^ u.length)]
      refine mul_le_mul (pow_le_pow_right₀ one_le_two h.le) ?_ (norm_nonneg _) (by positivity)
      refine (norm_sub_le _ _).trans ?_
      have h1 := fn_mem C ψ i S (.inl (a0, s)) (cpt C ψ a (pt u))
      have h2 := fn_mem C ψ i S (.inl (a0, s)) (cpt C ψ a (pt (u ++ [true])))
      rw [← Real.norm_eq_abs] at h1 h2
      linarith
    · refine ⟨1, fun a u => ?_⟩
      rw [gfun_diff]
      split_ifs with ha
      swap
      · simp
      cases j
      · rw [fn_one_cpt, fn_one_cpt, sub_self, mul_zero, norm_zero]
        exact zero_le_one
      · rw [fn_scale_cpt, fn_scale_cpt]
        split_ifs
        · exact abs_weighted_diff ψ i S b0 a ha u
        · simp
  obtain ⟨M, hM⟩ := hd
  refine ⟨max 1 M, fun γ => ?_⟩
  rcases γ with x | ⟨a, u⟩
  · exact (hx x).trans (le_max_left _ _)
  · exact (hM a u).trans (le_max_right _ _)

/-- The generators as elements of `ℓ^∞`. -/
noncomputable def gen (g : Gen B) : lp (fun _ : Coord C ψ => ℝ) ∞ :=
  ⟨gfun C ψ i S g, by
    obtain ⟨M, hM⟩ := gfun_bounded C ψ i S g
    exact memℓp_infty ⟨M, by
      rintro _ ⟨γ, rfl⟩
      exact hM γ⟩⟩

theorem ev_gen (g : Gen B) (γ : Coord C ψ) :
    lp.evalCLM ℝ (fun _ : Coord C ψ => ℝ) ∞ γ (gen C ψ i S g) = gfun C ψ i S g γ := rfl

/-- The closed span of a set of generators. -/
noncomputable def spanOf (s : Set (Gen B)) : Submodule ℝ (lp (fun _ : Coord C ψ => ℝ) ∞) :=
  (Submodule.span ℝ (gen C ψ i S '' s)).topologicalClosure

theorem gen_mem_spanOf {s : Set (Gen B)} {g : Gen B} (hg : g ∈ s) :
    gen C ψ i S g ∈ spanOf C ψ i S s :=
  Submodule.le_topologicalClosure _ (Submodule.subset_span (mem_image_of_mem _ hg))

theorem isClosed_spanOf (s : Set (Gen B)) :
    IsClosed (spanOf C ψ i S s : Set (lp (fun _ : Coord C ψ => ℝ) ∞)) :=
  Submodule.isClosed_topologicalClosure _

/-- Closed linear properties of generators pass to their closed span. -/
theorem spanOf_induction {s : Set (Gen B)}
    (P : Submodule ℝ (lp (fun _ : Coord C ψ => ℝ) ∞))
    (hP : IsClosed (P : Set (lp (fun _ : Coord C ψ => ℝ) ∞)))
    (h : ∀ g ∈ s, gen C ψ i S g ∈ P) {f} (hf : f ∈ spanOf C ψ i S s) : f ∈ P := by
  refine Submodule.topologicalClosure_minimal _ (Submodule.span_le.mpr ?_) hP hf
  rintro _ ⟨g, hg, rfl⟩
  exact h g hg

/-- Evaluation at a coordinate. -/
noncomputable abbrev ev (γ : Coord C ψ) : lp (fun _ : Coord C ψ => ℝ) ∞ →L[ℝ] ℝ :=
  lp.evalCLM ℝ (fun _ : Coord C ψ => ℝ) ∞ γ

theorem abs_ev_le (γ : Coord C ψ) (f : lp (fun _ : Coord C ψ => ℝ) ∞) : |ev C ψ γ f| ≤ ‖f‖ :=
  lp.norm_apply_le_norm ENNReal.top_ne_zero f γ

/-- A linear equation between two functionals passes to the closed span. -/
theorem eq_of_mem_spanOf {s : Set (Gen B)} (L R : lp (fun _ : Coord C ψ => ℝ) ∞ →L[ℝ] ℝ)
    (h : ∀ g ∈ s, L (gen C ψ i S g) = R (gen C ψ i S g)) {f} (hf : f ∈ spanOf C ψ i S s) :
    L f = R f := by
  have : f ∈ LinearMap.ker (L - R).toLinearMap := by
    refine spanOf_induction C ψ i S _ (L - R).isClosed_ker (fun g hg => ?_) hf
    exact sub_eq_zero.mpr (h g hg)
  exact sub_eq_zero.mp this

/-- Uniform limits of continuous families of coordinates remain continuous. -/
theorem continuous_of_mem_spanOf {Y : Type*} [TopologicalSpace Y] {s : Set (Gen B)}
    (L : Y → lp (fun _ : Coord C ψ => ℝ) ∞ →L[ℝ] ℝ) (hL : ∀ y f, |L y f| ≤ ‖f‖)
    (h : ∀ g ∈ s, Continuous fun y => L y (gen C ψ i S g)) {f} (hf : f ∈ spanOf C ψ i S s) :
    Continuous fun y => L y f := by
  let P : Submodule ℝ (lp (fun _ : Coord C ψ => ℝ) ∞) :=
    { carrier := {f | Continuous fun y => L y f}
      add_mem' := fun {f f'} hf hf' => by
        simp only [mem_ofPred_eq, map_add]
        exact hf.add hf'
      zero_mem' := by
        simp only [mem_ofPred_eq, map_zero]
        exact continuous_const
      smul_mem' := fun r f hf => by
        simp only [mem_ofPred_eq, map_smul]
        exact hf.const_smul r }
  refine spanOf_induction C ψ i S P ?_ h hf
  refine isClosed_of_closure_subset fun f hf => ?_
  change Continuous fun y => L y f
  refine continuous_of_uniform_approx_of_continuous fun u hu => ?_
  obtain ⟨ε, hε, hu⟩ := Metric.mem_uniformity_dist.mp hu
  obtain ⟨f', hf', hd⟩ := Metric.mem_closure_iff.mp hf ε hε
  refine ⟨fun y => L y f', hf', fun y => hu ?_⟩
  rw [Real.dist_eq, ← map_sub]
  rw [dist_eq_norm] at hd
  exact lt_of_le_of_lt (hL y _) hd

/-- The Asplund space. -/
noncomputable abbrev V : Submodule ℝ (lp (fun _ : Coord C ψ => ℝ) ∞) := spanOf C ψ i S univ

open Classical in
/-- Evaluation at a point of the compactification, vanishing at infinity. -/
noncomputable def evK (x : OnePoint (Pt C ψ)) : lp (fun _ : Coord C ψ => ℝ) ∞ →L[ℝ] ℝ :=
  Option.elim x 0 fun y => ev C ψ (.inl y)

theorem evK_coe (y : Pt C ψ) : evK C ψ (y : OnePoint (Pt C ψ)) = ev C ψ (.inl y) := rfl

theorem evK_infty : evK C ψ OnePoint.infty = 0 := rfl

theorem abs_evK_le (x : OnePoint (Pt C ψ)) (f : lp (fun _ : Coord C ψ => ℝ) ∞) :
    |evK C ψ x f| ≤ ‖f‖ := by
  induction x using OnePoint.rec with
  | infty => simp [evK_infty]
  | coe y => exact abs_ev_le C ψ _ f

include hC in
theorem isRadonNikodym_side (hA : IsAsplundBanach (V C ψ i S))
    [T2Space (Pt C ψ)] [WeaklyLocallyCompactSpace (Pt C ψ)] :
    IsRadonNikodymCompact (side C ψ i) := by
  classical
  have : CompactSpace (side C ψ i) :=
    isCompact_iff_compactSpace.mp (isClosed_side C ψ i).isCompact
  refine ⟨this, inferInstance, ?_⟩
  let e : side C ψ i → (V C ψ i S →L[ℝ] ℝ) := fun x =>
    (evK C ψ x.val).comp (V C ψ i S).subtypeL
  refine ⟨V C ψ i S, inferInstance, inferInstance, e, hA, ?_⟩
  have hgen : ∀ (g : Gen B) (x : side C ψ i),
      evK C ψ x.val (gen C ψ i S g) = Option.elim x.val 0 (fn C ψ (hs ψ i S) g) := by
    rintro g ⟨x, hx⟩
    induction x using OnePoint.rec with
    | infty => rfl
    | coe y =>
      change (if OnSide C ψ i y then fn C ψ (hs ψ i S) g y else 0) = fn C ψ (hs ψ i S) g y
      exact ite_eq_left ((coe_mem_side C ψ).mp hx)
  have hext : ∀ g : Gen B, Continuous fun x : OnePoint (Pt C ψ) =>
      Option.elim x 0 (fn C ψ (hs ψ i S) g) := by
    intro g
    rw [OnePoint.continuous_iff]
    refine ⟨?_, continuous_fn C ψ _ hC (fun b => (S b).cont) g⟩
    obtain ⟨Q, hQ, h0⟩ := exists_compact_support C ψ (hs ψ i S) g
    change Tendsto (fn C ψ (hs ψ i S) g) (coclosedCompact (Pt C ψ)) (𝓝 0)
    refine tendsto_nhds_of_eventually_eq ?_
    rw [coclosedCompact_eq_cocompact]
    exact mem_of_superset hQ.compl_mem_cocompact h0
  have hcont : ∀ v : V C ψ i S, Continuous fun x => e x v := by
    intro v
    refine continuous_of_mem_spanOf C ψ i S (fun x : side C ψ i => evK C ψ x.val)
      (fun x f => abs_evK_le C ψ x.val f) (fun g _ => ?_) v.property
    simp only [hgen]
    exact (hext g).comp continuous_subtypeVal
  have hinj : Injective fun (x : side C ψ i) (v : V C ψ i S) => e x v := by
    intro x y h
    have h' : ∀ g, Option.elim x.val 0 (fn C ψ (hs ψ i S) g) =
        Option.elim y.val 0 (fn C ψ (hs ψ i S) g) := by
      intro g
      have := congrFun h ⟨gen C ψ i S g, gen_mem_spanOf C ψ i S (mem_univ g)⟩
      rw [← hgen g x, ← hgen g y]
      exact this
    refine Subtype.ext ?_
    revert h'
    generalize x.val = x
    generalize y.val = y
    intro h'
    induction x using OnePoint.rec with
    | infty =>
      induction y using OnePoint.rec with
      | infty => rfl
      | coe y =>
        obtain ⟨g, hg⟩ := exists_fn_ne_zero C ψ (hs ψ i S) y
        exact (hg (h' g).symm).elim
    | coe x =>
      induction y using OnePoint.rec with
      | infty =>
        obtain ⟨g, hg⟩ := exists_fn_ne_zero C ψ (hs ψ i S) x
        exact (hg (h' g)).elim
      | coe y =>
        rw [eq_of_fn_eq C ψ (hs ψ i S) (fun b => (S b).strict.injective) h']
  let coeV : (V C ψ i S →L[ℝ] ℝ) → V C ψ i S → ℝ := fun φ v => φ v
  have htop : weakStarTop (V C ψ i S) = TopologicalSpace.induced coeV inferInstance := by
    unfold weakStarTop
    simp only [Pi.topologicalSpace, induced_iInf, induced_compose]
    rfl
  let := weakStarTop (V C ψ i S)
  have hind : IsInducing coeV := ⟨htop⟩
  have hemb : IsEmbedding (coeV ∘ e) :=
    ((continuous_pi hcont).isClosedEmbedding hinj).isEmbedding
  exact IsEmbedding.of_comp (hind.continuous_iff.mpr hemb.continuous) hind.continuous hemb

/-! #### Separable subspaces -/

theorem exists_countable_gens {x : lp (fun _ : Coord C ψ => ℝ) ∞} (hx : x ∈ V C ψ i S) :
    ∃ s : Set (Gen B), s.Countable ∧ x ∈ spanOf C ψ i S s := by
  have hx' : x ∈ closure (Submodule.span ℝ (range (gen C ψ i S)) :
      Set (lp (fun _ : Coord C ψ => ℝ) ∞)) := by
    rw [← image_univ]
    exact hx
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.mp hx'
  choose c hc using fun n => Finsupp.mem_span_range_iff_exists_finsupp.mp (hu n)
  refine ⟨⋃ n, ((c n).support : Set (Gen B)),
    countable_iUnion fun n => (c n).support.countable_toSet, ?_⟩
  refine (isClosed_spanOf C ψ i S _).mem_of_tendsto hlim (Eventually.of_forall fun n => ?_)
  rw [← hc n]
  exact Submodule.sum_mem _ fun g hg => Submodule.smul_mem _ _
    (gen_mem_spanOf C ψ i S (mem_iUnion.mpr ⟨n, hg⟩))

section Countable

variable (A' : Set A) (B' : Set B) (r : B' → ℕ)

/-- The generators belonging to the fibres in `A'` and the intervals in `B'`. -/
def gensOf : Set (Gen B) := {g | Sum.elim (fun p => p.1 ∈ A') (fun q => q.1 ∈ B') g}

/-- `b` is the first interval of `B'` containing the fibre `a`. -/
def IsOwner (a : A) (b : B') : Prop := a ∈ C b ∧ ∀ b' : B', a ∈ C b' → r b ≤ r b'

open Classical in
/-- The part of a function on the fibre `a` which is explained by the interval owning it. -/
noncomputable def proj (a : A) (c : Cantor) : lp (fun _ : Coord C ψ => ℝ) ∞ →L[ℝ] ℝ :=
  if h : col a.1 = i ∧ ∃ b, IsOwner C B' r a b then
    ev C ψ (.inl (ipt C ψ h.2.choose 0)) +
      ((S h.2.choose).h (pmap ψ h.2.choose a c) / (S h.2.choose).h 1) •
        (ev C ψ (.inl (ipt C ψ h.2.choose 1)) - ev C ψ (.inl (ipt C ψ h.2.choose 0)))
  else 0

/-- The countably many coordinates. -/
noncomputable def coord : (A' × Option (List Bool)) ⊕ (B' × Bool) →
    lp (fun _ : Coord C ψ => ℝ) ∞ →L[ℝ] ℝ
  | .inl (a, none) => ev C ψ (.inl (cpt C ψ a (pt []))) - proj C ψ i S B' r a (pt [])
  | .inl (a, some u) => ev C ψ (.inr (a.val, u)) - (2 : ℝ) ^ u.length •
      (proj C ψ i S B' r a (pt u) - proj C ψ i S B' r a (pt (u ++ [true])))
  | .inr (b, j) => ev C ψ (.inl (ipt C ψ b (if j then 1 else 0)))

theorem ratio_mem (b : B) (v : I) : (S b).h v / (S b).h 1 ∈ Icc (0 : ℝ) 1 :=
  ⟨div_nonneg (scale_nonneg ψ i S b v) (scale_one_pos ψ i S b).le,
    (div_le_one (scale_one_pos ψ i S b)).mpr (scale_le ψ i S b v)⟩

theorem abs_convex_le {x y t M : ℝ} (hx : |x| ≤ M) (hy : |y| ≤ M) (ht : t ∈ Icc (0 : ℝ) 1) :
    |x + t * (y - x)| ≤ M := by
  obtain ⟨t0, t1⟩ := ht
  rw [abs_le] at hx hy ⊢
  constructor <;> nlinarith [mul_le_mul_of_nonneg_left hx.1 (sub_nonneg.mpr t1),
    mul_le_mul_of_nonneg_left hx.2 (sub_nonneg.mpr t1),
    mul_le_mul_of_nonneg_left hy.1 t0, mul_le_mul_of_nonneg_left hy.2 t0]

theorem abs_proj_le (a : A) (c : Cantor) (f : lp (fun _ : Coord C ψ => ℝ) ∞) (M : ℝ)
    (hM : 0 ≤ M) (h : ∀ b : B', ∀ v : I, v = 0 ∨ v = 1 → |ev C ψ (.inl (ipt C ψ b v)) f| ≤ M) :
    |proj C ψ i S B' r a c f| ≤ M := by
  unfold proj
  split_ifs with ho
  · exact abs_convex_le (h _ 0 (Or.inl rfl)) (h _ 1 (Or.inr rfl)) (ratio_mem ψ i S _ _)
  · simpa using hM

theorem abs_proj_diff_le (a : A) (u : List Bool) (f : lp (fun _ : Coord C ψ => ℝ) ∞) (M : ℝ)
    (hM : 0 ≤ M) (h : ∀ b : B', ∀ v : I, v = 0 ∨ v = 1 → |ev C ψ (.inl (ipt C ψ b v)) f| ≤ M) :
    |2 ^ u.length * (proj C ψ i S B' r a (pt u) f - proj C ψ i S B' r a (pt (u ++ [true])) f)|
      ≤ 4 * M := by
  unfold proj
  split_ifs with ho
  swap
  · simpa using hM
  set b := ho.2.choose
  have h0 := h b 0 (Or.inl rfl)
  have h1 := h b 1 (Or.inr rfl)
  simp only [add_apply, smul_apply, sub_apply, smul_eq_mul]
  set x := ev C ψ (.inl (ipt C ψ b 0)) f
  set y := ev C ψ (.inl (ipt C ψ b 1)) f
  have hw := abs_weighted_diff ψ i S b a ho.1 u
  have hpos := scale_one_pos ψ i S b
  have e : (2 : ℝ) ^ u.length *
      (x + (S b).h (pmap ψ b a (pt u)) / (S b).h 1 * (y - x) -
        (x + (S b).h (pmap ψ b a (pt (u ++ [true]))) / (S b).h 1 * (y - x))) =
      (2 ^ u.length * ((S b).h (pmap ψ b a (pt u)) - (S b).h (pmap ψ b a (pt (u ++ [true])))))
        * ((y - x) / (S b).h 1) := by
    ring
  rw [e, abs_mul]
  have hq : |(y - x) / (S b).h 1| ≤ 4 * M := by
    rw [abs_div, abs_of_pos hpos, div_le_iff₀ hpos]
    have h2 : |y - x| ≤ 2 * M := (abs_sub _ _).trans (by linarith)
    have h3 := mul_le_mul_of_nonneg_left (S b).one (show 0 ≤ 4 * M by linarith)
    linarith
  calc _ ≤ 1 * (4 * M) := mul_le_mul hw hq (abs_nonneg _) zero_le_one
    _ = 4 * M := one_mul _

theorem abs_coord_le (n) (f : lp (fun _ : Coord C ψ => ℝ) ∞) :
    |coord C ψ i S A' B' r n f| ≤ 5 * ‖f‖ := by
  have h0 := norm_nonneg f
  have h : ∀ b : B', ∀ v : I, v = 0 ∨ v = 1 → |ev C ψ (.inl (ipt C ψ b v)) f| ≤ ‖f‖ :=
    fun _ _ _ => abs_ev_le C ψ _ f
  rcases n with ⟨a, _ | u⟩ | ⟨b, j⟩
  · change |ev C ψ _ f - proj C ψ i S B' r a (pt []) f| ≤ _
    refine (abs_sub _ _).trans ?_
    have h1 := abs_ev_le C ψ (.inl (cpt C ψ a (pt []))) f
    have h2 := abs_proj_le C ψ i S B' r a (pt []) f _ h0 h
    linarith
  · change |ev C ψ _ f - 2 ^ u.length *
      (proj C ψ i S B' r a (pt u) f - proj C ψ i S B' r a (pt (u ++ [true])) f)| ≤ _
    refine (abs_sub _ _).trans ?_
    have h1 := abs_ev_le C ψ (.inr (a.val, u)) f
    have h2 := abs_proj_diff_le C ψ i S B' r a u f _ h0 h
    linarith
  · have := abs_ev_le C ψ (.inl (ipt C ψ b (if j then 1 else 0))) f
    change |ev C ψ _ f| ≤ _
    linarith

/-- The functions whose coordinates vanish at infinity form a closed subspace. -/
def vanishing : Submodule ℝ (lp (fun _ : Coord C ψ => ℝ) ∞) where
  carrier := {f | Tendsto (fun n => coord C ψ i S A' B' r n f) cofinite (𝓝 0)}
  add_mem' {f f'} hf hf' := by
    simp only [mem_ofPred_eq, map_add]
    simpa using hf.add hf'
  zero_mem' := by
    simp only [mem_ofPred_eq, map_zero]
    exact tendsto_const_nhds
  smul_mem' c f hf := by
    simp only [mem_ofPred_eq, map_smul]
    simpa using hf.const_smul c

theorem isClosed_vanishing : IsClosed (vanishing C ψ i S A' B' r :
    Set (lp (fun _ : Coord C ψ => ℝ) ∞)) := by
  refine isClosed_of_closure_subset fun f hf => ?_
  change Tendsto (fun n => coord C ψ i S A' B' r n f) cofinite (𝓝 0)
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨f', hf', hd⟩ := Metric.mem_closure_iff.mp hf (ε / 10) (by positivity)
  refine (Metric.tendsto_nhds.mp hf' (ε / 2) (by positivity)).mono fun n hn => ?_
  have h1 := abs_coord_le C ψ i S A' B' r n (f - f')
  rw [map_sub] at h1
  rw [dist_eq_norm] at hd
  rw [Real.dist_eq, sub_zero] at hn ⊢
  have h2 := abs_sub_abs_le_abs_sub (coord C ψ i S A' B' r n f) (coord C ψ i S A' B' r n f')
  linarith

include hC in
theorem gen_mem_vanishing (hr : Injective r) (g : Gen B)
    (hg : ∀ b0 j, g = .inr (b0, j) → b0 ∈ B') :
    gen C ψ i S g ∈ vanishing C ψ i S A' B' r := by
  classical
  change Tendsto (fun n => coord C ψ i S A' B' r n (gen C ψ i S g)) cofinite (𝓝 0)
  refine tendsto_nhds_of_eventually_eq ?_
  rw [eventually_cofinite]
  rcases g with ⟨a0, s⟩ | ⟨b0, j⟩
  · have hip : ∀ b v, ev C ψ (.inl (ipt C ψ b v)) (gen C ψ i S (.inl (a0, s))) = 0 := by
      intro b v
      rw [ev_gen]
      rw [gfun_ipt, fn_cyl_ipt]
    have hp : ∀ a c, proj C ψ i S B' r a c (gen C ψ i S (.inl (a0, s))) = 0 := by
      intro a c
      refine le_antisymm ?_ ?_ |> fun h => h
      · exact (le_abs_self _).trans
          (abs_proj_le C ψ i S B' r a c _ 0 le_rfl fun b v _ => by rw [hip, abs_zero])
      · exact neg_nonpos.mp ((neg_le_abs _).trans
          (abs_proj_le C ψ i S B' r a c _ 0 le_rfl fun b v _ => by rw [hip, abs_zero]))
    have hfin : ((fun p : A' × Option (List Bool) =>
        (Sum.inl p : (A' × Option (List Bool)) ⊕ (B' × Bool))) ''
        ((Subtype.val ⁻¹' {a0}) ×ˢ insert none (some '' {u | u.length < s.length}))).Finite := by
      refine (((finite_singleton a0).preimage Subtype.val_injective.injOn).prod ?_).image _
      exact ((List.finite_length_lt Bool s.length).image _).insert _
    refine hfin.subset fun n hn => ?_
    rcases n with ⟨a, _ | u⟩ | ⟨b, j⟩
    · refine ⟨(a, none), ⟨?_, mem_insert _ _⟩, rfl⟩
      by_contra ha
      apply hn
      change ev C ψ _ _ - proj C ψ i S B' r a (pt []) _ = 0
      rw [hp, sub_zero]
      rw [ev_gen]
      rw [gfun_cpt, fn_cyl_cpt, ite_eq_right fun h : a.val = a0 ∧ _ => ha h.1, ite_self]
    · have key : a.val = a0 ∧ u.length < s.length := by
        by_contra h
        apply hn
        change ev C ψ _ _ - 2 ^ u.length *
          (proj C ψ i S B' r a (pt u) _ - proj C ψ i S B' r a (pt (u ++ [true])) _) = 0
        rw [hp, hp, sub_self, mul_zero, sub_zero]
        rw [ev_gen]
        rw [gfun_diff]
        split_ifs
        swap
        · rfl
        rcases le_or_gt s.length u.length with hl | hl
        · rw [cyl_diff_eq_zero C ψ i S a0 hl, mul_zero]
        · have ha : a.val ≠ a0 := fun ha => h ⟨ha, hl⟩
          rw [fn_cyl_cpt, fn_cyl_cpt, ite_eq_right fun h : a.val = a0 ∧ _ => ha h.1,
            ite_eq_right fun h : a.val = a0 ∧ _ => ha h.1, sub_self, mul_zero]
      exact ⟨(a, some u), ⟨key.1, mem_insert_of_mem _ (mem_image_of_mem _ key.2)⟩, rfl⟩
    · exact (hn (hip _ _)).elim
  · have hb0 : b0 ∈ B' := hg b0 j rfl
    let b1 : B' := ⟨b0, hb0⟩
    let F : Set A' := Subtype.val ⁻¹' ⋃ b' ∈ {b' : B' | r b' < r b1}, C b0 ∩ C b'
    have hF : F.Finite := by
      refine Finite.preimage Subtype.val_injective.injOn ?_
      refine ((finite_Iio (r b1)).preimage hr.injOn).biUnion fun b' hb' => hC _ _ fun h => ?_
      have : b' = b1 := Subtype.ext h.symm
      rw [this] at hb'
      exact lt_irrefl (r b1) hb'
    have hip : ∀ b v, b ≠ b0 → ev C ψ (.inl (ipt C ψ b v)) (gen C ψ i S (.inr (b0, j))) = 0 := by
      intro b v hb
      rw [ev_gen]
      rw [gfun_ipt]
      cases j
      · rw [fn_one_ipt, ite_eq_right hb]
      · rw [fn_scale_ipt, ite_eq_right hb]
    have hpzero : ∀ (a : A) c, (∀ b : B', IsOwner C B' r a b → b.val ≠ b0) →
        proj C ψ i S B' r a c (gen C ψ i S (.inr (b0, j))) = 0 := by
      intro a c h
      unfold proj
      split_ifs with ho
      swap
      · rfl
      have hb := h _ ho.2.choose_spec
      simp only [add_apply, smul_apply, sub_apply, hip _ _ hb, sub_self, smul_zero,
        add_zero]
    have hmatch : ∀ a : A', a ∉ F → col a.val.1 = i → ∀ c,
        fn C ψ (hs ψ i S) (.inr (b0, j)) (cpt C ψ a c) =
          proj C ψ i S B' r a c (gen C ψ i S (.inr (b0, j))) := by
      intro a haF hcol c
      by_cases ha : a.val ∈ C b0
      swap
      · rw [hpzero a c fun b hb h => ha (h ▸ hb.1)]
        cases j
        · rw [fn_one_cpt, ite_eq_right ha]
        · rw [fn_scale_cpt, ite_eq_right ha]
      have hown : IsOwner C B' r a b1 := by
        refine ⟨ha, fun b' hb' => not_lt.mp fun hlt => haF ?_⟩
        exact mem_iUnion₂.mpr ⟨b', hlt, ha, hb'⟩
      have ho : col a.val.1 = i ∧ ∃ b, IsOwner C B' r a b := ⟨hcol, b1, hown⟩
      have hch : ho.2.choose = b1 :=
        hr (le_antisymm (ho.2.choose_spec.2 b1 ha) (hown.2 _ ho.2.choose_spec.1))
      unfold proj
      rw [dite_eq_left ho]
      generalize ho.2.choose = b at hch ⊢
      subst hch
      simp only [add_apply, smul_apply, sub_apply, smul_eq_mul, ev_gen]
      change _ = gfun C ψ i S (.inr (b0, j)) (.inl (ipt C ψ b0 0)) +
        (S b0).h (pmap ψ b0 a c) / (S b0).h 1 *
          (gfun C ψ i S (.inr (b0, j)) (.inl (ipt C ψ b0 1)) -
            gfun C ψ i S (.inr (b0, j)) (.inl (ipt C ψ b0 0)))
      rw [gfun_ipt, gfun_ipt]
      cases j
      · rw [fn_one_cpt, fn_one_ipt, fn_one_ipt, ite_eq_left ha, ite_eq_left rfl,
          sub_self, mul_zero, add_zero]
      · rw [fn_scale_cpt, fn_scale_ipt, fn_scale_ipt, ite_eq_left ha, ite_eq_left rfl,
          ite_eq_left rfl, show hs ψ i S b0 0 = 0 from (S b0).zero, zero_add, sub_zero,
          div_mul_cancel₀ _ (scale_one_pos ψ i S b0).ne']
    have hfin : ((⋃ a ∈ F, {Sum.inl (a, none), Sum.inl (a, some (ψ b0 a.val.1))}) ∪
        range fun k : Bool => (Sum.inr (b1, k) : (A' × Option (List Bool)) ⊕ (B' × Bool))).Finite :=
      (hF.biUnion fun a _ => (finite_singleton _).insert _).union (finite_range _)
    refine hfin.subset fun n hn => ?_
    rcases n with ⟨a, o⟩ | ⟨b, k⟩
    swap
    · refine Or.inr ⟨k, ?_⟩
      have : b.val = b0 := by
        by_contra h
        exact hn (hip _ _ h)
      have : b = b1 := Subtype.ext this
      rw [this]
    refine Or.inl ?_
    by_cases haF : a ∈ F
    · refine mem_iUnion₂.mpr ⟨a, haF, ?_⟩
      rcases o with _ | u
      · exact Or.inl rfl
      by_cases hu : u = ψ b0 a.val.1
      · exact Or.inr (by rw [hu]; rfl)
      refine (hn ?_).elim
      have hpz : ∀ c, proj C ψ i S B' r a c (gen C ψ i S (.inr (b0, j))) = 0 := by
        intro c
        refine hpzero a c fun b hb h => ?_
        obtain ⟨b', hlt, -, hb'⟩ := mem_iUnion₂.mp haF
        have : b = b1 := Subtype.ext h
        rw [this] at hb
        exact absurd (hb.2 b' hb') (not_le.mpr hlt)
      change ev C ψ _ _ - 2 ^ u.length *
        (proj C ψ i S B' r a (pt u) _ - proj C ψ i S B' r a (pt (u ++ [true])) _) = 0
      rw [hpz, hpz, sub_self, mul_zero, sub_zero]
      rw [ev_gen]
      rw [gfun_diff]
      split_ifs
      swap
      · rfl
      cases j
      · rw [fn_one_cpt, fn_one_cpt, sub_self, mul_zero]
      · rw [fn_scale_cpt, fn_scale_cpt, pmap_pt_of_ne ψ b0 a.val hu, sub_self, mul_zero]
    · refine (hn ?_).elim
      rcases o with _ | u
      · change ev C ψ _ _ - proj C ψ i S B' r a (pt []) _ = 0
        rw [sub_eq_zero]
        rw [ev_gen, gfun_cpt]
        split_ifs with hcol
        · exact hmatch a haF hcol _
        · unfold proj
          rw [dite_eq_right fun h => hcol h.1]
          rfl
      · change ev C ψ _ _ - 2 ^ u.length *
          (proj C ψ i S B' r a (pt u) _ - proj C ψ i S B' r a (pt (u ++ [true])) _) = 0
        rw [sub_eq_zero]
        rw [ev_gen, gfun_diff]
        split_ifs with hcol
        · rw [hmatch a haF hcol, hmatch a haF hcol]
        · unfold proj
          rw [dite_eq_right fun h => hcol h.1, dite_eq_right fun h => hcol h.1]
          simp

/-- The coordinates control the norm on the closed span of the corresponding generators. -/
theorem norm_le_of_coord_le (hCA : ∀ b ∈ B', C b ⊆ A')
    {f : lp (fun _ : Coord C ψ => ℝ) ∞} (hf : f ∈ spanOf C ψ i S (gensOf A' B'))
    {M : ℝ} (hM : ∀ n, |coord C ψ i S A' B' r n f| ≤ M) (hM0 : 0 ≤ M) : ‖f‖ ≤ 5 * M := by
  classical
  refine lp.norm_le_of_forall_le (by positivity) fun γ => ?_
  change |ev C ψ γ f| ≤ 5 * M
  have hin : ∀ b : B', ∀ v : I, v = 0 ∨ v = 1 → |ev C ψ (.inl (ipt C ψ b v)) f| ≤ M := by
    intro b v hv
    rcases hv with rfl | rfl
    · exact hM (.inr (b, false))
    · exact hM (.inr (b, true))
  -- the coordinates which vanish identically
  have hzero : ∀ γ : Coord C ψ, (∀ g ∈ gensOf A' B', gfun C ψ i S g γ = 0) →
      |ev C ψ γ f| ≤ 5 * M := by
    intro γ h
    have : ev C ψ γ f = 0 :=
      eq_of_mem_spanOf C ψ i S (ev C ψ γ) 0 (fun g hg => h g hg) hf
    rw [this, abs_zero]
    positivity
  have hout : ∀ a : A, a ∉ A' ∨ col a.1 ≠ i → ∀ g ∈ gensOf A' B', ∀ c,
      col a.1 = i → fn C ψ (hs ψ i S) g (cpt C ψ a c) = 0 := by
    intro a ha g hg c hcol
    have haA : a ∉ A' := ha.resolve_right (not_not.mpr hcol)
    rcases g with ⟨a0, s⟩ | ⟨b0, j⟩
    · have : a ≠ a0 := fun h => haA (h ▸ hg)
      rw [fn_cyl_cpt, ite_eq_right fun h => this h.1]
    · have : a ∉ C b0 := fun h => haA (hCA b0 hg h)
      cases j
      · rw [fn_one_cpt, ite_eq_right this]
      · rw [fn_scale_cpt, ite_eq_right this]
  rcases γ with x | ⟨a, u⟩
  · rcases x with ⟨a, c⟩ | ⟨b, v⟩
    · change |ev C ψ (.inl (cpt C ψ a c)) f| ≤ 5 * M
      by_cases ha : a ∉ A' ∨ col a.1 ≠ i
      · refine hzero _ fun g hg => ?_
        rw [gfun_cpt]
        split_ifs with hcol
        · exact hout a ha g hg c hcol
        · rfl
      rw [not_or, not_not, not_not] at ha
      obtain ⟨haA, hcol⟩ := ha
      let a' : A' := ⟨a, haA⟩
      let res : Cantor → ℝ := fun c =>
        ev C ψ (.inl (cpt C ψ a c)) f - proj C ψ i S B' r a c f
      have hrc : Continuous res := by
        refine Continuous.sub ?_ ?_
        · refine continuous_of_mem_spanOf C ψ i S (fun c => ev C ψ (.inl (cpt C ψ a c)))
            (fun c f => abs_ev_le C ψ _ f) (fun g _ => ?_) hf
          change Continuous fun c => gfun C ψ i S g (.inl (cpt C ψ a c))
          simp only [gfun_cpt, ite_eq_left hcol]
          exact continuous_fn_cpt C ψ _ (fun b => (S b).cont) g a
        · unfold proj
          split_ifs with ho
          swap
          · exact continuous_const
          simp only [add_apply, smul_apply, sub_apply, smul_eq_mul]
          refine continuous_const.add (Continuous.mul ?_ continuous_const)
          exact ((S _).cont.comp (continuous_pmap ψ _ a)).div_const _
      have hstep : ∀ u : List Bool,
          2 ^ u.length * |res (pt u) - res (pt (u ++ [true]))| ≤ M := by
        intro u
        have h4 : ev C ψ (.inr (a, u)) f = 2 ^ u.length *
            (ev C ψ (.inl (cpt C ψ a (pt u))) f -
              ev C ψ (.inl (cpt C ψ a (pt (u ++ [true])))) f) := by
          refine eq_of_mem_spanOf C ψ i S (ev C ψ (.inr (a, u)))
            ((2 : ℝ) ^ u.length • (ev C ψ (.inl (cpt C ψ a (pt u))) -
              ev C ψ (.inl (cpt C ψ a (pt (u ++ [true])))))) (fun g _ => ?_) hf
          change gfun C ψ i S g (.inr (a, u)) = 2 ^ u.length *
            (gfun C ψ i S g (.inl (cpt C ψ a (pt u))) -
              gfun C ψ i S g (.inl (cpt C ψ a (pt (u ++ [true])))))
          rw [gfun_diff, gfun_cpt, gfun_cpt, ite_eq_left hcol, ite_eq_left hcol,
            ite_eq_left hcol]
        have := hM (.inl (a', some u))
        change |ev C ψ (.inr (a, u)) f - 2 ^ u.length *
          (proj C ψ i S B' r a (pt u) f -
            proj C ψ i S B' r a (pt (u ++ [true])) f)| ≤ M at this
        rw [h4, ← mul_sub] at this
        rw [← abs_of_nonneg (show (0 : ℝ) ≤ 2 ^ u.length by positivity), ← abs_mul]
        convert this using 3
        simp only [res]
        ring
      have hpt : ∀ u : List Bool, |res (pt u)| ≤ M + 2 * M * (1 - (1 / 2) ^ u.length) := by
        intro u
        induction u using List.reverseRecOn with
        | nil =>
          simp only [List.length_nil, pow_zero, sub_self, mul_zero, add_zero]
          exact hM (.inl (a', none))
        | append_singleton u x ih =>
          have hp : (1 / 2 : ℝ) ^ (u.length + 1) = (1 / 2) ^ u.length / 2 := by
            rw [pow_succ]
            ring
          have hq : 0 ≤ M * (1 / 2 : ℝ) ^ u.length := by positivity
          simp only [List.length_append, List.length_singleton, hp]
          cases x
          · rw [pt_append_false]
            linarith
          · have h1 := hstep u
            have h2 : |res (pt u) - res (pt (u ++ [true]))| ≤ M * (1 / 2) ^ u.length := by
              rw [one_div, inv_pow, ← div_eq_mul_inv, le_div_iff₀ (by positivity), mul_comm]
              exact h1
            have h3 := abs_sub_abs_le_abs_sub (res (pt (u ++ [true]))) (res (pt u))
            rw [abs_sub_comm (res (pt (u ++ [true])))] at h3
            linarith
      have hall : ∀ c, |res c| ≤ 3 * M := by
        intro c
        refine dense_range_pt.induction_on (p := fun c => |res c| ≤ 3 * M) c
          (isClosed_le hrc.abs continuous_const) fun u => ?_
        have : 0 ≤ M * (1 / 2 : ℝ) ^ u.length := by positivity
        linarith [hpt u]
      have h1 := hall c
      have h2 := abs_proj_le C ψ i S B' r a c f M hM0 hin
      have h3 := abs_add_le (res c) (proj C ψ i S B' r a c f)
      simp only [res, sub_add_cancel] at h3 h1
      linarith
    · change |ev C ψ (.inl (ipt C ψ b v)) f| ≤ 5 * M
      by_cases hb : b ∈ B'
      swap
      · refine hzero _ fun g hg => ?_
        rw [gfun_ipt]
        rcases g with ⟨a0, s⟩ | ⟨b0, j⟩
        · rw [fn_cyl_ipt]
        · have : b ≠ b0 := fun h => hb (h ▸ hg)
          cases j
          · rw [fn_one_ipt, ite_eq_right this]
          · rw [fn_scale_ipt, ite_eq_right this]
      have h1 : ev C ψ (.inl (ipt C ψ b v)) f =
          ev C ψ (.inl (ipt C ψ b 0)) f + (S b).h v / (S b).h 1 *
            (ev C ψ (.inl (ipt C ψ b 1)) f - ev C ψ (.inl (ipt C ψ b 0)) f) := by
        refine eq_of_mem_spanOf C ψ i S (ev C ψ (.inl (ipt C ψ b v)))
          (ev C ψ (.inl (ipt C ψ b 0)) + ((S b).h v / (S b).h 1) •
            (ev C ψ (.inl (ipt C ψ b 1)) - ev C ψ (.inl (ipt C ψ b 0)))) (fun g _ => ?_) hf
        change gfun C ψ i S g (.inl (ipt C ψ b v)) =
          gfun C ψ i S g (.inl (ipt C ψ b 0)) + (S b).h v / (S b).h 1 *
            (gfun C ψ i S g (.inl (ipt C ψ b 1)) - gfun C ψ i S g (.inl (ipt C ψ b 0)))
        rw [gfun_ipt, gfun_ipt, gfun_ipt]
        rcases g with ⟨a0, s⟩ | ⟨b0, _ | _⟩
        · simp only [fn_cyl_ipt, sub_self, mul_zero, add_zero]
        · simp only [fn_one_ipt, sub_self, mul_zero, add_zero]
        · simp only [fn_scale_ipt]
          split_ifs with h
          · subst h
            change (S b).h v = (S b).h 0 + (S b).h v / (S b).h 1 * ((S b).h 1 - (S b).h 0)
            rw [(S b).zero, zero_add, sub_zero,
              div_mul_cancel₀ _ (scale_one_pos ψ i S b).ne']
          · simp
      rw [h1]
      have := abs_convex_le (hin ⟨b, hb⟩ 0 (Or.inl rfl)) (hin ⟨b, hb⟩ 1 (Or.inr rfl))
        (ratio_mem ψ i S b v)
      linarith
  · by_cases ha : a ∉ A' ∨ col a.1 ≠ i
    · refine hzero _ fun g hg => ?_
      rw [gfun_diff]
      split_ifs with hcol
      · rw [hout a ha g hg _ hcol, hout a ha g hg _ hcol, sub_self, mul_zero]
      · rfl
    rw [not_or, not_not, not_not] at ha
    have h1 := hM (.inl (⟨a, ha.1⟩, some u))
    have h2 := abs_proj_diff_le C ψ i S B' r a u f M hM0 hin
    change |ev C ψ (.inr (a, u)) f - 2 ^ u.length *
      (proj C ψ i S B' r a (pt u) f -
        proj C ψ i S B' r a (pt (u ++ [true])) f)| ≤ M at h1
    have h3 := abs_sub_abs_le_abs_sub (ev C ψ (.inr (a, u)) f) (2 ^ u.length *
      (proj C ψ i S B' r a (pt u) f - proj C ψ i S B' r a (pt (u ++ [true])) f))
    linarith

end Countable

include hC in
theorem isAsplund_V (hCc : ∀ b, (C b).Countable) : IsAsplundBanach (V C ψ i S) := by
  classical
  refine ⟨(isClosed_spanOf C ψ i S univ).completeSpace_coe, fun W _ hW => ?_⟩
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense W
  choose G hGc hGm using fun d : W => exists_countable_gens C ψ i S d.val.property
  let G0 : Set (Gen B) := ⋃ d ∈ D, G d
  have hG0 : G0.Countable := hDc.biUnion fun d _ => hGc d
  let B' : Set B := Prod.fst '' (Sum.inr ⁻¹' G0)
  have hB' : B'.Countable := (hG0.preimage Sum.inr_injective).image _
  let A' : Set A := Prod.fst '' (Sum.inl ⁻¹' G0) ∪ ⋃ b ∈ B', C b
  have hA' : A'.Countable :=
    ((hG0.preimage Sum.inl_injective).image _).union (hB'.biUnion fun b _ => hCc b)
  let Gs : Set (Gen B) := gensOf A' B'
  have hsub : G0 ⊆ Gs := by
    rintro (⟨a, s⟩ | ⟨b, j⟩) hg
    · exact Or.inl ⟨(a, s), hg, rfl⟩
    · exact ⟨(b, j), hg, rfl⟩
  let E := spanOf C ψ i S Gs
  let inc : W →L[ℝ] lp (fun _ : Coord C ψ => ℝ) ∞ := (V C ψ i S).subtypeL.comp W.subtypeL
  have hWE : ∀ w : W, inc w ∈ E := by
    have hclosed : IsClosed {w : W | inc w ∈ E} :=
      (isClosed_spanOf C ψ i S Gs).preimage inc.continuous
    have hD : D ⊆ {w : W | inc w ∈ E} := by
      intro d hd
      refine Submodule.topologicalClosure_mono (Submodule.span_mono (image_mono ?_)) (hGm d)
      exact fun g hg => hsub (mem_iUnion₂.mpr ⟨d, hd, hg⟩)
    intro w
    exact hclosed.closure_subset_iff.mpr hD (hDd w)
  have : Countable A' := hA'.to_subtype
  have : Countable B' := hB'.to_subtype
  obtain ⟨r, hr⟩ := exists_injective_nat B'
  have hE : SeparableSpace (StrongDual ℝ E) := by
    refine separableSpace_dual_of_coords
      (fun n => (coord C ψ i S A' B' r n).toLinearMap.comp E.subtype) (C := 5) (D := 5)
      (by norm_num) (fun n f => abs_coord_le C ψ i S A' B' r n f.val) (fun f => ?_)
      (fun f M hM hM0 => ?_)
    · change f.val ∈ vanishing C ψ i S A' B' r
      refine spanOf_induction C ψ i S _ (isClosed_vanishing C ψ i S A' B' r) (fun g hg => ?_)
        f.property
      refine gen_mem_vanishing C ψ hC i S A' B' r hr g fun b0 j h => ?_
      subst h
      exact hg
    exact norm_le_of_coord_le C ψ i S A' B' r (fun b hb a ha =>
      Or.inr (mem_iUnion₂.mpr ⟨b, hb, ha⟩)) f.property hM hM0
  have := hE
  refine separableSpace_dual_of_boundedBelow (inc.codRestrict E hWE) (C := 1) fun w => ?_
  rw [one_mul]
  exact le_rfl

end Asplund

end Space

/-! ### The compactum is not Radon--Nikodym -/

theorem exists_small_cylinder {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (hE : IsAsplundBanach E) (φ : Cantor → (E →L[ℝ] ℝ)) (hφ : ∀ v, Continuous fun c => φ c v)
    {ε : ℝ} (hε : 0 < ε) : ∃ u, ‖φ (pt u) - φ (pt (u ++ [true]))‖ ≤ ε := by
  by_contra! h
  have hv : ∀ u, ∃ v : E, ‖v‖ < 1 ∧ ε < ‖(φ (pt u) - φ (pt (u ++ [true]))) v‖ :=
    fun u => ContinuousLinearMap.exists_lt_apply_of_lt_opNorm _ (h u)
  choose v hv1 hv2 using hv
  let W := (Submodule.span ℝ (range v)).topologicalClosure
  have hW : SeparableSpace W :=
    ((countable_range v).isSeparable.span.closure).separableSpace
  have := hE.2 W (Submodule.isClosed_topologicalClosure _) hW
  let χ : Cantor → (W →L[ℝ] ℝ) := fun c => (φ c).comp W.subtypeL
  let D := denseSeq (W →L[ℝ] ℝ)
  let F : ℕ → Set Cantor := fun n => {c | ‖χ c - D n‖ ≤ ε / 4}
  have hF : ∀ n, IsClosed (F n) := by
    intro n
    have : F n = ⋂ w : W, {c | ‖χ c w - D n w‖ ≤ ε / 4 * ‖w‖} := by
      ext c
      simp only [F, mem_ofPred_eq, mem_iInter]
      exact ContinuousLinearMap.opNorm_le_iff (by positivity)
    rw [this]
    exact isClosed_iInter fun w =>
      isClosed_le ((hφ w.val).sub continuous_const).norm continuous_const
  have hcov : ⋃ n, F n = univ := by
    refine eq_univ_of_forall fun c => ?_
    obtain ⟨n, hn⟩ := (denseRange_denseSeq (W →L[ℝ] ℝ)).exists_dist_lt (χ c)
      (show 0 < ε / 4 by positivity)
    rw [dist_eq_norm] at hn
    exact mem_iUnion.mpr ⟨n, hn.le⟩
  obtain ⟨n, c0, hc0⟩ := nonempty_interior_of_iUnion_of_closed hF hcov
  obtain ⟨J, u, hu, hsub⟩ := isOpen_pi_iff.mp isOpen_interior c0 hc0
  obtain ⟨m, hm⟩ : ∃ m, m = J.sup id + 1 := ⟨_, rfl⟩
  have hcyl : ∀ d ∈ cyl (word c0 m), d ∈ F n := by
    intro d hd
    refine interior_subset (hsub fun k hk => ?_)
    have hkm : k < m := by
      rw [hm]
      exact Nat.lt_succ_of_le (Finset.le_sup (f := id) hk)
    have := hd k (by rwa [show (word c0 m).length = m by simp [word]])
    rw [pt_word hkm] at this
    rw [this]
    exact (hu k hk).2
  have hword : (word c0 m).length = m := by simp [word]
  have h1 : pt (word c0 m) ∈ cyl (word c0 m) := fun _ _ => rfl
  have h2 : pt (word c0 m ++ [true]) ∈ cyl (word c0 m) :=
    (mem_cyl_iff_of_length_le le_rfl).mp h1
  have e1 : ‖χ (pt (word c0 m)) - D n‖ ≤ ε / 4 := hcyl _ h1
  have e2 : ‖χ (pt (word c0 m ++ [true])) - D n‖ ≤ ε / 4 := hcyl _ h2
  have e3 : ‖χ (pt (word c0 m)) - χ (pt (word c0 m ++ [true]))‖ ≤ ε / 2 := by
    have := norm_sub_le_norm_sub_add_norm_sub (χ (pt (word c0 m))) (D n)
      (χ (pt (word c0 m ++ [true])))
    rw [norm_sub_rev (D n)] at this
    linarith
  let w : W := ⟨v (word c0 m),
    Submodule.le_topologicalClosure _ (Submodule.subset_span (mem_range_self _))⟩
  have e4 := (χ (pt (word c0 m)) - χ (pt (word c0 m ++ [true]))).le_of_opNorm_le e3 w
  have e5 : ‖w‖ ≤ 1 := (hv1 (word c0 m)).le
  have e6 := hv2 (word c0 m)
  have e7 : ε / 2 * ‖w‖ ≤ ε / 2 * 1 := mul_le_mul_of_nonneg_left e5 (by positivity)
  change ‖(χ (pt (word c0 m)) - χ (pt (word c0 m ++ [true]))) w‖ ≤ _ at e4
  change ε < ‖(χ (pt (word c0 m)) - χ (pt (word c0 m ++ [true]))) w‖ at e6
  linarith

theorem not_isRadonNikodym {B : Type} (C : B → Set A) (ψ : B → ℕ × ℕ → List Bool)
    (hs : ∀ s : A → List Bool, ∃ b, ∀ t, {a | a ∈ C b ∧ a.1 = t ∧ s a = ψ b t}.Infinite) :
    ¬ IsRadonNikodymCompact (OnePoint (Pt C ψ)) := by
  rintro ⟨-, -, E, _, _, e, hE, hemb⟩
  have hcont : ∀ v : E, Continuous fun x => e x v := by
    intro v
    let := weakStarTop E
    have h1 : Continuous fun φ : E →L[ℝ] ℝ => φ v :=
      continuous_iInf_dom (i := v) continuous_induced_dom
    exact h1.comp hemb.continuous
  have hinj : Injective e := by
    let := weakStarTop E
    exact hemb.injective
  have hcpt : ∀ a : A, Continuous fun c => (cpt C ψ a c : OnePoint (Pt C ψ)) := fun a =>
    OnePoint.continuous_coe.comp (continuous_cpt C ψ a)
  have hsmall : ∀ a : A, ∃ u, ‖e (cpt C ψ a (pt u) : OnePoint (Pt C ψ)) -
      e (cpt C ψ a (pt (u ++ [true])) : OnePoint (Pt C ψ))‖ ≤ (1 / 16) ^ a.1.1 := fun a =>
    exists_small_cylinder hE (fun c => e (cpt C ψ a c : OnePoint (Pt C ψ)))
      (fun v => (hcont v).comp (hcpt a)) (by positivity)
  choose s hsm using hsmall
  obtain ⟨b, hb⟩ := hs s
  let P : I → (E →L[ℝ] ℝ) := fun v => e (ipt C ψ b v : OnePoint (Pt C ψ))
  have hstep : ∀ t : ℕ × ℕ, ‖P (lo t) - P (hi t)‖ ≤ (1 / 16) ^ t.1 := by
    intro t
    set T : Set A := {a | a ∈ C b ∧ a.1 = t ∧ s a = ψ b t} with hT
    have : (cofinite ⊓ 𝓟 T).NeBot := (hb t).cofinite_inf_principal_neBot
    have hlim : ∀ (c : Cantor) (v : I), (∀ a ∈ T, pmap ψ b a c = v) →
        Tendsto (fun a => (cpt C ψ a c : OnePoint (Pt C ψ))) (cofinite ⊓ 𝓟 T)
          (𝓝 (ipt C ψ b v : OnePoint (Pt C ψ))) := by
      intro c v h
      refine (OnePoint.continuous_coe.tendsto _).comp (tendsto_nhds.mpr fun U hU hv => ?_)
      obtain ⟨O, -, hvO, -, F, hF, hFU⟩ := ((isOpen_pt_iff C ψ).mp hU).2 b v hv
      rw [mem_inf_principal]
      refine mem_of_superset hF.compl_mem_cofinite fun a haF haT => ?_
      refine hFU a haT.1 haF c ?_
      rwa [h a haT]
    have h1 := hlim (pt (ψ b t)) (lo t) fun a ha => by
      rw [← ha.2.1]
      exact pmap_pt_self ψ b a
    have h2 := hlim (pt (ψ b t ++ [true])) (hi t) fun a ha => by
      rw [← ha.2.1]
      exact pmap_pt_true ψ b a
    refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun v => ?_
    have h3 := (((hcont v).tendsto _).comp h1).sub (((hcont v).tendsto _).comp h2)
    refine le_of_tendsto h3.norm ?_
    rw [eventually_inf_principal]
    refine Eventually.of_forall fun a ha => ?_
    have h4 := hsm a
    rw [ha.2.2, ha.2.1] at h4
    exact (e (cpt C ψ a (pt (ψ b t)) : OnePoint (Pt C ψ)) -
      e (cpt C ψ a (pt (ψ b t ++ [true])) : OnePoint (Pt C ψ))).le_of_opNorm_le h4 v
  have hchain : ∀ n : ℕ, 1 ≤ n → dist (P 0) (P 1) ≤ (1 / 4) ^ n := by
    intro n hn
    let Q : ℕ → (E →L[ℝ] ℝ) := fun k => P (projIcc 0 1 zero_le_one ((k : ℝ) / 4 ^ n))
    have h0 : Q 0 = P 0 := by
      simp only [Q, Nat.cast_zero, zero_div, projIcc_left]
      rfl
    have h1 : Q (4 ^ n) = P 1 := by
      simp only [Q, Nat.cast_pow, Nat.cast_ofNat]
      rw [div_self (by positivity), projIcc_right]
      rfl
    rw [← h0, ← h1]
    refine (dist_le_range_sum_dist Q (4 ^ n)).trans ?_
    calc ∑ k ∈ Finset.range (4 ^ n), dist (Q k) (Q (k + 1))
        ≤ ∑ _k ∈ Finset.range (4 ^ n), (1 / 16 : ℝ) ^ n := by
          refine Finset.sum_le_sum fun k hk => ?_
          have hv : Valid (n, k) := ⟨hn, Finset.mem_range.mp hk⟩
          have := hstep (n, k)
          rw [lo, hi, ite_eq_left hv, ite_eq_left hv, ← dist_eq_norm] at this
          simpa only [Q, Nat.cast_add, Nat.cast_one] using this
      _ = (1 / 4) ^ n := by
          rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.cast_pow, ← mul_pow]
          norm_num
  have h01 : dist (P 0) (P 1) ≤ 0 := by
    refine ge_of_tendsto (tendsto_pow_atTop_nhds_zero_of_lt_one
      (r := (1 / 4 : ℝ)) (by norm_num) (by norm_num)) ?_
    filter_upwards [eventually_ge_atTop 1] with n hn
    exact hchain n hn
  have := hinj (dist_le_zero.mp h01)
  have := ((ipt_inj C ψ).mp (OnePoint.coe_injective this)).2
  exact zero_ne_one this

/-- There is a compact Hausdorff space covered by two closed Radon--Nikodym compact subspaces
which is not Radon--Nikodym compact. -/
theorem disproved : ¬ GodefroyUnionTwoRadonNikodymCompactaIsRadonNikodym := by
  intro h
  obtain ⟨B, C, ψ, hCc, hC, hs⟩ := exists_family
  let S : ∀ i b, Scale i (ψ b) := fun i b => Classical.choice (exists_scale i (ψ b))
  have : T2Space (Pt C ψ) := t2Space_pt C ψ (fun b => (S true b).h) hC
    (fun b => (S true b).cont) fun b => (S true b).strict.injective
  have : WeaklyLocallyCompactSpace (Pt C ψ) := weaklyLocallyCompactSpace_pt C ψ
  refine not_isRadonNikodym C ψ hs (h (OnePoint (Pt C ψ)) (side C ψ true) (side C ψ false)
    inferInstance inferInstance (isClosed_side C ψ true) (isClosed_side C ψ false)
    (side_union C ψ) ?_ ?_)
  · exact isRadonNikodym_side C ψ hC true (S true) (isAsplund_V C ψ hC true (S true) hCc)
  · exact isRadonNikodym_side C ψ hC false (S false) (isAsplund_V C ψ hC false (S false) hCc)

end TopologyByExample.OpenProblems.Resolved.TbeOp0608
