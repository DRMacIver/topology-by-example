/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InducedBase
public import Mathlib.GroupTheory.GroupAction.Quotient

/-!
# Inducing the shift action from an infinite cyclic subgroup

Write each group element as a chosen coset representative followed by
a power of the generator. Left multiplication permutes the cosets and
changes the exponent by an integer depending only on the coset. Use
this increment to conjugate each copy of the kernel by a shift.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Copies.Induced

variable {K : Type} [Group K] (t : K) (ht : ∀ n : ℤ, t ^ n = 1 → n = 0)

private theorem coset (k : K) (i : Index t) :
    (QuotientGroup.mk (k * i.out) : Index t) = k • i := by
  exact congrArg (fun j : Index t ↦ k • j) (QuotientGroup.out_eq' i)

theorem exists_exponent (k : K) (i : Index t) :
    ∃ n : ℤ, k * i.out = (k • i).out * t ^ n := by
  have h := QuotientGroup.eq.mp ((QuotientGroup.out_eq' (k • i)).trans (coset t k i).symm)
  obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp h
  exact ⟨n, by rw [hn, mul_inv_cancel_left]⟩

/-- The exponent gained on moving the chosen representative of a coset. -/
def exponent (k : K) (i : Index t) : ℤ := (exists_exponent t k i).choose

theorem exponent_spec (k : K) (i : Index t) :
    k * i.out = (k • i).out * t ^ exponent t k i :=
  (exists_exponent t k i).choose_spec

include ht in
theorem exponent_eq {k : K} {i : Index t} {n : ℤ} (h : k * i.out = (k • i).out * t ^ n) :
    exponent t k i = n := by
  have he := mul_left_cancel ((exponent_spec t k i).symm.trans h)
  exact sub_eq_zero.mp (ht _ (by rw [zpow_sub, he, mul_inv_cancel]))

include ht in
theorem exponent_one (i : Index t) : exponent t 1 i = 0 :=
  exponent_eq t ht (by simp)

include ht in
theorem exponent_mul (k l : K) (i : Index t) :
    exponent t (k * l) i = exponent t k (l • i) + exponent t l i := by
  apply exponent_eq t ht
  rw [mul_assoc, exponent_spec t l i, ← mul_assoc, exponent_spec t k (l • i), mul_smul,
    zpow_add, mul_assoc]

/-- Transport a finitely supported family by moving each index and shifting its value. -/
def transport (k : K) (x : B (Index t)) : B (Index t) :=
  ⟨fun j ↦ twist (exponent t k (k⁻¹ • j)) (x.val (k⁻¹ • j)), by
    have h : {i | x.val i ≠ 1}.Finite := x.property
    refine (h.image (fun i ↦ k • i)).subset ?_
    intro j hj
    exact ⟨k⁻¹ • j, fun he ↦ hj (by simp [he]), smul_inv_smul _ _⟩⟩

theorem transport_apply (k : K) (x : B (Index t)) (i : Index t) :
    (transport t k x).val (k • i) = twist (exponent t k i) (x.val i) := by
  simp [transport]

include ht in
theorem transport_one (x : B (Index t)) : transport t 1 x = x := by
  refine Subtype.ext (funext fun i ↦ ?_)
  simpa [exponent_one t ht] using transport_apply t 1 x i

include ht in
theorem transport_mul (k l : K) (x : B (Index t)) :
    transport t (k * l) x = transport t k (transport t l x) := by
  refine Subtype.ext (funext fun j ↦ ?_)
  obtain ⟨i, rfl⟩ : ∃ i, (k * l) • i = j :=
    ⟨(k * l)⁻¹ • j, smul_inv_smul _ _⟩
  rw [transport_apply, exponent_mul t ht, twist_add, mul_smul,
    transport_apply, transport_apply]

/-- The induced action on the restricted direct product of kernel copies. -/
def action : K →* MulAut (B (Index t)) where
  toFun k := {
    toFun := transport t k
    invFun := transport t k⁻¹
    left_inv x := by rw [← transport_mul t ht, inv_mul_cancel, transport_one t ht]
    right_inv x := by rw [← transport_mul t ht, mul_inv_cancel, transport_one t ht]
    map_mul' x y := Subtype.ext (funext fun i ↦ twist_mul _ _ _) }
  map_one' := MulEquiv.ext (transport_one t ht)
  map_mul' k l := MulEquiv.ext (transport_mul t ht k l)

/-- A carrier group element can move any one copy to any other, with any prescribed shift. -/
theorem move_single (i j : Index t) (n : ℤ) :
    ∃ k : K, ∀ x : N, action t ht k (single i x) = single j (twist n x) := by
  let k := j.out * t ^ n * i.out⁻¹
  have he : k * i.out = j.out * t ^ n := inv_mul_cancel_right ..
  have hj : k • i = j := by
    rw [← coset, he, QuotientGroup.mk_mul_of_mem _ (Subgroup.zpow_mem_zpowers t n),
      QuotientGroup.out_eq']
  have hn : exponent t k i = n := exponent_eq t ht (by rw [hj]; exact he)
  refine ⟨k, fun x ↦ Subtype.ext (funext fun a ↦ ?_)⟩
  change (transport t k (single i x)).val a = (single j (twist n x)).val a
  obtain ⟨b, rfl⟩ : ∃ b, k • b = a := ⟨k⁻¹ • a, smul_inv_smul _ _⟩
  rw [transport_apply]
  by_cases hb : b = i
  · rw [hb, single_self, hj, single_self, hn]
  · have ha : k • b ≠ j := fun h ↦ hb (MulAction.injective k (h.trans hj.symm))
    rw [single_ne hb, twist_one, single_ne ha]

/-- The split extension by the induced action. -/
abbrev W := B (Index t) ⋊[action t ht] K

/-- Project to the acting group. -/
abbrev p : W t ht →* K := SemidirectProduct.rightHom

/-- Include the acting group. -/
abbrev s : K →* W t ht := SemidirectProduct.inr

theorem split_p (k : K) : p t ht (s t ht k) = k := rfl

end TopologyByExample.Copies.Induced
