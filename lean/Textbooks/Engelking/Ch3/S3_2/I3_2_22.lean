import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_2.I3_2_21
open Set Topology
namespace Engelking

universe u

/-! Local definitions for Engelking 3.2.22 (none of these is in the glossary). -/

-- LOCAL DEF
/-- Engelking 3.2.22: the continuous real functions on `ℝ` that are constant outside some closed
bounded interval `[a, b]`. -/
def constantBeyondIntervalFuns : Set (ℝ → ℝ) :=
  {f | Continuous f ∧ ∃ a b c : ℝ, ∀ x : ℝ, x ∉ Icc a b → f x = c}

-- LOCAL DEF
/-- Engelking 3.2.22: the ring `P` of the example, namely the closure of
`constantBeyondIntervalFuns` in `ℝ^ℝ` with the topology of uniform convergence (the book's
formula for closures, bridged in S2_6 as `uniformClosureFun`). -/
def stoneWeierstrassExampleRing : Set (ℝ → ℝ) :=
  uniformClosureFun constantBeyondIntervalFuns

-- LOCAL DEF
/-- Engelking 3.2.22: a space `X` *satisfies the Stone-Weierstrass theorem* if the conclusion of
Theorem 3.2.21 holds on `X` for every ring of continuous real functions on `X` containing the
constants, separating points and closed in `ℝ^X` (uniform topology). -/
def SatisfiesStoneWeierstrass (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ P : Set (X → ℝ), IsRingOfFunctions P → (∀ c : ℝ, (fun _ : X => c) ∈ P) →
    Set.SeparatesPoints P → uniformClosureFun P = P →
    P = {f : X → ℝ | Continuous f}

/-! ## Helper facts -/

/-- Membership in `constantBeyondIntervalFuns`, unfolded. -/
private theorem mem_constantBeyondIntervalFuns {f : ℝ → ℝ} :
    f ∈ constantBeyondIntervalFuns ↔
      Continuous f ∧ ∃ a b c : ℝ, ∀ x : ℝ, x ∉ Icc a b → f x = c :=
  Iff.rfl

/-- A continuous function on `ℝ` that is constant outside a compact interval is bounded. -/
private theorem bdd_of_mem_constantBeyondIntervalFuns {f : ℝ → ℝ}
    (hf : f ∈ constantBeyondIntervalFuns) : ∃ M : ℝ, ∀ x, |f x| ≤ M := by
  rw [mem_constantBeyondIntervalFuns] at hf
  obtain ⟨hc, a, b, c, hK⟩ := hf
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := a) (b := b)).exists_bound_of_continuousOn hc.continuousOn
  refine ⟨max C |c|, fun x => ?_⟩
  by_cases hx : x ∈ Icc a b
  · have h := hC x hx
    rw [Real.norm_eq_abs] at h
    exact h.trans (le_max_left _ _)
  · rw [hK x hx]
    exact le_max_right _ _

