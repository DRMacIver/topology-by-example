/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TinyBundle016
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.CWTorsion
public import TopologyByExample.Theorems.SparseTwin030
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.CWKlein`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CWKleinMotion
section _Consolidated_001

/-!
# Motions of the Klein bottle

A vertical shift combined with a horizontal shear whose displacement changes
sign after one period commutes with every deck transformation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Real

namespace TopologyByExample.CWKleinBottle

private def motion (t a b : ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  (p.1 + a * cos ((p.2 - t) * π / 2), p.2 + b)

private lemma equivariant (t a b : ℝ) (g : Deck) (p : ℝ × ℝ) :
    motion t a b (g • p) = g • motion t a b p := by
  have h : (-1 : ℝ) ^ g.y = (σ g.y : ℝ) := by
    simp only [neg_one_zpow_eq_ite, Int.even_iff, EuclideanDomain.mod_eq_zero, σ, Int.reduceNeg,
        apply_ite Int.cast, Int.cast_one, Int.cast_neg]
  simp only [motion, action]
  rw [show (2 * (g.y : ℝ) + p.2 - t) * π / 2 =
    (p.2 - t) * π / 2 + g.y * π by ring, cos_add_int_mul_pi, h]
  ext <;> ring

private def descend (t a b : ℝ) : CWKleinBottle → CWKleinBottle :=
  Quotient.lift (q ∘ motion t a b) (by
    intro x y h
    obtain ⟨g,hg⟩ := cover.apply_eq_iff_mem_orbit.mp (show q x = q y from Quotient.sound h)
    change g • y = x at hg
    rw [← hg, Function.comp_apply, equivariant]
    exact cover.map_smul _)

private lemma descend_q (t a b : ℝ) (p : ℝ × ℝ) :
    descend t a b (q p) = q (motion t a b p) := rfl

private lemma continuous_descend (t a b : ℝ) : Continuous (descend t a b) := by
  apply cover.toIsQuotientMap.continuous_iff.mpr
  change Continuous (q ∘ motion t a b)
  exact q_cont.comp (by unfold motion; fun_prop)

private def move (t a b : ℝ) : CWKleinBottle ≃ₜ CWKleinBottle where
  toFun := descend t a b
  invFun := descend (t + b) (-a) (-b)
  continuous_toFun := continuous_descend _ _ _
  continuous_invFun := continuous_descend _ _ _
  left_inv z := by
    obtain ⟨p,rfl⟩ := cover.surjective z
    rw [descend_q, descend_q]
    apply congrArg q
    ext <;> simp [motion]
  right_inv z := by
    obtain ⟨p,rfl⟩ := cover.surjective z
    rw [descend_q, descend_q]
    apply congrArg q
    ext <;> simp [motion]
    ring_nf

theorem homogeneous : HomogeneousSpace CWKleinBottle := by
  constructor
  intro x y
  obtain ⟨p,rfl⟩ := cover.surjective x
  obtain ⟨r,rfl⟩ := cover.surjective y
  refine ⟨move p.2 (r.1 - p.1) (r.2 - p.2), ?_⟩
  change q (motion p.2 (r.1 - p.1) (r.2 - p.2) p) = q r
  simp only [motion, sub_self, zero_mul, zero_div, cos_zero, mul_one, add_sub_cancel, Prod.mk.eta]

private theorem move_one (z : CWKleinBottle) : move 0 0 1 z ≠ z := by
  intro hz
  obtain ⟨p,rfl⟩ := cover.surjective z
  change q (motion 0 0 1 p) = q p at hz
  obtain ⟨g,hg⟩ := cover.apply_eq_iff_mem_orbit.mp hz
  have hy : 2 * (g.y : ℝ) = 1 := by
    have hh := congrArg Prod.snd hg
    simp only [action, motion] at hh
    linarith
  norm_cast at hy
  omega

theorem not_hfpp : ¬HomeomorphismFixedPointProperty CWKleinBottle := by
  intro h
  obtain ⟨z,hz⟩ := h.out (move 0 0 1)
  exact move_one z hz

open Topology
open scoped unitInterval

/-- Vertical translation deforms the identity to a fixed-point-free homeomorphism. -/
theorem vertical_motion :
    ∃ g : I → CWKleinBottle ≃ₜ CWKleinBottle, Continuous (fun z : I × CWKleinBottle ↦ g z.1 z.2) ∧
      Continuous (fun z : I × CWKleinBottle ↦ (g z.1).symm z.2) ∧
      (∀ p, g 0 p = p) ∧ ∀ p, g 1 p ≠ p := by
  have hq : IsQuotientMap (Prod.map (id : I → I) q) :=
    (IsOpenQuotientMap.id.prodMap cover.isOpenQuotientMap).isQuotientMap
  refine ⟨fun t ↦ move 0 0 t, hq.continuous_iff.mpr ?_, hq.continuous_iff.mpr ?_, ?_, move_one⟩
  · change Continuous (q ∘ fun z : I × ℝ × ℝ ↦ motion 0 0 z.1 z.2)
    exact q_cont.comp (by unfold motion; fun_prop)
  · change Continuous (q ∘ fun z : I × ℝ × ℝ ↦ motion (0 + z.1) (-0) (-z.1.val) z.2)
    exact q_cont.comp (by unfold motion; fun_prop)
  · intro z
    obtain ⟨p, rfl⟩ := cover.surjective z
    change q (motion 0 0 0 p) = q p
    simp only [motion, sub_zero, zero_mul, add_zero, Prod.mk.eta]

end TopologyByExample.CWKleinBottle

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CWKleinHomology
section _Consolidated_002

/-!
# The fundamental group and first homology of the Klein bottle

The horizontal translation is conjugate to its inverse. Its class in the
abelianization has order two, as the parity of horizontal translation gives
a homomorphism to the cyclic group of order two detecting this class.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWKleinBottle

open CWComplexes

/-- Inverting the monodromy action identifies the fundamental group with the
deck group, using the origin as the chosen lift. -/
def fundamentalGroupEquiv : FundamentalGroup CWKleinBottle (q 0) ≃* Deck :=
  (cover.fundamentalGroupEquiv (⟨0, rfl⟩ : ↥(q ⁻¹' {q 0}))).trans (MulEquiv.inv' Deck).symm

theorem aspherical : AsphericalSpace CWKleinBottle := by
  have := contractible_aspherical (X := ℝ × ℝ)
  exact isCoveringMap_aspherical_of_aspherical cover.isCoveringMap cover.surjective

theorem infinite_pi : ¬FiniteFundamentalGroupSpace CWKleinBottle := by
  intro h
  have := h.out (q 0)
  have : Finite Deck := Finite.of_equiv _ fundamentalGroupEquiv.toEquiv
  have : Finite ℤ := Finite.of_surjective Deck.y fun n ↦ ⟨⟨0, n⟩, rfl⟩
  exact not_finite ℤ

private def a : Deck := ⟨1,0⟩
private def b : Deck := ⟨0,1⟩

theorem nonabelian : ¬AbelianFundamentalGroupSpace CWKleinBottle := by
  intro h
  have he := congrArg fundamentalGroupEquiv
    (h.out _ (fundamentalGroupEquiv.symm a) (fundamentalGroupEquiv.symm b))
  rw [map_mul, map_mul, MulEquiv.apply_symm_apply, MulEquiv.apply_symm_apply] at he
  have hx := congrArg Deck.x he
  norm_num [a, b] at hx

private def parity : Deck →* Multiplicative (ZMod 2) where
  toFun g := Multiplicative.ofAdd (g.x : ZMod 2)
  map_one' := by
    change Multiplicative.ofAdd (((1 : Deck).x : ℤ) : ZMod 2) = Multiplicative.ofAdd 0
    simp only [x_one, Int.cast_zero, ofAdd_zero]
  map_mul' g h := by
    have hs : (σ g.y : ZMod 2) = 1 := by
      rcases σ_cases g.y with he | he <;> rw [he] <;> decide
    change Multiplicative.ofAdd (((g*h).x : ℤ) : ZMod 2) =
      Multiplicative.ofAdd ((g.x : ZMod 2) + h.x)
    simp only [x_mul, Int.cast_add, Int.cast_mul, hs, one_mul, ofAdd_add]

private theorem translation_square {A : Type*} [CommGroup A] (f : Deck →* A) :
    f a ^ 2 = 1 := by
  have he : b * a = a⁻¹ * b := by ext <;> norm_num [a, b]
  have hh := congrArg f he
  rw [map_mul, map_mul, map_inv, mul_comm (f b), mul_left_inj] at hh
  rw [sq]
  exact (congrArg (fun x ↦ x * f a) hh).trans (inv_mul_cancel _)

/-- First integral homology contains a nonzero element killed by two. -/
theorem first_homology_torsion : ∃ x : SingularHomology ℤ CWKleinBottle 1, x ≠ 0 ∧ 2 • x = 0 := by
  let e := fundamentalGroupEquiv
  let f := Group.Abelianization.of.comp e.symm.toMonoidHom
  let h := hurewiczH1 (q 0)
  have hn : f a ≠ 1 := by
    let p := parity.comp e.toMonoidHom
    intro he
    have hx := congrArg (Group.Abelianization.lift p) he
    change Group.Abelianization.lift p (Group.Abelianization.of (e.symm a)) = _ at hx
    rw [Group.Abelianization.lift_apply_of, map_one] at hx
    change parity (e (e.symm a)) = 1 at hx
    rw [MulEquiv.apply_symm_apply] at hx
    have hy : ((1 : ℤ) : ZMod 2) = 0 := congrArg Multiplicative.toAdd hx
    simp only [Int.cast_one, one_ne_zero] at hy
  have hne : h (f a) ≠ 1 := fun he ↦ hn (h.injective (he.trans h.map_one.symm))
  refine ⟨(h (f a)).toAdd, fun he ↦ hne (congrArg Multiplicative.ofAdd he), ?_⟩
  have hp := congrArg h (translation_square f)
  rw [map_pow, map_one] at hp
  exact congrArg Multiplicative.toAdd hp

theorem not_torsionFreeHomology : ¬TorsionFreeHomologySpace CWKleinBottle := by
  obtain ⟨x, hx, h⟩ := first_homology_torsion
  exact fun ht ↦ hx (ht.out 1 x 2 (by decide) h)

end TopologyByExample.CWKleinBottle

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.CWKleinCells
section _Consolidated_003

/-!
# The square cell structure on the Klein bottle

The half-open square indexes the four open cells. Each boundary point has a
representative in a lower-dimensional open cell. Compactness of the closed
parameter cubes then gives continuity of the inverse characteristic maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Metric

namespace TopologyByExample.CWKleinBottle

/-- The vertex, horizontal and vertical edges, and the face of the square. -/
inductive Cell : ℕ → Type
  | vertex : Cell 0
  | horizontal : Cell 1
  | vertical : Cell 1
  | face : Cell 2

open Cell

private def kind : (Σ n, Cell n) → Fin 4
  | ⟨_, vertex⟩ => 0
  | ⟨_, horizontal⟩ => 1
  | ⟨_, vertical⟩ => 2
  | ⟨_, face⟩ => 3

instance : Finite (Σ n, Cell n) := Finite.of_injective kind (by
  rintro ⟨n, i⟩ ⟨m, j⟩ he
  cases i <;> cases j <;> simp [kind] at he ⊢)

instance (n : ℕ) : Finite (Cell n) :=
  Finite.of_injective (Sigma.mk n : Cell n → Σ m, Cell m) sigma_mk_injective

private def point : {n : ℕ} → Cell n → (Fin n → ℝ) → ℝ × ℝ
  | _, vertex, _ => (-1,-1)
  | _, horizontal, v => (v 0,-1)
  | _, vertical, v => (-1,v 0)
  | _, face, v => (v 0,v 1)

variable {n m : ℕ}

private lemma in_ball (v : Fin n → ℝ) :
    v ∈ ball 0 1 ↔ ∀ i, -1 < v i ∧ v i < 1 := by
  simp only [mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one, Real.norm_eq_abs, abs_lt]

private lemma point_mem (i : Cell n) {v : Fin n → ℝ} (h : v ∈ ball 0 1) :
    point i v ∈ Ico (-1 : ℝ) 1 ×ˢ Ico (-1 : ℝ) 1 := by
  have hv (j : Fin n) : v j ∈ Ico (-1 : ℝ) 1 :=
    ⟨((in_ball v).mp h j).1.le, ((in_ball v).mp h j).2⟩
  have hu : (-1 : ℝ) ∈ Ico (-1 : ℝ) 1 := by norm_num
  cases i with
  | vertex => exact ⟨hu, hu⟩
  | horizontal => exact ⟨hv _, hu⟩
  | vertical => exact ⟨hu, hv _⟩
  | face => exact ⟨hv _, hv _⟩

private lemma same_cell (i : Cell n) (j : Cell m) {v : Fin n → ℝ} {w : Fin m → ℝ}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (he : q (point i v) = q (point j w)) :
    (⟨n,i⟩ : Σ l, Cell l) = ⟨m,j⟩ := by
  have h := square_inj (point_mem i hv) (point_mem j hw) he
  have hv' (k) := ((in_ball v).mp hv k).1.ne
  have hw' (k) := ((in_ball w).mp hw k).1.ne
  cases i <;> cases j <;> first | rfl | simp only [point, Prod.mk.injEq] at h; grind

private lemma point_inj (i : Cell n) : InjOn (q ∘ point i) (ball 0 1) := by
  intro v hv w hw h
  have he := square_inj (point_mem i hv) (point_mem i hw) h
  cases i with
  | vertex => exact Subsingleton.elim _ _
  | horizontal => funext k; fin_cases k; exact congrArg Prod.fst he
  | vertical => funext k; fin_cases k; exact congrArg Prod.snd he
  | face =>
    funext k
    fin_cases k
    · exact congrArg Prod.fst he
    · exact congrArg Prod.snd he

private def chart (i : Cell n) : PartialEquiv (Fin n → ℝ) CWKleinBottle :=
  (point_inj i).toPartialEquiv _ _

private lemma chart_cont (i : Cell n) : Continuous (chart i) := by
  change Continuous (q ∘ point i)
  apply q_cont.comp
  change Continuous fun v ↦ point i v
  cases i <;> simp only [point] <;> fun_prop

private def Lower (n : ℕ) (z : CWKleinBottle) : Prop :=
  ∃ m < n, ∃ (j : Cell m) (w : Fin m → ℝ), w ∈ ball 0 1 ∧ q (point j w) = z

private lemma edge_lower (i : Cell 1) {x : ℝ} (hx : x ∈ Icc (-1 : ℝ) 1) :
    Lower 2 (q (point i (fun _ ↦ x))) := by
  rcases hx.1.eq_or_lt with he | ha
  · subst x
    exact ⟨0, by decide, vertex, 0, mem_ball_self zero_lt_one, by cases i <;> rfl⟩
  rcases hx.2.eq_or_lt with he | hb
  · subst x
    refine ⟨0, by decide, vertex, 0, mem_ball_self zero_lt_one, ?_⟩
    cases i with
    | horizontal => exact (q_horizontal _).symm
    | vertical => simp only [point, q_vertical, neg_neg, q_horizontal]
  exact ⟨1, by decide, i, _, (in_ball _).mpr fun _ ↦ ⟨ha,hb⟩, rfl⟩

private lemma edge_sphere {v : Fin 1 → ℝ} (h : v ∈ sphere 0 1) : v 0 = -1 ∨ v 0 = 1 := by
  rw [mem_sphere, dist_zero_right] at h
  have hh := (pi_norm_le_iff_of_nonneg (show (0 : ℝ) ≤ 1 by norm_num)).mp h.le 0
  have hn : ¬ v ∈ ball 0 1 := by simp only [mem_ball, dist_zero_right, h, lt_self_iff_false,
      not_false_eq_true]
  rw [in_ball, Fin.forall_fin_one] at hn
  rw [Real.norm_eq_abs, abs_le] at hh
  grind

private lemma boundary_lower (i : Cell n) (v : Fin n → ℝ) (h : v ∈ sphere 0 1) :
    Lower n (q (point i v)) := by
  cases i with
  | vertex =>
    have hv : v = 0 := Subsingleton.elim _ _
    rw [mem_sphere, hv, dist_self] at h
    exact (zero_ne_one h).elim
  | horizontal =>
    refine ⟨0, by decide, vertex, 0, mem_ball_self zero_lt_one, ?_⟩
    rcases edge_sphere h with he | he <;> simp [point, he, q_horizontal]
  | vertical =>
    refine ⟨0, by decide, vertex, 0, mem_ball_self zero_lt_one, ?_⟩
    rcases edge_sphere h with he | he <;> simp [point, he, q_vertical, q_horizontal]
  | face =>
    rw [mem_sphere, dist_zero_right] at h
    have hv (j : Fin 2) : v j ∈ Icc (-1 : ℝ) 1 :=
      abs_le.mp ((pi_norm_le_iff_of_nonneg zero_le_one).mp h.le j)
    have hn : ¬ v ∈ ball 0 1 := by simp only [mem_ball, dist_zero_right, h, lt_self_iff_false,
        not_false_eq_true]
    rw [in_ball, Fin.forall_fin_two] at hn
    have hc : v 0 = -1 ∨ v 0 = 1 ∨ v 1 = -1 ∨ v 1 = 1 := by
      have := hv 0
      have := hv 1
      simp only [mem_Icc] at *
      grind
    simp only [point]
    rcases hc with he | he | he | he
    · rw [he]; exact edge_lower vertical (hv 1)
    · rw [he, q_horizontal]; exact edge_lower vertical (hv 1)
    · rw [he]; exact edge_lower horizontal (hv 0)
    · rw [he, q_vertical]
      exact edge_lower horizontal (x := -v 0) ⟨by linarith [(hv 0).2], by linarith [(hv 0).1]⟩

private lemma chart_symm (i : Cell n) : ContinuousOn (chart i).symm (chart i).target := by
  rw [continuousOn_iff_isClosed]
  intro S hs
  refine ⟨chart i '' (closedBall 0 1 ∩ S),
    (((isCompact_closedBall _ _).inter_right hs).image (chart_cont i)).isClosed, ?_⟩
  ext z
  constructor
  · rintro ⟨hz, ht⟩
    exact ⟨⟨_, ⟨ball_subset_closedBall ((chart i).map_target ht), hz⟩,
      (chart i).right_inv ht⟩, ht⟩
  · rintro ⟨⟨v, ⟨hv, hS⟩, rfl⟩, ht⟩
    have hv' : v ∈ ball 0 1 := by
      rcases (mem_closedBall.mp hv).lt_or_eq with h | h
      · exact h
      obtain ⟨m, hm, j, w, hw, he⟩ := boundary_lower i v h
      obtain ⟨u, hu, hu'⟩ := (show chart i v ∈ (q ∘ point i) '' ball 0 1 from ht)
      have he' := same_cell j i hw hu (he.trans hu'.symm)
      exact (hm.ne (congrArg Sigma.fst he')).elim
    exact ⟨by simpa only [mem_preimage, (chart i).left_inv hv'] using hS, ht⟩

/-- The standard four-cell CW structure of the Klein bottle. -/
@[instance_reducible]
private def cw : CWComplex (univ : Set CWKleinBottle) := by
  refine CWComplex.mkFinite _ Cell (fun _ i ↦ chart i) ?_ (fun _ ↦ inferInstance)
    (fun _ _ ↦ rfl) (fun _ i ↦ (chart_cont i).continuousOn) (fun _ i ↦ chart_symm i) ?_ ?_ ?_
  · refine Filter.eventually_atTop.mpr ⟨3, fun n hn ↦ ⟨fun i ↦ ?_⟩⟩
    cases i <;> omega
  · rintro ⟨n,i⟩ _ ⟨m,j⟩ _ hn
    apply disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    exact hn (same_cell i j hv hw he.symm)
  · intro n i v hv
    obtain ⟨m, hm, j, w, hw, he⟩ := boundary_lower i v hv
    exact mem_iUnion₂.mpr ⟨m, hm, mem_iUnion.mpr ⟨j, _, ball_subset_closedBall hw, he⟩⟩
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨⟨x,y⟩, ⟨hx,hy⟩, rfl⟩ := square_surj z
    refine mem_iUnion₂.mpr ⟨2, face, ![x,y], ?_, rfl⟩
    rw [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
    intro j
    rw [Real.norm_eq_abs, abs_le]
    fin_cases j
    · exact ⟨hx.1, hx.2.le⟩
    · exact ⟨hy.1, hy.2.le⟩

theorem cwComplexSpace : CWComplexSpace CWKleinBottle := ⟨inferInstance, ⟨cw⟩⟩

theorem euler : EulerCharacteristicZeroSpace CWKleinBottle := by
  let e : (Σ n, Cell n) ≃ Fin 4 :=
    { toFun := kind
      invFun := ![⟨0,vertex⟩, ⟨1,horizontal⟩, ⟨1,vertical⟩, ⟨2,face⟩]
      left_inv := by rintro ⟨n,i⟩; cases i <;> rfl
      right_inv := by intro i; fin_cases i <;> rfl }
  let : Fintype (Σ n, Cell n) := Fintype.ofEquiv _ e.symm
  have h := @CWComplexes.cw_euler_cell_count CWKleinBottle _ _ cw ‹Fintype (Σ n, Cell n)›
  have hz : (∑ c : Σ n, Cell n, (-1 : ℤ) ^ c.1) = 0 := by
    rw [← Equiv.sum_comp e.symm (fun c ↦ (-1 : ℤ) ^ c.1)]
    norm_num [Fin.sum_univ_four, e]
  change CWComplexes.HasEuler CWKleinBottle (∑ c : Σ n, Cell n, (-1 : ℤ) ^ c.1) at h
  rw [hz] at h
  exact h.euler_zero

end TopologyByExample.CWKleinBottle

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.CWKlein
section _Consolidated_004

/-!
# The Klein bottle

A homogeneous compact connected aspherical CW complex whose fundamental group
is torsion-free but whose first integral homology contains two-torsion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.CWKleinBottle

theorem compact : CompactSpace CWKleinBottle := inferInstance

theorem pathConnected : PathConnectedSpace CWKleinBottle := inferInstance

theorem connected : PreconnectedSpace CWKleinBottle := inferInstance

theorem nonempty : Nonempty CWKleinBottle := inferInstance

theorem nontrivial : Nontrivial CWKleinBottle := by
  apply not_subsingleton_iff_nontrivial.mp
  intro h
  exact not_hfpp ⟨fun _ ↦ ⟨q 0, Subsingleton.elim _ _⟩⟩

/-- The fundamental group is isomorphic to the group of the planar covering. -/
theorem fundamental_group : Nonempty (FundamentalGroup CWKleinBottle (q 0) ≃* Deck) :=
  ⟨fundamentalGroupEquiv⟩

theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace CWKleinBottle := by
  have := cwComplexSpace
  have := aspherical
  exact CWComplexes.cw_compact_connected_aspherical_torsionFree

theorem not_dimAtMostOne : ¬DimAtMostOneSpace CWKleinBottle := by
  have := cwComplexSpace
  have := euler
  intro h
  exact nonabelian CWComplexes.cw_compact_connected_dimAtMostOne_eulerZero_abelianPi1

theorem not_trivialFirstHomology : ¬TrivialFirstHomologySpace CWKleinBottle := by
  intro h
  obtain ⟨x, hx, _⟩ := first_homology_torsion
  exact hx (h.out.elim _ _)

end TopologyByExample.CWKleinBottle

end
end _Consolidated_004
