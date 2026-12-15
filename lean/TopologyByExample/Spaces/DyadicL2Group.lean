/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ErdosProperties
public import TopologyByExample.Theorems.ClopenLocalHomogeneity
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesUniformCDH

/-!
# The dyadic `ℓ²`-group

The dyadic `ℓ²`-group is the closed additive subgroup
`G = {x ∈ ℓ²(ℕ, ℝ) | ∀ n, x n ∈ 2⁻ⁿ ℤ}` of Hilbert sequence space.

* It is a separable complete metric abelian group, hence Polish. The finitely supported
  elements form a countable dense subset.
* Each coordinate takes values in a countable set, so `G` is totally disconnected; its
  isometric inclusion into Erdős space shows that it is even totally separated.
* An Erdős-type walk shows that no clopen neighbourhood of `0` lies inside the open unit
  ball, so `G` is not zero-dimensional, hence not linearly orderable and not strongly
  locally homogeneous.
* Clopen cylinders are uniformly separated from their complements, so translating a
  cylinder and fixing its complement gives uniformly continuous homeomorphisms; a
  back-and-forth construction shows that `G` is countable dense homogeneous.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman). Codex (OpenAI's AI model)
generalized and extracted the back-and-forth proof under his direction.
The totally separated and strong local homogeneity results were written by Codex
(OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Function
open scoped ENNReal lp

namespace DyadicL2Group

/-- The allowed values in the `n`-th coordinate: integer multiples of `2⁻ⁿ`. -/
def slice (n : ℕ) : Set ℝ :=
  {r : ℝ | ∃ k : ℤ, r = (k : ℝ) / (2 : ℝ) ^ n}

/-- Each coordinate slice is closed in `ℝ`. -/
theorem isClosed_slice (n : ℕ) : IsClosed (slice n) := by
  have hEq : slice n = (fun r : ℝ ↦ r * (2 : ℝ) ^ n) ⁻¹' range (Int.cast : ℤ → ℝ) := by
    ext r
    simp only [slice, mem_ofPred_eq, mem_preimage, mem_range]
    have hpow : ((2 : ℝ) ^ n) ≠ 0 := by positivity
    constructor
    · rintro ⟨k, rfl⟩
      exact ⟨k, by field_simp [hpow]⟩
    · rintro ⟨k, hk⟩
      exact ⟨k, by field_simp [hpow]; linarith⟩
  rw [hEq]
  have hInt : IsClosed (range (Int.cast : ℤ → ℝ)) := by
    rw [← isOpen_compl_iff]
    have hcompl : (range (Int.cast : ℤ → ℝ))ᶜ = ⋃ k : ℤ, Ioo (k : ℝ) ((k : ℝ) + 1) := by
      ext r
      simp only [mem_compl_iff, mem_range, mem_iUnion, mem_Ioo, not_exists]
      constructor
      · intro hr
        refine ⟨⌊r⌋, ?_, Int.lt_floor_add_one r⟩
        exact lt_of_le_of_ne (Int.floor_le r) (hr ⌊r⌋)
      · rintro ⟨k, hk1, hk2⟩ m rfl
        have h1 : k < m := by exact_mod_cast hk1
        have h2 : m < k + 1 := by exact_mod_cast hk2
        omega
    rw [hcompl]
    exact isOpen_iUnion fun _ ↦ isOpen_Ioo
  exact hInt.preimage (continuous_id.mul continuous_const)

/-- Each coordinate slice is countable. -/
theorem countable_slice (n : ℕ) : (slice n).Countable := by
  have hEq : slice n = range (fun k : ℤ ↦ (k : ℝ) / (2 : ℝ) ^ n) := by
    ext r; simp [slice, eq_comm]
  rw [hEq]
  exact countable_range _

/-- The dyadic `ℓ²`-group as an additive subgroup of `ℓ²(ℕ, ℝ)`. -/
def subgroup : AddSubgroup ℓ²(ℕ, ℝ) where
  carrier := {x : ℓ²(ℕ, ℝ) | ∀ n : ℕ, x n ∈ slice n}
  zero_mem' n := ⟨0, by simp⟩
  add_mem' {x y} hx hy n := by
    obtain ⟨a, ha⟩ := hx n
    obtain ⟨b, hb⟩ := hy n
    refine ⟨a + b, ?_⟩
    change x n + y n = ((a + b : ℤ) : ℝ) / (2 : ℝ) ^ n
    rw [ha, hb, Int.cast_add, add_div]
  neg_mem' {x} hx n := by
    obtain ⟨a, ha⟩ := hx n
    refine ⟨-a, ?_⟩
    change -x n = ((-a : ℤ) : ℝ) / (2 : ℝ) ^ n
    rw [ha, Int.cast_neg, neg_div]


end DyadicL2Group

/-- The dyadic `ℓ²`-group: square-summable real sequences with `x n ∈ 2⁻ⁿ ℤ`. -/
abbrev DyadicL2Group : Type := DyadicL2Group.subgroup

namespace DyadicL2Group


/-- The dyadic `ℓ²`-group is closed in `ℓ²(ℕ, ℝ)`. -/
theorem isClosed_carrier : IsClosed (subgroup : Set ℓ²(ℕ, ℝ)) := by
  have hEq : (subgroup : Set ℓ²(ℕ, ℝ)) =
      ⋂ n : ℕ, (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n) ⁻¹' slice n := by
    ext x
    simp only [mem_iInter, mem_preimage]
    rfl
  rw [hEq]
  exact isClosed_iInter fun n ↦
    (isClosed_slice n).preimage (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous

instance : MetricSpace DyadicL2Group := inferInstanceAs (MetricSpace (Subtype _))

instance : CompleteSpace DyadicL2Group := isClosed_carrier.isComplete.completeSpace_coe

instance : AddCommGroup DyadicL2Group := inferInstanceAs (AddCommGroup subgroup)

/-- Each coordinate projection is continuous. -/
theorem continuous_coord (n : ℕ) :
    Continuous (fun x : DyadicL2Group ↦ x.val n) :=
  (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous.comp continuous_subtypeVal

private theorem dist_add_right (x y v : DyadicL2Group) : dist (x + v) (y + v) = dist x y := by
  change dist (x.val + v.val) (y.val + v.val) = dist x.val y.val
  simp [dist_eq_norm]

private theorem dist_add_self (x v : DyadicL2Group) : dist (x + v) x = ‖v.val‖ := by
  change dist (x.val + v.val) x.val = ‖v.val‖
  simp [dist_eq_norm]

private theorem dist_sub_self (x v : DyadicL2Group) : dist (x - v) x = ‖v.val‖ := by
  change dist (x.val - v.val) x.val = ‖v.val‖
  simp

private theorem norm_sub_eq_dist (x y : DyadicL2Group) : ‖(x - y).val‖ = dist x y := by
  change ‖x.val - y.val‖ = dist x.val y.val
  rw [dist_eq_norm]

/-- Isometric inclusion of `DyadicL2Group` into `ErdosSpace`. -/
def toErdos (x : DyadicL2Group) : TopologyByExample.ErdosSpace :=
  ⟨x.val, fun n ↦ by
    obtain ⟨k, hk⟩ := x.property n
    exact ⟨(k : ℚ) / (2 : ℚ) ^ n, by simp [hk]⟩⟩

/-- The inclusion into Erdős space is an isometry. -/
theorem isometry_toErdos : Isometry toErdos := fun _ _ ↦ rfl

/-- The image of the inclusion into Erdős space is closed. -/
theorem isClosed_range_toErdos : IsClosed (range toErdos) := by
  have h1 : IsClosed (Subtype.val ⁻¹' (subgroup : Set ℓ²(ℕ, ℝ)) :
      Set TopologyByExample.ErdosSpace) :=
    isClosed_carrier.preimage TopologyByExample.ErdosSpace.isometry_inclusion.continuous
  have hEq : range toErdos = Subtype.val ⁻¹' (subgroup : Set ℓ²(ℕ, ℝ)) := by
    ext y
    simp only [mem_range, mem_preimage]
    constructor
    · rintro ⟨x, rfl⟩; exact x.property
    · intro hy; exact ⟨⟨y.val, hy⟩, Subtype.ext rfl⟩
  rwa [hEq]

/-- Points supported in the first `n` coordinates. -/
private def finiteStage (n : ℕ) : Set DyadicL2Group := {x | ∀ i, n ≤ i → x.val i = 0}

private theorem countable_finiteStage (n : ℕ) : (finiteStage n).Countable := by
  have hC : ∀ i : Fin n, Countable (slice i.val) :=
    fun i ↦ (countable_slice i.val).to_subtype
  let f : finiteStage n → ∀ i : Fin n, slice i.val :=
    fun x i ↦ ⟨x.val.val i.val, x.val.property i.val⟩
  have hf : Injective f := by
    intro x y h
    apply Subtype.ext; apply Subtype.ext; apply lp.ext; funext i
    by_cases hi : i < n
    · exact congrArg Subtype.val (congrFun h ⟨i, hi⟩)
    · exact (x.property i (Nat.le_of_not_gt hi)).trans (y.property i (Nat.le_of_not_gt hi)).symm
  have _ : Countable (finiteStage n) := hf.countable
  exact to_countable _

/-- Truncation of a point to its first `n` coordinates. -/
private def truncate (x : DyadicL2Group) (n : ℕ) : DyadicL2Group :=
  ⟨∑ i ∈ Finset.range n, lp.single 2 i (x.val i), fun j ↦ by
    simp only [lp.coeFn_sum, lp.coeFn_single, Finset.sum_apply, Finset.sum_pi_single,
      Finset.mem_range]
    split_ifs
    · exact x.property j
    · exact ⟨0, by simp⟩⟩

private theorem tendsto_truncate (x : DyadicL2Group) : Tendsto (truncate x) atTop (𝓝 x) :=
  tendsto_subtype_rng.mpr
    ((lp.hasSum_single (by norm_num : (2 : ℝ≥0∞) ≠ ⊤) x.val).tendsto_sum_nat)

instance : SeparableSpace DyadicL2Group := by
  refine ⟨⟨⋃ n, finiteStage n, countable_iUnion countable_finiteStage, fun x ↦ ?_⟩⟩
  refine mem_closure_of_tendsto (tendsto_truncate x) (.of_forall fun n ↦ mem_iUnion.mpr ⟨n, ?_⟩)
  intro i hi
  change (∑ j ∈ Finset.range n, lp.single 2 j (x.val j) : ℓ²(ℕ, ℝ)) i = 0
  simp only [lp.coeFn_sum, lp.coeFn_single, Finset.sum_apply, Finset.sum_pi_single,
    Finset.mem_range, Nat.not_lt.mpr hi, ite_false]

instance : TotallyDisconnectedSpace DyadicL2Group := by
  rw [totallyDisconnectedSpace_iff]
  intro s _ hs x hx y hy
  apply Subtype.ext; apply lp.ext; funext n
  exact (countable_slice n).isTotallyDisconnected _
    (by rintro _ ⟨z, _, rfl⟩; exact z.property n)
    (hs.image _ (continuous_coord n).continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

/-- Adding `m / 2^n` to the `n`-th coordinate. -/
private def addStep (x : DyadicL2Group) (n m : ℕ) : DyadicL2Group :=
  ⟨x.val + lp.single 2 n ((m : ℝ) / (2 : ℝ) ^ n), fun j ↦ by
    by_cases hj : j = n
    · subst hj
      obtain ⟨k, hk⟩ := x.property j
      refine ⟨k + (m : ℤ), ?_⟩
      simp only [lp.coeFn_add, Pi.add_apply, lp.single_apply, Pi.single_eq_same, hk,
        Int.cast_add, Int.cast_natCast, add_div]
    · simpa [lp.single_apply, hj] using x.property j⟩

/-- No clopen neighbourhood of `0` lies inside the open unit ball of `DyadicL2Group`. -/
private theorem not_clopen_in_unit_ball {U : Set DyadicL2Group} (hU : IsClopen U)
    (h0 : (0 : DyadicL2Group) ∈ U) (hb : ∀ x ∈ U, ‖x.val‖ < 1) : False := by
  classical
  have hex : ∀ (n : ℕ) (x : DyadicL2Group), x ∈ U → x.val n = 0 →
      ∃ m : ℕ, addStep x n m ∉ U := by
    intro n x _ hxn
    refine ⟨2 ^ n, fun hmem ↦ ?_⟩
    have hlt := hb _ hmem
    have h1 : (1 : ℝ) ≤ ‖(addStep x n (2 ^ n)).val‖ := by
      have hcoord : (addStep x n (2 ^ n)).val n = 1 := by
        simp [addStep, hxn]
      have h := lp.norm_apply_le_norm (p := 2) (by norm_num) (addStep x n (2 ^ n)).val n
      rwa [hcoord, norm_one] at h
    linarith
  let State (n : ℕ) := {x : U // ∀ k, n ≤ k → x.val.val k = 0}
  let pick (n : ℕ) (x : State n) : ℕ :=
    Nat.find (hex n x.val.val x.val.property (x.property n le_rfl))
  have hpick_pos : ∀ n (x : State n), 0 < pick n x := fun n x ↦ by
    refine Nat.pos_of_ne_zero fun h0' ↦ ?_
    have hspec := Nat.find_spec (hex n x.val.val x.val.property (x.property n le_rfl))
    have heq : addStep x.val.val n (pick n x) = x.val.val := by
      apply Subtype.ext; apply lp.ext; funext j
      simp [addStep, h0']
    exact hspec (by rw [show Nat.find _ = pick n x from rfl, heq]; exact x.val.property)
  let next (n : ℕ) (x : State n) : State (n + 1) :=
    ⟨⟨addStep x.val.val n (pick n x - 1), by
      have hlt : pick n x - 1 < pick n x := Nat.sub_lt (hpick_pos n x) zero_lt_one
      exact not_not.1 (Nat.find_min (hex n x.val.val x.val.property (x.property n le_rfl)) hlt)⟩,
      fun k hk ↦ by
        have hkn : k ≠ n := by omega
        change x.val.val.val k + Pi.single (M := fun _ : ℕ ↦ ℝ) n _ k = 0
        simp [hkn, x.property k (by omega)]⟩
  let u : (n : ℕ) → State n := Nat.rec ⟨⟨0, h0⟩, fun _ _ ↦ rfl⟩ next
  let q : ℕ → ℚ := fun n ↦ ((pick n (u n) - 1 : ℕ) : ℚ) / (2 : ℚ) ^ n
  have hu : ∀ n, toErdos (u n).val.val = TopologyByExample.ErdosSpace.initialSum q n := by
    intro n
    induction n with
    | zero => apply Subtype.ext; rfl
    | succ n ih =>
      apply Subtype.ext; apply lp.ext; funext j
      change (addStep (u n).val.val n (pick n (u n) - 1)).val j =
        (TopologyByExample.ErdosSpace.initialSum q (n + 1)).val j
      rw [TopologyByExample.ErdosSpace.partial_succ]
      have hij : (u n).val.val.val j = (TopologyByExample.ErdosSpace.initialSum q n).val j :=
        congrArg (fun z : TopologyByExample.ErdosSpace ↦ z.val j) ih
      simp only [addStep, lp.coeFn_add, Pi.add_apply, lp.single_apply, hij,
        TopologyByExample.ErdosSpace.single]
      by_cases hjn : j = n
      · subst hjn; simp [q]
      · simp [hjn]
  have hbd : ∀ n, ‖TopologyByExample.ErdosSpace.initialSum q n‖ ≤ 1 := fun n ↦ by
    rw [← hu n]
    have hnorm : ‖toErdos (u n).val.val‖ = ‖(u n).val.val.val‖ := by
      have h0e : toErdos 0 = 0 := Subtype.ext rfl
      have hd := isometry_toErdos.dist_eq (u n).val.val 0
      rw [h0e, dist_zero_right] at hd
      simpa [Subtype.dist_eq, dist_zero_right] using hd
    rw [hnorm]
    exact (hb _ (u n).val.property).le
  obtain ⟨xE, _, hlim⟩ := TopologyByExample.ErdosSpace.exists_limit_of_bounded_partial q 1 hbd
  have hxE_mem : xE ∈ range toErdos :=
    isClosed_range_toErdos.mem_of_tendsto hlim
      (.of_forall fun n ↦ ⟨(u n).val.val, hu n⟩)
  obtain ⟨x, rfl⟩ := hxE_mem
  have hlim_G : Tendsto (fun n ↦ (u n).val.val) atTop (𝓝 x) :=
    isometry_toErdos.isEmbedding.tendsto_nhds_iff.2 (by simpa [Function.comp_def, hu] using hlim)
  have hxU : x ∈ U := hU.isClosed.mem_of_tendsto hlim_G (.of_forall fun n ↦ (u n).val.property)
  let v : ℕ → DyadicL2Group := fun n ↦ addStep (u n).val.val n (pick n (u n))
  have hv_notU : ∀ n, v n ∉ U := fun n ↦
    Nat.find_spec (hex n (u n).val.val (u n).val.property ((u n).property n le_rfl))
  have hv_dist : ∀ n, dist (v n) (u (n + 1)).val.val = (1 / 2 : ℝ) ^ n := fun n ↦ by
    have hpos := hpick_pos n (u n)
    have hdiff : (v n).val - (u (n + 1)).val.val.val = lp.single 2 n (1 / (2 : ℝ) ^ n) := by
      apply lp.ext; funext j
      change (addStep (u n).val.val n (pick n (u n))).val j -
          (addStep (u n).val.val n (pick n (u n) - 1)).val j =
        (lp.single 2 n (1 / (2 : ℝ) ^ n) : ℓ²(ℕ, ℝ)) j
      by_cases hjn : j = n
      · subst j
        simp only [addStep, lp.coeFn_add, Pi.add_apply, lp.single_apply, Pi.single_eq_same]
        have hcast : ((pick n (u n) - 1 : ℕ) : ℝ) = (pick n (u n) : ℝ) - 1 := by
          rw [Nat.cast_sub (by omega : 1 ≤ pick n (u n)), Nat.cast_one]
        rw [hcast]
        ring
      · simp [addStep, hjn]
    change dist (v n).val (u (n + 1)).val.val.val = (1 / 2 : ℝ) ^ n
    rw [dist_eq_norm, hdiff, lp.norm_single (by norm_num),
      Real.norm_of_nonneg (by positivity), one_div_pow]
  have hv_lim : Tendsto v atTop (𝓝 x) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N₁, hN₁⟩ := Metric.tendsto_atTop.1 (hlim_G.comp (tendsto_add_atTop_nat 1))
      (ε / 2) (half_pos hε)
    have hpow : Tendsto (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n) atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
    obtain ⟨N₂, hN₂⟩ := Metric.tendsto_atTop.1 hpow (ε / 2) (half_pos hε)
    refine ⟨max N₁ N₂, fun n hn ↦ ?_⟩
    have h1 : dist (u (n + 1)).val.val x < ε / 2 := hN₁ n (le_trans (le_max_left _ _) hn)
    have h2 : (1 / 2 : ℝ) ^ n < ε / 2 := by
      have := hN₂ n (le_trans (le_max_right _ _) hn)
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
    calc dist (v n) x ≤ dist (v n) (u (n + 1)).val.val + dist (u (n + 1)).val.val x :=
          dist_triangle _ _ _
      _ = (1 / 2 : ℝ) ^ n + dist (u (n + 1)).val.val x := by rw [hv_dist n]
      _ < ε / 2 + ε / 2 := add_lt_add h2 h1
      _ = ε := add_halves ε
  have hxnotU : x ∈ Uᶜ := hU.isOpen.isClosed_compl.mem_of_tendsto hv_lim (.of_forall hv_notU)
  exact hxnotU hxU

/-- The dyadic `ℓ²`-group is not zero-dimensional. -/
theorem not_zeroDimensional : ¬ZeroDimensionalSpace DyadicL2Group := by
  intro _
  obtain ⟨U, hU, h0, hsub⟩ := exists_isClopen_mem_of_isOpen Metric.isOpen_ball
    (Metric.mem_ball_self (by norm_num : (0 : ℝ) < 1) : (0 : DyadicL2Group) ∈ Metric.ball 0 1)
  refine not_clopen_in_unit_ball hU h0 fun x hx ↦ ?_
  have hd : dist x 0 < 1 := hsub hx
  simpa [dist_eq_norm] using hd

/-- The dyadic `ℓ²`-group is not linearly orderable. -/
theorem not_linearlyOrderable :
    ¬∃ o : LinearOrder DyadicL2Group, @OrderTopology DyadicL2Group _ o.toPreorder := by
  intro h
  have _ : TopologyByExample.EmbeddableInRealLine DyadicL2Group :=
    TopologyByExample.PolishSpaces.secondCountable_linearlyOrderable_embeddableInRealLine h
  have _ : TopologyByExample.PunctiformSpace DyadicL2Group :=
    TopologyByExample.PolishSpaces.totallyDisconnected_punctiform
  exact not_zeroDimensional
    TopologyByExample.PolishSpaces.embeddableInRealLine_punctiform_zeroDimensional

/-! ### Countable dense homogeneity via uniformly continuous clopen translations -/

/-- Two points of `DyadicL2Group` differing at a coordinate `i ≤ M` are at distance `≥ 2⁻ᴹ`. -/
private theorem sep_of_coord_ne {x y : DyadicL2Group} {M i : ℕ} (hi : i ≤ M)
    (hne : x.val i ≠ y.val i) : (1 : ℝ) / (2 : ℝ) ^ M ≤ dist x y := by
  obtain ⟨a, ha⟩ := x.property i
  obtain ⟨b, hb⟩ := y.property i
  have hab : a ≠ b := fun h ↦ hne (by rw [ha, hb, h])
  have h1 : (1 : ℝ) ≤ |((a - b : ℤ) : ℝ)| := by
    have hne0 : (a - b : ℤ) ≠ 0 := sub_ne_zero.2 hab
    have hge : (1 : ℤ) ≤ |a - b| := Int.one_le_abs hne0
    exact_mod_cast hge
  have h2 : (1 : ℝ) / (2 : ℝ) ^ M ≤ 1 / (2 : ℝ) ^ i :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hi)
  have h3 : (1 : ℝ) / (2 : ℝ) ^ i ≤ |x.val i - y.val i| := by
    rw [ha, hb, ← sub_div, abs_div, abs_of_pos (by positivity : (0 : ℝ) < (2 : ℝ) ^ i)]
    have hcast : ((a : ℝ) - (b : ℝ)) = ((a - b : ℤ) : ℝ) := by simp
    rw [hcast]
    exact div_le_div_of_nonneg_right h1 (by positivity)
  have h4 : |x.val i - y.val i| ≤ dist x y := by
    rw [Subtype.dist_eq, dist_eq_norm]
    simpa [Real.norm_eq_abs] using lp.norm_apply_le_norm (p := 2) (by norm_num) (x.val - y.val) i
  exact h2.trans (h3.trans h4)

/-- Core local clopen-translation step: perturb `H` by a uniformly continuous cylinder translation
fixing `A` and moving `a` into `D`, with both `H'` and `H'.symm` staying within `ε` of `H` and
`H.symm` uniformly. -/
private theorem ucdh_step_extend (H : DyadicL2Group ≃ₜ DyadicL2Group)
    (hH : UniformContinuous H) (hHinv : UniformContinuous H.symm)
    (A : Finset DyadicL2Group) {D : Set DyadicL2Group} (hDd : Dense D)
    {a : DyadicL2Group} (haA : a ∉ A) {ε : ℝ} (hε : 0 < ε) :
    ∃ (H' : DyadicL2Group ≃ₜ DyadicL2Group) (b : DyadicL2Group),
      UniformContinuous H' ∧ UniformContinuous H'.symm ∧
      b ∈ D ∧ H' a = b ∧ (∀ x ∈ A, H' x = H x) ∧
      (∀ x, dist (H' x) (H x) < ε) ∧ (∀ y, dist (H'.symm y) (H.symm y) < ε) := by
  classical
  let x₀ : DyadicL2Group := H a
  let B : Finset DyadicL2Group := A.image H
  have hx₀B : x₀ ∉ B := by
    intro hmem
    obtain ⟨a', ha'A, ha'eq⟩ := Finset.mem_image.1 hmem
    exact haA (H.injective ha'eq ▸ ha'A)
  have hdiff : ∀ y ∈ B, ∃ i : ℕ, y.val i ≠ x₀.val i := fun y hy ↦ by
    by_contra hall
    push Not at hall
    have heq : y = x₀ := Subtype.ext (lp.ext (funext hall))
    exact hx₀B (heq ▸ hy)
  let M : ℕ := B.sup fun y ↦ if h : y ∈ B then (hdiff y h).choose else 0
  let U : Set DyadicL2Group := {z | ∀ i ≤ M, z.val i = x₀.val i}
  have hU_sep : ∀ z₁ z₂ : DyadicL2Group, dist z₁ z₂ < (1 : ℝ) / (2 : ℝ) ^ M →
      (z₁ ∈ U ↔ z₂ ∈ U) := by
    intro z₁ z₂ hd
    have hcoord : ∀ i ≤ M, z₁.val i = z₂.val i := fun i hi ↦ by
      by_contra hne
      exact not_le_of_gt hd (sep_of_coord_ne hi hne)
    constructor
    · intro h1 i hi; exact (hcoord i hi).symm.trans (h1 i hi)
    · intro h2 i hi; exact (hcoord i hi).trans (h2 i hi)
  obtain ⟨δ, hδpos, hδ⟩ := Metric.uniformContinuous_iff.1 hHinv ε hε
  let r : ℝ := min (min ε δ) ((1 : ℝ) / (2 : ℝ) ^ M)
  have hrpos : 0 < r := lt_min (lt_min hε hδpos) (by positivity)
  obtain ⟨b, hbBall, hbD⟩ :=
    hDd.inter_open_nonempty (Metric.ball x₀ r) Metric.isOpen_ball ⟨x₀, Metric.mem_ball_self hrpos⟩
  have hbd : dist b x₀ < r := Metric.mem_ball.1 hbBall
  have hbU : b ∈ U := (hU_sep b x₀ (hbd.trans_le (min_le_right _ _))).2 (fun _ _ ↦ rfl)
  let v : DyadicL2Group := b - x₀
  have hv0 : ∀ i ≤ M, v.val i = 0 := fun i hi ↦ by
    change b.val i - x₀.val i = 0
    rw [hbU i hi, sub_self]
  have hadd_mem : ∀ {z}, z ∈ U → z + v ∈ U := fun {z} hz i hi ↦ by
    change z.val i + v.val i = x₀.val i
    rw [hz i hi, hv0 i hi, add_zero]
  have hsub_mem : ∀ {z}, z ∈ U → z - v ∈ U := fun {z} hz i hi ↦ by
    change z.val i - v.val i = x₀.val i
    rw [hz i hi, hv0 i hi, sub_zero]
  let f : DyadicL2Group → DyadicL2Group := fun z ↦ if z ∈ U then z + v else z
  let g : DyadicL2Group → DyadicL2Group := fun z ↦ if z ∈ U then z - v else z
  have hleft : LeftInverse g f := fun z ↦ by
    by_cases hz : z ∈ U
    · simp [f, g, hz, hadd_mem hz]
    · simp [f, g, hz]
  have hright : RightInverse g f := fun z ↦ by
    by_cases hz : z ∈ U
    · simp [f, g, hz, hsub_mem hz]
    · simp [f, g, hz]
  have hf_uc : UniformContinuous f := by
    rw [Metric.uniformContinuous_iff]
    intro η hη
    refine ⟨min η ((1 : ℝ) / (2 : ℝ) ^ M), lt_min hη (by positivity), fun z₁ z₂ hd ↦ ?_⟩
    have hiff := hU_sep z₁ z₂ (hd.trans_le (min_le_right _ _))
    by_cases h1 : z₁ ∈ U
    · have h2 : z₂ ∈ U := hiff.1 h1
      simp only [f, h1, h2, ↓reduceIte, dist_add_right]
      exact hd.trans_le (min_le_left _ _)
    · have h2 : z₂ ∉ U := fun h ↦ h1 (hiff.2 h)
      simp only [f, h1, h2, ↓reduceIte]
      exact hd.trans_le (min_le_left _ _)
  have hg_uc : UniformContinuous g := by
    rw [Metric.uniformContinuous_iff]
    intro η hη
    refine ⟨min η ((1 : ℝ) / (2 : ℝ) ^ M), lt_min hη (by positivity), fun z₁ z₂ hd ↦ ?_⟩
    have hiff := hU_sep z₁ z₂ (hd.trans_le (min_le_right _ _))
    by_cases h1 : z₁ ∈ U
    · have h2 : z₂ ∈ U := hiff.1 h1
      simp only [g, h1, h2, ↓reduceIte, sub_eq_add_neg, dist_add_right]
      exact hd.trans_le (min_le_left _ _)
    · have h2 : z₂ ∉ U := fun h ↦ h1 (hiff.2 h)
      simp only [g, h1, h2, ↓reduceIte]
      exact hd.trans_le (min_le_left _ _)
  let h : DyadicL2Group ≃ₜ DyadicL2Group :=
    { toFun := f
      invFun := g
      left_inv := hleft
      right_inv := hright
      continuous_toFun := hf_uc.continuous
      continuous_invFun := hg_uc.continuous }
  have hv_norm : ‖v.val‖ < r := by
    rw [show ‖v.val‖ = dist b x₀ from norm_sub_eq_dist b x₀]
    exact hbd
  refine ⟨H.trans h, b, hf_uc.comp hH, hHinv.comp hg_uc, hbD, ?_, ?_, ?_, ?_⟩
  · change f x₀ = b
    have hx₀U : x₀ ∈ U := fun _ _ ↦ rfl
    simp [f, hx₀U, v]
  · intro x hxA
    have hxB : H x ∈ B := Finset.mem_image_of_mem H hxA
    have hnotU : H x ∉ U := by
      intro hmem
      have hi : (hdiff (H x) hxB).choose ≤ M := by
        have := Finset.le_sup (f := fun y ↦ if h : y ∈ B then (hdiff y h).choose else 0) hxB
        simpa [hxB] using this
      exact (hdiff (H x) hxB).choose_spec (hmem _ hi)
    change f (H x) = H x
    simp [f, hnotU]
  · intro x
    change dist (f (H x)) (H x) < ε
    by_cases hxU : H x ∈ U
    · simp only [f, hxU, ↓reduceIte, dist_add_self]
      exact hv_norm.trans_le ((min_le_left _ _).trans (min_le_left _ _))
    · simp [f, hxU, hε]
  · intro y
    change dist (H.symm (g y)) (H.symm y) < ε
    refine hδ ?_
    by_cases hyU : y ∈ U
    · simp only [g, hyU, ↓reduceIte, dist_sub_self]
      exact hv_norm.trans_le ((min_le_left _ _).trans (min_le_right _ _))
    · simp [g, hyU, hδpos]

/-- The dyadic `ℓ²`-group has the uniform extension property for countable dense
homogeneity. -/
theorem uniformCDHExtensions : PolishSpaces.UniformCDHExtensions DyadicL2Group :=
  fun H hH hHinv A _ hDd _ haA _ hε ↦ ucdh_step_extend H hH hHinv A hDd haA hε

/-- The dyadic `ℓ²`-group is countable dense homogeneous. -/
theorem countableDenseHomogeneous :
    TopologyByExample.CountableDenseHomogeneousSpace DyadicL2Group :=
  PolishSpaces.cdh_of_uniformExtensions uniformCDHExtensions


instance : TotallySeparatedSpace DyadicL2Group := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hne
  obtain ⟨U, hu, hx, hy⟩ := exists_isClopen_of_totally_separated
    (isometry_toErdos.injective.ne hne)
  exact ⟨toErdos ⁻¹' U, hu.preimage isometry_toErdos.continuous, hx, hy⟩

/-- The dyadic `ℓ²`-group admits a topological group structure. -/
theorem admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure DyadicL2Group :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

/-- The dyadic `ℓ²`-group is not strongly locally homogeneous: a totally separated strongly
locally homogeneous space is zero-dimensional. -/
theorem not_stronglyLocallyHomogeneous : ¬ StronglyLocallyHomogeneousSpace DyadicL2Group :=
  fun _ ↦ not_zeroDimensional HomeoGroups.slh_totallySeparated_zeroDimensional

end DyadicL2Group

end TopologyByExample
