/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConeSubcontinua
import TopologyByExample.OpenProblems.Resolved.AttachedRays
import TopologyByExample.Theorems.SineResolutionSelectedSets
import Mathlib.Tactic

/-!
# A solenoid with four rays

The front piece of the triadic solenoid consists of the points whose first coordinate is within
an eighth of a turn of `1`. Together with the cone over the fibre of `1` it is a continuum `T`. We
attach a ray with remainder `T` and take the union `Total` of the four copies of this set under
the rotation of order four. Any two points of `Total` lie in the union of three of the copies which
are neighbours. This union does not contain the solenoid, and all of its nondegenerate subcontinua
are decomposable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.TurnedRays

open TriadicSolenoid ConeSubcontinua

/-- An injective continuous image of an indecomposable compact set is indecomposable. -/
public theorem indecomposable_image {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [T2Space B] {f : A → B} {S : Set A} (hS : IsCompact S) (hf : ContinuousOn f S)
    (hinj : InjOn f S) (h : IndecomposableSpace S) : IndecomposableSpace (f '' S) := by
  have : CompactSpace S := isCompact_iff_compactSpace.1 hS
  let F (x : S) : f '' S := ⟨f x, x, x.property, rfl⟩
  have hF : Continuous F := (continuousOn_iff_continuous_domRestrict.1 hf).subtype_mk _
  have hs : Function.Surjective F := by
    rintro ⟨_, x, hx, rfl⟩
    exact ⟨⟨x, hx⟩, rfl⟩
  have hi : Function.Injective F := fun x y hxy ↦
    Subtype.ext (hinj x.property y.property (congrArg Subtype.val hxy))
  intro U V hU hUc hV hVc hUV
  have key {W : Set (f '' S)} (hW : IsCompact W) (hWc : IsPreconnected W) :
      IsCompact (F ⁻¹' W) ∧ IsPreconnected (F ⁻¹' W) :=
    ⟨(hW.isClosed.preimage hF).isCompact,
      (hF.isClosedEmbedding hi).isInducing.isPreconnected_image.1
        (by rwa [image_preimage_eq _ hs])⟩
  refine (h _ _ (key hU hUc).1 (key hU hUc).2 (key hV hVc).1 (key hV hVc).2 (by
    rw [← preimage_union, hUV, preimage_univ])).imp (fun h1 ↦ ?_) fun h1 ↦ ?_
  · rw [← image_preimage_eq U hs, h1, image_univ, hs.range_eq]
  · rw [← image_preimage_eq V hs, h1, image_univ, hs.range_eq]

/-! ### The rotations -/

/-- The rotation by quarter turns. -/
@[expose] public noncomputable def rot (k : ℕ) (x : ((ℕ → ℂ) × ℂ) × ℂ) : ((ℕ → ℂ) × ℂ) × ℂ :=
  ((fun n ↦ (quarter n : ℂ) ^ k * x.1.1 n, Complex.I ^ k * x.1.2), Complex.I ^ k * x.2)

public theorem continuous_rot (k : ℕ) : Continuous (rot k) := by
  unfold rot
  fun_prop

public theorem rot_add (j k : ℕ) (x : ((ℕ → ℂ) × ℂ) × ℂ) : rot (j + k) x = rot j (rot k x) := by
  simp only [rot, pow_add, mul_assoc]

private theorem coe_quarter_sq (n : ℕ) : (quarter n : ℂ) ^ 2 = -1 := by
  have := congrArg (fun a : Circle ↦ (a : ℂ)) (quarter_sq n)
  simpa using this

public theorem rot_two (x : ((ℕ → ℂ) × ℂ) × ℂ) : rot 2 x = -x := by
  simp only [rot, coe_quarter_sq, Complex.I_sq, neg_one_mul]
  rfl

public theorem rot_zero (x : ((ℕ → ℂ) × ℂ) × ℂ) : rot 0 x = x := by
  simp [rot]

public theorem rot_four (x : ((ℕ → ℂ) × ℂ) × ℂ) : rot 4 x = x := by
  rw [show 4 = 2 + 2 from rfl, rot_add, rot_two, rot_two, neg_neg]

public theorem rot_mod (k : ℕ) (x : ((ℕ → ℂ) × ℂ) × ℂ) : rot (k % 4) x = rot k x := by
  conv_rhs => rw [← Nat.mod_add_div k 4]
  induction k / 4 with
  | zero => simp
  | succ m ih => rw [mul_add, mul_one, ← add_assoc, rot_add, rot_four, ih]

private theorem rot_injective (k : ℕ) : Function.Injective (rot k) := fun x y h ↦ by
  have h1 : rot (3 * k + k) x = rot (3 * k + k) y := by rw [rot_add, rot_add, h]
  rw [show 3 * k + k = 4 * k by ring, ← rot_mod, ← rot_mod _ y, Nat.mul_mod_right, rot_zero,
    rot_zero] at h1
  exact h1

private theorem leg_turn (k : ℕ) (z : Solenoid) (h : ℝ) :
    rot k (leg z h, 0) = (leg (turn k z) h, 0) := by
  refine Prod.ext (Prod.ext (funext fun n ↦ ?_) ?_) ?_
  · simp only [rot, leg, turn, Circle.coe_mul, Circle.coe_pow]
    ring
  · simp only [rot, leg, turn, Circle.coe_mul, Circle.coe_pow]
    rw [show (quarter 0 : ℂ) = Complex.I from coe_unitI]
    ring
  · simp [rot]

private theorem turn_val_zero (k : ℕ) (z : Solenoid) :
    ((turn k z).val 0 : ℂ) = Complex.I ^ k * z.val 0 := by
  simp only [turn, Circle.coe_mul, Circle.coe_pow]
  rw [show (quarter 0 : ℂ) = Complex.I from coe_unitI]

/-! ### The front piece -/

/-- The parameters of the front piece. -/
private def FrontParams : Set (Solenoid × ℝ) := Params ∩ {p | √2 / 2 ≤ (p.1.val 0 : ℂ).re}

/-- The front piece of the solenoid with its cone. -/
private noncomputable def Front : Set ((ℕ → ℂ) × ℂ) :=
  (fun p : Solenoid × ℝ ↦ leg p.1 p.2) '' FrontParams

private theorem half_sqrt_pos : 0 < √2 / 2 := by positivity

private theorem half_sqrt_sq : (√2 / 2) ^ 2 = 1 / 2 := by
  rw [div_pow, Real.sq_sqrt (by norm_num)]
  norm_num

private theorem isCompact_front : IsCompact Front := by
  have h1 : IsClosed {p : Solenoid × ℝ | √2 / 2 ≤ (p.1.val 0 : ℂ).re} := by
    refine isClosed_le continuous_const (Complex.continuous_re.comp (continuous_subtypeVal.comp ?_))
    exact (continuous_apply 0).comp (continuous_subtypeVal.comp continuous_fst)
  have h2 : IsClosed Params := (isClosed_Icc.preimage continuous_snd).inter
    ((isClosed_eq continuous_snd continuous_const).union (isClosed_eq (((continuous_apply 0).comp
      (continuous_subtypeVal.comp continuous_fst)).pow 4) continuous_const))
  exact ((isCompact_univ.prod (isCompact_Icc (a := (0 : ℝ)) (b := 1))).of_isClosed_subset
    (h2.inter h1) fun p hp ↦ ⟨mem_univ _, hp.1.1⟩).image continuous_leg

private theorem front_subset : Front ⊆ Coned := image_mono inter_subset_left

/-- A fourth root of unity in front is `1`. -/
private theorem eq_one_of_front {z : Solenoid} (hz : z ∈ Base) (h : √2 / 2 ≤ (z.val 0 : ℂ).re) :
    z.val 0 = 1 := by
  have h9 : (z.val 0 : ℂ) ^ 4 = 1 := by exact_mod_cast congrArg (fun a : Circle ↦ (a : ℂ)) hz
  have h10 : ((z.val 0 : ℂ) - 1) * ((z.val 0 + 1) * ((z.val 0 - Complex.I) *
      (z.val 0 + Complex.I))) = 0 := by
    linear_combination h9 + (1 - (z.val 0 : ℂ) ^ 2) * Complex.I_sq
  have h7 := half_sqrt_pos.trans_le h
  simp only [mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg] at h10
  rcases h10 with h10 | h10 | h10 | h10
  · exact Circle.ext h10
  · rw [h10] at h7; norm_num at h7
  · rw [h10] at h7; norm_num at h7
  · rw [h10] at h7; norm_num at h7

private theorem isConnected_front : IsConnected Front := by
  obtain ⟨o, ho⟩ := exists_val_zero 1
  have hre {z : Solenoid} (hz : z.val 0 = 1) : √2 / 2 ≤ (z.val 0 : ℂ).re := by
    rw [hz, Circle.coe_one, Complex.one_re]
    nlinarith [half_sqrt_pos, half_sqrt_sq]
  have hbase {z : Solenoid} (hz : z.val 0 = 1) : z ∈ Base := by
    change z.val 0 ^ 4 = 1
    rw [hz, one_pow]
  have hone {z : Solenoid} (hz : z.val 0 = 1) : leg z 1 = leg o 1 := by simp [leg, hz, ho]
  have hlegc (z : Solenoid) : Continuous fun h ↦ leg z h :=
    continuous_leg.comp (by fun_prop : Continuous fun h : ℝ ↦ (z, h))
  -- the legs
  have hleg {z : Solenoid} (hz : z.val 0 = 1) : leg z '' Icc 0 1 ⊆ Front := by
    rintro _ ⟨h, hh, rfl⟩
    exact ⟨(z, h), ⟨⟨hh, Or.inr (hbase hz)⟩, hre hz⟩, rfl⟩
  have hlegp (z : Solenoid) : IsPreconnected (leg z '' Icc 0 1) :=
    isPreconnected_Icc.image _ (hlegc z).continuousOn
  have h0 : leg o 1 ∈ Front := hleg ho ⟨1, ⟨zero_le_one, le_rfl⟩, rfl⟩
  refine ⟨⟨_, h0⟩, isPreconnected_of_forall (leg o 1) ?_⟩
  rintro _ ⟨⟨z, h⟩, ⟨⟨hh, hz⟩, hzf⟩, rfl⟩
  by_cases hzb : z ∈ Base
  · have hz1 := eq_one_of_front hzb hzf
    exact ⟨_, hleg hz1, ⟨1, ⟨zero_le_one, le_rfl⟩, hone hz1⟩, ⟨h, hh, rfl⟩, hlegp z⟩
  obtain rfl : h = 0 := hz.resolve_right hzb
  -- the flow to the fibre of `1`
  let θ : ℝ := Complex.arg (z.val 0)
  have hθ : Circle.exp θ = z.val 0 := Circle.exp_arg _
  have hθ' : |θ| ≤ Real.pi := Complex.abs_arg_le_pi _
  have hzf : √2 / 2 ≤ Real.cos θ := by
    have h1 : √2 / 2 ≤ (z.val 0 : ℂ).re := hzf
    rwa [← hθ, Circle.coe_exp, Complex.exp_ofReal_mul_I_re] at h1
  let c (s : ℝ) : Solenoid := flow (-(s * θ)) z
  have hc : Continuous fun s ↦ leg (c s) 0 := continuous_leg.comp
    (((continuous_flow z).comp (by fun_prop : Continuous fun s : ℝ ↦ -(s * θ))).prodMk
      continuous_const)
  have hc0 (s : ℝ) : (c s).val 0 = Circle.exp ((1 - s) * θ) := by
    rw [flow_val_zero, ← hθ, ← Circle.exp_add]
    congr 1
    ring
  have hc1 : (c 1).val 0 = 1 := by rw [hc0, sub_self, zero_mul, Circle.exp_zero]
  refine ⟨(fun s ↦ leg (c s) 0) '' Icc 0 1 ∪ leg (c 1) '' Icc 0 1, union_subset ?_ (hleg hc1),
    Or.inr ⟨1, ⟨zero_le_one, le_rfl⟩, hone hc1⟩, Or.inl ⟨0, ⟨le_rfl, zero_le_one⟩, ?_⟩,
    IsPreconnected.union (leg (c 1) 0) ⟨1, ⟨zero_le_one, le_rfl⟩, rfl⟩
      ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩ (isPreconnected_Icc.image _ hc.continuousOn) (hlegp _)⟩
  · rintro _ ⟨s, hs, rfl⟩
    refine ⟨(c s, 0), ⟨⟨⟨le_rfl, zero_le_one⟩, Or.inl rfl⟩, ?_⟩, rfl⟩
    change √2 / 2 ≤ ((c s).val 0 : ℂ).re
    rw [hc0, Circle.coe_exp, Complex.exp_ofReal_mul_I_re, ← Real.cos_abs]
    refine hzf.trans ?_
    rw [← Real.cos_abs θ]
    refine Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg _) hθ' ?_
    rw [abs_mul, abs_of_nonneg (by linarith [hs.2])]
    exact mul_le_of_le_one_left (abs_nonneg _) (by linarith [hs.1])
  · change leg (flow (-(0 * θ)) z) 0 = leg z 0
    rw [zero_mul, neg_zero, flow_zero]

