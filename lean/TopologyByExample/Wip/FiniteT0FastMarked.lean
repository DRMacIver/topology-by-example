/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# Invariant subsets of a finite order

Points with a specified number of predecessors form an invariant subset.
Grow one such set by comparability steps while excluding another. When this
separates two rigid suborders covering the space, the whole order is rigid.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code

/-- Count up to k set bits of m. -/
def sparsePop : ℕ → ℕ → ℕ
  | 0, _ => 0
  | k + 1, m => if m = 0 then 0 else sparsePop k (m ^^^ 2 ^ m.log2) + 1

private theorem count_bits {s : Finset ℕ} {k m : ℕ} (hk : s.card ≤ k)
    (hs : ∀ i, i ∈ s ↔ m.testBit i = true) : sparsePop k m = s.card := by
  induction k generalizing s m with
  | zero => exact (Nat.eq_zero_of_le_zero hk).symm
  | succ k ih =>
    rw [sparsePop]
    split_ifs with h
    · have : s = ∅ := by ext i; simp [hs, h]
      simp [this]
    have ht := Nat.testBit_log2 h
    have hl := (hs _).mpr ht
    have hc := Finset.card_erase_add_one hl
    rw [ih (s := s.erase m.log2) (by omega)]
    · exact hc
    intro i
    by_cases e : i = m.log2
    · simp [e, Nat.testBit_xor, ht]
    · simp [Finset.mem_erase, e, Ne.symm e, hs, Nat.testBit_xor]

theorem sparsePop_eq {n m : ℕ} (h : m < 2 ^ n) : sparsePop n m = popc n m := by
  rw [popc_eq_card]
  apply count_bits
  · exact (Finset.card_filter_le _ _).trans (Finset.card_range n).le
  · intro i
    rw [Finset.mem_filter, Finset.mem_range]
    exact ⟨And.right, fun hi ↦ ⟨lt_of_testBit_of_lt_two_pow h hi, hi⟩⟩

variable {c k : Code}

/-- The mask of points whose principal lower set has cardinality d. -/
def degreeMask (c : Code) (d : ℕ) : ℕ :=
  orIdx (fun i r ↦ if Nat.beq (sparsePop c.n r) d then 2 ^ i else 0) c.rows 0

