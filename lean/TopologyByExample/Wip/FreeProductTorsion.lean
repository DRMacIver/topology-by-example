/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.CoprodI
public import Mathlib.GroupTheory.Coprod.Basic
public import Mathlib.GroupTheory.OrderOfElement

/-!
# Free products of torsion-free groups are torsion-free

A nontrivial element of a free product of groups `∗ᵢ Gᵢ` is either conjugate to an element of
one factor, or conjugate to a cyclically reduced element: one whose reduced word begins and
ends in different factors. The reduced word of a power of a cyclically reduced element is the
concatenation of copies of its reduced word, so such an element has infinite order. Hence an
element of finite order is conjugate into a factor: the torsion theorem for free products
(Lyndon–Schupp, *Combinatorial Group Theory*, Ch. IV, Theorem 1.6, whose proof is the
cyclic-reduction argument above).

We prove the consequence that the free product of torsion-free groups is torsion-free,
by induction on the length of the reduced word, using the normal form of `Monoid.CoprodI`.

## Main results

* `TopologyByExample.FreeProduct.coprodI_pow_ne_one`: in `Monoid.CoprodI G`, a nontrivial
  element has no nontrivial power equal to `1` when every factor is torsion-free.
* `TopologyByExample.FreeProduct.isMulTorsionFree_coprodI`: the indexed free product of
  torsion-free groups is torsion-free.
* `TopologyByExample.FreeProduct.isMulTorsionFree_coprod`: the same for the binary free product
  `G ∗ H`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FreeProduct

open Monoid

section Indexed

variable {ι : Type*} {G : ι → Type*} [∀ i, Group (G i)]

/-- The product in the free product of the letters of a list. -/
def lprod (l : List (Σ i, G i)) : CoprodI G :=
  (l.map fun p => CoprodI.of p.2).prod

/-- A list of letters is reduced if it contains no identity letter and no two adjacent letters
come from the same factor. -/
def Reduced (l : List (Σ i, G i)) : Prop :=
  (∀ p ∈ l, p.2 ≠ 1) ∧ l.IsChain fun p q => p.1 ≠ q.1

theorem lprod_append (l m : List (Σ i, G i)) : lprod (l ++ m) = lprod l * lprod m := by
  simp [lprod]

theorem lprod_cons (p : Σ i, G i) (l : List (Σ i, G i)) :
    lprod (p :: l) = CoprodI.of p.2 * lprod l := by
  simp [lprod]

theorem lprod_singleton (p : Σ i, G i) : lprod [p] = CoprodI.of p.2 := by
  simp [lprod]

/-- A nonempty reduced word has nontrivial product: the normal form theorem. -/
theorem lprod_ne_one {l : List (Σ i, G i)} (hl : Reduced l) (hne : l ≠ []) : lprod l ≠ 1 := by
  classical
  intro h
  let w : CoprodI.Word G := ⟨l, hl.1, hl.2⟩
  have hw : w.prod = 1 := h
  have : w = CoprodI.Word.empty := by
    rw [← CoprodI.Word.equiv.apply_symm_apply w]
    change CoprodI.Word.equiv w.prod = _
    rw [hw]
    change (1 : CoprodI G) • CoprodI.Word.empty = _
    rw [one_smul]
  exact hne (congrArg CoprodI.Word.toList this)

theorem Reduced.of_cons {p : Σ i, G i} {l : List (Σ i, G i)} (h : Reduced (p :: l)) :
    Reduced l :=
  ⟨fun q hq => h.1 q (List.mem_cons_of_mem _ hq), h.2.tail⟩

theorem Reduced.left_of_append {l m : List (Σ i, G i)} (h : Reduced (l ++ m)) : Reduced l :=
  ⟨fun q hq => h.1 q (List.mem_append_left _ hq), h.2.left_of_append⟩

theorem Reduced.append {l m : List (Σ i, G i)} (hl : Reduced l) (hm : Reduced m)
    (h : ∀ p ∈ l.getLast?, ∀ q ∈ m.head?, p.1 ≠ q.1) : Reduced (l ++ m) := by
  refine ⟨fun q hq => ?_, hl.2.append hm.2 h⟩
  rcases List.mem_append.1 hq with hq | hq
  · exact hl.1 q hq
  · exact hm.1 q hq

omit [∀ i, Group (G i)] in
/-- `l` concatenated with itself `n + 1` times. -/
def powList (l : List (Σ i, G i)) : ℕ → List (Σ i, G i)
  | 0 => l
  | n + 1 => l ++ powList l n

