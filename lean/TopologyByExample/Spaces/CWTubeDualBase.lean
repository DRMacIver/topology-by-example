/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeBase
public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart01
public import Mathlib.Order.Extension.Linear

/-!
# Augmented simplicial chains in all degrees

Use one free abelian group on the finite subsets, including the empty simplex.
The differential lowers cardinality by one. Restricting support to a complex
selects a subcomplex. This convention permits duality by taking complements
without introducing shifted degree indices.

The cone identity adapts the proof for order chains in `OrderHomologyR`, written
by Claude under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWTube.Dual

open OrderHomologyR

/-- All augmented chains in the full simplex. -/
abbrev C (V : Type) := Finset V →₀ ℤ

variable {V : Type}

/-- The chain on a single simplex. -/
def e (s : Finset V) : C V := Finsupp.single s 1

/-- The simplices allowed by the complex, including the empty simplex. -/
def simplices (K : Complex V) (s : Finset V) := K.face ↑s

/-- The simplices of the order complex, oriented by a linear extension. -/
def flags (P : Type) [PartialOrder P] (s : Finset (LinearExtension P)) :=
  IsChain ((· ≤ ·) : P → P → Prop) (show Finset P from s)

/-- Closure under taking subsets. -/
def Lower (P : Finset V → Prop) : Prop := ∀ ⦃s t⦄, s ⊆ t → P t → P s

theorem lower_simplices (K : Complex V) : Lower (simplices K) :=
  fun _ _ h ht ↦ K.lower (Finset.coe_subset.mpr h) ht

theorem lower_flags (P : Type) [PartialOrder P] : Lower (flags P) :=
  fun _ _ h ht ↦ IsChain.mono (Finset.coe_subset.mpr h) ht

/-- Chains supported on a specified set of simplices. -/
def supported (P : Finset V → Prop) : Submodule ℤ (C V) where
  carrier := {x | ∀ s, x s ≠ 0 → P s}
  zero_mem' := fun _ h ↦ (h rfl).elim
  add_mem' := by
    intro x y hx hy s h
    by_cases hs : x s = 0
    · exact hy s fun ht ↦ h (by rw [Finsupp.add_apply, hs, ht, zero_add])
    · exact hx s hs
  smul_mem' := by
    intro r x hx s h
    exact hx s fun hs ↦ h (by rw [Finsupp.smul_apply, hs, smul_zero])

theorem mem_supported {P : Finset V → Prop} {x : C V} :
    x ∈ supported P ↔ ∀ s, x s ≠ 0 → P s := Iff.rfl

theorem e_mem {P : Finset V → Prop} {s : Finset V} (h : P s) : e s ∈ supported P := by
  intro t ht
  by_cases he : s = t
  · exact he ▸ h
  · exact (ht (Finsupp.single_eq_of_ne (Ne.symm he))).elim

theorem supported_mono {P Q : Finset V → Prop} (h : ∀ s, P s → Q s) :
    supported P ≤ supported Q :=
  fun _ hx s hs ↦ h s (hx s hs)

theorem sum_e (x : C V) : ∑ s ∈ x.support, x s • e s = x := by
  simp only [e, Finsupp.smul_single, smul_eq_mul, mul_one]
  exact Finsupp.sum_single x

/-- Check a linear identity on the allowed simplices. -/
theorem supported_ext {M : Type} [AddCommGroup M]
    {P : Finset V → Prop} {f g : C V →ₗ[ℤ] M} (h : ∀ s, P s → f (e s) = g (e s))
    {x : C V} (hx : x ∈ supported P) : f x = g x := by
  rw [← sum_e x, map_sum, map_sum]
  exact Finset.sum_congr rfl fun s hs ↦ by
    rw [map_smul, map_smul, h s (hx s (Finsupp.mem_support_iff.mp hs))]

/-- A linear map preserves a prescribed support condition if it does so on generators. -/
theorem supported_map {W : Type} {P : Finset V → Prop} {Q : Finset W → Prop}
    (f : C V →ₗ[ℤ] C W) (h : ∀ s, P s → f (e s) ∈ supported Q)
    {x : C V} (hx : x ∈ supported P) : f x ∈ supported Q := by
  rw [← sum_e x, map_sum]
  refine (supported Q).sum_mem fun s hs ↦ ?_
  rw [map_smul]
  exact (supported Q).smul_mem _ (h s (hx s (Finsupp.mem_support_iff.mp hs)))

variable [LinearOrder V]

/-- The alternating boundary, including the augmentation on singletons. -/
def d : C V →ₗ[ℤ] C V :=
  Finsupp.linearCombination ℤ fun s ↦ ∑ x ∈ s, sign ℤ s x • e (s.erase x)

theorem d_e (s : Finset V) : d (e s) = ∑ x ∈ s, sign ℤ s x • e (s.erase x) := by
  simp only [e, d, Finsupp.linearCombination_single, one_smul]

@[simp] theorem d_empty : d (e (∅ : Finset V)) = 0 := by simp [d_e]

theorem d_mem {P : Finset V → Prop} (h : Lower P) {x : C V} (hx : x ∈ supported P) :
    d x ∈ supported P := by
  refine supported_map d (fun s hs ↦ ?_) hx
  rw [d_e]
  exact (supported P).sum_mem fun a _ ↦
    (supported P).smul_mem _ (e_mem (h (Finset.erase_subset a s) hs))

