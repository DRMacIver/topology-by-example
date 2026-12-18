/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.MvPolynomial.CommRing
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.MeasureTheory.Measure.Regular
public import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.CantorBendixson
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Maps.Proper.CompactlyGenerated
public import Mathlib.Topology.Sets.VietorisTopology
import Mathlib.Tactic.Basify
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Echelon.Zsqrtd
import Mathlib.Tactic.Inclusion.Extension.Core.Core
import Mathlib.Tactic.Inclusion.Extension.Interval.BinarySplit
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Exp
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Log
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Sqrt
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Basic
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Hypotheses
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Tactic.TypeStar
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer034`

DAG-level domain-clustered bundle of 11 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: IsometryGroups/LpPerm.lean
section _Consolidated_001

/-!
# Coordinate permutations of `ℓ^p` spaces

For a normed space `E` over a normed field `𝕜`, an index type `α`, an exponent `p` with
`1 ≤ p`, and a permutation `σ` of `α`, the map `v ↦ v ∘ σ` is a linear isometric equivalence
of `lp (fun _ : α => E) p` (`lpPerm`). It sends `lp.single p i a` to `lp.single p (σ.symm i) a`.

For `p ≠ ∞`, the coordinate transpositions `Equiv.swap i j` converge pointwise to the identity
as `i` and `j` both tend to infinity (`tendsto_lpPerm_swap`): approximate a vector by a finitely
supported one, which is fixed by every transposition of coordinates outside its support.

We also record that distinct basis vectors `lp.single p i a`, `lp.single p j b` are at distance
at least `‖a‖`. These are standard facts.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.IsometryGroups

variable {𝕜 : Type*} [NormedField 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {α : Type*} {p : ENNReal}

/-- Precomposition with a permutation preserves membership in `ℓ^p`. -/
theorem memℓp_comp_perm {f : α → E} (hf : Memℓp f p) (σ : Equiv.Perm α) :
    Memℓp (fun i => f (σ i)) p := by
  rcases p.trichotomy with rfl | rfl | hp
  · rw [memℓp_zero_iff] at hf ⊢
    exact hf.preimage σ.injective.injOn
  · rw [memℓp_infty_iff] at hf ⊢
    rwa [show (Set.range fun i => ‖f (σ i)‖) = Set.range fun i => ‖f i‖ from
      σ.surjective.range_comp (fun i => ‖f i‖)]
  · rw [memℓp_gen_iff hp] at hf ⊢
    exact (σ.summable_iff (f := fun i => ‖f i‖ ^ p.toReal)).2 hf

variable [Fact (1 ≤ p)]

/-- Precomposition with a permutation preserves the `ℓ^p` norm. -/
theorem norm_comp_perm (f : lp (fun _ : α => E) p) (σ : Equiv.Perm α)
    (g : lp (fun _ : α => E) p) (hg : ∀ i, g i = f (σ i)) : ‖g‖ = ‖f‖ := by
  have hg' : (g : α → E) = fun i => f (σ i) := funext hg
  rcases p.trichotomy with rfl | rfl | hp
  · exact absurd (Fact.out : (1 : ENNReal) ≤ 0) (by norm_num)
  · rw [lp.norm_eq_ciSup, lp.norm_eq_ciSup, hg']
    exact σ.iSup_comp (g := fun i => ‖f i‖)
  · rw [lp.norm_eq_tsum_rpow hp, lp.norm_eq_tsum_rpow hp, hg']
    congr 1
    exact σ.tsum_eq (fun i => ‖f i‖ ^ p.toReal)

/-- The map `v ↦ v ∘ σ` on `ℓ^p`, as a function. -/
def lpPermFun (σ : Equiv.Perm α) (v : lp (fun _ : α => E) p) : lp (fun _ : α => E) p :=
  ⟨fun i => v (σ i), memℓp_comp_perm (lp.memℓp v) σ⟩

/-- The coordinate permutation `v ↦ v ∘ σ` of `ℓ^p`, a linear isometric equivalence. -/
def lpPerm (σ : Equiv.Perm α) : lp (fun _ : α => E) p ≃ₗᵢ[𝕜] lp (fun _ : α => E) p where
  toFun := lpPermFun σ
  invFun := lpPermFun σ.symm
  map_add' _ _ := lp.ext rfl
  map_smul' _ _ := lp.ext rfl
  left_inv v := lp.ext <| funext fun i => by simp only [lpPermFun, Equiv.apply_symm_apply,
      Subtype.coe_eta]
  right_inv v := lp.ext <| funext fun i => by simp only [lpPermFun, Equiv.symm_apply_apply,
      Subtype.coe_eta]
  norm_map' v := norm_comp_perm v σ _ fun _ => rfl

/-- Evaluation of a coordinate permutation. -/
@[simp] theorem lpPerm_apply (σ : Equiv.Perm α) (v : lp (fun _ : α => E) p) (i : α) :
    (lpPerm (𝕜 := 𝕜) σ v) i = v (σ i) := rfl

/-- A coordinate permutation sends the basis vector at `i` to the basis vector at `σ⁻¹ i`. -/
theorem lpPerm_single [DecidableEq α] (σ : Equiv.Perm α) (i : α) (a : E) :
    lpPerm (𝕜 := 𝕜) σ (lp.single p i a) = lp.single p (σ.symm i) a := by
  ext k
  simp only [lpPerm_apply, lp.single_apply, Pi.single_apply]
  congr 1
  exact propext σ.eq_symm_apply.symm

/-- A transposition of two coordinates other than `k` fixes the basis vector at `k`. -/
theorem lpPerm_swap_single_of_ne [DecidableEq α] {i j k : α} (hi : k ≠ i) (hj : k ≠ j)
    (a : E) : lpPerm (𝕜 := 𝕜) (Equiv.swap i j) (lp.single p k a) = lp.single p k a := by
  rw [lpPerm_single, Equiv.symm_swap, Equiv.swap_apply_of_ne_of_ne hi hj]

/-- A transposition of coordinates `i` and `j` moves the basis vector at `j` to `i`. -/
theorem lpPerm_swap_single_right [DecidableEq α] (i j : α) (a : E) :
    lpPerm (𝕜 := 𝕜) (Equiv.swap i j) (lp.single p j a) = lp.single p i a := by
  rw [lpPerm_single, Equiv.symm_swap, Equiv.swap_apply_right]

/-- If a permutation fixes `u`, it moves `v` by at most `2 ‖v - u‖`. -/
theorem norm_lpPerm_sub_le (σ : Equiv.Perm α) {u : lp (fun _ : α => E) p}
    (hu : lpPerm (𝕜 := 𝕜) σ u = u) (v : lp (fun _ : α => E) p) :
    ‖lpPerm (𝕜 := 𝕜) σ v - v‖ ≤ 2 * ‖v - u‖ := by
  calc ‖lpPerm (𝕜 := 𝕜) σ v - v‖ = ‖lpPerm (𝕜 := 𝕜) σ (v - u) + (u - v)‖ := by
        rw [map_sub, hu]; congr 1; abel
    _ ≤ ‖lpPerm (𝕜 := 𝕜) σ (v - u)‖ + ‖u - v‖ := norm_add_le _ _
    _ = 2 * ‖v - u‖ := by rw [LinearIsometryEquiv.norm_map, norm_sub_rev u v]; ring

/-- For `p ≠ ∞`, the transpositions of coordinates `i ↔ j` converge pointwise to the identity
as `i, j → ∞`. -/
theorem tendsto_lpPerm_swap (hp : p ≠ ⊤) (v : lp (fun _ : ℕ => E) p) :
    Tendsto (fun ij : ℕ × ℕ => lpPerm (𝕜 := 𝕜) (Equiv.swap ij.1 ij.2) v)
      (atTop ×ˢ atTop) (𝓝 v) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hs := (lp.hasSum_single hp v).tendsto_sum_nat
  rw [Metric.tendsto_nhds] at hs
  obtain ⟨M, hM⟩ := (hs (ε / 3) (by positivity)).exists_forall_of_atTop
  set u : lp (fun _ : ℕ => E) p := ∑ k ∈ Finset.range M, lp.single p k (v k) with hu_def
  have hvu : ‖v - u‖ < ε / 3 := by
    rw [norm_sub_rev, ← dist_eq_norm]; exact hM M le_rfl
  refine ((eventually_ge_atTop M).prod_mk (eventually_ge_atTop M)).mono ?_
  rintro ⟨i, j⟩ ⟨hi, hj⟩
  dsimp only at hi hj ⊢
  have hfix : lpPerm (𝕜 := 𝕜) (Equiv.swap i j) u = u := by
    rw [hu_def, map_sum]
    refine Finset.sum_congr rfl fun k hk => ?_
    have hk' := Finset.mem_range.1 hk
    exact lpPerm_swap_single_of_ne (by omega) (by omega) _
  rw [dist_eq_norm]
  calc ‖lpPerm (𝕜 := 𝕜) (Equiv.swap i j) v - v‖ ≤ 2 * ‖v - u‖ := norm_lpPerm_sub_le _ hfix v
    _ < ε := by linarith

/-- Distinct basis vectors `lp.single p i a` and `lp.single p j b` are at distance at least
`‖a‖`. -/
theorem norm_le_dist_single [DecidableEq α] {i j : α} (hij : i ≠ j) (a b : E) :
    ‖a‖ ≤ dist (lp.single (E := fun _ : α => E) p i a)
      (lp.single (E := fun _ : α => E) p j b) := by
  have hp : p ≠ 0 := (zero_lt_one.trans_le (Fact.out : (1 : ENNReal) ≤ p)).ne'
  have := lp.norm_apply_le_norm hp
    (lp.single (E := fun _ : α => E) p i a - lp.single (E := fun _ : α => E) p j b) i
  rw [dist_eq_norm]
  simpa [lp.single_apply_self, lp.single_apply_ne (E := fun _ : α => E) p j b hij,
    Pi.single_apply, hij]
    using this

end TopologyByExample.OpenProblems.Solutions.IsometryGroups

end

end _Consolidated_001

-- Source: LargeSimple.lean
section _Consolidated_002

/-!
# A simple group of cardinality greater than the continuum

Use the projective special linear group of degree two over a rational function field
with one variable for each subset of the real line. Upper triangular unipotent matrices
embed the underlying field into the projective group.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
open Cardinal Matrix Matrix.SpecialLinearGroup
open scoped MatrixGroups

namespace TopologyByExample.OpenProblems.Solutions

/-- There is a simple group in the base universe of size strictly greater than the continuum. -/
theorem exists_large_simple_group : ∃ (D : Type) (_ : Group D), IsSimpleGroup D ∧ 𝔠 < #D := by
  classical
  let R := MvPolynomial (Set ℝ) ℚ
  let F := FractionRing R
  have : CharZero R :=
    charZero_of_injective_ringHom (MvPolynomial.C_injective (σ := Set ℝ) (R := ℚ))
  have : CharZero F := IsFractionRing.charZero_of_isFractionRing R
  let t (a : F) : SL(2, F) := SpecialLinearGroup.transvection
    (show (0 : Fin 2) ≠ 1 by decide) a
  let u (a : F) : PSL(2, F) := QuotientGroup.mk (t a)
  have hu : Function.Injective u := by
    intro a b hab
    have he : u (a + -b) = 1 := by
      change QuotientGroup.mk (SpecialLinearGroup.transvection _ (a + -b)) = 1
      rw [SpecialLinearGroup.transvection_add]
      change u a * u (-b) = 1
      rw [hab]
      change QuotientGroup.mk (t b * t (-b)) = 1
      rw [show t b * t (-b) = 1 from SpecialLinearGroup.transvection_mul_neg _ _]
      rfl
    have hz := (SpecialLinearGroup.transvection_mem_center_iff _ _).mp
      ((QuotientGroup.eq_one_iff _).mp he)
    exact eq_of_sub_eq_zero (by simpa only [sub_eq_add_neg] using hz)
  let v : Set ℝ → F := fun s ↦ algebraMap R F (MvPolynomial.X s)
  have hv : Function.Injective v :=
    (IsFractionRing.injective R F).comp MvPolynomial.X_injective
  refine ⟨PSL(2, F), inferInstance, Matrix.ProjectiveSpecialLinearGroup.rank_two_simple'
    ⟨2, by norm_num, by norm_num⟩, ?_⟩
  calc
    𝔠 < #(Set ℝ) := by rw [mk_set, mk_real]; exact cantor _
    _ ≤ #PSL(2, F) := mk_le_of_injective (hu.comp hv)
end TopologyByExample.OpenProblems.Solutions

end

end _Consolidated_002

-- Source: TbeOp0930/Threads.lean
section _Consolidated_003

/-!
# Compatible points for dense bonding maps

In a complete metric space with continuous self-maps of dense range, one
can satisfy a prescribed dense open condition at each level of the inverse
limit. Choose successive open sets whose images under all earlier finite
compositions are small. The limits of the images obey the equations and
remain in the prescribed sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Topology Filter
namespace TopologyByExample.OpenProblems.Bellamy

variable {E : Type*} [MetricSpace E]
variable (b : ℕ → C(E, E)) (D : ℕ → Set E)

/-- The composite from level `n` to level `i`, extended by the identity for `n < i`. -/
private def project (i : ℕ) : ℕ → C(E, E)
  | 0 => ContinuousMap.id E
  | n + 1 => if i ≤ n then (project i n).comp (b n) else ContinuousMap.id E

private theorem project_self (i : ℕ) (x : E) : project b i i x = x := by
  cases i with
  | zero => rfl
  | succ i => simp only [project, add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero,
      ↓reduceIte, ContinuousMap.id_apply]

private theorem project_step (i n : ℕ) (h : i ≤ n) (x : E) :
    project b i (n + 1) x = project b i n (b n x) := by
  simp only [project, h, ↓reduceIte, ContinuousMap.comp_apply]

private theorem project_bond (i n : ℕ) (h : i + 1 ≤ n) (x : E) :
    b i (project b (i + 1) n x) = project b i n x := by
  induction n, h using Nat.le_induction generalizing x with
  | base => rw [project_self, project_step b i i le_rfl, project_self]
  | succ n h ih => rw [project_step _ _ _ h, project_step b i n (by omega), ih]

private def Good (n : ℕ) (U : Set E) : Prop :=
  IsOpen U ∧ U.Nonempty ∧ closure U ⊆ D n ∧
    ∀ i ≤ n, ∀ x ∈ U, ∀ y ∈ U, dist (project b i n x) (project b i n y) < 1 / (n + 1 : ℝ)

private theorem good_subset (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, Dense (D n))
    (n : ℕ) {V : Set E} (hV : IsOpen V) (hv : V.Nonempty) :
    ∃ U ⊆ V, Good b D n U := by
  obtain ⟨x, hx, hx'⟩ := (hd n).inter_open_nonempty V hV hv
  let r := 1 / (n + 1 : ℝ) / 2
  let T := ⋂ i ∈ Finset.range (n + 1),
    project b i n ⁻¹' Metric.ball (project b i n x) r
  have hT : IsOpen T := isOpen_biInter_finset fun i _ ↦
    Metric.isOpen_ball.preimage (project b i n).continuous
  have htx : x ∈ T := mem_iInter₂.mpr fun i _ ↦
    Metric.mem_ball_self (show 0 < r by dsimp only [r]; positivity)
  obtain ⟨K, hk, hkc, hsub⟩ :=
    exists_mem_nhds_isClosed_subset ((ho n).mem_nhds hx')
  let U := V ∩ (interior K ∩ T)
  refine ⟨U, inter_subset_left, hV.inter (isOpen_interior.inter hT),
    ⟨x, hx, mem_interior_iff_mem_nhds.mpr hk, htx⟩,
    (closure_minimal (show U ⊆ K from fun _ h ↦ interior_subset h.2.1) hkc).trans hsub, ?_⟩
  intro i hi y hy z hz
  have h (a) (ha : a ∈ U) : dist (project b i n a) (project b i n x) < r :=
    mem_iInter₂.mp ha.2.2 i (Finset.mem_range.mpr (by omega))
  exact (dist_triangle_right _ _ (project b i n x)).trans_lt
    ((add_lt_add (h y hy) (h z hz)).trans_eq (add_halves _))

private theorem good_sequence [Nonempty E] (hb : ∀ n, DenseRange (b n))
    (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, Dense (D n)) :
    ∃ U : ℕ → Set E, (∀ n, Good b D n (U n)) ∧
      ∀ n, MapsTo (b n) (U (n + 1)) (U n) := by
  let W (n) := {U : Set E // Good b D n U}
  obtain ⟨U₀, _, h₀⟩ := good_subset b D ho hd 0 isOpen_univ univ_nonempty
  have hstep (n) (U : W n) : ∃ V : W (n + 1), MapsTo (b n) V.val U.val := by
    obtain ⟨x, hx⟩ := (hb n).exists_mem_open U.property.1 U.property.2.1
    obtain ⟨V, hv, hv'⟩ := good_subset b D ho hd (n + 1)
      (U.property.1.preimage (b n).continuous) ⟨x, hx⟩
    exact ⟨⟨V, hv'⟩, hv⟩
  choose step h using hstep
  let U : ∀ n, W n := Nat.rec (motive := W) ⟨U₀, h₀⟩ step
  exact ⟨fun n ↦ (U n).val, fun n ↦ (U n).property, fun n ↦ h n (U n)⟩

/-- A sequence of continuous maps of dense range on a nonempty complete metric
space admits a compatible family meeting prescribed dense open sets. -/
theorem compatible_sequence [Nonempty E] [CompleteSpace E] (hb : ∀ n, DenseRange (b n))
    (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, Dense (D n)) :
    ∃ x : ℕ → E, (∀ n, x n ∈ D n) ∧ ∀ n, b n (x (n + 1)) = x n := by
  obtain ⟨U, hU, hmap⟩ := good_sequence b D hb ho hd
  choose x hx using fun n ↦ (hU n).2.1
  let a (i n) := project b i n (x n)
  have hrep (i n) (hi : i ≤ n) (j) (hj : n ≤ j) (y : E) (hy : y ∈ U j) :
      ∃ z ∈ U n, project b i j y = project b i n z := by
    induction j, hj using Nat.le_induction generalizing y with
    | base => exact ⟨y, hy, rfl⟩
    | succ j hj ih =>
      rw [project_step b i j (hi.trans hj)]
      exact ih _ (hmap j hy)
  have hc (i) : CauchySeq (a i) := by
    rw [Metric.cauchySeq_iff']
    intro ε hε
    obtain ⟨n, hi, hn⟩ := ((eventually_ge_atTop i).and
      (tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hε))).exists
    refine ⟨n, fun j hj ↦ ?_⟩
    obtain ⟨z, hz, he⟩ := hrep i n hi j hj _ (hx j)
    dsimp only [a]
    rw [he]
    exact ((hU n).2.2.2 i hi z hz _ (hx n)).trans hn
  choose y hy using fun i ↦ cauchySeq_tendsto_of_complete (hc i)
  refine ⟨y, ?_, ?_⟩
  · intro i
    apply (hU i).2.2.1
    apply mem_closure_of_tendsto (hy i)
    filter_upwards [eventually_ge_atTop i] with j hj
    obtain ⟨z, hz, he⟩ := hrep i i le_rfl j hj _ (hx j)
    rwa [show a i j = _ from he, project_self]
  · intro i
    have h := ((b i).continuous.tendsto _).comp (hy (i + 1))
    have he : (b i ∘ a (i + 1)) =ᶠ[atTop] a i := by
      filter_upwards [eventually_ge_atTop (i + 1)] with n hn
      exact project_bond b i n hn (x n)
    exact tendsto_nhds_unique (h.congr' he) (hy i)

end TopologyByExample.OpenProblems.Bellamy

end
end

end _Consolidated_003

-- Source: TbeOp1142/Sequences.lean
section _Consolidated_004

/-!
# Transporting monotone convergent sequences

Second countability forces a graph over the real line to have a strictly increasing convergent
sequence ending on the graph. Transporting such sequences yields continuity from the left.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

private theorem increasing_subsequence {u : ℕ → ℝ} {a : ℝ}
    (hu : Tendsto u atTop (𝓝 a)) (hl : ∀ n, u n < a) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ StrictMono (u ∘ φ) := by
  have h k := ((eventually_gt_atTop k).and (hu.eventually (lt_mem_nhds (hl k)))).exists
  choose next hnext hlt using h
  refine ⟨fun n ↦ next^[n] 0, strictMono_nat_of_lt_succ fun n ↦ ?_,
    strictMono_nat_of_lt_succ fun n ↦ ?_⟩
  · rw [Function.iterate_succ_apply']
    exact hnext _
  · simp only [Function.comp_apply, Function.iterate_succ_apply']
    exact hlt _

private theorem exists_increasing_graph {G : Type*} [TopologicalSpace G]
    [SecondCountableTopology G] (r : ℝ → G) :
    ∃ (a : ℝ) (u : ℕ → ℝ), StrictMono u ∧ Tendsto u atTop (𝓝 a) ∧
      Tendsto (r ∘ u) atTop (𝓝 (r a)) := by
  classical
  let graph (x : ℝ) := (x, r x)
  let B := countableBasis (ℝ × G)
  have hc := (countable_countableBasis (ℝ × G)).image fun U ↦ sInf (graph ⁻¹' U)
  obtain ⟨a, ha⟩ : ( ( (fun U ↦ sInf (graph ⁻¹' U)) '' B)ᶜ).Nonempty := by
    rw [nonempty_compl]
    rintro heq
    exact not_countable_univ (α := ℝ) (heq ▸ hc)
  have hac : graph a ∈ closure (graph '' Iio a) := by
    apply (isBasis_countableBasis _).mem_closure_iff.mpr
    intro U hU hmem
    by_contra! hn
    apply ha
    refine ⟨U, hU, ?_⟩
    apply IsLeast.csInf_eq
    refine ⟨hmem, fun x hx ↦ le_of_not_gt fun hxa ↦ ?_⟩
    have hm : graph x ∈ U ∩ graph '' Iio a := ⟨hx, x, hxa, rfl⟩
    simp only [hn, mem_empty_iff_false] at hm
  obtain ⟨z, hz, hlim⟩ := mem_closure_iff_seq_limit.mp hac
  choose u hu heq using hz
  have he : z = graph ∘ u := funext fun n ↦ (heq n).symm
  rw [he] at hlim
  have hleft : Tendsto u atTop (𝓝 a) := continuous_fst.continuousAt.tendsto.comp hlim
  have hright : Tendsto (r ∘ u) atTop (𝓝 (r a)) := continuous_snd.continuousAt.tendsto.comp hlim
  obtain ⟨φ, hφ, hinc⟩ := increasing_subsequence hleft hu
  exact ⟨a, u ∘ φ, hinc, hleft.comp hφ.tendsto_atTop, hright.comp hφ.tendsto_atTop⟩

/-- In a second-countable target, a curve with homogeneous increasing convergent sequences is
left continuous. -/
theorem tendsto_left_of_transport {G : Type*} [TopologicalSpace G] [SecondCountableTopology G]
    (r : ℝ → G)
    (transport : ∀ {a b : ℝ} {u v : ℕ → ℝ},
      StrictMono u → Tendsto u atTop (𝓝 a) → StrictMono v → Tendsto v atTop (𝓝 b) →
      Tendsto (r ∘ u) atTop (𝓝 (r a)) → Tendsto (r ∘ v) atTop (𝓝 (r b))) (b : ℝ) :
    Tendsto r (𝓝[<] b) (𝓝 (r b)) := by
  obtain ⟨a, u, hi, hu, hr⟩ := exists_increasing_graph r
  by_contra hn
  obtain ⟨s, hs, hf⟩ := not_tendsto_iff_exists_frequently_notMem.mp hn
  obtain ⟨v, hv, hbad⟩ := exists_seq_forall_of_frequently (hf.and_eventually self_mem_nhdsWithin)
  have hv' := hv.mono_right nhdsWithin_le_nhds
  obtain ⟨φ, hφ, hinc⟩ := increasing_subsequence hv' fun n ↦ (hbad n).2
  have h := transport hi hu hinc (hv'.comp hφ.tendsto_atTop) hr
  obtain ⟨n, hmem⟩ := (h.eventually_mem hs).exists
  exact (hbad (φ n)).1 hmem

/-- A left-continuous curve into a second-countable space has an ordinary point of continuity. -/
theorem exists_continuousAt_of_left {G : Type*} [TopologicalSpace G] [SecondCountableTopology G]
    (r : ℝ → G) (hr : ∀ x, Tendsto r (𝓝[<] x) (𝓝 (r x))) : ∃ x, ContinuousAt r x := by
  let B := countableBasis G
  have : Countable B := (countable_countableBasis G).to_subtype
  let F (U : B) := (interior (r ⁻¹' U.val))ᶜ
  have hd : Dense (⋂ U : B, (frontier (F U))ᶜ) := by
    apply dense_iInter_of_isOpen (fun _ ↦ isClosed_frontier.isOpen_compl)
    intro U x
    rw [closure_compl, interior_frontier (isOpen_interior.isClosed_compl)]
    exact id
  obtain ⟨x, hx⟩ := hd.nonempty
  refine ⟨x, fun s hs ↦ ?_⟩
  obtain ⟨U, hU, hxU, hsub⟩ := (isBasis_countableBasis G).mem_nhds_iff.mp hs
  have hnb := hr x ((isOpen_of_mem_countableBasis hU).mem_nhds hxU)
  obtain ⟨a, hax, ha⟩ := (nhdsLT_basis x).mem_iff.mp hnb
  have hc : x ∈ closure (interior (r ⁻¹' U)) := by
    apply closure_mono (interior_maximal ha isOpen_Ioo)
    rw [closure_Ioo hax.ne]
    exact ⟨hax.le, le_rfl⟩
  have hi : x ∈ interior (r ⁻¹' U) := by
    by_contra hn
    apply mem_iInter.mp hx (⟨U, hU⟩ : B)
    change x ∈ frontier (interior (r ⁻¹' U))ᶜ
    rw [frontier_compl]
    exact ⟨hc, by simpa only [interior_interior] using hn⟩
  exact mem_of_superset (mem_interior_iff_mem_nhds.mp hi) (preimage_mono hsub)

end TopologyByExample.OpenProblems.Solutions.TbeOp1142

end

end _Consolidated_004

-- Source: TbeOp1443/Rank.lean
section _Consolidated_005

/-!
# Cantor–Bendixson derivatives and thin families of sets

* `mem_iteratedDerivedSet_iff`: a point lies in the `α`-th iterated derived set of `K` (Mathlib's
  `iteratedDerivedSet`) iff it lies in `K` and accumulates at every earlier iterated derived set.
* `CtblOrd α`: the ordinal `α` has only countably many predecessors.
* `IsThin 𝒦`: some countable ordinal kills every member of the family `𝒦`.

The facts proved are: thin families are closed under countable unions (`isThin_iUnion`); a family
is thin when removing ever smaller closed neighbourhoods of a point makes it thin
(`isThin_of_forall_diff`); a family of subsets of a countable compact set is thin
(`isThin_of_subset_compact`); and the compact subsets of any ball of `ℚ` do not form a thin
family (`not_isThin_compacts_ball`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1443

section CB

variable {X : Type} [TopologicalSpace X]

/-- A point lies in the `α`-th iterated derived set of `K` iff it lies in `K` and is an
accumulation point of every earlier iterated derived set. -/
theorem mem_iteratedDerivedSet_iff {K : Set X} {α : Ordinal.{0}} {x : X} :
    x ∈ iteratedDerivedSet K α ↔ x ∈ K ∧ ∀ β < α, AccPt x (𝓟 (iteratedDerivedSet K β)) := by
  induction α using Ordinal.limitRecOn with
  | zero => simp only [iteratedDerivedSet_zero, not_lt_zero, IsEmpty.forall_iff, implies_true,
      and_true]
  | add_one a ih =>
    rw [iteratedDerivedSet_succ, relDerivedSet_apply, mem_inter_iff, ih, mem_derivedSet]
    have ha : a < a + 1 := Order.lt_add_one_iff.2 le_rfl
    constructor
    · rintro ⟨hacc, hK, hlt⟩
      refine ⟨hK, fun β hβ ↦ ?_⟩
      rcases (Order.lt_add_one_iff.1 hβ).lt_or_eq with h | rfl
      · exact hlt β h
      · exact hacc
    · rintro ⟨hK, h⟩
      exact ⟨h a ha, hK, fun β hβ ↦ h β (hβ.trans ha)⟩
  | limit a ha ih =>
    rw [iteratedDerivedSet_limit ha]
    simp only [mem_iInter₂]
    constructor
    · intro h
      have h0 : x ∈ iteratedDerivedSet K 0 := h 0 (Ordinal.bot_eq_zero ▸ ha.bot_lt)
      refine ⟨by simpa only [iteratedDerivedSet_zero] using h0, fun β hβ ↦ ?_⟩
      have hs : β + 1 < a := Order.succ_eq_add_one β ▸ ha.succ_lt hβ
      exact ((ih (β + 1) hs).1 (h _ hs)).2 β (Order.lt_add_one_iff.2 le_rfl)
    · rintro ⟨hK, h⟩ b hb
      exact (ih b hb).2 ⟨hK, fun β hβ ↦ h β (hβ.trans hb)⟩

/-- Every iterated derived set of `K` is contained in `K`. -/
theorem iteratedDerivedSet_subset_self (K : Set X) (α : Ordinal.{0}) :
    iteratedDerivedSet K α ⊆ K :=
  fun _ hx ↦ (mem_iteratedDerivedSet_iff.1 hx).1

/-- Derivatives are local: inside an open set `O`, the derivatives of `K` and of `K ∩ O` agree. -/
theorem iteratedDerivedSet_inter_subset {K O : Set X} (hO : IsOpen O) (α : Ordinal.{0}) :
    iteratedDerivedSet K α ∩ O ⊆ iteratedDerivedSet (K ∩ O) α := by
  induction α using WellFoundedLT.induction with
  | _ α ih =>
    rintro x ⟨hx, hxO⟩
    rw [mem_iteratedDerivedSet_iff] at hx ⊢
    refine ⟨⟨hx.1, hxO⟩, fun β hβ ↦ ?_⟩
    have h1 := hx.2 β hβ
    rw [accPt_iff_nhds] at h1 ⊢
    intro U hU
    obtain ⟨y, ⟨⟨hyU, hyO⟩, hyC⟩, hyx⟩ := h1 (U ∩ O) (inter_mem hU (hO.mem_nhds hxO))
    exact ⟨y, ⟨hyU, ih β hβ ⟨hyC, hyO⟩⟩, hyx⟩

/-- In a `T₁` space no point is an accumulation point of a subset of a singleton. -/
theorem not_accPt_of_subset_singleton [T1Space X] {A : Set X} {q x : X} (h : A ⊆ {q}) :
    ¬ AccPt x (𝓟 A) := by
  intro hx
  rw [accPt_iff_nhds] at hx
  by_cases hxq : x = q
  · obtain ⟨y, ⟨-, hy⟩, hyx⟩ := hx univ univ_mem
    exact hyx ((h hy).trans hxq.symm)
  · obtain ⟨y, ⟨hyU, hy⟩, -⟩ :=
      hx {q}ᶜ (isOpen_compl_singleton.mem_nhds (mem_compl_singleton_iff.2 hxq))
    exact hyU (h hy)

/-- If a derivative is contained in a singleton, the next derivative is empty. -/
theorem iteratedDerivedSet_succ_eq_empty [T1Space X] {K : Set X} {α : Ordinal.{0}} {q : X}
    (h : iteratedDerivedSet K α ⊆ {q}) : iteratedDerivedSet K (Order.succ α) = ∅ :=
  eq_empty_of_forall_notMem fun _ hx ↦
    not_accPt_of_subset_singleton h ((mem_iteratedDerivedSet_iff.1 hx).2 α (Order.lt_succ α))

/-- A nonempty countable compact set has a point that is not an accumulation point of it. -/
theorem exists_not_accPt_of_countable [T2Space X] {A : Set X} (hA : IsCompact A)
    (hc : A.Countable) (hne : A.Nonempty) : ∃ x ∈ A, ¬ AccPt x (𝓟 A) := by
  have : CompactSpace A := isCompact_iff_compactSpace.1 hA
  have : Countable A := hc.to_subtype
  have : Nonempty A := hne.to_subtype
  obtain ⟨a, b, hb⟩ := nonempty_interior_of_iUnion_of_closed (f := fun a : A ↦ ({a} : Set A))
    (fun _ ↦ isClosed_singleton) (by ext x; simp)
  have hba : b = a := interior_subset hb
  subst hba
  have hopen : IsOpen ({b} : Set A) := by
    have : interior ({b} : Set A) = {b} :=
      Subset.antisymm interior_subset (singleton_subset_iff.2 hb)
    rw [← this]
    exact isOpen_interior
  obtain ⟨t, ht, htb⟩ := isOpen_induced_iff.1 hopen
  refine ⟨b, b.property, fun hacc ↦ ?_⟩
  rw [accPt_iff_nhds] at hacc
  have hbt : (b : X) ∈ t := by
    have : b ∈ ((↑) : A → X) ⁻¹' t := by rw [htb]; rfl
    exact this
  obtain ⟨y, ⟨hyt, hyA⟩, hyb⟩ := hacc t (ht.mem_nhds hbt)
  have : (⟨y, hyA⟩ : A) ∈ ((↑) : A → X) ⁻¹' t := hyt
  rw [htb] at this
  exact hyb (congrArg Subtype.val this)

end CB

/-! ### Countable ordinals -/

/-- An ordinal is *countable* when it has only countably many predecessors. -/
def CtblOrd (α : Ordinal.{0}) : Prop := (Iio α).Countable

/-- Ordinals below a countable ordinal are countable. -/
theorem CtblOrd.mono {α β : Ordinal.{0}} (h : β ≤ α) (hα : CtblOrd α) : CtblOrd β :=
  Countable.mono (Iio_subset_Iio h) hα

/-- The successor of a countable ordinal is countable. -/
theorem CtblOrd.succ {α : Ordinal.{0}} (hα : CtblOrd α) : CtblOrd (Order.succ α) := by
  unfold CtblOrd
  rw [Order.Iio_succ, ← insert_Iio]
  exact Countable.insert α hα

/-- The supremum of a sequence of countable ordinals is countable. -/
theorem ctblOrd_iSup {f : ℕ → Ordinal.{0}} (h : ∀ n, CtblOrd (f n)) : CtblOrd (⨆ n, f n) := by
  refine (countable_iUnion h).mono fun β hβ ↦ ?_
  obtain ⟨n, hn⟩ := Ordinal.lt_iSup_iff.1 (show β < ⨆ n, f n from hβ)
  exact mem_iUnion.2 ⟨n, hn⟩

/-- There are uncountably many countable ordinals. -/
theorem not_countable_ctblOrd : ¬ {α : Ordinal.{0} | CtblOrd α}.Countable := by
  intro hS
  set S := {α : Ordinal.{0} | CtblOrd α} with hSdef
  have : Countable S := hS.to_subtype
  have hbdd : BddAbove S := Ordinal.bddAbove_of_small
  have h0 : (0 : Ordinal.{0}) ∈ S := by
    change (Iio (0 : Ordinal.{0})).Countable
    simp only [isMin_iff_eq_bot, bot_eq_zero', IsMin.Iio_eq, countable_empty]
  have hσ : sSup S ∈ S := by
    refine (hS.biUnion fun α hα ↦ hα).mono fun β hβ ↦ ?_
    obtain ⟨α, hα, hβα⟩ := (lt_csSup_iff hbdd ⟨0, h0⟩).1 (show β < sSup S from hβ)
    exact mem_biUnion hα hβα
  exact (Order.lt_succ (sSup S)).not_ge (le_csSup hbdd (CtblOrd.succ hσ))

/-- A countable compact set is killed by some countable derivative. -/
theorem exists_iteratedDerivedSet_eq_empty {X : Type} [TopologicalSpace X] [T2Space X] {K : Set X}
    (hK : IsCompact K) (hc : K.Countable) : ∃ α, CtblOrd α ∧ iteratedDerivedSet K α = ∅ := by
  by_contra! h
  have hpt : ∀ α, CtblOrd α →
      ∃ x ∈ iteratedDerivedSet K α, x ∉ iteratedDerivedSet K (Order.succ α) := by
    intro α hα
    obtain ⟨x, hx, hna⟩ := exists_not_accPt_of_countable
      (hK.of_isClosed_subset (isClosed_iteratedDerivedSet hK.isClosed α)
        (iteratedDerivedSet_subset_self K α))
      (hc.mono (iteratedDerivedSet_subset_self K α)) (h α hα)
    exact ⟨x, hx, fun hx' ↦ hna ((mem_iteratedDerivedSet_iff.1 hx').2 α (Order.lt_succ α))⟩
  choose x hx hxs using hpt
  apply not_countable_ctblOrd
  have hinj : Function.Injective fun α : {α : Ordinal.{0} | CtblOrd α} ↦
      (⟨x α α.property, iteratedDerivedSet_subset_self K α (hx α α.property)⟩ : K) := by
    rintro ⟨α, hα⟩ ⟨β, hβ⟩ hxy
    have hxy' : x α hα = x β hβ := congrArg Subtype.val hxy
    by_contra hne
    have hne' : α ≠ β := fun h ↦ hne (Subtype.ext h)
    rcases lt_or_gt_of_ne hne' with hlt | hlt
    · exact hxs α hα
        (hxy' ▸ iteratedDerivedSet_antitone K (Order.succ_le_of_lt hlt) (hx β hβ))
    · exact hxs β hβ
        (hxy'.symm ▸ iteratedDerivedSet_antitone K (Order.succ_le_of_lt hlt) (hx α hα))
  have : Countable K := hc.to_subtype
  exact Set.countable_coe_iff.1 hinj.countable

/-! ### Thin families -/

section Thin

variable {X : Type} [TopologicalSpace X]

/-- A family of sets is *thin* when a single countable ordinal kills all its members. -/
def IsThin (𝒦 : Set (Set X)) : Prop := ∃ α, CtblOrd α ∧ ∀ K ∈ 𝒦, iteratedDerivedSet K α = ∅

/-- A subfamily of a thin family is thin. -/
theorem IsThin.mono {𝒦 𝒦' : Set (Set X)} (h : 𝒦 ⊆ 𝒦') (h' : IsThin 𝒦') : IsThin 𝒦 :=
  let ⟨α, hα, hK⟩ := h'
  ⟨α, hα, fun K hK' ↦ hK K (h hK')⟩

/-- A countable union of thin families is thin. -/
theorem isThin_iUnion {𝒦 : ℕ → Set (Set X)} (h : ∀ n, IsThin (𝒦 n)) : IsThin (⋃ n, 𝒦 n) := by
  choose α hα hK using h
  refine ⟨⨆ n, α n, ctblOrd_iSup hα, fun K hK' ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 hK'
  exact subset_empty_iff.1 ((hK n K hn) ▸ iteratedDerivedSet_antitone K (Ordinal.le_iSup α n))

/-- If removing each of a sequence of closed sets shrinking to a point makes a family thin, the
family is thin. -/
theorem isThin_of_forall_diff [T1Space X] {𝒦 : Set (Set X)} {q : X} {V : ℕ → Set X}
    (hV : ∀ n, IsClosed (V n)) (hq : ⋂ n, V n ⊆ {q})
    (h : ∀ n, IsThin ((fun K ↦ K \ V n) '' 𝒦)) : IsThin 𝒦 := by
  choose α hα hK using h
  refine ⟨Order.succ (⨆ n, α n), (ctblOrd_iSup hα).succ, fun K hK' ↦
    iteratedDerivedSet_succ_eq_empty fun x hx ↦ hq (mem_iInter.2 fun n ↦ ?_)⟩
  by_contra hxn
  have h1 := iteratedDerivedSet_inter_subset (hV n).isOpen_compl _ ⟨hx, hxn⟩
  have h2 := iteratedDerivedSet_antitone _ (Ordinal.le_iSup α n) h1
  rw [show K ∩ (V n)ᶜ = K \ V n from rfl, hK n _ (mem_image_of_mem _ hK')] at h2
  exact h2

/-- A family of subsets of a countable compact set is thin. -/
theorem isThin_of_subset_compact [T2Space X] {𝒦 : Set (Set X)} {M : Set X} (hM : IsCompact M)
    (hc : M.Countable) (h : ∀ K ∈ 𝒦, K ⊆ M) : IsThin 𝒦 := by
  obtain ⟨α, hα, hMα⟩ := exists_iteratedDerivedSet_eq_empty hM hc
  exact ⟨α, hα, fun K hK ↦ subset_empty_iff.1 (hMα ▸ iteratedDerivedSet_mono (h K hK) α)⟩

end Thin

/-! ### Compact sets of large rank in `ℚ` -/

/-- A point together with a sequence of compact sets shrinking to it is compact. -/
theorem isCompact_insert_iUnion {X : Type*} [PseudoMetricSpace X] {p : X} {K : ℕ → Set X}
    {r : ℕ → ℝ} (hK : ∀ n, IsCompact (K n)) (hsub : ∀ n, K n ⊆ Metric.ball p (r n))
    (hr : Tendsto r atTop (𝓝 0)) : IsCompact (insert p (⋃ n, K n)) := by
  rw [isCompact_iff_ultrafilter_le_nhds]
  intro f hf
  by_cases hex : ∃ n, K n ∈ f
  · obtain ⟨n, hn⟩ := hex
    obtain ⟨x, hx, hfx⟩ := (hK n).ultrafilter_le_nhds f (le_principal_iff.2 hn)
    exact ⟨x, mem_insert_of_mem _ (mem_iUnion.2 ⟨n, hx⟩), hfx⟩
  simp only [not_exists] at hex
  refine ⟨p, mem_insert _ _, fun s hs ↦ ?_⟩
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 hs
  obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.1 hr) δ hδ
  have hcompl : ∀ n, (K n)ᶜ ∈ f := fun n ↦ (Ultrafilter.compl_mem_iff_notMem).2 (hex n)
  have hfin : (⋂ n ∈ Finset.range N, (K n)ᶜ) ∈ f :=
    (Finset.range N).iInter_mem_sets.2 fun n _ ↦ hcompl n
  filter_upwards [le_principal_iff.1 hf, hfin] with x hx hxN
  apply hball
  rcases hx with rfl | hx
  · exact Metric.mem_ball_self hδ
  obtain ⟨n, hn⟩ := mem_iUnion.1 hx
  have hnN : N ≤ n := by
    by_contra hlt
    exact (mem_iInter₂.1 hxN n (Finset.mem_range.2 (not_le.1 hlt))) hn
  have := hsub n hn
  have hr' := hN n hnN
  rw [Real.dist_eq, sub_zero] at hr'
  exact Metric.ball_subset_ball ((le_abs_self _).trans hr'.le) this

/-- In `ℚ`, for every countable ordinal `α`, every point `p` is the centre of compact sets in
arbitrarily small balls around `p` whose `α`-th derivative contains `p`. -/
theorem exists_compact_mem_iteratedDerivedSet (α : Ordinal.{0}) (hα : CtblOrd α) (p ε : ℚ)
    (hε : 0 < ε) :
    ∃ K : Set ℚ, IsCompact K ∧ K ⊆ Metric.ball p ε ∧ p ∈ iteratedDerivedSet K α := by
  induction α using WellFoundedLT.induction generalizing p ε with
  | _ α ih =>
  rcases (Iio α).eq_empty_or_nonempty with h0 | hne
  · refine ⟨{p}, isCompact_singleton, singleton_subset_iff.2 (Metric.mem_ball_self ?_), ?_⟩
    · exact_mod_cast hε
    refine mem_iteratedDerivedSet_iff.2 ⟨rfl, fun β hβ ↦ ?_⟩
    exact absurd (show β ∈ Iio α from hβ) (h0 ▸ notMem_empty β)
  obtain ⟨e₀, he₀⟩ := Countable.exists_eq_range hα hne
  set e : ℕ → Ordinal.{0} := fun n ↦ e₀ n.unpair.1 with he
  have helt : ∀ n, e n < α := fun n ↦ by
    have : e n ∈ range e₀ := ⟨_, rfl⟩
    rw [← he₀] at this
    exact this
  set c : ℕ → ℚ := fun n ↦ ε / (2 * (n + 2)) with hc
  have hcpos : ∀ n, 0 < c n := fun n ↦ by positivity
  have hK := fun n ↦ ih (e n) (helt n) (hα.mono (helt n).le) (p + c n) (c n) (hcpos n)
  choose K hKc hKb hKp using hK
  have hsub : ∀ n, K n ⊆ Metric.ball p (2 * c n) := by
    intro n x hx
    have h1 := hKb n hx
    rw [Metric.mem_ball, Rat.dist_eq] at h1 ⊢
    have hc' : (0 : ℝ) < c n := by exact_mod_cast hcpos n
    push_cast at h1 ⊢
    rw [abs_lt] at h1 ⊢
    constructor <;> linarith [h1.1, h1.2]
  have hr : Tendsto (fun n : ℕ ↦ 2 * ((c n : ℚ) : ℝ)) atTop (𝓝 0) := by
    have : (fun n : ℕ ↦ 2 * ((c n : ℚ) : ℝ)) = fun n : ℕ ↦ (ε : ℝ) / ((n : ℝ) + 2) := by
      funext n
      simp only [hc]
      push_cast
      field_simp
    rw [this]
    have h2 : Tendsto (fun n : ℕ ↦ (n : ℝ) + 2) atTop atTop :=
      tendsto_atTop_add_const_right _ 2 tendsto_natCast_atTop_atTop
    simpa only [div_eq_mul_inv, Pi.inv_apply, mul_zero] using h2.inv_tendsto_atTop.const_mul (ε : ℝ)
  refine ⟨insert p (⋃ n, K n), isCompact_insert_iUnion hKc hsub hr, ?_, ?_⟩
  · rintro x (rfl | hx)
    · exact Metric.mem_ball_self (by exact_mod_cast hε)
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    refine Metric.ball_subset_ball ?_ (hsub n hn)
    have : 2 * c n ≤ ε := by
      simp only [hc]
      rw [mul_div_assoc', div_le_iff₀ (by positivity)]
      nlinarith [hε, (Nat.cast_nonneg n : (0 : ℚ) ≤ n)]
    exact_mod_cast this
  refine mem_iteratedDerivedSet_iff.2 ⟨mem_insert _ _, fun β hβ ↦ ?_⟩
  obtain ⟨m, hm⟩ : β ∈ range e₀ := he₀ ▸ hβ
  rw [accPt_iff_nhds]
  intro U hU
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 hU
  obtain ⟨k, hk⟩ := exists_nat_gt (ε / δ)
  set n := Nat.pair m k
  have hen : e n = β := by simp only [he, Nat.unpair_pair, hm, n]
  have hmem : p + c n ∈ iteratedDerivedSet (insert p (⋃ n, K n)) β :=
    hen ▸ iteratedDerivedSet_mono ((subset_iUnion K n).trans (subset_insert _ _)) _ (hKp n)
  refine ⟨p + c n, ⟨hball ?_, hmem⟩, ?_⟩
  · rw [Metric.mem_ball, Rat.dist_eq]
    push_cast
    rw [add_sub_cancel_left, abs_of_pos (by exact_mod_cast hcpos n)]
    have hkn : (k : ℝ) ≤ n := by exact_mod_cast Nat.right_le_pair m k
    have hεδ : (ε : ℝ) < k * δ := by
      have := (div_lt_iff₀ hδ).1 hk
      linarith
    simp only [hc]
    push_cast
    rw [div_lt_iff₀ (by positivity)]
    nlinarith
  · intro h
    have := hcpos n
    linarith [show (p + c n : ℚ) = p from h]

/-- The compact subsets of a ball of `ℚ` do not form a thin family. -/
theorem not_isThin_compacts_ball (p ε : ℚ) (hε : 0 < ε) :
    ¬ IsThin {K : Set ℚ | IsCompact K ∧ K ⊆ Metric.ball p ε} := by
  rintro ⟨α, hα, hK⟩
  obtain ⟨K, hKc, hKb, hp⟩ := exists_compact_mem_iteratedDerivedSet α hα p ε hε
  rw [hK K ⟨hKc, hKb⟩] at hp
  exact hp

end TopologyByExample.OpenProblems.Solutions.TbeOp1443

end

end _Consolidated_005

-- Source: TbeOp1772/Fibers.lean
section _Consolidated_006

/-!
# Uniform measure bounds on compact families of fibers

An open, increasing sequence in a product of compact metrizable spaces can cover almost
every point of each vertical fiber. Compactness of the base makes the approximation uniform.
Using a summable error in successive rows then gives a conull set of eventual coverage in
every vertical fiber.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter MeasureTheory Topology
open scoped ENNReal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1772

variable {B F : Type*} [TopologicalSpace B] [CompactSpace B] [TopologicalSpace F]
  [T2Space F] [MeasurableSpace F] [OpensMeasurableSpace F]
  (μ : Measure F) [IsFiniteMeasure μ] [Measure.InnerRegularCompactLTTop μ]

/-- A countable increasing family of open sets which covers almost every point of
every vertical fiber contains one term covering all but a uniformly small measure in each fiber. -/
theorem uniform_stage (U : ℕ → Set (B × F)) (ho : ∀ n, IsOpen (U n)) (hm : Monotone U)
    (h : ∀ x, ∀ᵐ y ∂μ, ∃ n, (x, y) ∈ U n) {ε : ℝ≥0∞} (he : ε ≠ 0) :
    ∃ m, ∀ x, μ {y | (x, y) ∉ U m} < ε := by
  let good (m : ℕ) : Set B := {x | ∃ K : Set F, IsCompact K ∧ μ Kᶜ < ε ∧
    ∀ y ∈ K, (x, y) ∈ U m}
  have hopen (m : ℕ) : IsOpen (good m) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨K, hK, hμ, hsub⟩
    obtain ⟨V, W, hVo, _, hx, hW, hVW⟩ :=
      generalized_tube_lemma (isCompact_singleton (x := x)) hK (ho m)
        (by rintro ⟨a, b⟩ ⟨ha, hb⟩; obtain rfl : a = x := ha; exact hsub b hb)
    exact Filter.mem_of_superset (hVo.mem_nhds (hx (mem_singleton x)))
      (fun a ha ↦ ⟨K, hK, hμ, fun b hb ↦ hVW ⟨ha, hW hb⟩⟩)
  have hmono : Monotone good := fun i j hij x ⟨K, hK, hμ, hsub⟩ ↦
    ⟨K, hK, hμ, fun y hy ↦ hm hij (hsub y hy)⟩
  have allgood : (univ : Set B) ⊆ ⋃ m, good m := by
    intro x _
    let S (m : ℕ) : Set F := (fun y ↦ (x, y)) ⁻¹' U m
    have hS (m : ℕ) : IsOpen (S m) := (ho m).preimage (continuous_const.prodMk continuous_id)
    have hc : ⋃ m, S m =ᵐ[μ] univ := by
      filter_upwards [h x] with y hy
      exact ⟨fun _ ↦ trivial, fun _ ↦ mem_iUnion.mpr hy⟩
    obtain ⟨K, hKsub, hK, hμ⟩ := (isOpen_iUnion hS).measurableSet.exists_isCompact_sdiff_lt
      (measure_ne_top μ _) he
    have hdiff : (⋃ m, S m) \ K =ᵐ[μ] Kᶜ := by
      filter_upwards [hc] with y hy
      change (y ∈ (⋃ m, S m) ∧ y ∉ K) ↔ (y ∉ K)
      have : y ∈ ⋃ m, S m := hy.mpr trivial
      simp only [this, true_and]
    obtain ⟨m, hmK⟩ := hK.elim_directed_cover S hS hKsub
      (Monotone.directed_le (fun _ _ hij ↦ preimage_mono (hm hij)))
    exact mem_iUnion.mpr ⟨m, K, hK, (measure_congr hdiff) ▸ hμ, fun _ hy ↦ hmK hy⟩
  obtain ⟨m, hcov⟩ := isCompact_univ.elim_directed_cover good hopen allgood hmono.directed_le
  refine ⟨m, fun x ↦ ?_⟩
  obtain ⟨K, _, hμ, hK⟩ := hcov (mem_univ x)
  have hsub : {y | (x, y) ∉ U m} ⊆ Kᶜ := fun y hy hyK ↦ hy (hK y hyK)
  exact (measure_mono hsub).trans_lt hμ

/-- One finite bound per row suffices eventually on a conull subset of each fiber. -/
theorem uniform_diagonal (U : ℕ → ℕ → Set (B × F))
    (ho : ∀ n m, IsOpen (U n m)) (hm : ∀ n, Monotone (U n))
    (h : ∀ n x, ∀ᵐ y ∂μ, ∃ m, (x, y) ∈ U n m) :
    ∃ g : ℕ → ℕ, ∀ x, ∀ᵐ y ∂μ, ∀ᶠ n in atTop, (x, y) ∈ U n (g n) := by
  obtain ⟨δ, hpos, hsum⟩ :=
    ENNReal.exists_pos_sum_of_countable' (show (∞ : ℝ≥0∞) ≠ 0 by simp) ℕ
  choose g hg using fun n ↦ uniform_stage μ (U n) (ho n) (hm n) (h n) (hpos n).ne'
  refine ⟨g, fun x ↦ ?_⟩
  have hfin := (tsum_le_tsum (fun n ↦ (hg n x).le)).trans_lt hsum
  simpa using ae_eventually_notMem (μ := μ) (s := fun n ↦ {y | (x, y) ∉ U n (g n)}) hfin.ne

end TopologyByExample.OpenProblems.Solutions.TbeOp1772

end

end _Consolidated_006

-- Source: TbeOp1835/Setup.lean
section _Consolidated_007

/-!
# Point-set preliminaries for a non-Baire Wijsman hyperspace

* A space which is not Baire has a nonempty open set covered by countably many closed sets with
  empty interior (`exists_meagre_open`); such an open set has at least two points
  (`exists_ne_of_meagre`), and the closure of such an open set is not compact
  (`not_isCompact_closure`), as compact Hausdorff spaces are Baire.
* In a metric space, a closed set which is not compact contains an injective sequence with no
  accumulation point (`exists_discrete_seq`), and each of its points has a ball containing no
  other point of the sequence (`exists_isolating_radius`).
* The functions `cap F` (a truncated distance to `F`) and `bump q r b` (a peak of height `1` at
  `q`, equal to `-b` off the ball `B(q, r)`), used to build a new compatible metric.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1835

variable {X : Type*}

section Top

variable [TopologicalSpace X]

/-- A space which is not Baire contains a nonempty open set covered by countably many closed sets
with empty interior. -/
theorem exists_meagre_open (h : ¬ BaireSpace X) :
    ∃ M : Set X, IsOpen M ∧ M.Nonempty ∧ ∃ H : ℕ → Set X, (∀ n, IsClosed (H n)) ∧
      (∀ n, interior (H n) = ∅) ∧ M ⊆ ⋃ n, H n := by
  by_contra hc
  refine h ⟨fun f hfo hfd => ?_⟩
  rw [dense_iff_inter_open]
  intro M hM hMne
  by_contra hempty
  refine hc ⟨M, hM, hMne, fun n => (f n)ᶜ, fun n => (hfo n).isClosed_compl,
    fun n => interior_eq_empty_iff_dense_compl.2 (by rw [compl_compl]; exact hfd n), ?_⟩
  intro x hx
  by_contra hx'
  simp only [mem_iUnion, mem_compl_iff, not_exists, not_not] at hx'
  exact hempty ⟨x, hx, mem_iInter.2 hx'⟩

/-- An open set covered by countably many sets with empty interior is not a singleton. -/
theorem exists_ne_of_meagre {M : Set X} (hM : IsOpen M) {H : ℕ → Set X}
    (hH : ∀ n, interior (H n) = ∅) (hMH : M ⊆ ⋃ n, H n) {u : X} (hu : u ∈ M) :
    ∃ v ∈ M, v ≠ u := by
  by_contra hc
  push Not at hc
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hMH hu)
  have hMu : M ⊆ H n := fun y hy => (hc y hy) ▸ hn
  have := interior_mono hMu
  rw [hH n, hM.interior_eq] at this
  exact this hu

/-- The closure of a nonempty open set covered by countably many closed sets with empty interior
is not compact. -/
theorem not_isCompact_closure [T2Space X] {W : Set X} (hW : IsOpen W) (hWne : W.Nonempty)
    {H : ℕ → Set X} (hHc : ∀ n, IsClosed (H n)) (hH : ∀ n, interior (H n) = ∅)
    (hWH : W ⊆ ⋃ n, H n) : ¬ IsCompact (closure W) := by
  intro hK
  have : CompactSpace (closure W) := isCompact_iff_compactSpace.1 hK
  let f : ℕ → Set (closure W) := fun n => ((↑) ⁻¹' H n)ᶜ
  have hfo : ∀ n, IsOpen (f n) := fun n =>
    ((hHc n).preimage continuous_subtypeVal).isOpen_compl
  have hfd : ∀ n, Dense (f n) := by
    intro n
    rw [dense_iff_inter_open]
    rintro G hG ⟨y, hy⟩
    obtain ⟨G', hG', rfl⟩ := isOpen_induced_iff.1 hG
    obtain ⟨w, hwG, hwW⟩ := mem_closure_iff.1 y.property G' hG' hy
    have hnot : ¬ G' ∩ W ⊆ H n := by
      intro hsub
      have := interior_mono hsub
      rw [hH n, (hG'.inter hW).interior_eq] at this
      exact this ⟨hwG, hwW⟩
    obtain ⟨z, hz, hzH⟩ := not_subset.1 hnot
    exact ⟨⟨z, subset_closure hz.2⟩, hz.1, hzH⟩
  have hd := dense_iInter_of_isOpen_nat hfo hfd
  obtain ⟨w, hw⟩ := hWne
  have hWo : IsOpen (((↑) : closure W → X) ⁻¹' W) := hW.preimage continuous_subtypeVal
  obtain ⟨z, hzW, hz⟩ := hd.inter_open_nonempty _ hWo ⟨⟨w, subset_closure hw⟩, hw⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hWH hzW)
  exact mem_iInter.1 hz n hn

end Top

section Metric

variable [MetricSpace X]

/-- A closed set which is not compact in a metric space contains an injective sequence with no
accumulation point: every ball contains only finitely many of its terms. -/
theorem exists_discrete_seq {K : Set X} (hKc : IsClosed K) (hK : ¬ IsCompact K) :
    ∃ q : ℕ → X, Function.Injective q ∧ (∀ j, q j ∈ K) ∧
      ∀ a : X, ∃ δ > 0, {j | q j ∈ ball a δ}.Finite := by
  rw [isCompact_iff_isSeqCompact, IsSeqCompact] at hK
  push Not at hK
  obtain ⟨x, hxK, hx⟩ := hK
  have hloc : ∀ a : X, ∃ δ > 0, {j | x j ∈ ball a δ}.Finite := by
    intro a
    by_cases ha : a ∈ K
    · have hnc : ¬ MapClusterPt a atTop x := fun hc => by
        obtain ⟨φ, hφ, ht⟩ := hc.tendsto_subseq
        exact hx a ha φ hφ ht
      rw [mapClusterPt_iff_frequently] at hnc
      push Not at hnc
      obtain ⟨s, hs, hev⟩ := hnc
      obtain ⟨δ, hδ, hδs⟩ := Metric.mem_nhds_iff.1 hs
      refine ⟨δ, hδ, ?_⟩
      obtain ⟨N, hN⟩ := eventually_atTop.1 hev
      refine (finite_lt_nat N).subset fun j hj => ?_
      by_contra hjN
      exact hN j (not_lt.1 hjN) (hδs hj)
    · obtain ⟨δ, hδ, hδK⟩ := Metric.isOpen_iff.1 hKc.isOpen_compl a ha
      refine ⟨δ, hδ, finite_empty.subset fun j hj => hδK hj (hxK j)⟩
  have hinf : (range x).Infinite := by
    intro hfin
    have : Finite (range x) := hfin.to_subtype
    obtain ⟨⟨y, _⟩, hy⟩ := Finite.exists_infinite_fiber (rangeFactorization x)
    obtain ⟨δ, hδ, hfin'⟩ := hloc y
    refine (Set.infinite_coe_iff.1 hy).mono ?_ hfin'
    intro j hj
    have hj' : x j = y := congrArg Subtype.val hj
    simp only [mem_ball, mem_ofPred_eq, hj', dist_self, hδ]
  let e := hinf.natEmbedding
  refine ⟨fun j => (e j : X), fun i j h => e.injective (Subtype.ext h), fun j => ?_, fun a => ?_⟩
  · obtain ⟨i, hi⟩ := (e j).property
    change (e j : X) ∈ K
    rw [← hi]
    exact hxK i
  · obtain ⟨δ, hδ, hfin⟩ := hloc a
    refine ⟨δ, hδ, ((hfin.image x).preimage
      (fun i _ j _ h => e.injective (Subtype.ext h))).subset fun j hj => ?_⟩
    obtain ⟨i, hi⟩ := (e j).property
    exact ⟨i, by simpa only [mem_ball, mem_ofPred_eq, hi] using hj, hi⟩

/-- A point of an injective sequence with no accumulation point has a ball containing no other
term of the sequence. -/
theorem exists_isolating_radius {q : ℕ → X} (hq : Function.Injective q)
    (hloc : ∀ a : X, ∃ δ > 0, {j | q j ∈ ball a δ}.Finite) (j : ℕ) :
    ∃ ε > 0, ∀ i, q i ∈ ball (q j) ε → i = j := by
  obtain ⟨δ, hδ, hfin⟩ := hloc (q j)
  let G := q '' ({i | q i ∈ ball (q j) δ} \ {j})
  have hG : IsClosed G := ((hfin.sdiff).image q).isClosed
  have hqG : q j ∉ G := by
    rintro ⟨i, ⟨_, hij⟩, hqi⟩
    exact hij (hq hqi)
  obtain ⟨ε, hε, hεG⟩ := Metric.isOpen_iff.1 hG.isOpen_compl (q j) hqG
  refine ⟨min δ ε, lt_min hδ hε, fun i hi => ?_⟩
  by_contra hij
  exact hεG (ball_subset_ball (min_le_right _ _) hi)
    ⟨i, ⟨ball_subset_ball (min_le_left _ _) hi, hij⟩, rfl⟩

open scoped Classical in
/-- The distance to `F` truncated at `1 / 4`, or the constant `1 / 4` when `F` is empty. -/
noncomputable def cap (F : Set X) (x : X) : ℝ :=
  if F = ∅ then 1 / 4 else min (1 / 4) (infDist x F)

/-- The function `cap F` is nonnegative. -/
theorem cap_nonneg (F : Set X) (x : X) : 0 ≤ cap F x := by
  unfold cap
  split_ifs
  · norm_num
  · exact le_min (by norm_num) infDist_nonneg

/-- The function `cap F` is at most `1 / 4`. -/
theorem cap_le (F : Set X) (x : X) : cap F x ≤ 1 / 4 := by
  unfold cap
  split_ifs
  · exact le_rfl
  · exact min_le_left _ _

/-- The function `cap F` vanishes on `F`. -/
theorem cap_eq_zero {F : Set X} {x : X} (hx : x ∈ F) : cap F x = 0 := by
  have hF : F ≠ ∅ := Set.ne_empty_iff_nonempty.2 ⟨x, hx⟩
  simp only [cap, hF, ↓reduceIte, one_div, infDist_zero_of_mem hx, inv_nonneg, Nat.ofNat_nonneg,
      inf_of_le_right]

/-- The function `cap F` is positive off a closed set `F`. -/
theorem cap_pos {F : Set X} (hF : IsClosed F) {x : X} (hx : x ∉ F) : 0 < cap F x := by
  unfold cap
  split_ifs with h
  · norm_num
  · exact lt_min (by norm_num) ((hF.notMem_iff_infDist_pos (Set.ne_empty_iff_nonempty.1 h)).1 hx)

/-- The function `cap F` is `1`-Lipschitz. -/
theorem dist_cap_le (F : Set X) (x y : X) : dist (cap F x) (cap F y) ≤ dist x y := by
  have hL : LipschitzWith 1 (cap F) := by
    unfold cap
    split_ifs
    · exact (LipschitzWith.const _).weaken (by norm_num)
    · exact (lipschitz_infDist_pt F).const_min _
  simpa only [ge_iff_le, NNReal.coe_one, one_mul] using hL.dist_le_mul x y

/-- The function `cap F` is continuous. -/
theorem continuous_cap (F : Set X) : Continuous (cap F) :=
  continuous_iff_continuousAt.2 fun x =>
    Metric.tendsto_nhds.2 fun ε hε => Metric.eventually_nhds_iff.2
      ⟨ε, hε, fun y hy => (dist_cap_le F y x).trans_lt hy⟩

/-- A peak of height `1` at `q`, equal to `-b` outside the ball `B(q, r)` when `0 ≤ b ≤ 1 / 4`. -/
noncomputable def bump (q : X) (r : ℝ) (b : X → ℝ) (x : X) : ℝ :=
  max (1 - 5 / 4 / r * dist x q) (- b x)

/-- Outside the ball `B(q, r)`, `bump q r b` equals `-b` when `b ≤ 1 / 4`. -/
theorem bump_eq_of_le {q : X} {r : ℝ} (hr : 0 < r) {b : X → ℝ} {x : X} (hb : b x ≤ 1 / 4)
    (h : r ≤ dist x q) : bump q r b x = - b x := by
  unfold bump
  refine max_eq_right ?_
  have : 5 / 4 ≤ 5 / 4 / r * dist x q := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hr]
    nlinarith
  linarith

/-- The function `bump q r b` takes the value `1` at `q` when `b q ≥ 0`. -/
theorem bump_self (q : X) (r : ℝ) {b : X → ℝ} (hb : 0 ≤ b q) : bump q r b q = 1 := by
  unfold bump
  rw [dist_self, mul_zero, sub_zero]
  exact max_eq_left (by linarith)

/-- The function `bump q r b` takes values in `[-1/4, 1]` when `0 ≤ b ≤ 1 / 4`. -/
theorem bump_mem (q : X) {r : ℝ} (hr : 0 < r) {b : X → ℝ} {x : X} (hb₀ : 0 ≤ b x)
    (hb₁ : b x ≤ 1 / 4) : - (1 / 4) ≤ bump q r b x ∧ bump q r b x ≤ 1 := by
  unfold bump
  refine ⟨le_max_of_le_right (by linarith), max_le ?_ (by linarith)⟩
  have : 0 ≤ 5 / 4 / r * dist x q := by positivity
  linarith

/-- The function `bump q r b` is continuous when `b` is. -/
theorem continuous_bump (q : X) (r : ℝ) {b : X → ℝ} (hb : Continuous b) :
    Continuous (bump q r b) :=
  (continuous_const.sub (continuous_const.mul (continuous_id.dist continuous_const))).max hb.neg

end Metric

end TopologyByExample.OpenProblems.Solutions.TbeOp1835

end

end _Consolidated_007

-- Source: TbeOp3116/BaireCopy.lean
section _Consolidated_008

/-!
# A closed copy of the Baire space in `c₀` with the pointwise topology

Let `c₀(ℕ × ℕ)` be the space of real functions on `ℕ × ℕ` tending to `0` along the cofinite filter,
with the topology of pointwise convergence. We give an explicit closed embedding of the Baire space
`ℕ → ℕ` into it: a sequence `α` goes to the function whose `n`-th row is `1 / (n + 1)` at the
places `m < α n` and `0` elsewhere. The image is closed because a pointwise limit of such
functions has rows of the form `1 / (n + 1)` times the indicator of an initial segment of `ℕ`, and
an infinite such row is incompatible with tending to `0`.

This is an explicit instance of Hurewicz's theorem that a non-`σ`-compact analytic space contains
a closed copy of the irrationals, the step used by Krupski and Marciszewski (arXiv:1503.04229,
proof of Proposition 5.4) for the function space of a convergent sequence; the explicit embedding
is the agents' own replacement for the appeal to Hurewicz's theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3116

/-- The set of real functions on `ℕ × ℕ` tending to `0` along the cofinite filter. -/
def c0Set : Set (ℕ × ℕ → ℝ) := {x | Tendsto x cofinite (𝓝 0)}

/-- The space `c₀(ℕ × ℕ)` with the topology of pointwise convergence. -/
abbrev C0 : Type := ↥c0Set

/-- The height of the `n`-th row of the embedding, `1 / (n + 1)`. -/
noncomputable def coef (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- The row heights are positive. -/
theorem coef_pos (n : ℕ) : 0 < coef n := by
  unfold coef; positivity

/-- The function attached to `α : ℕ → ℕ`: row `n` is `coef n` below `α n` and `0` elsewhere. -/
noncomputable def baireVec (α : ℕ → ℕ) : ℕ × ℕ → ℝ :=
  fun p => if p.2 < α p.1 then coef p.1 else 0

/-- The function attached to `α` tends to `0` along the cofinite filter. -/
theorem baireVec_mem (α : ℕ → ℕ) : baireVec α ∈ c0Set := by
  refine Metric.tendsto_nhds.2 fun ε hε => ?_
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  set B : ℕ := ∑ n ∈ Finset.range N, α n
  refine eventually_cofinite.2 ((Set.finite_Iio N).prod (Set.finite_Iio B) |>.subset ?_)
  rintro ⟨n, m⟩ hp
  simp only [mem_ofPred_eq, Real.dist_eq, sub_zero, not_lt, baireVec] at hp
  split_ifs at hp with hm
  · have hnN : n < N := by
      by_contra h
      have : coef n ≤ 1 / ((N : ℝ) + 1) := by
        unfold coef
        gcongr
        exact_mod_cast not_lt.1 h
      rw [abs_of_pos (coef_pos n)] at hp
      linarith
    refine ⟨hnN, ?_⟩
    have : α n ≤ B := Finset.single_le_sum (fun _ _ => Nat.zero_le _)
      (Finset.mem_range.2 hnN)
    exact lt_of_lt_of_le hm this
  · simp only [abs_zero] at hp; linarith

/-- The embedding of the Baire space into `c₀(ℕ × ℕ)`. -/
noncomputable def baireEmb (α : ℕ → ℕ) : C0 := ⟨baireVec α, baireVec_mem α⟩

/-- `baireVec` is continuous for the product topologies. -/
theorem continuous_baireVec : Continuous baireVec := by
  refine continuous_pi fun p => ?_
  exact (continuous_of_discreteTopology (f := fun a : ℕ => if p.2 < a then coef p.1 else 0)).comp
    (continuous_apply p.1)

/-- Row `n` of `baireVec α` vanishes at the place `α n`. -/
theorem baireVec_apply_self (α : ℕ → ℕ) (n : ℕ) : baireVec α (n, α n) = 0 := by
  simp only [baireVec, lt_self_iff_false, ↓reduceIte]

private theorem eq_of_close {α β : ℕ → ℕ} {n : ℕ}
    (h1 : dist (baireVec β (n, α n)) (baireVec α (n, α n)) < coef n / 2)
    (h2 : dist (baireVec β (n, α n - 1)) (baireVec α (n, α n - 1)) < coef n / 2) :
    β n = α n := by
  have hc := coef_pos n
  rw [baireVec_apply_self, Real.dist_eq, sub_zero] at h1
  have hle : β n ≤ α n := by
    by_contra h
    have : baireVec β (n, α n) = coef n := by simp only [baireVec, not_le.1 h, ↓reduceIte]
    rw [this, abs_of_pos hc] at h1
    linarith
  rcases Nat.eq_zero_or_pos (α n) with h0 | hpos
  · omega
  · have hα : baireVec α (n, α n - 1) = coef n := by simp [baireVec]; omega
    rw [hα, Real.dist_eq] at h2
    have : α n - 1 < β n := by
      by_contra h
      have : baireVec β (n, α n - 1) = 0 := by simp only [baireVec, ite_eq_right_iff]; omega
      rw [this, zero_sub, abs_neg, abs_of_pos hc] at h2
      linarith
    omega

/-- `baireVec` is an inducing map. -/
theorem isInducing_baireVec : Topology.IsInducing baireVec := by
  refine Topology.isInducing_iff_nhds.2 fun α => le_antisymm
    (continuous_baireVec.tendsto α).le_comap ?_
  conv_rhs => rw [nhds_pi]
  rw [Filter.le_pi]
  intro n
  rw [nhds_discrete ℕ, tendsto_pure]
  have hc : 0 < coef n / 2 := by have := coef_pos n; positivity
  have e1 := Metric.tendsto_nhds.1 ((continuous_apply (n, α n)).tendsto (baireVec α)) _ hc
  have e2 := Metric.tendsto_nhds.1 ((continuous_apply (n, α n - 1)).tendsto (baireVec α)) _ hc
  exact ((e1.and e2).comap baireVec).mono fun β hβ => eq_of_close hβ.1 hβ.2

/-- `baireVec` is injective. -/
theorem baireVec_injective : Function.Injective baireVec :=
  isInducing_baireVec.injective

/-- The map `baireEmb` is a topological embedding. -/
theorem isEmbedding_baireEmb : Topology.IsEmbedding baireEmb := by
  refine ⟨?_, fun α β h => baireVec_injective (congrArg Subtype.val h)⟩
  exact (Topology.IsInducing.subtypeVal.of_comp_iff).1 isInducing_baireVec

/-- The rows of points of the image: `coef n` times the indicator of a down-closed set. -/
def goodSet : Set C0 :=
  ⋂ n : ℕ, ⋂ m : ℕ, ({x : C0 | x.val (n, m) = 0} ∪ {x | x.val (n, m) = coef n}) ∩
    ({x : C0 | x.val (n, m + 1) = 0} ∪ {x | x.val (n, m) = coef n})

/-- `goodSet` is closed in `c₀(ℕ × ℕ)`. -/
theorem isClosed_goodSet : IsClosed goodSet := by
  have hc : ∀ p : ℕ × ℕ, Continuous fun x : C0 => x.val p :=
    fun p => (continuous_apply p).comp continuous_subtypeVal
  refine isClosed_iInter fun n => isClosed_iInter fun m => ?_
  exact ((isClosed_eq (hc _) continuous_const).union (isClosed_eq (hc _) continuous_const)).inter
    ((isClosed_eq (hc _) continuous_const).union (isClosed_eq (hc _) continuous_const))

/-- The image of `baireEmb` is exactly `goodSet`. -/
theorem range_baireEmb : range baireEmb = goodSet := by
  ext x
  simp only [goodSet, mem_iInter, mem_inter_iff, mem_union, mem_ofPred_eq, mem_range]
  constructor
  · rintro ⟨α, rfl⟩ n m
    simp only [baireEmb, baireVec]
    refine ⟨by split_ifs <;> simp, ?_⟩
    by_cases h : m + 1 < α n
    · right; simp only [show m < α n by omega, ↓reduceIte]
    · left; simp only [h, ↓reduceIte]
  · intro hx
    have hrow : ∀ n, ∃ m, x.val (n, m) = 0 := by
      intro n
      by_contra! h
      have hall : ∀ m, x.val (n, m) = coef n := fun m => ((hx n m).1.resolve_left (h m))
      have hev := Metric.tendsto_nhds.1 x.property (coef n) (coef_pos n)
      have hfin := eventually_cofinite.1 hev
      apply (Set.infinite_of_injective_forall_mem (f := fun m : ℕ => (n, m))
        (fun a b h => by simpa only [Prod.mk.injEq, true_and] using h) _) hfin
      intro m
      simp only [dist_zero_right, Real.norm_eq_abs, not_lt, mem_ofPred_eq, hall m,
          abs_of_pos (coef_pos n), Std.le_refl]
    classical
    let α : ℕ → ℕ := fun n => Nat.find (hrow n)
    refine ⟨α, Subtype.ext (funext fun ⟨n, m⟩ => ?_)⟩
    simp only [baireEmb, baireVec]
    split_ifs with hm
    · exact ((hx n m).1.resolve_left (Nat.find_min (hrow n) hm)).symm
    · have hz : ∀ k, α n ≤ k → x.val (n, k) = 0 := by
        intro k hk
        induction k, hk using Nat.le_induction with
        | base => exact Nat.find_spec (hrow n)
        | succ k _ ih =>
          refine (hx n k).2.resolve_right fun h => ?_
          rw [ih] at h
          exact (coef_pos n).ne h
      exact (hz m (not_lt.1 hm)).symm

/-- The Baire space embeds as a closed subspace of `c₀(ℕ × ℕ)`. -/
theorem isClosedEmbedding_baireEmb : Topology.IsClosedEmbedding baireEmb :=
  ⟨isEmbedding_baireEmb, by rw [range_baireEmb]; exact isClosed_goodSet⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3116

end

end _Consolidated_008

-- Source: TbeOp3948/Construction.lean
section _Consolidated_009

/-!
# A quasigroup with continuous multiplication and separately continuous divisions

This file answers van Douwen's question from Pearl (ed.), *Problems from Topology Proceedings*,
Topology Atlas 2003, Contributed Problems L5(2): is there a quasigroup carrying a topology in
which the multiplication is jointly continuous and both divisions are separately continuous but
not jointly continuous? The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2
Astra) asked for help on this problem, and checked by the agents and by Lean. Not claimed as
new. Not checked by a human.

Let `S = ℤ^ℕ` with the product of discrete topologies, and say that `s` lies in the `k`-th
piece `C k` when its first nonzero coordinate is the `k`-th one. Let `V` be the group of
finitely supported real sequences with the sup norm. For `s a : S` the map `H s a : V → V`
multiplies the `k`-th coordinate by `1 / (k + 2)` whenever `s` and `a` both lie in `C k`, and
fixes the other coordinates. On `G = S × V` put
* `(s, x) * (t, y) = (s + t, x + H s (s + t) y)`,
* `ldiv (s, x) (a, b) = (a - s, (H s a)⁻¹ (b - x))`,
* `rdiv (a, b) (t, y) = (a - t, b - H (a - t) a y)`.

Since every `H s a` is a sup-norm contraction and `(s, a) ↦ H s a y` is locally constant for
each finitely supported `y`, the multiplication and `rdiv` are jointly continuous. For fixed `s`
at most one piece contains `s`, so `(H s a)⁻¹` is bounded and locally constant in `a`; hence
`ldiv` is separately continuous. Along `c n = Pi.single n 1 → 0` we have
`ldiv (c n, 0) (c n, H (c n) (c n) e n) = (0, e n)`, where `e n` is the `n`-th unit vector
and `H (c n) (c n) e n = e n / (n + 2) → 0`, so `ldiv` is not jointly continuous.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3948

/-! ### The coordinate group `S` and its pieces -/

/-- The group `S = ℤ^ℕ` with the product of discrete topologies. -/
abbrev S : Type := ℕ → ℤ

/-- `s` lies in the `k`-th piece: its first nonzero coordinate is the `k`-th one. -/
def InC (k : ℕ) (s : S) : Prop := s k ≠ 0 ∧ ∀ j < k, s j = 0

/-- A point of `S` lies in at most one piece. -/
theorem InC.unique {k l : ℕ} {s : S} (hk : InC k s) (hl : InC l s) : k = l := by
  rcases lt_trichotomy k l with h | h | h
  · exact absurd (hl.2 k h) hk.1
  · exact h
  · exact absurd (hk.2 l h) hl.1

/-- Each piece is clopen: near any point, membership in the `k`-th piece does not change. -/
theorem eventually_inC_iff (k : ℕ) (s₀ : S) : ∀ᶠ s in 𝓝 s₀, (InC k s ↔ InC k s₀) := by
  have h : ∀ᶠ s in 𝓝 s₀, ∀ j ∈ Finset.range (k + 1), s j = s₀ j := by
    rw [eventually_all_finset]
    intro j _
    exact ((continuous_apply j).tendsto s₀).eventually ((isOpen_discrete {s₀ j}).mem_nhds rfl)
  filter_upwards [h] with s hs
  have e : ∀ j ≤ k, s j = s₀ j := fun j hj => hs j (Finset.mem_range_succ_iff.2 hj)
  unfold InC
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨by rwa [← e k le_rfl], fun j hj => by rw [← e j hj.le]; exact h2 j hj⟩
  · rintro ⟨h1, h2⟩
    exact ⟨by rwa [e k le_rfl], fun j hj => by rw [e j hj.le]; exact h2 j hj⟩

/-! ### The group `V` of finitely supported sequences -/

/-- The finitely supported bounded real sequences. -/
def finSub : AddSubgroup (ℕ →ᵇ ℝ) where
  carrier := {f | ∃ N, ∀ k, N ≤ k → f k = 0}
  add_mem' := by
    rintro f g ⟨M, hf⟩ ⟨N, hg⟩
    exact ⟨max M N, fun k hk => by
      simp only [add_apply, hf k (le_of_max_le_left hk), hg k (le_of_max_le_right hk), add_zero]⟩
  zero_mem' := ⟨0, fun _ _ => rfl⟩
  neg_mem' := by
    rintro f ⟨N, hf⟩
    exact ⟨N, fun k hk => by simp only [neg_apply, hf k hk, neg_zero]⟩

/-- The group `V` of finitely supported real sequences with the sup norm. -/
abbrev V : Type := ↥finSub

/-- The `k`-th coordinate of an element of `V`. -/
abbrev V.coord (y : V) (k : ℕ) : ℝ := (y : ℕ →ᵇ ℝ) k

/-- The element of `V` given by a finitely supported sequence. -/
noncomputable def ofFin (f : ℕ → ℝ) (h : ∃ N, ∀ k, N ≤ k → f k = 0) : V :=
  ⟨BoundedContinuousFunction.mkOfDiscrete f (2 * ∑ k ∈ Finset.range h.choose, |f k|) (by
    have hb : ∀ k, |f k| ≤ ∑ k ∈ Finset.range h.choose, |f k| := by
      intro k
      by_cases hk : k < h.choose
      · exact Finset.single_le_sum (f := fun k => |f k|) (fun _ _ => abs_nonneg _)
          (Finset.mem_range.2 hk)
      · rw [h.choose_spec k (not_lt.1 hk), abs_zero]
        exact Finset.sum_nonneg fun _ _ => abs_nonneg _
    intro x y
    have := dist_triangle (f x) 0 (f y)
    simp only [Real.dist_eq, sub_zero, zero_sub, abs_neg] at this
    rw [Real.dist_eq]
    linarith [hb x, hb y]), h⟩

/-- The coordinates of the zero vector vanish. -/
@[simp] theorem coord_zero (k : ℕ) : (0 : V).coord k = 0 := rfl

/-- The coordinates of a difference are the differences of the coordinates. -/
@[simp] theorem coord_sub (y z : V) (k : ℕ) : (y - z).coord k = y.coord k - z.coord k := rfl

/-- The coordinates of a sum are the sums of the coordinates. -/
@[simp] theorem coord_add (y z : V) (k : ℕ) : (y + z).coord k = y.coord k + z.coord k := rfl

/-- The coordinates of `ofFin f h` are the values of `f`. -/
@[simp] theorem ofFin_coord (f : ℕ → ℝ) (h : ∃ N, ∀ k, N ≤ k → f k = 0) (k : ℕ) :
    (ofFin f h).coord k = f k := rfl

/-- Two elements of `V` with the same coordinates are equal. -/
theorem V.ext' {y z : V} (h : ∀ k, y.coord k = z.coord k) : y = z :=
  Subtype.ext (BoundedContinuousFunction.ext h)

/-- Coordinatewise multiplication of an element of `V` by a real sequence. -/
noncomputable def scale (w : ℕ → ℝ) (y : V) : V :=
  ofFin (fun k => w k * y.coord k) (by
    obtain ⟨N, hN⟩ := y.property
    exact ⟨N, fun k hk => by simp only [hN k hk, mul_zero]⟩)

/-- The coordinates of `scale w y`. -/
@[simp] theorem scale_coord (w : ℕ → ℝ) (y : V) (k : ℕ) :
    (scale w y).coord k = w k * y.coord k := rfl

/-- Scaling by mutually inverse multipliers cancels. -/
theorem scale_scale {w w' : ℕ → ℝ} (h : ∀ k, w k * w' k = 1) (y : V) :
    scale w (scale w' y) = y :=
  V.ext' fun k => by simp only [scale_coord, ← mul_assoc, h, one_mul]

/-- Scaling fixes the zero vector. -/
theorem scale_zero (w : ℕ → ℝ) : scale w 0 = 0 :=
  V.ext' fun k => by simp only [scale_coord, coord_zero, mul_zero]

/-- Coordinatewise multiplication, jointly in the multiplier and the vector, is continuous as
soon as the multipliers are locally bounded and each coordinate of them is locally constant. -/
theorem continuous_scale {X : Type*} [TopologicalSpace X] (w : X → ℕ → ℝ)
    (hB : ∀ x₀, ∃ B, ∀ᶠ x in 𝓝 x₀, ∀ k, |w x k| ≤ B)
    (hloc : ∀ x₀ k, ∀ᶠ x in 𝓝 x₀, w x k = w x₀ k) :
    Continuous (fun p : X × V => scale (w p.1) p.2) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨x₀, y₀⟩
  obtain ⟨B, hB⟩ := hB x₀
  obtain ⟨N, hN⟩ := y₀.property
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  have hB' : 0 < |B| + 1 := by positivity
  have h1 : ∀ᶠ p : X × V in 𝓝 (x₀, y₀),
      (∀ k, |w p.1 k| ≤ B) ∧ ∀ k ∈ Finset.range N, w p.1 k = w x₀ k :=
    (continuous_fst.tendsto (x₀, y₀)).eventually
      (hB.and ((eventually_all_finset _).2 fun k _ => hloc x₀ k))
  have h2 : ∀ᶠ p : X × V in 𝓝 (x₀, y₀), dist p.2 y₀ < ε / (|B| + 1) :=
    (continuous_snd.tendsto (x₀, y₀)).eventually (Metric.ball_mem_nhds _ (div_pos hε hB'))
  filter_upwards [h1, h2] with ⟨x, y⟩ ⟨hb, hl⟩ hd
  have key : dist (scale (w x) y) (scale (w x₀) y₀) ≤ (|B| + 1) * dist y y₀ := by
    rw [Subtype.dist_eq, BoundedContinuousFunction.dist_le (by positivity)]
    intro k
    have hwk : w x k * y₀.coord k = w x₀ k * y₀.coord k := by
      by_cases hk : k < N
      · rw [hl k (Finset.mem_range.2 hk)]
      · simp only [V.coord, hN k (not_lt.1 hk), mul_zero]
    have hy := BoundedContinuousFunction.dist_coe_le_dist (f := (y : ℕ →ᵇ ℝ)) (g := y₀) k
    rw [Real.dist_eq] at hy
    change dist ((scale (w x) y).coord k) ((scale (w x₀) y₀).coord k) ≤ _
    rw [scale_coord, scale_coord, ← hwk, Real.dist_eq, ← mul_sub, abs_mul, Subtype.dist_eq]
    exact mul_le_mul (by linarith [hb k, le_abs_self B]) hy (abs_nonneg _) hB'.le
  calc dist (scale (w x) y) (scale (w x₀) y₀) ≤ (|B| + 1) * dist y y₀ := key
    _ < (|B| + 1) * (ε / (|B| + 1)) := mul_lt_mul_of_pos_left hd hB'
    _ = ε := by field_simp

/-! ### The multipliers -/

open scoped Classical in
/-- The multiplier of `H s a`: coordinate `k` is multiplied by `1 / (k + 2)` when `s` and `a`
both lie in the `k`-th piece, and by `1` otherwise. -/
noncomputable def mult (s a : S) (k : ℕ) : ℝ := if InC k s ∧ InC k a then 1 / ((k : ℝ) + 2) else 1

open scoped Classical in
/-- The multiplier of the inverse of `H s a`. -/
noncomputable def invMult (s a : S) (k : ℕ) : ℝ := if InC k s ∧ InC k a then (k : ℝ) + 2 else 1

/-- The two multipliers are inverse to each other. -/
theorem mult_mul_invMult (s a : S) (k : ℕ) : mult s a k * invMult s a k = 1 := by
  unfold mult invMult
  split_ifs
  · exact one_div_mul_cancel (by positivity)
  · exact one_mul 1

/-- The two multipliers are inverse to each other. -/
theorem invMult_mul_mult (s a : S) (k : ℕ) : invMult s a k * mult s a k = 1 := by
  rw [mul_comm, mult_mul_invMult]

/-- The inverse multiplier is symmetric in its two arguments. -/
theorem invMult_comm (s a : S) : invMult s a = invMult a s := by
  funext k
  unfold invMult
  split_ifs <;> tauto

/-- Every multiplier of `H s a` has absolute value at most `1`. -/
theorem abs_mult_le (s a : S) (k : ℕ) : |mult s a k| ≤ 1 := by
  unfold mult
  split_ifs
  · rw [abs_of_pos (by positivity), div_le_one (by positivity)]
    linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
  · simp only [abs_one, Std.le_refl]

/-- For fixed `s`, the inverse multipliers are bounded, since `s` lies in at most one piece. -/
theorem invMult_bounded (s : S) : ∃ B, ∀ a k, |invMult s a k| ≤ B := by
  by_cases h : ∃ n, InC n s
  · obtain ⟨n, hn⟩ := h
    refine ⟨(n : ℝ) + 2, fun a k => ?_⟩
    unfold invMult
    split_ifs with hk
    · rw [hk.1.unique hn, abs_of_pos (by positivity)]
    · rw [abs_one]
      linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  · refine ⟨1, fun a k => ?_⟩
    unfold invMult
    split_ifs with hk
    · exact absurd ⟨k, hk.1⟩ h
    · rw [abs_one]

/-- Each coordinate of the multiplier of `H s a` is locally constant in `(s, a)`. -/
theorem eventually_mult_eq (s₀ a₀ : S) (k : ℕ) :
    ∀ᶠ p : S × S in 𝓝 (s₀, a₀), mult p.1 p.2 k = mult s₀ a₀ k := by
  filter_upwards [(continuous_fst.tendsto (s₀, a₀)).eventually (eventually_inC_iff k s₀),
    (continuous_snd.tendsto (s₀, a₀)).eventually (eventually_inC_iff k a₀)] with p h1 h2
  unfold mult
  split_ifs <;> tauto

/-- Each coordinate of the inverse multiplier is locally constant in the second argument. -/
theorem eventually_invMult_eq (s a₀ : S) (k : ℕ) :
    ∀ᶠ a in 𝓝 a₀, invMult s a k = invMult s a₀ k := by
  filter_upwards [eventually_inC_iff k a₀] with a h
  unfold invMult
  split_ifs <;> tauto

/-- The map `(s, a, y) ↦ H s a y` is continuous. -/
theorem continuous_scale_mult :
    Continuous (fun p : (S × S) × V => scale (mult p.1.1 p.1.2) p.2) :=
  continuous_scale (fun p : S × S => mult p.1 p.2)
    (fun _ => ⟨1, Eventually.of_forall fun p k => abs_mult_le p.1 p.2 k⟩)
    (fun p k => eventually_mult_eq p.1 p.2 k)

/-- For fixed `s`, the map `(a, z) ↦ (H s a)⁻¹ z` is continuous. -/
theorem continuous_scale_invMult (s : S) :
    Continuous (fun p : S × V => scale (invMult s p.1) p.2) := by
  obtain ⟨B, hB⟩ := invMult_bounded s
  exact continuous_scale (fun a => invMult s a)
    (fun _ => ⟨B, Eventually.of_forall fun a k => hB a k⟩)
    (fun a k => eventually_invMult_eq s a k)

/-! ### The quasigroup -/

/-- The underlying space `G = S × V` of the quasigroup. -/
abbrev G : Type := S × V

/-- The multiplication `(s, x) * (t, y) = (s + t, x + H s (s + t) y)`. -/
noncomputable def mul (p q : G) : G := (p.1 + q.1, p.2 + scale (mult p.1 (p.1 + q.1)) q.2)

/-- The left division: `ldiv b a` is the unique `x` with `mul b x = a`. -/
noncomputable def ldiv (p q : G) : G := (q.1 - p.1, scale (invMult p.1 q.1) (q.2 - p.2))

/-- The right division: `rdiv a b` is the unique `x` with `mul x b = a`. -/
noncomputable def rdiv (p q : G) : G := (p.1 - q.1, p.2 - scale (mult (p.1 - q.1) p.1) q.2)

/-- `mul (rdiv a b) b = a`. -/
theorem mul_rdiv (a b : G) : mul (rdiv a b) b = a := by
  obtain ⟨a₁, a₂⟩ := a
  simp only [mul, rdiv, sub_add_cancel]

/-- `rdiv a b` is the only solution of `mul x b = a`. -/
theorem eq_rdiv_of_mul_eq {a b x : G} (h : mul x b = a) : x = rdiv a b := by
  subst h
  obtain ⟨x₁, x₂⟩ := x
  simp only [rdiv, mul, add_sub_cancel_right]

/-- `mul b (ldiv b a) = a`. -/
theorem mul_ldiv (a b : G) : mul b (ldiv b a) = a := by
  obtain ⟨a₁, a₂⟩ := a
  simp only [mul, ldiv, add_sub_cancel, scale_scale (mult_mul_invMult _ _)]

/-- `ldiv b a` is the only solution of `mul b x = a`. -/
theorem eq_ldiv_of_mul_eq {a b x : G} (h : mul b x = a) : x = ldiv b a := by
  subst h
  obtain ⟨x₁, x₂⟩ := x
  simp only [ldiv, mul, add_sub_cancel_left, scale_scale (invMult_mul_mult _ _)]

/-- The multiplication is jointly continuous. -/
theorem continuous_mul' : Continuous (fun p : G × G => mul p.1 p.2) := by
  have h := continuous_scale_mult.comp
    (by fun_prop : Continuous fun p : G × G => ((p.1.1, p.1.1 + p.2.1), p.2.2))
  exact (by fun_prop : Continuous fun p : G × G => p.1.1 + p.2.1).prodMk
    ((by fun_prop : Continuous fun p : G × G => p.1.2).add h)

/-- The right division is jointly continuous. -/
theorem continuous_rdiv : Continuous (fun p : G × G => rdiv p.1 p.2) := by
  have h := continuous_scale_mult.comp
    (by fun_prop : Continuous fun p : G × G => ((p.1.1 - p.2.1, p.1.1), p.2.2))
  exact (by fun_prop : Continuous fun p : G × G => p.1.1 - p.2.1).prodMk
    ((by fun_prop : Continuous fun p : G × G => p.1.2).sub h)

/-- The left division is continuous in its second argument. -/
theorem continuous_ldiv_right (p : G) : Continuous (fun q => ldiv p q) := by
  have h := (continuous_scale_invMult p.1).comp
    (by fun_prop : Continuous fun q : G => (q.1, q.2 - p.2))
  exact (by fun_prop : Continuous fun q : G => q.1 - p.1).prodMk h

/-- The left division is continuous in its first argument. -/
theorem continuous_ldiv_left (q : G) : Continuous (fun p => ldiv p q) := by
  have h := (continuous_scale_invMult q.1).comp
    (by fun_prop : Continuous fun p : G => (p.1, q.2 - p.2))
  refine (by fun_prop : Continuous fun p : G => q.1 - p.1).prodMk ?_
  convert h using 2 with p
  simp only [Function.comp_apply, invMult_comm]

/-! ### The left division is not jointly continuous -/

/-- The `n`-th unit vector of `V`. -/
noncomputable def unitVec (n : ℕ) : V :=
  ofFin (Pi.single n 1) ⟨n + 1, fun k hk => Pi.single_eq_of_ne (by omega) 1⟩

/-- The point of `S` whose only nonzero coordinate is a `1` at place `n`. -/
def c (n : ℕ) : S := Pi.single n 1

/-- The point `c n` lies in the `n`-th piece. -/
theorem inC_c (n : ℕ) : InC n (c n) :=
  ⟨by simp [c], fun j hj => Pi.single_eq_of_ne (by omega) 1⟩

/-- The points `c n` tend to `0` in `S`. -/
theorem tendsto_c : Tendsto c atTop (𝓝 0) := by
  refine tendsto_pi_nhds.2 fun j => tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop j] with n hn
  have : j ≠ n := by omega
  simp only [Pi.zero_apply, c, ne_eq, this, not_false_eq_true, Pi.single_eq_of_ne]

/-- The vectors `H (c n) (c n) (e n) = e n / (n + 2)` tend to `0`. -/
theorem tendsto_scale_unitVec :
    Tendsto (fun n => scale (mult (c n) (c n)) (unitVec n)) atTop (𝓝 0) := by
  rw [tendsto_iff_dist_tendsto_zero]
  refine squeeze_zero (fun _ => dist_nonneg) (fun n => ?_)
    tendsto_one_div_add_atTop_nhds_zero_nat
  rw [Subtype.dist_eq, BoundedContinuousFunction.dist_le (by positivity)]
  intro k
  change dist ((scale (mult (c n) (c n)) (unitVec n)).coord k) ((0 : V).coord k) ≤ _
  rw [scale_coord, coord_zero, Real.dist_eq, sub_zero]
  by_cases hk : k = n
  · subst hk
    have hm : mult (c k) (c k) k = 1 / ((k : ℝ) + 2) := by
      unfold mult
      split_ifs with h
      · rfl
      · exact absurd ⟨inC_c k, inC_c k⟩ h
    simp only [unitVec, ofFin_coord, Pi.single_eq_same, mul_one, hm]
    rw [abs_of_pos (by positivity)]
    gcongr
    norm_num
  · have : (unitVec n).coord k = 0 := by simp only [unitVec, ofFin_coord, Pi.single_eq_of_ne hk]
    rw [this, mul_zero, abs_zero]
    positivity

/-- The left division is not jointly continuous. -/
theorem not_continuous_ldiv : ¬ Continuous (fun p : G × G => ldiv p.1 p.2) := by
  intro hc
  have hu : Tendsto (fun n => (((c n, 0), (c n, scale (mult (c n) (c n)) (unitVec n))) : G × G))
      atTop (𝓝 ((0, 0), (0, 0))) :=
    (tendsto_c.prodMk_nhds tendsto_const_nhds).prodMk_nhds
      (tendsto_c.prodMk_nhds tendsto_scale_unitVec)
  have h := (continuous_snd.tendsto _).comp ((hc.tendsto _).comp hu)
  have e1 : ∀ n, (ldiv (c n, 0) (c n, scale (mult (c n) (c n)) (unitVec n))).2 = unitVec n :=
    fun n => by simp only [ldiv, sub_self, sub_zero, scale_scale (invMult_mul_mult _ _)]
  have e0 : (ldiv ((0 : S), (0 : V)) ((0 : S), (0 : V))).2 = 0 := by
    simp only [ldiv, sub_self, scale_zero]
  simp only [Function.comp_def, e1, e0] at h
  obtain ⟨n, hn⟩ := (Metric.tendsto_atTop.1 h) 1 one_pos
  have h1 := BoundedContinuousFunction.dist_coe_le_dist (f := (unitVec n : ℕ →ᵇ ℝ))
    (g := ((0 : V) : ℕ →ᵇ ℝ)) n
  have h2 : dist ((unitVec n : ℕ →ᵇ ℝ) n) (((0 : V) : ℕ →ᵇ ℝ) n) = 1 := by
    change dist ((unitVec n).coord n) ((0 : V).coord n) = 1
    simp only [unitVec, ofFin_coord, Pi.single_eq_same, coord_zero, dist_zero_right, norm_one]
  rw [← Subtype.dist_eq] at h1
  linarith [hn n le_rfl]

end TopologyByExample.OpenProblems.Solutions.TbeOp3948

end

end _Consolidated_009

-- Source: TbeOp4484/Orbits.lean
section _Consolidated_010

/-!
# Orbit spaces of continuous involutions

Represent each orbit as a compact subset of the original space. Its quotient topology
agrees with the induced Vietoris topology, and saturation by the involution preserves
open sets.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4484

/-- A nonidentity continuous involution on a compact Hausdorff space gives a finite-to-one
open continuous surjection onto a Hausdorff space which identifies at least two points. -/
theorem exists_open_orbit_map {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (r : X → X) (hr : Continuous r) (hi : Function.Involutive r) (hn : ∃ x, r x ≠ x) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y), T2Space Y ∧ Continuous f ∧
      IsOpenMap f ∧ Function.Surjective f ∧ (∀ y, (f ⁻¹' {y}).Finite) ∧ ¬ Function.Injective f := by
  let O (x : X) : NonemptyCompacts X := {x} ⊔ {r x}
  have ho : Continuous O := NonemptyCompacts.continuous_singleton.sup
    (NonemptyCompacts.continuous_singleton.comp hr)
  have hmem (x y : X) : x ∈ O y ↔ x = y ∨ x = r y := Iff.rfl
  have hor (x : X) : O (r x) = O x := by simp only [hi x, sup_comm, O]
  let f := rangeFactorization O
  have hf : Continuous f := ho.subtype_mk _
  have hs : Function.Surjective f := rangeFactorization_surjective
  have hid {x y : X} (h : f x = f y) : x = y ∨ x = r y :=
    (hmem x y).mp (by
      rw [← show O x = O y from congrArg Subtype.val h]
      exact (hmem x x).mpr (Or.inl rfl))
  refine ⟨range O, inferInstance, f, inferInstance, hf, ?_, hs, ?_, ?_⟩
  · intro U hU
    apply (IsQuotientMap.of_surjective_continuous hs hf).isCoinducing.isOpen_preimage.mp
    have he : f ⁻¹' (f '' U) = U ∪ r ⁻¹' U := by
      ext x
      constructor
      · rintro ⟨y, hy, h⟩
        rcases hid h with rfl | he
        · exact Or.inl hy
        · exact Or.inr (show r x ∈ U from he ▸ hy)
      · rintro (hx | hx)
        · exact mem_image_of_mem f hx
        · exact ⟨r x, hx, Subtype.ext (hor x)⟩
    exact he ▸ hU.union (hU.preimage hr)
  · rintro ⟨_, ⟨x, rfl⟩⟩
    apply (finite_singleton x |>.insert (r x)).subset
    intro y hy
    rcases hid (show f y = f x from hy) with rfl | rfl <;> simp
  · obtain ⟨x, hx⟩ := hn
    exact fun h ↦ hx (h (Subtype.ext (hor x) : f (r x) = f x))

end TopologyByExample.OpenProblems.Solutions.TbeOp4484

end

end _Consolidated_010

-- Source: TbeOp4648/CompleteGauge.lean
section _Consolidated_011

/-!
# An isolated zero-distance class

Baire category gives a uniformly isolated zero-distance class in every complete
pseudometric on a nonempty countable set.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4648

/-- Some zero-distance equivalence class of a complete pseudometric on a countable set
is uniformly separated from its complement. -/
theorem exists_isolated_class {X : Type*} [Nonempty X] [Countable X] (p : X → X → ℝ)
    (hdiag : ∀ x, p x x = 0) (hsym : ∀ x y, p x y = p y x)
    (htri : ∀ x y z, p x z ≤ p x y + p y z)
    (hcomplete : ∀ s : ℕ → X,
      (∀ ε : ℝ, 0 < ε → ∃ N, ∀ m ≥ N, ∀ n ≥ N, p (s m) (s n) < ε) →
        ∃ x : X, ∀ ε : ℝ, 0 < ε → ∃ N, ∀ n ≥ N, p (s n) x < ε) :
    ∃ a : X, ∃ r > 0, ∀ x y : X, p x y < r → (p x a = 0 ↔ p y a = 0) := by
  let : PseudoMetricSpace X :=
    { dist := p, dist_self := hdiag, dist_comm := hsym, dist_triangle := htri }
  have : CompleteSpace X := Metric.complete_of_cauchySeq_tendsto fun s hs ↦ by
    obtain ⟨x, hx⟩ := hcomplete s (Metric.cauchySeq_iff.mp hs)
    exact ⟨x, Metric.tendsto_atTop.mpr hx⟩
  let C (x : X) := {y : X | p y x = 0}
  have hC (x : X) : IsClosed (C x) :=
    isClosed_eq (f := fun y : X ↦ dist y x) (continuous_id.dist continuous_const) continuous_const
  have hcover : ⋃ x, C x = univ := eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, hdiag y⟩
  obtain ⟨a, z, hz⟩ := nonempty_interior_of_iUnion_of_closed hC hcover
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hz)
  have hza : p z a = 0 := interior_subset hz
  have hforward (x y : X) (hxy : p x y < r) (hx : p x a = 0) : p y a = 0 := by
    apply hball
    change p y z < r
    have h₁ := htri y x z
    have h₂ := htri x a z
    rw [hsym y x] at h₁
    rw [hx, hsym a z, hza] at h₂
    linarith
  exact ⟨a, r, hr, fun x y hxy ↦
    ⟨hforward x y hxy, hforward y x ((hsym x y) ▸ hxy)⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4648

end

end _Consolidated_011
