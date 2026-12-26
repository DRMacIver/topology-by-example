/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import Mathlib.Tactic
import TopologyByExample.Theorems.CpLinear
import TopologyByExample.OpenProblems.Resolved.RigidCompactum
import TopologyByExample.OpenProblems.Resolved.RigidSquare

/-!
# A compact metrizable space which is not `u`-equivalent to its double

There is an infinite compact metrizable space `X` such that `C_p(X)` is not uniformly homeomorphic
to `C_p(X) × C_p(X)`. The space of continuous functions on the product of `X` with a convergent
sequence is linearly homeomorphic to its square. Hence `X` is neither `u`-equivalent nor
`l`-equivalent to that product.

The result on the square is due to van Mill, Pelant and Pol (*Note on function spaces with the
topology of pointwise convergence*, Arch. Math. (Basel) 80 (2003), 655–663), and to R. Pol for
linear homeomorphisms. The space and the proof used here are different.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved

namespace RigidSquare

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem uc_eval (x : X) : UC fun f : C(X, ℝ) ↦ f x := fun ε hε ↦
  ⟨{x}, ε, hε, fun _ _ h ↦ h x (Finset.mem_singleton_self x)⟩

private theorem UC.add {l l' : C(X, ℝ) → ℝ} (h : UC l) (h' : UC l') :
    UC fun f ↦ l f + l' f := by
  classical
  intro ε hε
  obtain ⟨K, δ, hδ, hK⟩ := h (ε / 2) (half_pos hε)
  obtain ⟨K', δ', hδ', hK'⟩ := h' (ε / 2) (half_pos hε)
  refine ⟨K ∪ K', min δ δ', lt_min hδ hδ', fun f g hfg ↦ ?_⟩
  have h1 := hK f g fun x hx ↦
    (hfg x (Finset.mem_union_left _ hx)).trans_le (min_le_left _ _)
  have h2 := hK' f g fun x hx ↦
    (hfg x (Finset.mem_union_right _ hx)).trans_le (min_le_right _ _)
  rw [abs_lt] at *
  constructor <;> linarith

private theorem UC.mul {l : C(X, ℝ) → ℝ} (h : UC l) {c : ℝ} (hc : |c| ≤ 1) :
    UC fun f ↦ c * l f := by
  intro ε hε
  obtain ⟨K, δ, hδ, hK⟩ := h ε hε
  refine ⟨K, δ, hδ, fun f g hfg ↦ ?_⟩
  rw [← mul_sub, abs_mul]
  exact (mul_le_of_le_one_left (abs_nonneg _) hc).trans_lt (hK f g hfg)

private theorem UC.sub {l l' : C(X, ℝ) → ℝ} (h : UC l) (h' : UC l') :
    UC fun f ↦ l f - l' f := by
  simpa only [neg_one_mul, ← sub_eq_add_neg] using h.add (h'.mul (c := -1) (by simp))

private theorem UC.comp {l : C(Y, ℝ) → ℝ} (h : UC l) {φ : C(X, ℝ) → C(Y, ℝ)}
    (hφ : ∀ y, UC fun f ↦ φ f y) : UC fun f ↦ l (φ f) := by
  classical
  intro ε hε
  obtain ⟨K, δ, hδ, hK⟩ := h ε hε
  have h1 : ∃ (K' : Finset X) (δ' : ℝ), 0 < δ' ∧ ∀ f g : C(X, ℝ),
      (∀ x ∈ K', |f x - g x| < δ') → ∀ y ∈ K, |φ f y - φ g y| < δ := by
    clear hK
    induction K using Finset.induction_on with
    | empty => exact ⟨∅, 1, one_pos, by simp⟩
    | insert y K _ ih =>
      obtain ⟨K₁, δ₁, hδ₁, h₁⟩ := ih
      obtain ⟨K₂, δ₂, hδ₂, h₂⟩ := hφ y δ hδ
      refine ⟨K₁ ∪ K₂, min δ₁ δ₂, lt_min hδ₁ hδ₂, fun f g hfg z hz ↦ ?_⟩
      rcases Finset.mem_insert.1 hz with rfl | hz
      · exact h₂ f g fun x hx ↦
          (hfg x (Finset.mem_union_right _ hx)).trans_le (min_le_right _ _)
      · exact h₁ f g (fun x hx ↦
          (hfg x (Finset.mem_union_left _ hx)).trans_le (min_le_left _ _)) z hz
  obtain ⟨K', δ', hδ', h'⟩ := h1
  exact ⟨K', δ', hδ', fun f g hfg ↦ hK _ _ (h' f g hfg)⟩

end RigidSquare

namespace SequenceFactor

open RigidSquare OpenProblems.Opit1MobiOrderedCpMauldin

variable {X Y T : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace T]

/-- A uniform homeomorphism of the function spaces in terms of the coordinates. -/
private theorem exists_equiv (h : AreUEquivalent X Y) :
    ∃ Φ : C(X, ℝ) ≃ C(Y, ℝ), (∀ y, UC fun f ↦ Φ f y) ∧ ∀ x, UC fun g ↦ Φ.symm g x := by
  obtain ⟨e, he, he'⟩ := h
  refine ⟨⟨fun f ↦ ⟨(e ⟨f, f.continuous⟩).val, (e ⟨f, f.continuous⟩).property⟩,
    fun g ↦ ⟨(e.symm ⟨g, g.continuous⟩).val, (e.symm ⟨g, g.continuous⟩).property⟩, fun f ↦ ?_,
    fun g ↦ ?_⟩, fun y ε hε ↦ ?_, fun x ε hε ↦ ?_⟩
  · exact ContinuousMap.ext fun x ↦
      congrFun (congrArg Subtype.val (e.symm_apply_apply ⟨f, f.continuous⟩)) x
  · exact ContinuousMap.ext fun x ↦
      congrFun (congrArg Subtype.val (e.apply_symm_apply ⟨g, g.continuous⟩)) x
  · obtain ⟨K, δ, hδ, h⟩ := he {y} ε hε
    exact ⟨K, δ, hδ, fun f g hfg ↦ h ⟨f, f.continuous⟩ ⟨g, g.continuous⟩ hfg y
      (Finset.mem_singleton_self y)⟩
  · obtain ⟨K, δ, hδ, h⟩ := he' {x} ε hε
    exact ⟨K, δ, hδ, fun f g hfg ↦ h ⟨f, f.continuous⟩ ⟨g, g.continuous⟩ hfg x
      (Finset.mem_singleton_self x)⟩

/-! ### The product with a convergent sequence -/

private theorem continuous_elim {s : ℕ → OnePoint ℕ}
    (h : ∀ k, s k = OnePoint.infty ∨ ∃ n : ℕ, s k = n ∧ k ≤ 2 * n + 2) :
    Continuous (fun k ↦ OnePoint.elim k OnePoint.infty s : OnePoint ℕ → OnePoint ℕ) := by
  rw [OnePoint.continuous_iff_from_nat]
  intro U hU
  have h1 : ((↑) : ℕ → OnePoint ℕ) ⁻¹' U ∈ atTop := by
    have h2 := (OnePoint.continuous_iff_from_nat (id : OnePoint ℕ → OnePoint ℕ)).1 continuous_id
    exact h2 hU
  obtain ⟨N, hN⟩ := mem_atTop_sets.1 h1
  refine mem_atTop_sets.2 ⟨2 * N + 3, fun k hk ↦ ?_⟩
  rcases h k with h3 | ⟨n, h3, h4⟩
  · change s k ∈ U
    rw [h3]
    exact mem_of_mem_nhds hU
  · change s k ∈ U
    rw [h3]
    exact hN n (by omega)

private def sig : C(OnePoint ℕ, OnePoint ℕ) :=
  ⟨fun k ↦ OnePoint.elim k OnePoint.infty fun k ↦ ((2 * k + 2 : ℕ) : OnePoint ℕ),
    continuous_elim fun k ↦ .inr ⟨2 * k + 2, rfl, by omega⟩⟩

private def tau : C(OnePoint ℕ, OnePoint ℕ) :=
  ⟨fun k ↦ OnePoint.elim k OnePoint.infty fun k ↦ ((2 * k + 1 : ℕ) : OnePoint ℕ),
    continuous_elim fun k ↦ .inr ⟨2 * k + 1, rfl, by omega⟩⟩

private def pp : C(OnePoint ℕ, OnePoint ℕ) :=
  ⟨fun k ↦ OnePoint.elim k OnePoint.infty fun k ↦
      if k % 2 = 0 ∧ k ≠ 0 then (((k - 2) / 2 : ℕ) : OnePoint ℕ) else OnePoint.infty,
    continuous_elim fun k ↦ by
      split_ifs with h
      · exact .inr ⟨_, rfl, by omega⟩
      · exact .inl rfl⟩

private def qq : C(OnePoint ℕ, OnePoint ℕ) :=
  ⟨fun k ↦ OnePoint.elim k OnePoint.infty fun k ↦
      if k % 2 = 1 then ((k / 2 : ℕ) : OnePoint ℕ) else OnePoint.infty,
    continuous_elim fun k ↦ by
      split_ifs with h
      · exact .inr ⟨_, rfl, by omega⟩
      · exact .inl rfl⟩

private def zz : C(OnePoint ℕ, ℝ) :=
  ⟨fun k ↦ OnePoint.elim k 0 fun k ↦ if k = 0 then 1 else 0, by
    rw [OnePoint.continuous_iff_from_nat]
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with k hk
    simp [hk.ne']⟩

private def h₁ (h : C(X × OnePoint ℕ, ℝ)) : C(X × OnePoint ℕ, ℝ) :=
  ⟨fun p ↦ h (p.1, sig p.2), by fun_prop⟩

private def h₂ (h : C(X × OnePoint ℕ, ℝ)) : C(X × OnePoint ℕ, ℝ) :=
  ⟨fun p ↦ h (p.1, tau p.2) + h (p.1, ((0 : ℕ) : OnePoint ℕ)) - h (p.1, OnePoint.infty),
    by fun_prop⟩

private def join (f g : C(X × OnePoint ℕ, ℝ)) : C(X × OnePoint ℕ, ℝ) :=
  ⟨fun p ↦ f (p.1, pp p.2) + (g (p.1, qq p.2) - g (p.1, OnePoint.infty)) +
    zz p.2 * (g (p.1, OnePoint.infty) - f (p.1, OnePoint.infty)), by fun_prop⟩

private theorem join_h (h : C(X × OnePoint ℕ, ℝ)) : join (h₁ h) (h₂ h) = h := by
  ext ⟨x, k⟩
  induction k using OnePoint.rec with
  | infty => simp [join, h₁, h₂, pp, qq, zz, sig, tau]
  | coe k =>
    rcases Nat.eq_zero_or_pos k with rfl | h0
    · simp [join, h₁, h₂, pp, qq, zz, sig, tau]
    · rcases Nat.mod_two_eq_zero_or_one k with h1 | h1
      · have h2 : 2 * ((k - 2) / 2) + 2 = k := by omega
        simp [join, h₁, h₂, pp, qq, zz, sig, tau, h0.ne', h1, h2]
      · have h2 : 2 * (k / 2) + 1 = k := by omega
        simp [join, h₁, h₂, pp, qq, zz, sig, tau, h0.ne', h1, h2]
        ring

private theorem h₁_join (f g : C(X × OnePoint ℕ, ℝ)) : h₁ (join f g) = f := by
  ext ⟨x, k⟩
  induction k using OnePoint.rec with
  | infty => simp [join, h₁, pp, qq, zz, sig]
  | coe k => simp [join, h₁, pp, qq, zz, sig]

private theorem h₂_join (f g : C(X × OnePoint ℕ, ℝ)) : h₂ (join f g) = g := by
  ext ⟨x, k⟩
  induction k using OnePoint.rec with
  | infty => simp [join, h₂, pp, qq, zz, tau]
  | coe k =>
    have h1 : (2 * k + 1) % 2 = 1 := by omega
    have h2 : (2 * k + 1) / 2 = k := by omega
    simp [join, h₂, pp, qq, zz, tau, h1, h2]
    ring

private theorem uc_h₁ (p : X × OnePoint ℕ) : UC fun h ↦ h₁ h p := uc_eval _

private theorem uc_h₂ (p : X × OnePoint ℕ) : UC fun h ↦ h₂ h p :=
  ((uc_eval _).add (uc_eval _)).sub (uc_eval _)

private theorem abs_zz (k : OnePoint ℕ) : |zz k| ≤ 1 := by
  induction k using OnePoint.rec with
  | infty => simp [zz]
  | coe k => by_cases h : k = 0 <;> simp [zz, h]

private theorem uc_join {f g : C(T, ℝ) → C(X × OnePoint ℕ, ℝ)} (hf : ∀ p, UC fun k ↦ f k p)
    (hg : ∀ p, UC fun k ↦ g k p) (p : X × OnePoint ℕ) : UC fun k ↦ join (f k) (g k) p :=
  ((hf _).add ((hg _).sub (hg _))).add (((hg _).sub (hf _)).mul (abs_zz _))

/-- The first half of a function on the double. -/
private def left (g : C(X ⊕ X, ℝ)) : C(X, ℝ) := ⟨fun x ↦ g (.inl x), by fun_prop⟩

/-- The second half of a function on the double. -/
private def right (g : C(X ⊕ X, ℝ)) : C(X, ℝ) := ⟨fun x ↦ g (.inr x), by fun_prop⟩

private def glue (f g : C(X, ℝ)) : C(X ⊕ X, ℝ) := ⟨Sum.elim f g, by fun_prop⟩

private theorem exists_equiv_sum (h : AreUEquivalent X (X × OnePoint ℕ)) :
    ∃ Φ : C(X, ℝ) ≃ C(X ⊕ X, ℝ), (∀ y, UC fun f ↦ Φ f y) ∧ ∀ x, UC fun g ↦ Φ.symm g x := by
  obtain ⟨e, he, he'⟩ := exists_equiv h
  refine ⟨⟨fun f ↦ glue (e.symm (h₁ (e f))) (e.symm (h₂ (e f))),
    fun g ↦ e.symm (join (e (left g)) (e (right g))), fun f ↦ ?_, fun g ↦ ?_⟩, ?_, fun x ↦ ?_⟩
  · have h1 : left (glue (e.symm (h₁ (e f))) (e.symm (h₂ (e f)))) = e.symm (h₁ (e f)) := rfl
    have h2 : right (glue (e.symm (h₁ (e f))) (e.symm (h₂ (e f)))) = e.symm (h₂ (e f)) := rfl
    simp only [h1, h2, e.apply_symm_apply, join_h, e.symm_apply_apply]
  · simp only [e.apply_symm_apply, h₁_join, h₂_join, e.symm_apply_apply]
    ext (x | x) <;> rfl
  · rintro (x | x)
    · exact ((he' x).comp uc_h₁).comp he
    · exact ((he' x).comp uc_h₂).comp he
  · exact (he' x).comp (uc_join (fun p ↦ (he p).comp fun y ↦ uc_eval _)
      fun p ↦ (he p).comp fun y ↦ uc_eval _)

/-- There is an infinite compact metrizable space `X` such that `C_p(X)` is not uniformly
homeomorphic to its square. -/
theorem op1869 : ¬ CpSquareUniformHomeoCompactMetrizable := by
  intro H
  obtain ⟨X, _, hc, hm, hi, hrig⟩ := CircleChains.exists_rigid
  obtain ⟨Φ, hΦ, hS⟩ := exists_equiv (H X inferInstance hi hc hm)
  exact not_exists_equiv hrig Φ hΦ hS

/-- There is an infinite compact metrizable space which is not `u`-equivalent to its product with
a convergent sequence. -/
theorem op2280 : ¬ CompactMetrizableUEquivProdConvergentSeq := by
  intro H
  obtain ⟨X, _, hc, hm, hi, hrig⟩ := CircleChains.exists_rigid
  obtain ⟨Φ, hΦ, hS⟩ := exists_equiv_sum (H X inferInstance hi hc hm)
  exact not_exists_equiv hrig Φ hΦ hS

/-- There is an infinite compact metrizable space which is not `l`-equivalent to its product with
a convergent sequence. -/
theorem op1068 : ¬ CompactMetrizableLEquivProdConvergentSeq := by
  intro H
  refine op2280 fun X _ h1 h2 h3 h4 ↦ ?_
  obtain ⟨h, hadd, hsmul⟩ := H X h1 h2 h3 h4
  have hlin : CpLinear.IsLinearCp h := ⟨hadd, hsmul⟩
  exact ⟨h.toEquiv, hlin.isPointwiseUniformContinuous h.continuous,
    hlin.symm.isPointwiseUniformContinuous h.symm.continuous⟩

end SequenceFactor

end TopologyByExample.OpenProblems.Resolved
