/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.OpenProblems.Resolved.FactorialCircleNonSigma
import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The closure of the factorial winding

Take the uniform closure of the real line mapped to circle-valued sequences
by dividing by successive factorials. The supremum distance to a rational
winding is rational precisely when the first coordinate has finite order.
This gives a decomposition into two zero-dimensional pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace OnePoint Metric

namespace TopologyByExample.OpenProblems.Resolved.FactorialWindingGroup

open PolishSpaces

private abbrev T := AddCircle (1 : ℝ)
private abbrev E := C(OnePoint ℕ, T)

private noncomputable def wind : ℝ →+ E where
  toFun r := continuousMapMkNat (fun n ↦ ↑(r / (n.factorial : ℝ))) 0 (by
    have h : Tendsto (fun n : ℕ ↦ r / (n.factorial : ℝ)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.comp factorial_tendsto_atTop)
    have hc : Continuous (fun x : ℝ ↦ (↑x : T)) := AddCircle.continuous_mk' 1
    exact (hc.tendsto 0).comp h)
  map_zero' := by
    ext i
    cases i using OnePoint.rec with
    | infty => rfl
    | coe n =>
      change (↑((0 : ℝ) / (n.factorial : ℝ)) : T) = 0
      simp
  map_add' r s := by
    ext i
    cases i using OnePoint.rec with
    | infty => exact (zero_add (0 : T)).symm
    | coe n =>
      change (↑((r + s) / (n.factorial : ℝ)) : T) =
        ↑(r / (n.factorial : ℝ)) + ↑(s / (n.factorial : ℝ))
      rw [add_div, AddCircle.coe_add]

private theorem wind_cont : Continuous wind := by
  apply LipschitzWith.continuous (K := 1)
  rw [lipschitzWith_iff_dist_le_mul]
  intro r s
  simp only [NNReal.coe_one, one_mul]
  refine ContinuousMap.dist_le_iff_of_nonempty.mpr ?_
  intro i
  cases i using OnePoint.rec with
  | infty => exact dist_nonneg.trans' (dist_self (0 : T)).le
  | coe n =>
    change dist (↑(r / (n.factorial : ℝ)) : T) ↑(s / (n.factorial : ℝ)) ≤ dist r s
    rw [dist_eq_norm, ← AddCircle.coe_sub, ← sub_div]
    refine (show ‖(↑((r - s) / (n.factorial : ℝ)) : T)‖ ≤ ‖(r - s) / (n.factorial : ℝ)‖
      from QuotientAddGroup.norm_mk_le_norm).trans ?_
    rw [norm_div, Real.norm_natCast, dist_eq_norm]
    exact div_le_self (norm_nonneg _) (by exact_mod_cast Nat.factorial_pos n)

private noncomputable def G : AddSubgroup E := wind.range.topologicalClosure
private abbrev X := ↥G

private noncomputable def line (r : ℝ) : X :=
  ⟨wind r, wind.range.le_topologicalClosure ⟨r, rfl⟩⟩

private theorem line_cont : Continuous line := wind_cont.subtype_mk _

private theorem line_dense : DenseRange line := by
  intro x
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
  exact x.property

private instance complete : CompleteSpace X :=
  (show IsClosed (G : Set E) from wind.range.isClosed_topologicalClosure).completeSpace_coe

private instance sep : SeparableSpace X := line_dense.separableSpace line_cont
private instance conn : PreconnectedSpace X := line_dense.preconnectedSpace line_cont

private theorem ev (i : OnePoint ℕ) : Continuous (fun x : X ↦ x.val i) :=
  (continuous_eval_const i).comp continuous_subtypeVal

private theorem at_infty (x : X) : x.val ∞ = 0 := by
  exact congrFun (line_dense.equalizer (ev ∞) (continuous_const (y := (0 : T)))
    (funext fun _ ↦ rfl)) x

private theorem coord (x : X) (n : ℕ) : n.factorial • x.val n = x.val (↑(0 : ℕ)) := by
  have h (r : ℝ) : n.factorial • (line r).val n = (line r).val (↑(0 : ℕ)) := by
    change n.factorial • (↑(r / (n.factorial : ℝ)) : T) = ↑(r / ((0 : ℕ).factorial : ℝ))
    rw [← AddCircle.coe_nsmul, nsmul_eq_mul, mul_div_cancel₀ _ (by positivity)]
    simp
  exact congrFun (line_dense.equalizer ((ev n).const_smul n.factorial) (ev (↑(0 : ℕ)))
    (funext h)) x

private def ratPt (x : T) : Prop := ∃ a : ℚ, (↑(a : ℝ) : T) = x

private theorem rat_sub {x : T} (a : ℚ) :
    ratPt (x - (↑(a : ℝ) : T)) ↔ ratPt x := by
  constructor
  · rintro ⟨b, hb⟩
    refine ⟨b + a, ?_⟩
    rw [Rat.cast_add, AddCircle.coe_add, hb, sub_add_cancel]
  · rintro ⟨b, rfl⟩
    exact ⟨b - a, by rw [Rat.cast_sub, AddCircle.coe_sub]⟩

