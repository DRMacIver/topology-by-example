/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProjectiveAction
import Mathlib.Order.Filter.Finite
import Mathlib.Order.Filter.Cofinite

/-!
# Moving finite configurations on a projective line

Use maps of the form $g(x) = r + 1/(s+x)$. The parameter $s$ moves the
preimage of infinity. For each finite $x$, the intermediate value $1/(s+x)$
is a projective permutation of $s$ with pole $-x$. Thus the permutations
associated to two distinct finite points remain distinct under postcomposition
by a translation. At infinity the intermediate value is constantly zero.

First choose $s$ to preserve the distinctions needed by the finitely many
tests. Then choose $r$ to avoid the finitely many remaining coincidences.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section
open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.ProjectiveMixed

open ProjectiveAction

variable {K : Type} [Field K]

private def tr (s : K) := lin 1 s one_ne_zero

private theorem tr_some (s x : K) : tr s • some x = some (x + s) := by
  change some (1 * x + s) = _
  rw [one_mul]

private theorem tr_none (s : K) : tr s • (none : Option K) = none := rfl

private noncomputable def stage (s : K) := invLine K * tr s

private theorem pole (s : K) : stage s • some (-s) = none := by
  unfold stage
  rw [mul_smul, tr_some, neg_add_cancel, flip_zero]

private theorem sym (s x : K) : stage s • some x = stage x • some s := by
  unfold stage
  rw [mul_smul, mul_smul, tr_some, tr_some, add_comm]

private theorem const (s : K) : stage s • (none : Option K) = some 0 := by
  unfold stage
  rw [mul_smul, tr_none, flip_inf]

private theorem away (g : projective K) (F : Set (Option K)) (hf : F.Finite) :
    ∀ᶠ r : K in cofinite, g • some r ∉ F :=
  (hf.preimage ((MulAction.injective g).comp (Option.some_injective K)).injOn).compl_mem_cofinite

private theorem visible (x : Option K) :
    ∀ᶠ s : K in cofinite, stage s • x ≠ none := by
  cases x with
  | none => exact Eventually.of_forall fun s ↦ by rw [const]; simp
  | some x =>
    filter_upwards [away (stage x) {none} (finite_singleton _)] with s hs
    rw [sym]
    exact hs

variable [IsAlgClosed K] [NeZero (2 : K)]

private theorem detect (g h : projective K) :
    ∀ᶠ r : K in cofinite, g • some r = h • some r → g = h := by
  by_cases e : g = h
  · exact Eventually.of_forall fun _ _ ↦ e
  have hf := finite_fixed (h⁻¹ * g) (fun z ↦ e (inv_mul_eq_one.mp z).symm)
  filter_upwards [(hf.preimage (Option.some_injective K).injOn).compl_mem_cofinite] with r hr
  intro he
  exfalso
  apply hr
  change (h⁻¹ * g) • some r = some r
  rw [mul_smul, he, inv_smul_smul]

private theorem distinguish (g h : projective K) (x y : Option K)
    (h0 : g • (none : Option K) = h • (none : Option K)) :
    ∀ᶠ s : K in cofinite, g • stage s • x = h • stage s • y → x = y := by
  cases x with
  | none =>
    cases y with
    | none => exact Eventually.of_forall fun _ _ ↦ rfl
    | some y =>
      filter_upwards [away (h * stage y) {g • some (0 : K)} (finite_singleton _)] with s hs
      intro he
      rw [const, sym, ← mul_smul] at he
      exact (hs he.symm).elim
  | some x =>
    cases y with
    | none =>
      filter_upwards [away (g * stage x) {h • some (0 : K)} (finite_singleton _)] with s hs
      intro he
      rw [const, sym, ← mul_smul] at he
      exact (hs he).elim
    | some y =>
      filter_upwards [detect (g * stage x) (h * stage y)] with s hs
      intro he
      rw [sym s x, sym s y, ← mul_smul, ← mul_smul] at he
      have hep := congrArg (fun p : projective K ↦ p • some (-x)) (hs he)
      change (g * stage x) • some (-x) = (h * stage y) • some (-x) at hep
      rw [mul_smul, mul_smul, pole, h0] at hep
      have heq := (MulAction.injective (stage y))
        ((MulAction.injective h hep).symm.trans (pole y).symm)
      exact congrArg some (neg_injective (Option.some.inj heq))

private noncomputable def aux (g : projective K) (s : K) (x : Option K) :=
  g * tr ((stage s • x).getD 0)