private theorem leg_mem_front {z : Solenoid} (hz : √2 / 2 ≤ (z.val 0 : ℂ).re) :
    leg z 0 ∈ Front := ⟨(z, 0), ⟨⟨⟨le_rfl, zero_le_one⟩, Or.inl rfl⟩, hz⟩, rfl⟩

private theorem front_of_leg_mem {z : Solenoid} (h : leg z 0 ∈ Front) :
    √2 / 2 ≤ (z.val 0 : ℂ).re := by
  obtain ⟨p, hp, hpz⟩ := h
  obtain ⟨h1, h2⟩ := leg_injective hp.1.1.1 le_rfl hpz
  exact h2 (h1 ▸ zero_lt_one) ▸ hp.2

private theorem turn_turn (j k : ℕ) (z : Solenoid) : turn j (turn k z) = turn (j + k) z :=
  Subtype.ext (funext fun n ↦ by simp only [turn, pow_add, mul_assoc])

private theorem turn_four (z : Solenoid) : turn 4 z = z :=
  Subtype.ext (funext fun n ↦ by
    simp only [turn]
    rw [show 4 = 2 * 2 from rfl, pow_mul, quarter_sq, neg_one_sq, one_mul])

/-- Every point of the solenoid is in one of the four pieces. -/
private theorem exists_turn (z : Solenoid) : ∃ k w, leg w 0 ∈ Front ∧ turn k w = z := by
  have h1 : (z.val 0 : ℂ).re ^ 2 + (z.val 0 : ℂ).im ^ 2 = 1 := by
    have := Circle.normSq_coe (z.val 0)
    rw [Complex.normSq_apply] at this
    linarith
  have h2 (k : ℕ) (h : √2 / 2 ≤ (Complex.I ^ (3 * k) * z.val 0).re) :
      ∃ k w, leg w 0 ∈ Front ∧ turn k w = z := by
    refine ⟨k, turn (3 * k) z, leg_mem_front (by rwa [turn_val_zero]), ?_⟩
    rw [turn_turn, show k + 3 * k = 4 * k by ring]
    clear h
    induction k with
    | zero => exact Subtype.ext (funext fun n ↦ by simp [turn])
    | succ m ih => rw [mul_add, mul_one, ← turn_turn, turn_four, ih]
  have h3 := half_sqrt_pos
  have h4 := half_sqrt_sq
  by_contra! hcon
  have g0 := not_le.1 fun h ↦ by obtain ⟨k, w, h5, h6⟩ := h2 0 h; exact hcon k w h5 h6
  have g1 := not_le.1 fun h ↦ by obtain ⟨k, w, h5, h6⟩ := h2 1 h; exact hcon k w h5 h6
  have g2 := not_le.1 fun h ↦ by obtain ⟨k, w, h5, h6⟩ := h2 2 h; exact hcon k w h5 h6
  have g3 := not_le.1 fun h ↦ by obtain ⟨k, w, h5, h6⟩ := h2 3 h; exact hcon k w h5 h6
  have i3 : Complex.I ^ (3 * 1) = -Complex.I := by simp [pow_succ]
  have i6 : Complex.I ^ (3 * 2) = -1 := by simp [pow_succ]
  have i9 : Complex.I ^ (3 * 3) = Complex.I := by simp [pow_succ]
  rw [i3] at g1
  rw [i6] at g2
  rw [i9] at g3
  simp only [mul_zero, pow_zero, one_mul, neg_mul, Complex.neg_re, Complex.I_mul_re] at g0 g1 g2 g3
  have h5 := abs_lt.2 ⟨by linarith, g0⟩
  have h6 := abs_lt.2 ⟨by linarith, (show (z.val 0 : ℂ).im < √2 / 2 by linarith)⟩
  have h7 := sq_lt_sq' (abs_lt.1 h5).1 (abs_lt.1 h5).2
  have h8 := sq_lt_sq' (abs_lt.1 h6).1 (abs_lt.1 h6).2
  linarith