/-- Exactness of the augmented chains on the indicated simplices. -/
def Exact (P : Finset V → Prop) : Prop :=
  ∀ x : C V, x ∈ supported P → d x = 0 → ∃ y, y ∈ supported P ∧ d y = x

/-- Adjoin the apex with the sign given by its position. -/
def cone (a : V) : C V →ₗ[ℤ] C V :=
  Finsupp.linearCombination ℤ fun s ↦ if a ∈ s then 0 else sign ℤ s a • e (insert a s)

theorem cone_e (a : V) (s : Finset V) :
    cone a (e s) = if a ∈ s then 0 else sign ℤ s a • e (insert a s) := by
  simp only [e, cone, Finsupp.linearCombination_single, one_smul]

theorem cone_mem {P Q : Finset V → Prop} (a : V) (h : ∀ s, P s → Q (insert a s))
    {x : C V} (hx : x ∈ supported P) : cone a x ∈ supported Q := by
  refine supported_map (cone a) (fun s hs ↦ ?_) hx
  rw [cone_e]
  split
  · exact (supported Q).zero_mem
  · exact (supported Q).smul_mem _ (e_mem (h s hs))

theorem erase_sign {x y : V} {s : Finset V} (hx : x ∈ s) :
    sign ℤ (s.erase x) y = if x < y then -sign ℤ s y else sign ℤ s y := by
  convert! sign_erase ℤ hx (y := y) using 1 <;> congr
  exact Subsingleton.elim _ _

theorem insert_sign {a : V} {s : Finset V} (has : a ∉ s) (x : V) :
    sign ℤ (insert a s) x = if a < x then -sign ℤ s x else sign ℤ s x := by
  convert! sign_insert_of_notMem ℤ has x using 1 <;> congr
  exact Subsingleton.elim _ _

private theorem cone_single (a : V) (s : Finset V) :
    d (cone a (e s)) + cone a (d (e s)) = e s := by
  by_cases has : a ∈ s
  · rw [cone_e, ite_eq_left has, map_zero, zero_add, d_e, map_sum,
      Finset.sum_eq_single_of_mem a has fun x hx hxa ↦ ?_]
    · rw [map_smul, cone_e, ite_eq_right (Finset.notMem_erase a _), Finset.insert_erase has,
        smul_smul, erase_sign has, ite_eq_right (lt_irrefl a), sign_mul_self, one_smul]
    · rw [map_smul, cone_e, ite_eq_left (Finset.mem_erase.mpr ⟨Ne.symm hxa, has⟩), smul_zero]
  · rw [cone_e, ite_eq_right has, map_smul, d_e, Finset.sum_insert has, insert_sign has,
      ite_eq_right (lt_irrefl a),
      Finset.erase_insert has, d_e, map_sum, smul_add, smul_smul, sign_mul_self, one_smul,
      Finset.smul_sum, add_assoc, add_eq_left, ← Finset.sum_add_distrib]
    refine Finset.sum_eq_zero fun x hx ↦ ?_
    have hxa : x ≠ a := fun h ↦ has (h ▸ hx)
    have hc : sign ℤ s a * sign ℤ (insert a s) x +
        sign ℤ s x * sign ℤ (s.erase x) a = 0 := by
      rw [insert_sign has, erase_sign hx]
      rcases lt_or_gt_of_ne hxa with h | h
      · rw [ite_eq_right (not_lt_of_gt h), ite_eq_left h]
        ring
      · rw [ite_eq_left h, ite_eq_right (not_lt_of_gt h)]
        ring
    rw [map_smul, cone_e, ite_eq_right fun h ↦ has (Finset.mem_of_mem_erase h),
      Finset.erase_insert_of_ne (Ne.symm hxa), smul_smul, smul_smul, ← add_smul, hc, zero_smul]

/-- Coning contracts the full augmented complex. -/
theorem cone_id (a : V) (x : C V) : d (cone a x) + cone a (d x) = x := by
  have h : d ∘ₗ cone a + cone a ∘ₗ d = LinearMap.id := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    exact cone_single a s
  exact DFunLike.congr_fun h x

private theorem d_d_e (s : Finset V) : d (d (e s)) = 0 := by
  induction s using Finset.induction_on with
  | empty => rw [d_empty, map_zero]
  | @insert a s ha ih =>
    have h := congrArg d (cone_id a (e s))
    rw [map_add] at h
    have h' := cone_id a (d (e s))
    rw [ih, map_zero, add_zero] at h'
    rw [h', add_eq_right, cone_e, ite_eq_right ha, map_smul, map_smul] at h
    have hz := congrArg (fun z : C V ↦ sign ℤ s a • z) h
    simpa only [smul_smul, sign_mul_self, one_smul, smul_zero] using hz

/-- The boundary squares to zero. -/
theorem d_d (x : C V) : d (d x) = 0 := by
  have h : (d : C V →ₗ[ℤ] C V) ∘ₗ d = 0 := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    exact d_d_e s
  exact DFunLike.congr_fun h x

end TopologyByExample.CWTube.Dual