private theorem rat_norm (x : T) : (∃ a : ℚ, (a : ℝ) = ‖x‖) ↔ ratPt x := by
  constructor
  · rintro ⟨a, ha⟩
    induction x using QuotientAddGroup.induction_on with
    | _ t =>
      change (a : ℝ) = ‖(↑t : T)‖ at ha
      rw [UnitAddCircle.norm_eq] at ha
      have he : (↑(t - round t : ℝ) : T) = (↑t : T) := by
        rw [AddCircle.coe_sub, sub_eq_self]
        exact (AddCircle.coe_eq_zero_iff _).mpr ⟨round t, by simp⟩
      rcases le_total 0 (t - round t) with h | h
      · rw [abs_of_nonneg h] at ha
        exact ⟨a, ha.symm ▸ he⟩
      · rw [abs_of_nonpos h] at ha
        exact ⟨-a, by rw [Rat.cast_neg, ha, neg_neg]; exact he⟩
  · rintro ⟨a, rfl⟩
    refine ⟨|a - round (a : ℝ)|, ?_⟩
    rw [UnitAddCircle.norm_eq, Rat.cast_abs, Rat.cast_sub, Rat.cast_intCast]

private theorem rat_mul (x : T) (n : ℕ) (hn : n ≠ 0) : ratPt (n • x) ↔ ratPt x := by
  constructor
  · rintro ⟨a, ha⟩
    induction x using QuotientAddGroup.induction_on with
    | _ t =>
      change (↑(a : ℝ) : T) = n • (↑t : T) at ha
      rw [← AddCircle.coe_nsmul, nsmul_eq_mul] at ha
      obtain ⟨k, hk⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).mp
        (show (↑((n : ℝ) * t - a) : T) = 0 by rw [AddCircle.coe_sub, ha, sub_self])
      rw [zsmul_eq_mul, mul_one] at hk
      refine ⟨(k + a) / n, ?_⟩
      rw [Rat.cast_div, Rat.cast_add, Rat.cast_intCast, Rat.cast_natCast, hk,
        sub_add_cancel, mul_div_cancel_left₀ _ (by exact_mod_cast hn)]
  · rintro ⟨a, rfl⟩
    exact ⟨n * a, by rw [Rat.cast_mul, Rat.cast_natCast, ← nsmul_eq_mul, AddCircle.coe_nsmul]⟩

private theorem attain (x y : X) :
    ∃ n : ℕ, dist x y = dist (x.val n) (y.val n) := by
  by_cases h : x = y
  · exact ⟨0, by simp [h]⟩
  by_contra! hn
  apply lt_irrefl (dist x y)
  change dist x.val y.val < dist x y
  apply ContinuousMap.dist_lt_of_nonempty
  intro i
  cases i using OnePoint.rec with
  | infty => simpa only [at_infty, dist_self] using dist_pos.mpr h
  | coe n => exact lt_of_le_of_ne (ContinuousMap.dist_apply_le_dist _) (hn n).symm

private def rational : Set X := {x | ratPt (x.val (↑(0 : ℕ)))}

private theorem dist_rat (x : X) (a : ℚ) :
    (∃ b : ℚ, (b : ℝ) = dist x (line a)) ↔ x ∈ rational := by
  obtain ⟨n, hn⟩ := attain x (line a)
  rw [hn, dist_eq_norm, rat_norm]
  have he : (line a).val n = (↑(((a / n.factorial : ℚ) : ℝ)) : T) := by
    rw [Rat.cast_div, Rat.cast_natCast]
    rfl
  rw [he, rat_sub, ← rat_mul _ n.factorial (Nat.factorial_ne_zero _), coord]
  rfl

private theorem piece (S : Set X) (hr : S = rational ∨ S = rationalᶜ) :
    ZeroDimensionalSpace S := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) fun x U hx hu ↦ ?_
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp (hu.mem_nhds hx)
  have hd : DenseRange (fun q : ℚ ↦ line q) :=
    line_dense.comp Rat.denseRange_cast line_cont
  obtain ⟨q, hq⟩ := hd.exists_dist_lt x.val (half_pos hε)
  have radius : ∃ r : ℝ, dist x.val (line q) < r ∧ r < ε / 2 ∧
      ∀ y : S, dist y.val (line q) ≠ r := by
    rcases hr with rfl | rfl
    · obtain ⟨r, hirr, hr, hlt⟩ := exists_irrational_btwn hq
      refine ⟨r, hr, hlt, fun y hy ↦ ?_⟩
      obtain ⟨a, ha⟩ := (dist_rat y.val q).mpr y.property
      exact hirr ⟨a, ha.trans hy⟩
    · obtain ⟨r, hr, hlt⟩ := exists_rat_btwn hq
      exact ⟨r, hr, hlt, fun y hy ↦ y.property ((dist_rat y.val q).mp ⟨r, hy.symm⟩)⟩
  obtain ⟨r, hx', hr', havoid⟩ := radius
  let V := {y : S | dist y.val (line q) < r}
  have hcl : IsClosed V := by
    have eq : V = {y : S | dist y.val (line q) ≤ r} :=
      Set.ext fun y ↦ (lt_iff_le_not_ge.trans ⟨And.left,
        fun h ↦ ⟨h, fun h' ↦ havoid y (le_antisymm h h')⟩⟩)
    rw [eq]
    exact isClosed_le (continuous_subtypeVal.dist continuous_const) continuous_const
  refine ⟨V, ⟨hcl, isOpen_lt (continuous_subtypeVal.dist continuous_const)
    continuous_const⟩, hx', fun y hy ↦ he ?_⟩
  change dist y.val x.val < ε
  apply lt_of_le_of_lt (dist_triangle_right _ _ (line q))
  change dist y.val (line q) < r at hy
  linarith