private theorem safe (g h : projective K) (x y : Option K) :
    ∀ᶠ s : K in cofinite, aux g s x = aux h s y → g • x = h • y := by
  by_cases h0 : g • (none : Option K) = h • (none : Option K)
  · filter_upwards [visible x, visible y, distinguish g h x y h0] with s hx hy hs
    intro he
    have h' := congrArg (fun p : projective K ↦ p • some (0 : K)) he
    unfold aux at h'
    change (g * _) • some (0 : K) = (h * _) • some (0 : K) at h'
    rw [mul_smul, mul_smul, tr_some, tr_some, zero_add, zero_add] at h'
    have get {u : Option K} (hu : u ≠ none) : some (u.getD 0) = u := by
      cases u
      · exact (hu rfl).elim
      · rfl
    rw [get hx, get hy] at h'
    obtain rfl := hs h'
    exact congrArg (fun p : projective K ↦ p • x) (mul_right_cancel he)
  · refine Eventually.of_forall fun s he ↦ (h0 ?_).elim
    have h' := congrArg (fun p : projective K ↦ p • (none : Option K)) he
    simp only [aux, mul_smul, tr_none] at h'
    exact h'

omit [IsAlgClosed K] [NeZero (2 : K)] in
private theorem eval (g : projective K) (r s : K) (x : Option K) (h : stage s • x ≠ none) :
    g • (tr r * stage s) • x = aux g s x • some r := by
  unfold aux
  rw [mul_smul, mul_smul]
  cases he : stage s • x with
  | none => exact (h he).elim
  | some y => rw [tr_some, tr_some, add_comm]; rfl

/-- Move a configuration away from finitely many forbidden points without
creating new coincidences among a prescribed list of its translates. -/
theorem move (A : Finset (projective K)) (E : Finset (Option K))
    (F : Set (Option K)) (hf : F.Finite) :
    ∃ g : projective K, g⁻¹ • (none : Option K) ∉ F ∧
      (∀ a ∈ A, ∀ x ∈ E, a • g • x ∉ F ∧ a • g • x ≠ g⁻¹ • (none : Option K)) ∧
      ∀ a ∈ A, ∀ b ∈ A, ∀ x ∈ E, ∀ y ∈ E,
        a • g • x = b • g • y → a • x = b • y := by
  have h1 : ∀ᶠ s : K in cofinite, some (-s) ∉ F :=
    (hf.preimage ((Option.some_injective K).comp neg_injective).injOn).compl_mem_cofinite
  have h2 : ∀ᶠ s : K in cofinite, ∀ x ∈ E, stage s • x ≠ none :=
    (eventually_all_finset E).mpr fun x _ ↦ visible x
  have h3 : ∀ᶠ s : K in cofinite, ∀ a ∈ A, ∀ b ∈ A, ∀ x ∈ E, ∀ y ∈ E,
      aux a s x = aux b s y → a • x = b • y := by
    simp only [eventually_all_finset]
    exact fun a _ b _ x _ y _ ↦ safe a b x y
  obtain ⟨s, hs, hv, hd⟩ := (h1.and (h2.and h3)).exists
  have h4 : ∀ᶠ r : K in cofinite, ∀ a ∈ A, ∀ x ∈ E,
      aux a s x • some r ∉ insert (some (-s)) F := by
    simp only [eventually_all_finset]
    exact fun a _ x _ ↦ away _ _ (hf.insert _)
  have h5 : ∀ᶠ r : K in cofinite, ∀ a ∈ A, ∀ b ∈ A, ∀ x ∈ E, ∀ y ∈ E,
      aux a s x • some r = aux b s y • some r → aux a s x = aux b s y := by
    simp only [eventually_all_finset]
    exact fun a _ b _ x _ y _ ↦ detect _ _
  obtain ⟨r, hr, ht⟩ := (h4.and h5).exists
  have he : (tr r * stage s)⁻¹ • (none : Option K) = some (-s) := by
    apply MulAction.injective (tr r * stage s)
    dsimp only
    rw [smul_inv_smul, mul_smul, pole, tr_none]
  refine ⟨tr r * stage s, he.symm ▸ hs, ?_, ?_⟩
  · intro a ha x hx
    rw [eval a r s x (hv x hx), he]
    exact ⟨fun h ↦ hr a ha x hx (.inr h), fun h ↦ hr a ha x hx (.inl h)⟩
  · intro a ha b hb x hx y hy h
    rw [eval a r s x (hv x hx), eval b r s y (hv y hy)] at h
    exact hd a ha b hb x hx y hy (ht a ha b hb x hx y hy h)

end TopologyByExample.OpenProblems.Resolved.ProjectiveMixed