/-! ### The space -/

/-- The properties of the solenoid with four rays which are used below. -/
public structure IsTotal (X : Set (((ℕ → ℂ) × ℂ) × ℂ)) : Prop where
  /-- The space is compact. -/
  isCompact : IsCompact X
  /-- The space is invariant under rotations. -/
  rot_mem : ∀ k, ∀ x ∈ X, rot k x ∈ X
  /-- The point `0` is not in the space. -/
  zero_notMem : 0 ∉ X
  /-- There is a point on the first ray with last coordinate `-1`. -/
  exists_end : ∃ x ∈ X, x.2 = -1
  /-- The last coordinates of points of the space lie on the two axes. -/
  axes : ∀ x ∈ X, ∃ k : ℕ, ∃ s ∈ Icc (-1 : ℝ) 0, x.2 = Complex.I ^ k * s
  /-- The last coordinate is injective on the rays. -/
  injective : ∀ x ∈ X, ∀ y ∈ X, x.2 = y.2 → x.2 ≠ 0 → x = y
  /-- The solenoid is contained in the remainder of the rays. -/
  leg_mem : ∀ z, (leg z 0, 0) ∈ closure (X ∩ {x | x.2 ≠ 0})
  /-- Any two points lie in a continuum with only decomposable subcontinua. -/
  exists_continuum : ∀ p ∈ X, ∀ q ∈ X, ∃ L ⊆ X, IsCompact L ∧ IsConnected L ∧ p ∈ L ∧ q ∈ L ∧
    ∀ S ⊆ L, IsCompact S → IsPreconnected S → S.Nontrivial → ¬ IndecomposableSpace S