private instance dim : DimAtMostOneSpace X :=
  let := piece rational (Or.inl rfl)
  let := piece rationalᶜ (Or.inr rfl)
  dimAtMostOne_of_union_two_zeroDimensional rational rationalᶜ (union_compl_self _)

private theorem nonSigma : ¬SigmaCompactSpace X :=
  FactorialCircleNonSigma.nonSigma G at_infty fun r ↦ ⟨line r, fun _ ↦ rfl⟩

private instance law : AdmitsTopologicalGroupStructure X :=
  admitsTopologicalGroupStructure_of_addGroup

/-- The factorial winding group answers TBE-OP-11621. -/
public theorem op11621 : FrontierMined.PolishObstructionRowMUA11621 := by
  have : CountableDimensionalSpace X :=
    dimAtMostOne_secondCountable_regular_t1_countableDimensional
  exact ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, nonSigma, law,
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional⟩

assert_standard_axioms op11621

private theorem line_add (r s : ℝ) : line (r + s) = line r + line s :=
  Subtype.ext (wind.map_add r s)

private theorem line_sub (r s : ℝ) : line (r - s) = line r - line s :=
  Subtype.ext (wind.map_sub r s)

private theorem not_local : ¬LocallyConnectedSpace X := by
  intro hl
  let j : OnePoint ℕ := ↑(0 : ℕ)
  let a : ℝ := 1 / 2
  have hn : (0 : T) ≠ ↑a := by
    have h : a ∈ Ico 0 (1 : ℝ) := by norm_num [a]
    exact fun he ↦ (show a ≠ 0 by norm_num [a])
      ((AddCircle.coe_eq_zero_iff_of_mem_Ico h).mp he.symm)
  obtain ⟨U, hu, ho, hz, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp hl 0 _
    (((isOpen_compl_singleton (x := (↑a : T))).preimage (ev j)).mem_nhds
      (show (0 : X).val j ≠ ↑a from hn))
  let t (x : U) : ℝ := (AddCircle.equivIco 1 a (x.val.val j)).val
  have ht : Continuous t := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    exact continuousAt_subtypeVal.comp ((AddCircle.continuousAt_equivIco 1 a
      (show x.val.val j ≠ ↑a from hu x.property)).comp (f := fun y : U ↦ y.val.val j)
      ((ev j).comp continuous_subtypeVal).continuousAt)
  have hr (x : U) : x.val - line (t x) ∈ rational := by
    refine ⟨0, ?_⟩
    change (↑((0 : ℚ) : ℝ) : T) = x.val.val j - ↑(t x / ((0 : ℕ).factorial : ℝ))
    simp [t]
  let r : U → rational := fun x ↦ ⟨_, hr x⟩
  have hcont : Continuous r :=
    (continuous_subtypeVal.sub (line_cont.comp ht)).subtype_mk _
  have : ConnectedSpace U := isConnected_iff_connectedSpace.mp hc
  have : ZeroDimensionalSpace rational := piece rational (Or.inl rfl)
  let z : U := ⟨0, hz⟩
  have hmem (x : U) : line (t x - t z) = x.val := by
    have he : r x = r z :=
      (isPreconnected_range hcont).subsingleton (mem_range_self _) (mem_range_self _)
    have eq : x.val - line (t x) = 0 - line (t z) := congrArg Subtype.val he
    rw [line_sub]
    exact sub_eq_iff_eq_add.mpr
      (by simpa using (sub_eq_sub_iff_add_eq_add.mp eq).symm)
  apply nonSigma
  apply sigmaCompactSpace_of_surjective line_cont
  intro x
  have op : IsOpen ((fun y ↦ x - y) ⁻¹' U) :=
    ho.preimage (continuous_const.sub continuous_id)
  obtain ⟨s, hs⟩ := line_dense.exists_mem_open op ⟨x, show x - x ∈ U by rwa [sub_self]⟩
  let u : U := ⟨x - line s, hs⟩
  refine ⟨t u - t z + s, ?_⟩
  rw [line_add, hmem]
  exact sub_add_cancel _ _

/-- The same winding group answers TBE-OP-11627. -/
public theorem op11627 : FrontierMined.PolishObstructionRowMUA11627 := by
  have : BihomogeneousSpace X := admitsTopologicalGroupStructure_bihomogeneous
  exact ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, not_local,
    fun _ ↦ nonSigma inferInstance, bihomogeneous_homogeneous, dim⟩

assert_standard_axioms op11627

end TopologyByExample.OpenProblems.Resolved.FactorialWindingGroup