theorem degreeMask_bit {x : c.Space} {d : ℕ} :
    (c.degreeMask d).testBit x.val = true ↔ (Set.Iic x).ncard = d := by
  have card : sparsePop c.n (c.row x.val) = (Set.Iic x).ncard := by
    have bits (y : c.Space) : (c.row x.val).testBit y.val = true ↔ y ≤ x := Iff.rfl
    have hlt : c.row x.val < 2 ^ c.n :=
      (c.wf_spec x.lt).2.1.trans_le (Nat.pow_le_pow_right (by decide) x.lt)
    rw [sparsePop_eq hlt, popc_eq_card_filter bits, Set.ncard_eq_toFinset_card']
    congr 1
    ext y
    simp
  rw [degreeMask, testBit_orIdx_points, ← card]
  simp only [Nat.beq_eq]
  constructor
  · rintro ⟨y, hy⟩
    split_ifs at hy with h
    · rw [Nat.testBit_two_pow, decide_eq_true_eq] at hy
      exact (Space.ext hy).symm ▸ h
    · simp at hy
  · exact fun h ↦ ⟨x, by simp [h]⟩

private theorem step_image {e : Equiv.Perm c.Space} (he : PreservesOrder e)
    {S : ℕ} (hS : ∀ x : c.Space, S.testBit x.val = true → S.testBit (e x).val = true)
    (y : c.Space) (hy : (c.step S).testBit y.val = true) :
    (c.step S).testBit (e y).val = true := by
  have near (x z : c.Space) (hx : S.testBit x.val = true) (h : x ≤ z ∨ z ≤ x) :
      (c.step S).testBit (e z).val = true :=
    testBit_step_of_le_or_le (hS x hx) (by rw [he, he]; exact h.symm)
  rw [step, Nat.testBit_lor, Bool.or_eq_true, testBit_orIdx_points] at hy
  simp only [bit_eq_testBit, Nat.beq_eq] at hy
  rcases hy with hy | ⟨w, hw⟩
  · exact testBit_step_of_testBit (hS y hy)
  · split_ifs at hw with h1 h2
    · exact near w y h1 (.inr hw)
    · simp at hw
    · rw [Nat.testBit_two_pow, decide_eq_true_eq] at hw
      rw [← Space.ext hw]
      obtain ⟨i, hi⟩ : ∃ i, (c.row w.val &&& S).testBit i = true := by
        by_contra! hno
        exact h2 (Nat.eq_of_testBit_eq fun i ↦ by simpa using hno i)
      rw [Nat.testBit_land, Bool.and_eq_true] at hi
      exact near ⟨i, c.lt_of_testBit_row hi.1⟩ w hi.2 (.inl hi.1)

/-- Take comparability steps, forbidding points of the separator mask. -/
def grow (c : Code) (seed sep : ℕ) : ℕ → ℕ
  | 0 => seed
  | n + 1 => let s := c.step (grow c seed sep n); s ^^^ (s &&& sep)

private def Stable (c : Code) (s : ℕ) : Prop :=
  ∀ e : Equiv.Perm c.Space, PreservesOrder e →
    ∀ x : c.Space, s.testBit (e x).val = true ↔ s.testBit x.val = true

private theorem stable_degree (d : ℕ) : Stable c (c.degreeMask d) := by
  intro e he x
  rw [degreeMask_bit, degreeMask_bit]
  let f : Set.Iic x ≃ Set.Iic (e x) := e.subtypeEquiv (fun y ↦ (he y x).symm)
  rw [← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq, Nat.card_congr f]

private theorem stable_grow {s t : ℕ} (hs : Stable c s) (ht : Stable c t) (n : ℕ) :
    Stable c (c.grow s t n) := by
  induction n with
  | zero => exact hs
  | succ n ih =>
    intro e he x
    have step_eq : (c.step (c.grow s t n)).testBit (e x).val =
        (c.step (c.grow s t n)).testBit x.val := by
      have hi : PreservesOrder e.symm := fun a b ↦ by
        rw [← he, e.apply_symm_apply, e.apply_symm_apply]
      apply Bool.eq_iff_iff.mpr
      exact ⟨fun h ↦ by simpa using step_image hi (fun y ↦ (ih _ hi y).mpr) (e x) h,
        step_image he (fun y ↦ (ih _ he y).mpr) x⟩
    simp only [grow, Nat.testBit_xor, Nat.testBit_and, step_eq,
      Bool.eq_iff_iff.mpr (ht e he x)]

private theorem fixed_on {m : ℕ} {l : List ℕ} (h : c.embedCheck k l m = true)
    (hr : RigidSpace k.Space) (hs : Stable c m)
    (e : Equiv.Perm c.Space) (he : PreservesOrder e)
    (x : c.Space) (hx : m.testBit x.val = true) : e x = x := by
  obtain ⟨f, hf⟩ := exists_equiv_of_embedCheck h
  let g : Equiv.Perm (c.maskSet m) :=
    e.subtypeEquiv fun y ↦ by rw [mem_maskSet, mem_maskSet, hs e he]
  let j := (f.trans g).trans f.symm
  have ho : PreservesOrder j := by
    intro a b
    rw [← hf]
    simp only [j, Equiv.trans_apply, f.apply_symm_apply]
    exact (he _ _).trans (hf a b)
  let y : c.maskSet m := ⟨x, mem_maskSet.mpr hx⟩
  have eq := congrArg f (rigidSpace_iff.mp hr j ho (f.symm y))
  simp only [j, Equiv.trans_apply, f.apply_symm_apply] at eq
  exact congrArg Subtype.val eq

/-- A covering pair of rigid orders is enough when degree masks distinguish
the overlap and comparability steps recover the first summand off the overlap. -/
theorem rigid_of_marked {a b : Code} {m n : ℕ} {l r : List ℕ}
    (d t steps : ℕ) (ha : RigidSpace a.Space) (hb : RigidSpace b.Space)
    (ea : c.embedCheck a l m = true) (eb : c.embedCheck b r n = true)
    (hsep : c.degreeMask t = m &&& n)
    (hmark : c.grow (c.degreeMask d) (c.degreeMask t) steps = m ^^^ (m &&& n))
    (hcov : m ||| n = 2 ^ c.n - 1) : RigidSpace c.Space := by
  have hs : Stable c (m &&& n) := hsep ▸ stable_degree t
  have hm : Stable c (m ^^^ (m &&& n)) :=
    hmark ▸ stable_grow (stable_degree d) (stable_degree t) steps
  have cov (x : c.Space) : m.testBit x.val = true ∨ n.testBit x.val = true := by
    rw [← Bool.or_eq_true, ← Nat.testBit_or, hcov, Nat.testBit_two_pow_sub_one]
    exact decide_eq_true x.lt
  have both (e : Equiv.Perm c.Space) (he : PreservesOrder e) (x : c.Space) :
      (m.testBit (e x).val = true ↔ m.testBit x.val = true) ∧
      (n.testBit (e x).val = true ↔ n.testBit x.val = true) := by
    have h₁ := hs e he x
    have h₂ := hm e he x
    have h₃ := cov x
    have h₄ := cov (e x)
    simp only [Nat.testBit_and, Nat.testBit_xor] at h₁ h₂
    grind
  refine rigidSpace_iff.mpr fun e he x ↦ ?_
  rcases cov x with hx | hx
  · exact fixed_on ea ha (fun g hg y ↦ (both g hg y).1) e he x hx
  · exact fixed_on eb hb (fun g hg y ↦ (both g hg y).2) e he x hx

end TopologyByExample.FinitePoset.Code