private theorem rot_coned {k : ℕ} {x : (ℕ → ℂ) × ℂ} (hx : x ∈ Coned) :
    ∃ y ∈ Coned, rot k (x, 0) = (y, 0) := by
  obtain ⟨p, hp, rfl⟩ := hx
  refine ⟨_, ⟨(turn k p.1, p.2), ⟨hp.1, hp.2.imp_right fun h ↦ ?_⟩, rfl⟩, leg_turn k p.1 p.2⟩
  change (quarter 0 ^ k * p.1.val 0) ^ 4 = 1
  rw [mul_pow, show p.1.val 0 ^ 4 = 1 from h, ← pow_mul, mul_comm k, pow_mul,
    show 4 = 2 * 2 from rfl, pow_mul (quarter 0), quarter_sq, neg_one_sq, one_pow, one_mul]

private theorem rot_eq_of_pow_eq {j k : ℕ} (h : Complex.I ^ j = Complex.I ^ k) (x) :
    rot j x = rot k x := by
  rw [← rot_mod j, ← rot_mod k]
  congr 1
  rw [Complex.I_pow_eq_pow_mod, Complex.I_pow_eq_pow_mod k] at h
  have h1 := Nat.mod_lt j (show 0 < 4 by norm_num)
  have h2 := Nat.mod_lt k (show 0 < 4 by norm_num)
  have h3 := congrArg Complex.re h
  have h4 := congrArg Complex.im h
  generalize j % 4 = a at *
  generalize k % 4 = b at *
  interval_cases a <;> interval_cases b <;> 
    first | rfl | (norm_num [pow_succ] at h3; done) | norm_num [pow_succ] at h4

