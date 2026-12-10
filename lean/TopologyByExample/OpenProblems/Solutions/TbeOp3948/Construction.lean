/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Analysis.Normed.Group.Subgroup
public import Mathlib.Analysis.SpecificLimits.Basic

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
      simp [hf k (le_of_max_le_left hk), hg k (le_of_max_le_right hk)]⟩
  zero_mem' := ⟨0, fun _ _ => rfl⟩
  neg_mem' := by
    rintro f ⟨N, hf⟩
    exact ⟨N, fun k hk => by simp [hf k hk]⟩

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
    exact ⟨N, fun k hk => by simp [hN k hk]⟩)

/-- The coordinates of `scale w y`. -/
@[simp] theorem scale_coord (w : ℕ → ℝ) (y : V) (k : ℕ) :
    (scale w y).coord k = w k * y.coord k := rfl

/-- Scaling by mutually inverse multipliers cancels. -/
theorem scale_scale {w w' : ℕ → ℝ} (h : ∀ k, w k * w' k = 1) (y : V) :
    scale w (scale w' y) = y :=
  V.ext' fun k => by simp [← mul_assoc, h]

/-- Scaling fixes the zero vector. -/
theorem scale_zero (w : ℕ → ℝ) : scale w 0 = 0 :=
  V.ext' fun k => by simp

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
      · simp [V.coord, hN k (not_lt.1 hk)]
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
  · simp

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
  simp [mul, rdiv]

/-- `rdiv a b` is the only solution of `mul x b = a`. -/
theorem eq_rdiv_of_mul_eq {a b x : G} (h : mul x b = a) : x = rdiv a b := by
  subst h
  obtain ⟨x₁, x₂⟩ := x
  simp [mul, rdiv]

/-- `mul b (ldiv b a) = a`. -/
theorem mul_ldiv (a b : G) : mul b (ldiv b a) = a := by
  obtain ⟨a₁, a₂⟩ := a
  simp [mul, ldiv, scale_scale (mult_mul_invMult _ _)]

/-- `ldiv b a` is the only solution of `mul b x = a`. -/
theorem eq_ldiv_of_mul_eq {a b x : G} (h : mul b x = a) : x = ldiv b a := by
  subst h
  obtain ⟨x₁, x₂⟩ := x
  simp [mul, ldiv, scale_scale (invMult_mul_mult _ _)]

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
  simp [c, this]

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
  · have : (unitVec n).coord k = 0 := by simp [unitVec, Pi.single_eq_of_ne hk]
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
    fun n => by simp [ldiv, scale_scale (invMult_mul_mult _ _)]
  have e0 : (ldiv ((0 : S), (0 : V)) ((0 : S), (0 : V))).2 = 0 := by
    simp [ldiv, scale_zero]
  simp only [Function.comp_def, e1, e0] at h
  obtain ⟨n, hn⟩ := (Metric.tendsto_atTop.1 h) 1 one_pos
  have h1 := BoundedContinuousFunction.dist_coe_le_dist (f := (unitVec n : ℕ →ᵇ ℝ))
    (g := ((0 : V) : ℕ →ᵇ ℝ)) n
  have h2 : dist ((unitVec n : ℕ →ᵇ ℝ) n) (((0 : V) : ℕ →ᵇ ℝ) n) = 1 := by
    change dist ((unitVec n).coord n) ((0 : V).coord n) = 1
    simp [unitVec]
  rw [← Subtype.dist_eq] at h1
  linarith [hn n le_rfl]

end TopologyByExample.OpenProblems.Solutions.TbeOp3948
