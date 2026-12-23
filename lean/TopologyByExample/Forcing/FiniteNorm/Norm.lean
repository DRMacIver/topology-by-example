/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Numbers
public import Mathlib.Data.Finset.Image
public import Mathlib.Data.Set.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# A norm on finite families of finite sets

We define a norm on finite families of finite sets of natural numbers. A family has the norm
`m + 1` at the base `b` if for all colourings of the points and of the members with few colours,
and for all colourings `f j` of the members, `b ≤ j`, whose number of colours is an iterated
exponential of `Num.k j`, there is a subfamily with the norm `m` on which the first two colourings
are constant, and `f j` has at most `v` values, where `v ^ (m + 1) ≤ 2 ^ Num.k j`.

A set of finite sets is good if it contains finite families of arbitrarily large norm at
arbitrarily large bases.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.FiniteNorm

open CreatureQSet

variable {m n b : ℕ} {N N' V U : Finset (Finset ℕ)}

/-- The finite family `N` has the norm `m` at the base `b`. -/
def Nor : ℕ → ℕ → Finset (Finset ℕ) → Prop
  | 0, _, N => N.Nonempty
  | m + 1, b, N => ∀ (c : ℕ → ℕ) (p : Finset ℕ → ℕ) (f : ℕ → Finset ℕ → ℕ),
      (∀ x, c x < base m b) → (∀ z, p z < base m b) → (∀ j z, f j z < tower m (Num.k j)) →
      ∃ N' ⊆ N, Nor m b N' ∧ (∃ a, ∀ z ∈ N', ∀ x ∈ z, c x = a) ∧ (∃ a, ∀ z ∈ N', p z = a) ∧
        ∀ j, b ≤ j → (N'.image (f j)).card ^ (m + 1) ≤ Num.P j

/-- A set of finite sets is good if it contains finite families of nonempty sets of arbitrarily
large norm at arbitrarily large bases. -/
def Good (Z : Set (Finset ℕ)) : Prop :=
  ∀ m b₀, ∃ b ≥ b₀, ∃ N : Finset (Finset ℕ), (∀ z ∈ N, z ∈ Z) ∧
    (∀ z ∈ N, z.Nonempty ∧ ∀ x ∈ z, b ≤ x) ∧ Nor m b N

/-- Larger families have the same norm. -/
theorem Nor.mono (h : Nor m b N) (hN : N ⊆ N') : Nor m b N' := by
  cases m with
  | zero => exact Finset.Nonempty.mono hN h
  | succ m =>
    intro c p f hc hp hf
    obtain ⟨K, hK, h⟩ := h c p f hc hp hf
    exact ⟨K, hK.trans hN, h⟩

private theorem base_pos (m b : ℕ) : 0 < base m b := (Nat.zero_le b).trans_lt (lt_base m b)

private theorem tower_k_pos (m j : ℕ) : 0 < tower m (Num.k j) :=
  (Num.k_pos j).trans_le (le_tower m _)

/-- The norm may be decreased. -/
theorem Nor.anti (h : Nor m b N) (hn : n ≤ m) : Nor n b N := by
  induction hn with
  | refl => exact h
  | step _ ih =>
    obtain ⟨N', hN', h, -⟩ := h (fun _ ↦ 0) (fun _ ↦ 0) (fun _ _ ↦ 0) (fun _ ↦ base_pos _ _)
      (fun _ ↦ base_pos _ _) fun _ _ ↦ tower_k_pos _ _
    exact ih (h.mono hN')

/-- Families with a norm are nonempty. -/
theorem Nor.nonempty (h : Nor m b N) : N.Nonempty := h.anti (Nat.zero_le m)

open Classical in
/-- Members of a finite set are coded by natural numbers below its size. -/
private noncomputable def code {α : Type*} (S : Finset α) (a : α) : ℕ :=
  if h : a ∈ S then (S.equivFin ⟨a, h⟩).val else 0

private theorem code_lt {α : Type*} {S : Finset α} {B : ℕ} (hB : 0 < B) (hS : S.card ≤ B) (a : α) :
    code S a < B := by
  unfold code
  split_ifs
  · exact (Fin.isLt _).trans_le hS
  · exact hB

private theorem code_inj {α : Type*} {S : Finset α} {a a' : α} (ha : a ∈ S) (ha' : a' ∈ S)
    (h : code S a = code S a') : a = a' := by
  unfold code at h
  rw [dite_eq_left ha, dite_eq_left ha'] at h
  exact congrArg Subtype.val (S.equivFin.injective (Fin.ext h))

/-- The colourings of the members may have values in arbitrary types. -/
theorem Nor.test {α β : Type*} [DecidableEq α] [DecidableEq β] (h : Nor (m + 1) b N)
    (c : ℕ → ℕ) (φ : Finset ℕ → α)
    (F : ℕ → Finset ℕ → β) (hc : ∀ x, c x < base m b)
    (hφ : (N.image φ).card ≤ base m b)
    (hF : ∀ j, b ≤ j → (N.image (F j)).card ≤ tower m (Num.k j)) :
    ∃ N' ⊆ N, Nor m b N' ∧ (∃ a, ∀ z ∈ N', ∀ x ∈ z, c x = a) ∧
      (∀ z ∈ N', ∀ z' ∈ N', φ z = φ z') ∧
      ∀ j, b ≤ j → (N'.image (F j)).card ^ (m + 1) ≤ Num.P j := by
  obtain ⟨N', hN', h, hc', ⟨a, ha⟩, hf⟩ := h c (fun z ↦ code (N.image φ) (φ z))
    (fun j z ↦ if b ≤ j then code (N.image (F j)) (F j z) else 0) hc
    (fun z ↦ code_lt (base_pos _ _) hφ _) (fun j z ↦ by
      split_ifs with hj
      · exact code_lt (tower_k_pos _ _) (hF j hj) _
      · exact tower_k_pos _ _)
  refine ⟨N', hN', h, hc', fun z hz z' hz' ↦ code_inj
    (Finset.mem_image_of_mem φ (hN' hz)) (Finset.mem_image_of_mem φ (hN' hz'))
    ((ha z hz).trans (ha z' hz').symm), fun j hj ↦ ?_⟩
  refine (Nat.pow_le_pow_left ?_ _).trans (hf j hj)
  have he : (N'.image fun z ↦ if b ≤ j then code (N.image (F j)) (F j z) else 0) =
      (N'.image (F j)).image (code (N.image (F j))) := by
    rw [Finset.image_image]
    exact Finset.image_congr fun z _ ↦ ite_eq_left hj
  have hsub : N'.image (F j) ⊆ N.image (F j) := Finset.image_subset_image hN'
  have hinj : Set.InjOn (code (N.image (F j))) (N'.image (F j) : Set β) := fun x hx y hy hxy ↦
    code_inj (hsub hx) (hsub hy) hxy
  rw [he, Finset.card_image_of_injOn hinj]

private theorem card_image_pi_le {ι : Type*} [Fintype ι] [DecidableEq (ι → ℕ)]
    (N : Finset (Finset ℕ)) {X : ℕ} (g : Finset ℕ → ι → ℕ) (hg : ∀ z i, g z i < X) :
    (N.image g).card ≤ X ^ Fintype.card ι := by
  classical
  have hsub : N.image g ⊆ Fintype.piFinset fun _ : ι ↦ Finset.range X := by
    intro x hx
    obtain ⟨z, -, rfl⟩ := Finset.mem_image.mp hx
    exact Fintype.mem_piFinset.mpr fun i ↦ Finset.mem_range.mpr (hg z i)
  exact (Finset.card_le_card hsub).trans_eq (by simp [Fintype.card_piFinset])

private theorem pow_le {X e : ℕ} (he : e ≤ X * X * X) : X ^ e ≤ tower 3 X :=
  (Nat.pow_le_pow_left (Nat.le_succ X) e).trans (pow_le_tower_three he)

/-- **The basic step.** Let `V` be a family with the norm `m + 1` at `β`, and `U` a set of at most
`β` finite sets. The colours of `z ∪ u` with `u ∈ U` may be made independent of `z ∈ V`, as far as
colours at places before `β` are concerned. At other places few colours remain. -/
theorem Nor.unions {r β : ℕ} (h : Nor (m + 1) β V) (hr : r + 3 ≤ m) (hU : U.card ≤ β)
    {c : ℕ → ℕ} {p : Finset ℕ → ℕ} {f : ℕ → Finset ℕ → ℕ} (hc : ∀ x, c x < base r β)
    (hp : ∀ z, p z < base r β) (hf : ∀ j z, f j z < tower r (Num.k j)) :
    ∃ V' ⊆ V, Nor m β V' ∧ (∃ a, ∀ z ∈ V', ∀ x ∈ z, c x = a) ∧
      (∀ u ∈ U, ∀ z ∈ V', ∀ z' ∈ V', p (z ∪ u) = p (z' ∪ u)) ∧
      (∀ u ∈ U, ∀ j < β, ∀ z ∈ V', ∀ z' ∈ V', f j (z ∪ u) = f j (z' ∪ u)) ∧
      ∀ u ∈ U, ∀ j, β ≤ j → (V'.image fun z ↦ f j (z ∪ u)).card ^ (m + 1) ≤ Num.P j := by
  classical
  let g (i : ℕ) (z : Finset ℕ) : ℕ := i.casesOn (p z) fun j ↦ f j z
  have hg (i : ℕ) (hi : i < β + 1) (z : Finset ℕ) : g i z < base r β := by
    cases i with
    | zero => exact hp z
    | succ j =>
      refine (hf j z).trans_le (tower_mono_right r ?_)
      have := k_le_prev (show j < β by omega)
      omega
  let φ (z : Finset ℕ) : ↥(Finset.range (β + 1) ×ˢ U) → ℕ := fun i ↦ g i.val.1 (z ∪ i.val.2)
  let F (j : ℕ) (z : Finset ℕ) : ↥U → ℕ := fun u ↦ f j (z ∪ u.val)
  have hβ := lt_base r β
  obtain ⟨V', hV', h', hc', hφ, hF⟩ := h.test c φ F
    (fun x ↦ (hc x).trans_le (base_mono_left (by omega) β)) (by
      refine (card_image_pi_le V φ fun z i ↦ hg _ (Finset.mem_range.mp
        (Finset.mem_product.mp i.property).1) _).trans ((pow_le ?_).trans ?_)
      · rw [Fintype.card_coe, Finset.card_product, Finset.card_range]
        exact (Nat.mul_le_mul (by omega : β + 1 ≤ base r β) (hU.trans hβ.le)).trans
          (Nat.le_mul_of_pos_right _ (by omega))
      · rw [base, tower_tower]
        exact base_mono_left (by omega) β) (fun j hj ↦ by
      have hk := (lt_k j).trans_le (le_tower r (Num.k j))
      refine (card_image_pi_le V (F j) fun z u ↦ hf j _).trans ((pow_le ?_).trans ?_)
      · rw [Fintype.card_coe]
        exact (by omega : U.card ≤ tower r (Num.k j)).trans
          ((Nat.le_mul_of_pos_right _ (by omega)).trans (Nat.le_mul_of_pos_right _ (by omega)))
      · rw [tower_tower]
        exact tower_mono_left (by omega) _)
  refine ⟨V', hV', h', hc', fun u hu z hz z' hz' ↦ ?_, fun u hu j hj z hz z' hz' ↦ ?_,
    fun u hu j hj ↦ ?_⟩
  · exact congrFun (hφ z hz z' hz') ⟨(0, u), Finset.mem_product.mpr ⟨by simp, hu⟩⟩
  · exact congrFun (hφ z hz z' hz') ⟨(j + 1, u), Finset.mem_product.mpr ⟨by simpa using hj, hu⟩⟩
  · refine (Nat.pow_le_pow_left ?_ _).trans (hF j hj)
    have he : (V'.image fun z ↦ f j (z ∪ u)) = (V'.image (F j)).image fun x ↦ x ⟨u, hu⟩ := by
      rw [Finset.image_image]
      rfl
    rw [he]
    exact Finset.card_image_le

/-- Larger sets of finite sets are good. -/
theorem Good.mono {Z Z' : Set (Finset ℕ)} (h : Good Z) (hZ : Z ⊆ Z') : Good Z' := fun m b₀ ↦ by
  obtain ⟨b, hb, N, hN, h⟩ := h m b₀
  exact ⟨b, hb, N, fun z hz ↦ hZ (hN z hz), h⟩

/-- If the union of two sets of finite sets is good, then one of them is good. -/
theorem Good.or {Z Z' : Set (Finset ℕ)} (h : Good (Z ∪ Z')) : Good Z ∨ Good Z' := by
  classical
  by_contra hne
  obtain ⟨h1, h2⟩ := not_or.mp hne
  unfold Good at h1 h2
  push Not at h1 h2
  obtain ⟨m, a, h1⟩ := h1
  obtain ⟨n, a', h2⟩ := h2
  obtain ⟨b, hb, N, hN, hN', h⟩ := h (max m n + 1) (max a a' + 1)
  have hB := lt_base (max m n) b
  obtain ⟨K, hK, h, -, ⟨i, hi⟩, -⟩ := h (fun _ ↦ 0) (fun z ↦ if z ∈ Z then 0 else 1) (fun _ _ ↦ 0)
    (fun _ ↦ base_pos _ _) (fun z ↦ by split_ifs <;> omega) fun _ _ ↦ tower_k_pos _ _
  by_cases h0 : i = 0
  · refine h1 b (by omega) K (fun z hz ↦ ?_) (fun z hz ↦ hN' z (hK hz))
      (h.anti (le_max_left m n))
    by_contra hzZ
    have := hi z hz
    rw [ite_eq_right hzZ] at this
    omega
  · refine h2 b (by omega) K (fun z hz ↦ (hN z (hK hz)).resolve_left fun hzZ ↦ ?_)
      (fun z hz ↦ hN' z (hK hz)) (h.anti (le_max_right m n))
    have := hi z hz
    rw [ite_eq_left hzZ] at this
    omega

end TopologyByExample.Forcing.FiniteNorm