/-- The class `constantBeyondIntervalFuns` is closed under sum, difference and product. -/
private theorem constantBeyondIntervalFuns_ring {f g : ℝ → ℝ}
    (hf : f ∈ constantBeyondIntervalFuns) (hg : g ∈ constantBeyondIntervalFuns) :
    f + g ∈ constantBeyondIntervalFuns ∧ f - g ∈ constantBeyondIntervalFuns ∧
      f * g ∈ constantBeyondIntervalFuns := by
  rw [mem_constantBeyondIntervalFuns] at hf hg
  obtain ⟨hfc, a, b, c, hfK⟩ := hf
  obtain ⟨hgc, a', b', d, hgK⟩ := hg
  have key : ∀ x, x ∉ Icc (min a a') (max b b') → x ∉ Icc a b ∧ x ∉ Icc a' b' := by
    intro x hx
    refine ⟨fun h => hx ⟨?_, ?_⟩, fun h => hx ⟨?_, ?_⟩⟩
    · exact (min_le_left a a').trans h.1
    · exact h.2.trans (le_max_left b b')
    · exact (min_le_right a a').trans h.1
    · exact h.2.trans (le_max_right b b')
  refine ⟨?_, ?_, ?_⟩
  · rw [mem_constantBeyondIntervalFuns]
    refine ⟨hfc.add hgc, min a a', max b b', c + d, fun x hx => ?_⟩
    show f x + g x = c + d
    rw [hfK x (key x hx).1, hgK x (key x hx).2]
  · rw [mem_constantBeyondIntervalFuns]
    refine ⟨hfc.sub hgc, min a a', max b b', c - d, fun x hx => ?_⟩
    show f x - g x = c - d
    rw [hfK x (key x hx).1, hgK x (key x hx).2]
  · rw [mem_constantBeyondIntervalFuns]
    refine ⟨hfc.mul hgc, min a a', max b b', c * d, fun x hx => ?_⟩
    show f x * g x = c * d
    rw [hfK x (key x hx).1, hgK x (key x hx).2]

/-- A continuous-approximation criterion: a function uniformly approximable by continuous functions
is continuous. -/
private theorem continuous_of_approx {f : ℝ → ℝ}
    (h : ∀ ε : ℝ, 0 < ε → ∃ g : ℝ → ℝ, Continuous g ∧ ∀ x, |f x - g x| < ε) :
    Continuous f := by
  rw [Metric.continuous_iff]
  intro b ε hε
  obtain ⟨g, hg, hfg⟩ := h (ε / 3) (by linarith)
  obtain ⟨δ, hδ, hgδ⟩ := Metric.continuous_iff.1 hg b (ε / 3) (by linarith)
  refine ⟨δ, hδ, fun a ha => ?_⟩
  have h1 := hgδ a ha
  rw [Real.dist_eq] at h1 ⊢
  have h2 := hfg a
  have h3 := hfg b
  have key : |f a - f b| ≤ |f a - g a| + |g a - g b| + |g b - f b| := by
    rw [show f a - f b = (f a - g a) + (g a - g b) + (g b - f b) by ring]
    exact (abs_add_le _ _).trans (by gcongr; exact abs_add_le _ _)
  rw [abs_sub_comm (g b) (f b)] at key
  linarith

/-- Elements of the uniform closure of `A` are bounded when the elements of `A` are. -/
private theorem bdd_of_uniformClosureFun {A : Set (ℝ → ℝ)} {f : ℝ → ℝ}
    (hf : f ∈ uniformClosureFun A) (hA : ∀ g ∈ A, ∃ M : ℝ, ∀ x, |g x| ≤ M) :
    ∃ M : ℝ, ∀ x, |f x| ≤ M := by
  obtain ⟨g, hg, hfg⟩ := mem_uniformClosureFun_iff.1 hf 1 one_pos
  obtain ⟨M, hM⟩ := hA g hg
  refine ⟨M + 1, fun x => ?_⟩
  have h1 := hfg x
  have h2 := hM x
  have h3 := abs_sub_abs_le_abs_sub (f x) (g x)
  linarith

/-- Closure of a ring of bounded continuous functions is again a ring of functions. -/
private theorem isRingOfFunctions_uniformClosureFun {A : Set (ℝ → ℝ)}
    (hcont : ∀ g ∈ A, Continuous g) (hbdd : ∀ g ∈ A, ∃ M : ℝ, ∀ x, |g x| ≤ M)
    (hring : ∀ f ∈ A, ∀ g ∈ A, f + g ∈ A ∧ f - g ∈ A ∧ f * g ∈ A) :
    IsRingOfFunctions (uniformClosureFun A) := by
  have hcontU : ∀ f ∈ uniformClosureFun A, Continuous f := by
    intro f hf
    refine continuous_of_approx fun ε hε => ?_
    obtain ⟨k, hk, hfk⟩ := mem_uniformClosureFun_iff.1 hf ε hε
    exact ⟨k, hcont k hk, hfk⟩
  refine ⟨hcontU, fun f hf g hg => ⟨?_, ?_, ?_⟩⟩
  · -- sum
    refine mem_uniformClosureFun_iff.2 fun ε hε => ?_
    obtain ⟨k₁, hk₁, h₁⟩ := mem_uniformClosureFun_iff.1 hf (ε / 2) (by linarith)
    obtain ⟨k₂, hk₂, h₂⟩ := mem_uniformClosureFun_iff.1 hg (ε / 2) (by linarith)
    refine ⟨k₁ + k₂, (hring k₁ hk₁ k₂ hk₂).1, fun x => ?_⟩
    have e1 := h₁ x
    have e2 := h₂ x
    simp only [Pi.add_apply]
    rw [abs_lt] at e1 e2 ⊢
    constructor <;> linarith [e1.1, e1.2, e2.1, e2.2]
  · -- difference
    refine mem_uniformClosureFun_iff.2 fun ε hε => ?_
    obtain ⟨k₁, hk₁, h₁⟩ := mem_uniformClosureFun_iff.1 hf (ε / 2) (by linarith)
    obtain ⟨k₂, hk₂, h₂⟩ := mem_uniformClosureFun_iff.1 hg (ε / 2) (by linarith)
    refine ⟨k₁ - k₂, (hring k₁ hk₁ k₂ hk₂).2.1, fun x => ?_⟩
    have e1 := h₁ x
    have e2 := h₂ x
    simp only [Pi.sub_apply]
    rw [abs_lt] at e1 e2 ⊢
    constructor <;> linarith [e1.1, e1.2, e2.1, e2.2]
  · -- product
    obtain ⟨Af, hAf⟩ := bdd_of_uniformClosureFun hf hbdd
    obtain ⟨Bg, hBg⟩ := bdd_of_uniformClosureFun hg hbdd
    have hAf0 : 0 ≤ Af := (abs_nonneg _).trans (hAf 0)
    have hBg0 : 0 ≤ Bg := (abs_nonneg _).trans (hBg 0)
    refine mem_uniformClosureFun_iff.2 fun ε hε => ?_
    have hden : 0 < Af + Bg + 2 := by linarith
    have hδpos : 0 < min 1 (ε / (Af + Bg + 2)) := lt_min one_pos (div_pos hε hden)
    set δ := min 1 (ε / (Af + Bg + 2)) with hδdef
    have hδ1 : δ ≤ 1 := min_le_left _ _
    have hδ2 : δ * (Af + Bg + 2) ≤ ε := by
      have h := min_le_right 1 (ε / (Af + Bg + 2))
      rw [← hδdef, le_div_iff₀ hden] at h
      exact h
    obtain ⟨p, hp, hfp⟩ := mem_uniformClosureFun_iff.1 hf δ hδpos
    obtain ⟨q, hq, hgq⟩ := mem_uniformClosureFun_iff.1 hg δ hδpos
    refine ⟨p * q, (hring p hp q hq).2.2, fun x => ?_⟩
    have e1 : |f x - p x| < δ := hfp x
    have e2 : |g x - q x| < δ := hgq x
    have b1 : |g x| ≤ Bg := hBg x
    have b2 : |p x| ≤ Af + 1 := by
      have h := abs_sub_abs_le_abs_sub (p x) (f x)
      rw [abs_sub_comm (p x) (f x)] at h
      have := hAf x
      linarith
    have key : f x * g x - p x * q x = (f x - p x) * g x + p x * (g x - q x) := by ring
    have tri := abs_add_le ((f x - p x) * g x) (p x * (g x - q x))
    rw [abs_mul, abs_mul] at tri
    have m1 : |f x - p x| * |g x| ≤ δ * Bg :=
      mul_le_mul e1.le b1 (abs_nonneg _) hδpos.le
    have m2 : |p x| * |g x - q x| ≤ (Af + 1) * δ :=
      mul_le_mul b2 e2.le (abs_nonneg _) (by linarith)
    show |f x * g x - p x * q x| < ε
    rw [key]
    nlinarith [hδ2, hδpos, m1, m2, tri]

/-! ## The example -/

/-- Engelking 3.2.22 (assumptions): the ring `P` of the example is a ring of continuous real
functions on `ℝ`. -/
theorem stoneWeierstrassExampleRing_isRingOfFunctions :
    IsRingOfFunctions stoneWeierstrassExampleRing :=
  isRingOfFunctions_uniformClosureFun (fun _ hg => (mem_constantBeyondIntervalFuns.1 hg).1)
    (fun _ hg => bdd_of_mem_constantBeyondIntervalFuns hg)
    (fun _ hf _ hg => constantBeyondIntervalFuns_ring hf hg)

/-- Engelking 3.2.22 (assumptions): the ring `P` of the example contains all constant functions. -/
theorem stoneWeierstrassExampleRing_const_mem (c : ℝ) :
    (fun _ : ℝ => c) ∈ stoneWeierstrassExampleRing := by
  refine subset_uniformClosureFun (mem_constantBeyondIntervalFuns.2 ⟨continuous_const, 0, 0, c,
    fun x _ => rfl⟩)

/-- Engelking 3.2.22 (assumptions): the ring `P` of the example separates points of `ℝ`. -/
theorem stoneWeierstrassExampleRing_separatesPoints :
    Set.SeparatesPoints stoneWeierstrassExampleRing := by
  intro x y hxy
  have hd : 0 < |x - y| := abs_pos.2 (sub_ne_zero.2 hxy)
  have hS : (fun t : ℝ => max 0 (1 - |t - x| / |x - y|)) ∈ constantBeyondIntervalFuns := by
    refine mem_constantBeyondIntervalFuns.2 ⟨by fun_prop, x - |x - y|, x + |x - y|, 0,
      fun t ht => ?_⟩
    show max 0 (1 - |t - x| / |x - y|) = 0
    have h' : |x - y| < |t - x| := by
      by_contra hc
      have hl := abs_le.1 (not_lt.1 hc)
      exact ht ⟨by linarith [hl.1], by linarith [hl.2]⟩
    have h1 : 1 < |t - x| / |x - y| := (one_lt_div hd).2 h'
    exact max_eq_left (by linarith)
  refine ⟨_, subset_uniformClosureFun hS, ?_⟩
  show max 0 (1 - |x - x| / |x - y|) ≠ max 0 (1 - |y - x| / |x - y|)
  have h1 : max 0 (1 - |x - x| / |x - y|) = 1 := by
    rw [sub_self, abs_zero, zero_div, sub_zero]
    exact max_eq_right zero_le_one
  have h2 : max 0 (1 - |y - x| / |x - y|) = 0 := by
    rw [abs_sub_comm y x, div_self hd.ne', sub_self]
    exact max_self 0
  rw [h1, h2]
  norm_num

/-- Engelking 3.2.22 (assumptions): the ring `P` of the example is closed in `ℝ^ℝ` with the
topology of uniform convergence. -/
theorem stoneWeierstrassExampleRing_uniformClosure :
    uniformClosureFun stoneWeierstrassExampleRing = stoneWeierstrassExampleRing :=
  uniformClosureFun_uniformClosureFun _

/-- Engelking 3.2.22: the sine function is not in the ring `P` of the example. -/
theorem sin_not_mem_stoneWeierstrassExampleRing :
    Real.sin ∉ stoneWeierstrassExampleRing := by
  intro hmem
  obtain ⟨g, hg, hsg⟩ := mem_uniformClosureFun_iff.1 hmem (1 / 2) (by norm_num)
  obtain ⟨hgc, a, b, c, hK⟩ := mem_constantBeyondIntervalFuns.1 hg
  obtain ⟨n, hn⟩ := exists_nat_gt (|a| + |b| + 4)
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have hbig : |a| + |b| + 4 < (n : ℝ) * (2 * Real.pi) := by
    nlinarith [Real.pi_gt_three, mul_nonneg hn0 (sub_nonneg.2 Real.pi_gt_three.le),
      abs_nonneg a, abs_nonneg b]
  have hsp : Real.sin (Real.pi / 2 + (n : ℝ) * (2 * Real.pi)) = 1 := by
    rw [Real.sin_add_nat_mul_two_pi, Real.sin_pi_div_two]
  have hsq : Real.sin (-(Real.pi / 2) - (n : ℝ) * (2 * Real.pi)) = -1 := by
    rw [Real.sin_sub_nat_mul_two_pi, Real.sin_neg, Real.sin_pi_div_two]
  have hp : Real.pi / 2 + (n : ℝ) * (2 * Real.pi) ∉ Icc a b := fun h => by
    have hb := h.2
    linarith [Real.pi_pos, le_abs_self b, abs_nonneg a, abs_nonneg b]
  have hq : -(Real.pi / 2) - (n : ℝ) * (2 * Real.pi) ∉ Icc a b := fun h => by
    have ha := h.1
    linarith [Real.pi_pos, neg_abs_le a, abs_nonneg a, abs_nonneg b]
  have e1 := hsg (Real.pi / 2 + (n : ℝ) * (2 * Real.pi))
  have e2 := hsg (-(Real.pi / 2) - (n : ℝ) * (2 * Real.pi))
  rw [hsp, hK _ hp] at e1
  rw [hsq, hK _ hq] at e2
  rw [abs_lt] at e1 e2
  linarith [e1.1, e1.2, e2.1, e2.2]

/-- Engelking 3.2.22: the ring `P` of the example is not the whole ring of continuous real
functions on `ℝ`, since it omits `sin`. -/
theorem stoneWeierstrassExampleRing_ne_continuous :
    stoneWeierstrassExampleRing ≠ {f : ℝ → ℝ | Continuous f} := by
  intro h
  apply sin_not_mem_stoneWeierstrassExampleRing
  rw [h]
  exact Real.continuous_sin

/-- Engelking 3.2.22: compactness cannot be dropped from Theorem 3.2.21. On `ℝ` the ring `P` of the
example satisfies the algebraic and topological hypotheses of 3.2.21 (ring of continuous functions,
constants, separation of points, closed in the uniform topology), yet `P` is not the ring of all
continuous functions. -/
theorem stoneWeierstrass_compactness_essential :
    IsRingOfFunctions stoneWeierstrassExampleRing ∧
      (∀ c : ℝ, (fun _ : ℝ => c) ∈ stoneWeierstrassExampleRing) ∧
      Set.SeparatesPoints stoneWeierstrassExampleRing ∧
      uniformClosureFun stoneWeierstrassExampleRing = stoneWeierstrassExampleRing ∧
      stoneWeierstrassExampleRing ≠ {f : ℝ → ℝ | Continuous f} :=
  ⟨stoneWeierstrassExampleRing_isRingOfFunctions, stoneWeierstrassExampleRing_const_mem,
    stoneWeierstrassExampleRing_separatesPoints, stoneWeierstrassExampleRing_uniformClosure,
    stoneWeierstrassExampleRing_ne_continuous⟩

/-- Engelking 3.2.22: the compactness assumption of Theorem 3.2.21 is essential, so the space `ℝ` of
the example must be non-compact. -/
theorem real_not_isCompactSpace : ¬ IsCompactSpace ℝ := by
  intro h
  exact not_compactSpace_iff.2 inferInstance h.2

/-! ## The cited claim (Exercise 3.2.K) -/

/-- Engelking 3.2.22 (cited from Exercise 3.2.K): a completely regular (Tychonoff) space that
satisfies the Stone-Weierstrass theorem is compact. -/
def Cited.completelyRegular_stoneWeierstrass_isCompact : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsTychonoff X → SatisfiesStoneWeierstrass X →
    IsCompactSpace X

end Engelking