omit [∀ i, Group (G i)] in
theorem head?_powList (l : List (Σ i, G i)) (n : ℕ) : (powList l n).head? = l.head? := by
  cases n with
  | zero => rfl
  | succ n =>
    cases l with
    | nil =>
      simp only [powList, List.nil_append]
      exact head?_powList [] n
    | cons p l => rfl

theorem lprod_powList (l : List (Σ i, G i)) (n : ℕ) : lprod (powList l n) = lprod l ^ (n + 1) := by
  induction n with
  | zero => simp [powList]
  | succ n ih => rw [powList, lprod_append, ih, pow_succ' _ (n + 1)]

theorem reduced_powList {l : List (Σ i, G i)} (hl : Reduced l)
    (h : ∀ p ∈ l.getLast?, ∀ q ∈ l.head?, p.1 ≠ q.1) (n : ℕ) : Reduced (powList l n) := by
  induction n with
  | zero => exact hl
  | succ n ih =>
    refine hl.append ih ?_
    rw [head?_powList]
    exact h

omit [∀ i, Group (G i)] in
theorem powList_ne_nil {l : List (Σ i, G i)} (hl : l ≠ []) (n : ℕ) : powList l n ≠ [] := by
  cases n with
  | zero => exact hl
  | succ n => simp [powList, hl]

variable [∀ i, IsMulTorsionFree (G i)]

/-- The key induction: a nonempty reduced word has product of infinite order. -/
theorem lprod_pow_ne_one :
    ∀ (k : ℕ) (l : List (Σ i, G i)), l.length = k → Reduced l → l ≠ [] →
      ∀ n : ℕ, lprod l ^ (n + 1) ≠ 1 := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
  intro l hk hl hne n
  obtain ⟨p, t, rfl⟩ := List.exists_cons_of_ne_nil hne
  rcases List.eq_nil_or_concat' t with rfl | ⟨m, q, rfl⟩
  · -- a single letter
    rw [lprod_singleton, ← map_pow]
    intro h
    have h1 : p.2 ^ (n + 1) = 1 :=
      CoprodI.of_injective p.1 (by rw [h, map_one])
    exact hl.1 p List.mem_cons_self ((pow_eq_one_iff_left n.succ_ne_zero).1 h1)
  by_cases hpq : p.1 = q.1
  · -- conjugate by the first letter, shortening the word
    obtain ⟨i, a⟩ := p
    obtain ⟨j, b⟩ := q
    obtain rfl : i = j := hpq
    have hmq : Reduced (m ++ [⟨i, b⟩]) := hl.of_cons
    have hm : Reduced m := hmq.left_of_append
    have hmne : m ≠ [] := by
      rintro rfl
      exact (List.isChain_pair.1 hl.2) rfl
    have hlast : ∀ r ∈ m.getLast?, r.1 ≠ i := by
      intro r hr
      have := (List.isChain_append.1 hmq.2).2.2 r hr ⟨i, b⟩ rfl
      exact this
    have hconj : (CoprodI.of a)⁻¹ * lprod (⟨i, a⟩ :: (m ++ [⟨i, b⟩])) * CoprodI.of a =
        lprod m * CoprodI.of (b * a) := by
      rw [lprod_cons, lprod_append, lprod_singleton, map_mul]
      dsimp only
      simp only [mul_assoc, inv_mul_cancel_left]
    intro h
    have hpow : (lprod m * CoprodI.of (b * a)) ^ (n + 1) = 1 := by
      have hc := conj_pow (i := n + 1) (a := (CoprodI.of a)⁻¹)
        (b := lprod (⟨i, a⟩ :: (m ++ [⟨i, b⟩])))
      rw [inv_inv] at hc
      rw [← hconj, hc, h, mul_one, inv_mul_cancel]
    by_cases hba : b * a = 1
    · rw [hba, map_one, mul_one] at hpow
      exact ih m.length (by rw [← hk]; simp) m rfl hm hmne n hpow
    · have hred : Reduced (m ++ [⟨i, b * a⟩]) := by
        refine hm.append ⟨by simpa using hba, List.isChain_singleton _⟩ ?_
        intro r hr s hs
        simp only [List.head?_cons, Option.mem_def, Option.some.injEq] at hs
        subst hs
        exact hlast r hr
      refine ih (m.length + 1) (by rw [← hk]; simp) (m ++ [⟨i, b * a⟩]) (by simp) hred
        (by simp) n ?_
      rw [lprod_append, lprod_singleton]
      exact hpow
  · -- a cyclically reduced word: its powers are reduced concatenations
    have hcyc : ∀ r ∈ (p :: (m ++ [q])).getLast?, ∀ s ∈ (p :: (m ++ [q])).head?,
        r.1 ≠ s.1 := by
      intro r hr s hs
      rw [List.getLast?_cons, List.getLast?_append, List.getLast?_singleton] at hr
      simp only [Option.some_or, Option.getD_some, Option.mem_def, Option.some.injEq] at hr
      simp only [List.head?_cons, Option.mem_def, Option.some.injEq] at hs
      subst hr hs
      exact fun h => hpq h.symm
    rw [← lprod_powList]
    exact lprod_ne_one (reduced_powList hl hcyc n) (powList_ne_nil hne n)

/-- In a free product of torsion-free groups, a nontrivial element has no nontrivial power equal
to `1`. -/
theorem coprodI_pow_ne_one {g : CoprodI G} (hg : g ≠ 1) {n : ℕ} (hn : n ≠ 0) : g ^ n ≠ 1 := by
  classical
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
  let w := CoprodI.Word.equiv g
  have hgw : g = lprod w.toList := (CoprodI.Word.equiv.symm_apply_apply g).symm
  have hne : w.toList ≠ [] := by
    intro h
    apply hg
    rw [hgw, h]
    rfl
  rw [hgw]
  exact lprod_pow_ne_one _ w.toList rfl ⟨w.ne_one, w.chain_ne⟩ hne n

/-- The free product of a family of torsion-free groups is torsion-free. -/
theorem isMulTorsionFree_coprodI : IsMulTorsionFree (CoprodI G) := by
  refine (isMulTorsionFree_iff_not_isOfFinOrder).2 fun g hg hfin => ?_
  obtain ⟨n, hn, hpow⟩ := (isOfFinOrder_iff_pow_eq_one).1 hfin
  exact coprodI_pow_ne_one hg hn.ne' hpow

instance : IsMulTorsionFree (CoprodI G) := isMulTorsionFree_coprodI

end Indexed

section Binary

universe u

open scoped Monoid.Coprod

variable {A B : Type u} [Group A] [Group B]

/-- The group structures on the two factors, indexed by `Bool`. -/
@[instance_reducible]
def condGroup (b : Bool) : Group (cond b A B) :=
  Bool.casesOn (motive := fun b => Group (cond b A B)) b ‹Group B› ‹Group A›

attribute [local instance] condGroup

/-- The binary free product as an indexed free product over `Bool`: `A` is the factor at `true`
and `B` the factor at `false`. -/
def coprodToCoprodI : A ∗ B →* CoprodI (fun b : Bool => cond b A B) :=
  Coprod.lift (CoprodI.of (M := fun b : Bool => cond b A B) (i := true))
    (CoprodI.of (M := fun b : Bool => cond b A B) (i := false))

/-- The inverse comparison, from the indexed free product over `Bool` to the binary one. -/
def coprodIToCoprod : CoprodI (fun b : Bool => cond b A B) →* A ∗ B :=
  CoprodI.lift fun b => Bool.casesOn (motive := fun b => cond b A B →* A ∗ B) b
    Coprod.inr Coprod.inl

theorem coprodIToCoprod_comp_coprodToCoprodI :
    (coprodIToCoprod (A := A) (B := B)).comp coprodToCoprodI = MonoidHom.id (A ∗ B) :=
  Coprod.hom_ext (MonoidHom.ext fun _ => by simp [coprodToCoprodI, coprodIToCoprod])
    (MonoidHom.ext fun _ => by simp [coprodToCoprodI, coprodIToCoprod])

theorem coprodToCoprodI_injective :
    Function.Injective (coprodToCoprodI (A := A) (B := B)) :=
  Function.LeftInverse.injective (g := coprodIToCoprod) fun x =>
    DFunLike.congr_fun coprodIToCoprod_comp_coprodToCoprodI x

/-- The binary free product of two torsion-free groups is torsion-free. -/
theorem isMulTorsionFree_coprod [IsMulTorsionFree A] [IsMulTorsionFree B] :
    IsMulTorsionFree (A ∗ B) := by
  have : ∀ b : Bool, IsMulTorsionFree (cond b A B) := fun b => by cases b <;> assumption
  refine (isMulTorsionFree_iff_not_isOfFinOrder).2 fun g hg hfin => ?_
  have hφ : coprodToCoprodI g ≠ 1 := fun h =>
    hg (coprodToCoprodI_injective (by rw [h, map_one]))
  exact (not_isOfFinOrder_of_isMulTorsionFree hφ) (coprodToCoprodI.isOfFinOrder hfin)

instance [IsMulTorsionFree A] [IsMulTorsionFree B] : IsMulTorsionFree (A ∗ B) :=
  isMulTorsionFree_coprod

end Binary

end TopologyByExample.FreeProduct
