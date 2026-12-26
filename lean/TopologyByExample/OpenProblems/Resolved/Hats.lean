/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.UniformSpace.Pi
public import Mathlib.Topology.UniformSpace.Real
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
import Mathlib.Tactic

/-!
# The function space of the line absorbs null families

We consider the points `n + 2 ^ (- j - 1)` of the line for natural numbers `n` and `j`. A
continuous function `f` gives the family of the differences of `f (n + 2 ^ (- j - 1))` and `f
n`, and for every `n` this family tends to zero with `j`. Conversely, every family with this
property is obtained from a continuous function, which is a combination of hat functions with
disjoint supports, and whose value at each point depends on one member of the family.

Let `A` be a countable set with a map `row` to the natural numbers. Then a pair of a function
`f` on the line and a family `g` on `A` can be coded by a single function on the line: the old
differences of `f` and the members of `g` together become the new differences. This is a
uniform homeomorphism for the topologies of pointwise convergence, and the new function is
continuous if and only if `f` is continuous and `g` tends to zero in each row.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Hats

/-- Families in which every row has finitely many large members. -/
@[expose] def NullRows {A : Type} (row : A → ℕ) (g : A → ℝ) : Prop :=
  ∀ n, ∀ ε > 0, {a | row a = n ∧ ε < |g a|}.Finite

/-- The distance of a hat from its natural number. -/
private noncomputable def off (j : ℕ) : ℝ := (1 / 2) ^ (j + 1)

private theorem off_pos (j : ℕ) : 0 < off j := by unfold off; positivity

private theorem off_le_half (j : ℕ) : off j ≤ 1 / 2 := by
  unfold off
  rw [pow_succ]
  have : (1 / 2 : ℝ) ^ j ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  linarith

private theorem off_le_half_mul {j k : ℕ} (h : j < k) : off k ≤ off j / 2 := by
  unfold off
  have : (1 / 2 : ℝ) ^ (k + 1) ≤ (1 / 2) ^ (j + 1 + 1) :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  rw [pow_succ _ (j + 1)] at this
  linarith

private theorem tendsto_off : Tendsto off atTop (𝓝 0) :=
  (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).comp
    (tendsto_add_atTop_nat 1)

/-- The top of a hat. -/
private noncomputable def top (q : ℕ × ℕ) : ℝ := q.1 + off q.2

/-- The hat functions. -/
private noncomputable def hat (q : ℕ × ℕ) (x : ℝ) : ℝ := max 0 (1 - 4 * |x - top q| / off q.2)

private theorem continuous_hat (q : ℕ × ℕ) : Continuous (hat q) := by
  unfold hat
  fun_prop

private theorem hat_top (q : ℕ × ℕ) : hat q (top q) = 1 := by
  simp [hat]

private theorem hat_nonneg (q : ℕ × ℕ) (x : ℝ) : 0 ≤ hat q x := le_max_left _ _

private theorem hat_le_one (q : ℕ × ℕ) (x : ℝ) : hat q x ≤ 1 := by
  refine max_le zero_le_one (sub_le_self _ ?_)
  have := off_pos q.2
  positivity

private theorem bounds_of_hat_ne {q : ℕ × ℕ} {x : ℝ} (h : hat q x ≠ 0) :
    q.1 + 3 / 4 * off q.2 < x ∧ x < q.1 + 5 / 4 * off q.2 := by
  have h0 := off_pos q.2
  have h1 : 4 * |x - top q| / off q.2 < 1 := by
    by_contra hc
    exact h (max_eq_left (by linarith [not_lt.1 hc]))
  rw [div_lt_one h0] at h1
  have h2 := abs_lt.1 (show |x - top q| < off q.2 / 4 by linarith)
  unfold top at h2
  constructor <;> linarith [h2.1, h2.2]