private theorem exists_common (a b : ℕ) : ∃ k, (a % 4 = k % 4 ∨ a % 4 = (k + 1) % 4 ∨
    a % 4 = (k + 3) % 4) ∧ (b % 4 = k % 4 ∨ b % 4 = (k + 1) % 4 ∨ b % 4 = (k + 3) % 4) := by
  by_cases h : b % 4 = (a + 2) % 4
  · exact ⟨a + 1, by omega, by omega⟩
  · exact ⟨a, by omega, by omega⟩

/-- A continuum which contains points of the rays is decomposable. -/
private theorem ray_case {X : Set (((ℕ → ℂ) × ℂ) × ℂ)}
    (haxes : ∀ x ∈ X, ∃ k : ℕ, ∃ s ∈ Icc (-1 : ℝ) 0, x.2 = Complex.I ^ k * s)
    (hinj : ∀ x ∈ X, ∀ y ∈ X, x.2 = y.2 → x.2 ≠ 0 → x = y) {S : Set (((ℕ → ℂ) × ℂ) × ℂ)}
    (hS : IsCompact S) (hSc : IsPreconnected S) (hSn : S.Nontrivial) (hSX : S ⊆ X)
    {x : ((ℕ → ℂ) × ℂ) × ℂ} (hx : x ∈ S) (hx0 : x.2 ≠ 0) : ¬ IndecomposableSpace S := by
  obtain ⟨j, s, hs, hxs⟩ := haxes x (hSX hx)
  let g (y : ((ℕ → ℂ) × ℂ) × ℂ) : ℝ := -(Complex.I ^ (3 * j) * y.2).re
  have hg : Continuous g := by fun_prop
  have hjj : Complex.I ^ (3 * j) * Complex.I ^ j = 1 := by
    rw [← pow_add, show 3 * j + j = 4 * j by ring, pow_mul, Complex.I_pow_four, one_pow]
  have hs0 : s < 0 := by
    refine hs.2.lt_of_ne fun h ↦ hx0 ?_
    rw [hxs, h, Complex.ofReal_zero, mul_zero]
  have hgx : g x = -s := by
    simp only [g, hxs]
    rw [← mul_assoc, hjj, one_mul, Complex.ofReal_re]
  -- positive values determine the point
  have hgi {y y'} (hy : y ∈ X) (hy' : y' ∈ X) (h : g y = g y') (h0 : 0 < g y) : y = y' := by
    have h1 {y} (hy : y ∈ X) (h0 : 0 < g y) : Complex.I ^ (3 * j) * y.2 = -(g y : ℂ) := by
      obtain ⟨m, r, -, hyr⟩ := haxes y hy
      have h2 : Complex.I ^ (3 * j) * y.2 = Complex.I ^ (3 * j + m) * r := by
        rw [hyr, pow_add, mul_assoc]
      have h3 : (Complex.I ^ (3 * j + m) * r).re = 0 ∨ (Complex.I ^ (3 * j + m) * r).im = 0 := by
        rw [Complex.I_pow_eq_pow_mod]
        have h4 := Nat.mod_lt (3 * j + m) (show 0 < 4 by norm_num)
        generalize (3 * j + m) % 4 = n at h4 ⊢
        interval_cases n <;> simp [pow_succ]
      have h4 : (Complex.I ^ (3 * j) * y.2).re = -g y := (neg_neg _).symm
      rw [← h2, h4] at h3
      refine Complex.ext (by simpa using h4) ?_
      simpa using h3.resolve_left (by linarith)
    have h2 : Complex.I ^ (3 * j) * y.2 = Complex.I ^ (3 * j) * y'.2 := by
      rw [h1 hy h0, h1 hy' (h ▸ h0), h]
    refine hinj y hy y' hy' (mul_left_cancel₀ (pow_ne_zero _ Complex.I_ne_zero) h2) ?_
    intro h3
    simp [g, h3] at h0
  obtain ⟨y, hy, hyx⟩ := hSn.exists_ne x
  have hgxy : g y ≠ g x := fun h ↦ hyx (hgi (hSX hy) (hSX hx) h (by linarith))
  rcases hgxy.lt_or_gt with h | h
  · obtain ⟨c, h1, h2⟩ := exists_between (max_lt h (by linarith : 0 < g x))
    exact not_indecomposable_of_cut hS hSc hg.continuousOn (fun u hu v hv h3 h4 ↦
      hgi (hSX hu) (hSX hv) (h3.trans h4.symm) (h3 ▸ (le_max_right _ _).trans_lt h1)) hy hx
      ((le_max_left _ _).trans_lt h1) h2
  · obtain ⟨c, h1, h2⟩ := exists_between h
    exact not_indecomposable_of_cut hS hSc hg.continuousOn (fun u hu v hv h3 h4 ↦
      hgi (hSX hu) (hSX hv) (h3.trans h4.symm) (h3 ▸ (by linarith : (0 : ℝ) < g x).trans h1))
      hx hy h1 h2

/-- There is a solenoid with four rays. -/
public theorem exists_total : ∃ X, IsTotal X := by
  obtain ⟨o, ho⟩ := exists_val_zero 1
  have hn : Front.Nontrivial := by
    have hof : √2 / 2 ≤ (o.val 0 : ℂ).re := by
      rw [ho, Circle.coe_one, Complex.one_re]
      nlinarith [half_sqrt_pos, half_sqrt_sq]
    have hob : o ∈ Base := by
      change o.val 0 ^ 4 = 1
      rw [ho, one_pow]
    refine ⟨leg o 0, leg_mem_front hof, leg o 1,
      ⟨(o, 1), ⟨⟨⟨zero_le_one, le_rfl⟩, Or.inr hob⟩, hof⟩, rfl⟩, fun h ↦ ?_⟩
    exact zero_ne_one (leg_injective le_rfl zero_le_one h).1
  obtain ⟨D, hD, hDc, hDI, hD0, hDs, hDi, hDcl⟩ :=
    AttachedRays.exists_ray isCompact_front isConnected_front hn
  let ι (p : ((ℕ → ℂ) × ℂ) × ℝ) : ((ℕ → ℂ) × ℂ) × ℂ := (p.1, (p.2 : ℂ))
  have hι : Continuous ι := by fun_prop
  let P (k : ℕ) : Set (((ℕ → ℂ) × ℂ) × ℂ) := (fun p ↦ rot k (ι p)) '' D
  have hPc (k) : Continuous fun p ↦ rot k (ι p) := (continuous_rot k).comp hι
  have hPmod {j k : ℕ} (h : j % 4 = k % 4) : P j = P k := by
    refine image_congr fun p _ ↦ ?_
    rw [← rot_mod j, h, rot_mod]
  let X : Set (((ℕ → ℂ) × ℂ) × ℂ) := ⋃ k, P k
  have hX : X = ⋃ k ∈ Finset.range 4, P k := by
    refine subset_antisymm (iUnion_subset fun k ↦ ?_) (iUnion₂_subset fun k _ ↦ subset_iUnion P k)
    rw [← hPmod (Nat.mod_mod k 4)]
    exact subset_biUnion_of_mem (u := P) (Finset.mem_coe.2
      (Finset.mem_range.2 (Nat.mod_lt k (by norm_num))))
  have hrot (k) : ∀ x ∈ X, rot k x ∈ X := by
    intro x hx
    obtain ⟨j, p, hp, rfl⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨k + j, p, hp, rot_add k j _⟩
  -- points off the rays
  have hbase {k : ℕ} {x} (hx : x ∈ P k) (h0 : x.2 = 0) :
      ∃ t ∈ Front, x = rot k (t, 0) := by
    obtain ⟨p, hp, rfl⟩ := hx
    have h1 : Complex.I ^ k * (p.2 : ℂ) = 0 := h0
    have h2 : p.2 = 0 := by
      exact_mod_cast (mul_eq_zero.1 h1).resolve_left (pow_ne_zero k Complex.I_ne_zero)
    refine ⟨p.1, (hD0 _).1 (h2 ▸ hp), ?_⟩
    simp only [ι, h2, Complex.ofReal_zero]
  have hconed {x} (hx : x ∈ X) (h0 : x.2 = 0) : ∃ y ∈ Coned, x = (y, 0) := by
    obtain ⟨k, hk⟩ := mem_iUnion.1 hx
    obtain ⟨t, ht, rfl⟩ := hbase hk h0
    obtain ⟨y, hy, h1⟩ := rot_coned (k := k) (front_subset ht)
    exact ⟨y, hy, h1⟩
  have hinj : ∀ x ∈ X, ∀ y ∈ X, x.2 = y.2 → x.2 ≠ 0 → x = y := by
    intro x hx y hy hxy h0
    obtain ⟨j, p, hp, rfl⟩ := mem_iUnion.1 hx
    obtain ⟨k, q, hq, rfl⟩ := mem_iUnion.1 hy
    have h1 : Complex.I ^ j * (p.2 : ℂ) = Complex.I ^ k * (q.2 : ℂ) := hxy
    have h2 : p.2 ≠ 0 := by
      intro h2
      refine h0 ?_
      change Complex.I ^ j * (p.2 : ℂ) = 0
      rw [h2, Complex.ofReal_zero, mul_zero]
    have h3 : p.2 = q.2 := by
      have h3 := congrArg norm h1
      simp only [norm_mul, norm_pow, Complex.norm_I, one_pow, one_mul, Complex.norm_real,
        Real.norm_eq_abs, abs_of_nonpos (hDI p hp).2, abs_of_nonpos (hDI q hq).2] at h3
      linarith
    obtain rfl := hDi p hp q hq h3 h2
    exact rot_eq_of_pow_eq (mul_right_cancel₀ (Complex.ofReal_ne_zero.2 h2) h1) _
  have haxes : ∀ x ∈ X, ∃ k : ℕ, ∃ s ∈ Icc (-1 : ℝ) 0, x.2 = Complex.I ^ k * s := by
    intro x hx
    obtain ⟨j, p, hp, rfl⟩ := mem_iUnion.1 hx
    exact ⟨j, p.2, hDI p hp, rfl⟩
  have hPcon (k) : IsConnected (P k) := hDc.image _ (hPc k).continuousOn
  have hPcom (k) : IsCompact (P k) := hD.image (hPc k)
  -- neighbours meet
  have hmeet (k) : (P k ∩ P (k + 1)).Nonempty := by
    obtain ⟨w, hw⟩ := exists_val_zero (Circle.exp (Real.pi / 4))
    have h1 : (w.val 0 : ℂ).re = √2 / 2 := by
      rw [hw, Circle.coe_exp, Complex.exp_ofReal_mul_I_re, Real.cos_pi_div_four]
    have h2 : (w.val 0 : ℂ).im = √2 / 2 := by
      rw [hw, Circle.coe_exp, Complex.exp_ofReal_mul_I_im, Real.sin_pi_div_four]
    have h3 : leg (turn 3 w) 0 ∈ Front := by
      refine leg_mem_front ?_
      rw [turn_val_zero]
      simp [pow_succ, h2]
    refine ⟨rot k (leg w 0, 0), ⟨(leg w 0, 0), (hD0 _).2 (leg_mem_front h1.ge), ?_⟩,
      ⟨(leg (turn 3 w) 0, 0), (hD0 _).2 h3, ?_⟩⟩
    · simp only [ι, Complex.ofReal_zero]
    · simp only [ι, Complex.ofReal_zero]
      rw [rot_add, leg_turn 1, turn_turn, turn_four]
  refine ⟨X, ?_, hrot, fun h ↦ ?_, ?_, haxes, hinj, fun z ↦ ?_, fun p hp q hq ↦ ?_⟩
  · rw [hX]
    exact (Finset.range 4).isCompact_biUnion fun k _ ↦ hPcom k
  · obtain ⟨y, ⟨p, hp, hpy⟩, hy⟩ := hconed h rfl
    have h1 : leg p.1 p.2 = 0 := hpy.trans (congrArg Prod.fst hy).symm
    have h2 : p.2 = 0 := by
      rw [← norm_leg p.1 hp.1.1, h1]
      simp
    have h3 : (1 - p.2 : ℂ) * p.1.val 0 = 0 := congrFun (congrArg Prod.fst h1) 0
    rw [h2] at h3
    simp at h3
  · obtain ⟨x, hx⟩ := hDs (-1) ⟨le_rfl, by norm_num⟩
    exact ⟨_, mem_iUnion.2 ⟨0, (x, -1), hx, rot_zero _⟩, by simp [ι]⟩
  · obtain ⟨k, w, hw, rfl⟩ := exists_turn z
    have h1 := image_closure_subset_closure_image (hPc k) (mem_image_of_mem _ (hDcl _ hw))
    simp only [ι, Complex.ofReal_zero, leg_turn] at h1
    refine closure_mono ?_ h1
    rintro _ ⟨p, ⟨hp, hp0⟩, rfl⟩
    refine ⟨mem_iUnion.2 ⟨k, p, hp, rfl⟩, ?_⟩
    exact mul_ne_zero (pow_ne_zero k Complex.I_ne_zero) (Complex.ofReal_ne_zero.2 (ne_of_lt hp0))
  -- three neighbours
  obtain ⟨a, hpa⟩ := mem_iUnion.1 hp
  obtain ⟨b, hqb⟩ := mem_iUnion.1 hq
  obtain ⟨k, ha, hb⟩ := exists_common a b
  let L : Set (((ℕ → ℂ) × ℂ) × ℂ) := P k ∪ P (k + 1) ∪ P (k + 3)
  have hLX : L ⊆ X := union_subset (union_subset (subset_iUnion P _) (subset_iUnion P _))
    (subset_iUnion P _)
  have hmem {c : ℕ} {x} (hx : x ∈ P c) (hc : c % 4 = k % 4 ∨ c % 4 = (k + 1) % 4 ∨
      c % 4 = (k + 3) % 4) : x ∈ L := by
    rcases hc with hc | hc | hc
    · exact Or.inl (Or.inl (hPmod hc ▸ hx))
    · exact Or.inl (Or.inr (hPmod hc ▸ hx))
    · exact Or.inr (hPmod hc ▸ hx)
  have hLc : IsConnected L := by
    refine ((hPcon k).union (hmeet k) (hPcon (k + 1))).union ?_ (hPcon (k + 3))
    obtain ⟨x, hx, hx'⟩ := hmeet (k + 3)
    rw [hPmod (show (k + 3 + 1) % 4 = k % 4 by omega)] at hx'
    exact ⟨x, Or.inl hx', hx⟩
  refine ⟨L, hLX, ((hPcom _).union (hPcom _)).union (hPcom _), hLc, hmem hpa ha, hmem hqb hb,
    fun S hSL hS hSc hSn ↦ ?_⟩
  by_cases hray : ∃ x ∈ S, x.2 ≠ 0
  · obtain ⟨x, hx, hx0⟩ := hray
    exact ray_case haxes hinj hS hSc hSn (hSL.trans hLX) hx hx0
  -- the continuum lies in the solenoid with cones
  push Not at hray
  intro hind
  have hSi : InjOn Prod.fst S := fun x hx y hy h ↦
    Prod.ext h ((hray x hx).trans (hray y hy).symm)
  refine not_indecomposable (hS.image continuous_fst) (hSc.image _ continuous_fst.continuousOn)
    (hSn.image_of_injOn hSi) ?_ ?_ (indecomposable_image hS continuous_fst.continuousOn hSi hind)
  · rintro _ ⟨x, hx, rfl⟩
    obtain ⟨y, hy, rfl⟩ := hconed (hLX (hSL hx)) (hray x hx)
    exact hy
  · -- a point of the solenoid which is missed
    obtain ⟨w, hw⟩ := exists_val_zero (-1)
    refine ⟨turn k w, ?_⟩
    rintro ⟨x, hx, hxw⟩
    have hx0 := hray x hx
    have key {i : ℕ} (hi : x ∈ P (k + i)) : ∃ u : Solenoid, √2 / 2 ≤ (u.val 0 : ℂ).re ∧
        Complex.I ^ i * u.val 0 = -1 := by
      obtain ⟨t, ⟨p, hp, rfl⟩, hxt⟩ := hbase hi hx0
      rw [leg_turn] at hxt
      have h1 : leg (turn (k + i) p.1) p.2 = leg (turn k w) 0 :=
        (congrArg Prod.fst hxt).symm.trans hxw
      obtain ⟨h2, h3⟩ := leg_injective hp.1.1.1 le_rfl h1
      have h4 := congrArg (fun z : Solenoid ↦ (z.val 0 : ℂ)) (h3 (h2 ▸ zero_lt_one))
      simp only [turn_val_zero, pow_add, mul_assoc, hw] at h4
      have h5 := mul_left_cancel₀ (pow_ne_zero _ Complex.I_ne_zero) h4
      exact ⟨p.1, hp.2, by simpa using h5⟩
    have hpos := half_sqrt_pos
    rcases hSL hx with (h | h) | h
    · obtain ⟨u, h1, h2⟩ := key (i := 0) h
      have h3 := congrArg Complex.re h2
      norm_num at h3
      linarith
    · obtain ⟨u, h1, h2⟩ := key (i := 1) h
      have h3 := congrArg Complex.im h2
      norm_num at h3
      linarith
    · obtain ⟨u, h1, h2⟩ := key (i := 3) h
      have h3 := congrArg Complex.im h2
      norm_num [pow_succ] at h3
      linarith

end TopologyByExample.OpenProblems.Resolved.TurnedRays