private theorem eq_of_hat_ne {q q' : ℕ × ℕ} {x : ℝ} (h : hat q x ≠ 0) (h' : hat q' x ≠ 0) :
    q = q' := by
  have h1 := bounds_of_hat_ne h
  have h2 := bounds_of_hat_ne h'
  have h3 := off_pos q.2
  have h4 := off_pos q'.2
  have h5 := off_le_half q.2
  have h6 := off_le_half q'.2
  have hn : q.1 = q'.1 := by
    have h7 : (q.1 : ℝ) < q'.1 + 1 := by linarith [h1.1, h2.2]
    have h8 : (q'.1 : ℝ) < q.1 + 1 := by linarith [h1.2, h2.1]
    have h7 : q.1 < q'.1 + 1 := by exact_mod_cast h7
    have h8 : q'.1 < q.1 + 1 := by exact_mod_cast h8
    omega
  refine Prod.ext hn ?_
  rw [hn] at h1
  rcases lt_trichotomy q.2 q'.2 with hlt | heq | hlt
  · linarith [off_le_half_mul hlt, h1.1, h2.2]
  · exact heq
  · linarith [off_le_half_mul hlt, h1.2, h2.1]

open Classical in
/-- The index of the hat which does not vanish at a point. -/
private noncomputable def sel (x : ℝ) : ℕ × ℕ := if h : ∃ q, hat q x ≠ 0 then h.choose else 0

private theorem sel_eq {q : ℕ × ℕ} {x : ℝ} (h : hat q x ≠ 0) : sel x = q := by
  have h' : ∃ q, hat q x ≠ 0 := ⟨q, h⟩
  rw [sel, dite_eq_left h']
  exact eq_of_hat_ne h'.choose_spec h

/-- The combination of the hats with given coefficients. -/
private noncomputable def glue (z : ℕ × ℕ → ℝ) (x : ℝ) : ℝ := z (sel x) * hat (sel x) x

/-- The differences of the values at the tops of the hats and at the natural numbers. -/
private noncomputable def diffs (f : ℝ → ℝ) (q : ℕ × ℕ) : ℝ := f (top q) - f q.1

private theorem glue_top (z : ℕ × ℕ → ℝ) (q : ℕ × ℕ) : glue z (top q) = z q := by
  rw [glue, sel_eq (by rw [hat_top]; exact one_ne_zero), hat_top, mul_one]

private theorem glue_nat (z : ℕ × ℕ → ℝ) (n : ℕ) : glue z n = 0 := by
  have : hat (sel n) n = 0 := by
    by_contra h
    have h1 := bounds_of_hat_ne h
    have h2 := off_pos (sel n).2
    have h3 := off_le_half (sel n).2
    have h4 : ((sel n).1 : ℝ) < n := by linarith [h1.1]
    have h5 : (n : ℝ) < (sel n).1 + 1 := by linarith [h1.2]
    have h4 : (sel n).1 < n := by exact_mod_cast h4
    have h5 : n < (sel n).1 + 1 := by exact_mod_cast h5
    omega
  rw [glue, this, mul_zero]

private theorem diffs_glue (z : ℕ × ℕ → ℝ) : diffs (glue z) = z := by
  ext q
  rw [diffs, glue_top, glue_nat, sub_zero]

private theorem nullRows_diffs {f : ℝ → ℝ} (hf : Continuous f) : NullRows Prod.fst (diffs f) := by
  intro n ε hε
  have h1 : Tendsto (fun j ↦ f (n + off j) - f n) atTop (𝓝 0) := by
    have h2 : Tendsto (fun j ↦ (n : ℝ) + off j) atTop (𝓝 n) := by
      simpa using tendsto_off.const_add (n : ℝ)
    simpa using ((hf.tendsto n).comp h2).sub_const (f n)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h1.abs.eventually_lt_const (by rwa [abs_zero]))
  refine ((finite_Iio N).image fun j ↦ (n, j)).subset ?_
  rintro ⟨m, j⟩ ⟨rfl, hj⟩
  refine ⟨j, ?_, rfl⟩
  by_contra hc
  exact (hN j (not_lt.1 hc)).not_gt hj

private theorem continuous_glue {z : ℕ × ℕ → ℝ} (hz : NullRows Prod.fst z) :
    Continuous (glue z) := by
  refine continuous_iff_continuousAt.2 fun x₀ ↦ Metric.tendsto_nhds.2 fun ε hε ↦ ?_
  obtain ⟨N, hN⟩ := exists_nat_gt (x₀ + 1)
  have hfin : {q : ℕ × ℕ | q.1 < N ∧ ε / 3 < |z q|}.Finite := by
    refine ((finite_Iio N).biUnion fun n _ ↦ hz n (ε / 3) (by positivity)).subset ?_
    exact fun q hq ↦ mem_iUnion₂.2 ⟨q.1, hq.1, rfl, hq.2⟩
  let S : ℝ → ℝ := fun x ↦ ∑ q ∈ hfin.toFinset, z q * hat q x
  have hS : Continuous S := continuous_finsetSum _ fun q _ ↦
    continuous_const.mul (continuous_hat q)
  have key (x : ℝ) (hx : x < x₀ + 1) : |glue z x - S x| ≤ ε / 3 := by
    by_cases h0 : hat (sel x) x = 0
    · have h1 : ∀ q, hat q x = 0 := fun q ↦ by
        by_contra h
        exact h (sel_eq h ▸ h0)
      have h2 : S x = 0 := Finset.sum_eq_zero fun q _ ↦ by rw [h1, mul_zero]
      rw [glue, h0, h2, mul_zero, sub_zero, abs_zero]
      positivity
    · have h1 : ∀ q, q ≠ sel x → z q * hat q x = 0 := fun q hq ↦ by
        by_cases h : hat q x = 0
        · rw [h, mul_zero]
        · exact (hq (sel_eq h).symm).elim
      by_cases h2 : sel x ∈ hfin.toFinset
      · have h3 : S x = glue z x := Finset.sum_eq_single_of_mem _ h2 fun q _ hq ↦ h1 q hq
        rw [h3, sub_self, abs_zero]
        positivity
      · have h3 : S x = 0 := Finset.sum_eq_zero fun q hq ↦ h1 q fun h ↦ h2 (h ▸ hq)
        have h4 : (sel x).1 < N := by
          have h5 := (bounds_of_hat_ne h0).1
          have h6 := off_pos (sel x).2
          have h7 : ((sel x).1 : ℝ) < N := by linarith
          exact_mod_cast h7
        have h5 : |z (sel x)| ≤ ε / 3 := by
          by_contra hc
          exact h2 (hfin.mem_toFinset.2 ⟨h4, not_le.1 hc⟩)
        rw [h3, sub_zero, glue, abs_mul, abs_of_nonneg (hat_nonneg _ _)]
        exact (mul_le_of_le_one_right (abs_nonneg _) (hat_le_one _ _)).trans h5
  filter_upwards [Metric.tendsto_nhds.1 (hS.tendsto x₀) (ε / 3) (by positivity),
    gt_mem_nhds (show x₀ < x₀ + 1 by linarith)] with x hx hx1
  have h1 := abs_le.1 (key x hx1)
  have h2 := abs_le.1 (key x₀ (by linarith))
  rw [Real.dist_eq] at hx ⊢
  have h3 := abs_lt.1 hx
  exact abs_lt.2 ⟨by linarith [h1.1, h2.2, h3.1], by linarith [h1.2, h2.1, h3.2]⟩

/-! ### Rows -/

private theorem exists_rowEquiv {A : Type} [Countable A] (row : A → ℕ)
    (h : ∀ n, {a | row a = n}.Infinite) : ∃ e : A ≃ ℕ × ℕ, ∀ a, (e a).1 = row a := by
  have h1 (n : ℕ) : Nonempty ({a // row a = n} ≃ ℕ) := by
    have : Infinite {a // row a = n} := (h n).to_subtype
    exact nonempty_equiv_of_countable
  let φ := fun n ↦ (h1 n).some
  exact ⟨(Equiv.sigmaFiberEquiv row).symm.trans
    ((Equiv.sigmaCongrRight φ).trans (Equiv.sigmaEquivProd ℕ ℕ)), fun _ ↦ rfl⟩

private theorem nullRows_comp {A B : Type} {row : A → ℕ} {row' : B → ℕ} {i : B → A}
    (hi : Function.Injective i) (hr : ∀ b, row (i b) = row' b) {g : A → ℝ} (hg : NullRows row g) :
    NullRows row' (g ∘ i) := fun n ε hε ↦
  ((hg n ε hε).preimage hi.injOn).subset fun b hb ↦ ⟨(hr b).trans hb.1, hb.2⟩

private theorem nullRows_sum {A B : Type} {row : A → ℕ} {row' : B → ℕ} {g : A → ℝ} {g' : B → ℝ}
    (hg : NullRows row g) (hg' : NullRows row' g') :
    NullRows (Sum.elim row row') (Sum.elim g g') := fun n ε hε ↦ by
  refine (((hg n ε hε).image Sum.inl).union ((hg' n ε hε).image Sum.inr)).subset ?_
  rintro (a | b) h
  · exact .inl ⟨a, h, rfl⟩
  · exact .inr ⟨b, h, rfl⟩

private theorem NullRows.congr {A : Type} {row : A → ℕ} {g : A → ℝ} (h : NullRows row g)
    {g' : A → ℝ} (hg : g' = g) : NullRows row g' := hg ▸ h

private theorem uniformContinuous_glue {S : Type} {Z : (S → ℝ) → ℕ × ℕ → ℝ}
    (hZ : UniformContinuous Z) : UniformContinuous fun u ↦ glue (Z u) := by
  refine uniformContinuous_pi.2 fun x ↦ ?_
  have h1 : UniformContinuous fun u ↦ Z u (sel x) :=
    (Pi.uniformContinuous_proj (fun _ : ℕ × ℕ ↦ ℝ) (sel x)).comp hZ
  have h2 : UniformContinuous fun r : ℝ ↦ r * hat (sel x) x :=
    (LipschitzWith.of_dist_le' (K := |hat (sel x) x|) fun r r' ↦ by
      rw [Real.dist_eq, Real.dist_eq, ← sub_mul, abs_mul, mul_comm]).uniformContinuous
  exact h2.comp h1

/-- A pair of a function on the line and a family with countably many members is coded by one
function on the line. -/
theorem exists_absorb {A : Type} [Countable A] (row : A → ℕ) :
    ∃ Ψ : (ℝ ⊕ A → ℝ) ≃ (ℝ → ℝ), UniformContinuous Ψ ∧ UniformContinuous Ψ.symm ∧
      ∀ u, Continuous (Ψ u) ↔ Continuous (u ∘ Sum.inl) ∧ NullRows row (u ∘ Sum.inr) := by
  let row' : (ℕ × ℕ) ⊕ A → ℕ := Sum.elim Prod.fst row
  obtain ⟨e, he⟩ := exists_rowEquiv row' fun n ↦ by
    refine (infinite_range_of_injective (f := fun j : ℕ ↦ (.inl (n, j) : (ℕ × ℕ) ⊕ A))
      fun i j hij ↦ ?_).mono (range_subset_iff.2 fun j ↦ rfl)
    exact congrArg Prod.snd (Sum.inl_injective hij)
  let Z : (ℝ ⊕ A → ℝ) → ℕ × ℕ → ℝ := fun u ↦
    Sum.elim (diffs (u ∘ Sum.inl)) (u ∘ Sum.inr) ∘ e.symm
  let fwd : (ℝ ⊕ A → ℝ) → ℝ → ℝ := fun u ↦
    u ∘ Sum.inl - glue (diffs (u ∘ Sum.inl)) + glue (Z u)
  let inv : (ℝ → ℝ) → ℝ ⊕ A → ℝ := fun h ↦
    Sum.elim (h - glue (diffs h) + glue (diffs h ∘ e ∘ Sum.inl)) (diffs h ∘ e ∘ Sum.inr)
  have hadd (f g : ℝ → ℝ) : diffs (f + g) = diffs f + diffs g := by
    ext q
    simp only [diffs, Pi.add_apply]
    ring
  have hsub (f g : ℝ → ℝ) : diffs (f - g) = diffs f - diffs g := by
    ext q
    simp only [diffs, Pi.sub_apply]
    ring
  have hto (u : ℝ ⊕ A → ℝ) : diffs (fwd u) = Z u := by
    simp only [fwd]
    rw [hadd, hsub, diffs_glue, diffs_glue, sub_self, zero_add]
  have hZe (u : ℝ ⊕ A → ℝ) : Z u ∘ e = Sum.elim (diffs (u ∘ Sum.inl)) (u ∘ Sum.inr) := by
    ext a
    simp [Z]
  have hl (u : ℝ ⊕ A → ℝ) : inv (fwd u) = u := by
    have h1 : Z u ∘ e ∘ Sum.inl = diffs (u ∘ Sum.inl) := by
      rw [← Function.comp_assoc, hZe, Sum.elim_comp_inl]
    have h2 : Z u ∘ e ∘ Sum.inr = u ∘ Sum.inr := by
      rw [← Function.comp_assoc, hZe, Sum.elim_comp_inr]
    simp only [inv]
    rw [hto, h1, h2]
    simp only [fwd]
    rw [add_sub_cancel_right, sub_add_cancel, Sum.elim_comp_inl_inr]
  have hinv (h : ℝ → ℝ) : diffs (inv h ∘ Sum.inl) = diffs h ∘ e ∘ Sum.inl := by
    simp only [inv, Sum.elim_comp_inl]
    rw [hadd, hsub, diffs_glue, diffs_glue, sub_self, zero_add]
  have hZi (h : ℝ → ℝ) : Z (inv h) = diffs h := by
    simp only [Z]
    rw [hinv]
    ext q
    obtain ⟨a, rfl⟩ := e.surjective q
    rcases a with a | a <;> simp [inv]
  have hr (h : ℝ → ℝ) : fwd (inv h) = h := by
    simp only [fwd]
    rw [hZi, hinv]
    simp only [inv, Sum.elim_comp_inl]
    rw [add_sub_cancel_right, sub_add_cancel]
  have hproj {S : Type} (s : S) : UniformContinuous fun u : S → ℝ ↦ u s :=
    Pi.uniformContinuous_proj (fun _ : S ↦ ℝ) s
  have hdiffs {S : Type} (i : ℝ → S) : UniformContinuous fun u : S → ℝ ↦ diffs (u ∘ i) :=
    uniformContinuous_pi.2 fun q ↦ (hproj _).sub (hproj _)
  refine ⟨⟨fwd, inv, hl, hr⟩, ?_, ?_, fun u ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · refine (UniformContinuous.sub (uniformContinuous_pi.2 fun x ↦ hproj _)
      (uniformContinuous_glue (hdiffs Sum.inl))).add (uniformContinuous_glue ?_)
    refine uniformContinuous_pi.2 fun q ↦ ?_
    simp only [Z, Function.comp_apply]
    rcases e.symm q with a | a
    · exact (hproj _).sub (hproj _)
    · exact hproj _
  · refine uniformContinuous_pi.2 fun x ↦ ?_
    have h1 := hdiffs (S := ℝ) id
    rcases x with x | a
    · refine ((hproj x).sub ((hproj x).comp (uniformContinuous_glue h1))).add
        ((hproj x).comp (uniformContinuous_glue ?_))
      exact uniformContinuous_pi.2 fun q ↦ (hproj _).comp h1
    · exact (hproj (e (.inr a))).comp h1
  · have h1 : NullRows Prod.fst (Z u) := hto u ▸ nullRows_diffs h
    have h2 : NullRows row' (Z u ∘ e) := nullRows_comp e.injective he h1
    rw [hZe] at h2
    have h3 : NullRows Prod.fst (diffs (u ∘ Sum.inl)) :=
      nullRows_comp (i := Sum.inl) Sum.inl_injective (fun _ ↦ rfl) h2
    refine ⟨?_, nullRows_comp (i := Sum.inr) Sum.inr_injective (fun _ ↦ rfl) h2⟩
    have h4 : u ∘ Sum.inl = fwd u - glue (Z u) + glue (diffs (u ∘ Sum.inl)) := by
      simp only [fwd]
      rw [add_sub_cancel_right, sub_add_cancel]
    rw [h4]
    exact (Continuous.sub h (continuous_glue h1)).add (continuous_glue h3)
  · have h1 := nullRows_diffs h.1
    refine (h.1.sub (continuous_glue h1)).add (continuous_glue ?_)
    exact nullRows_comp (i := e.symm) e.symm.injective
      (fun q ↦ (he (e.symm q)).symm.trans (by rw [e.apply_symm_apply])) (nullRows_sum h1 h.2)

end TopologyByExample.OpenProblems.Resolved.Hats

end
