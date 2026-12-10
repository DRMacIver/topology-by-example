/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.AppertSpace

/-!
# Homeomorphism groups containing a copy of a symmetric group

Suppose that every permutation `σ` of a type `α` induces an autohomeomorphism `F σ` of a space `Y`,
acting on an injective copy `j : α → Y` of `α` by `F σ (j a) = j (σ a)`. Then the homeomorphism
group of `Y` is not abelian when `α` has three distinct elements (two transpositions sharing a
point do not commute), and it is not countable, hence not finite, when `α` is uncountable (the
transpositions exchanging a fixed point with each other point are pairwise distinct).

We also give the permutation actions used for the fortissimo space glued to Sierpiński space
(permuting the isolated points `pt a`) and for Misra's space `E₀` (permuting the cells of every
row by the same permutation of the countable ordinals). For Appert space, a permutation of `ℕ`
fixing `0` that moves no number down by more than a fixed bound, and whose inverse does the same,
is a homeomorphism: it maps sets of density zero to sets of density zero.

These are short standard arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

open TopologyByExample Function

variable {α Y : Type*} [TopologicalSpace Y]

/-- If the permutations of `α` act by homeomorphisms on an injective copy of `α` in `Y`, and `α`
has three distinct elements, then the homeomorphism group of `Y` is not abelian. -/
theorem not_abelian_of_perm (F : Equiv.Perm α → (Y ≃ₜ Y)) (j : α → Y) (hj : Injective j)
    (hF : ∀ σ a, F σ (j a) = j (σ a)) {a b c : α} (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) :
    ¬AbelianHomeomorphismGroup Y := by
  classical
  rintro ⟨h⟩
  have h1 := DFunLike.congr_fun (h (F (Equiv.swap a b)) (F (Equiv.swap b c))) (j a)
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, hF, hF, hF, hF, Equiv.swap_apply_left,
    Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne hab hac, Equiv.swap_apply_left] at h1
  exact hbc.symm (hj h1)

/-- If the permutations of an uncountable type `α` act by homeomorphisms on an injective copy of
`α` in `Y`, then the homeomorphism group of `Y` is not countable. -/
theorem not_countable_of_perm [Uncountable α] (F : Equiv.Perm α → (Y ≃ₜ Y)) (j : α → Y)
    (hj : Injective j) (hF : ∀ σ a, F σ (j a) = j (σ a)) :
    ¬CountableHomeomorphismGroup Y := by
  classical
  rintro ⟨h⟩
  obtain ⟨a₀⟩ : Nonempty α := inferInstance
  have hinj : Injective fun b : α ↦ F (Equiv.swap a₀ b) := by
    intro b b' hbb'
    have h1 := DFunLike.congr_fun hbb' (j a₀)
    simp only [hF, Equiv.swap_apply_left] at h1
    exact hj h1
  exact not_countable hinj.countable

/-- A space whose homeomorphism group is not countable does not have a finite homeomorphism
group. -/
theorem not_finite_of_not_countable (h : ¬CountableHomeomorphismGroup Y) :
    ¬FiniteHomeomorphismGroup Y := fun _ ↦
  h HomeoGroups.finiteHomeomorphismGroup_countableHomeomorphismGroup

/-- For a bijection `e`, the preimage of a set under `e` is countable exactly when the set is. -/
theorem countable_preimage_equiv {β : Type*} (e : β ≃ β) (A : Set β) :
    (e ⁻¹' A).Countable ↔ A.Countable := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.preimage e.injective⟩
  have := h.preimage e.symm.injective
  rwa [Equiv.symm_preimage_preimage] at this

/-! ### The fortissimo space glued to Sierpiński space -/

namespace FortissimoSierpinski

open TopologyByExample.FortissimoSierpinski

/-- The map of the fortissimo space glued to Sierpiński space induced by a permutation of the
countable ordinals: it permutes the points `pt a` and fixes `p` and `q`. -/
def liftFun (e : Equiv.Perm OmegaOne) : TopologyByExample.FortissimoSierpinski →
    TopologyByExample.FortissimoSierpinski
  | pt a => pt (e a)
  | p => p
  | q => q

/-- The bijection induced by a permutation of the countable ordinals. -/
def liftEquiv (e : Equiv.Perm OmegaOne) : Equiv.Perm TopologyByExample.FortissimoSierpinski where
  toFun := liftFun e
  invFun := liftFun e.symm
  left_inv x := by cases x <;> simp [liftFun]
  right_inv x := by cases x <;> simp [liftFun]

/-- The homeomorphism induced by a permutation of the countable ordinals. -/
def lift (e : Equiv.Perm OmegaOne) :
    TopologyByExample.FortissimoSierpinski ≃ₜ TopologyByExample.FortissimoSierpinski :=
  (liftEquiv e).toHomeomorph fun U ↦ by
    rw [isOpen_iff, isOpen_iff]
    have : {a | pt a ∉ liftEquiv e ⁻¹' U} = e ⁻¹' {a | pt a ∉ U} := rfl
    rw [this, countable_preimage_equiv]
    rfl

/-- The homeomorphism `lift e` sends `pt a` to `pt (e a)`. -/
@[simp] theorem lift_pt (e : Equiv.Perm OmegaOne) (a : OmegaOne) : lift e (pt a) = pt (e a) :=
  rfl

end FortissimoSierpinski

/-! ### Misra's space `E₀` -/

namespace MisraE0

open TopologyByExample.MisraE0

/-- The map of Misra's space induced by a permutation of the countable ordinals: it permutes the
cells of every row of both sheets in the same way, and fixes the rows and the apexes. -/
def liftFun (e : Equiv.Perm OmegaOne) : TopologyByExample.MisraE0 → TopologyByExample.MisraE0
  | apex s => apex s
  | row α => row α
  | cell s α β => cell s α (e β)

/-- The bijection induced by a permutation of the countable ordinals. -/
def liftEquiv (e : Equiv.Perm OmegaOne) : Equiv.Perm TopologyByExample.MisraE0 where
  toFun := liftFun e
  invFun := liftFun e.symm
  left_inv x := by cases x <;> simp [liftFun]
  right_inv x := by cases x <;> simp [liftFun]

private theorem rowLarge_preimage (e : Equiv.Perm OmegaOne) (U : Set TopologyByExample.MisraE0)
    (s : Bool) (α : OmegaOne) : RowLarge (liftEquiv e ⁻¹' U) s α ↔ RowLarge U s α := by
  have : {β | cell s α β ∉ liftEquiv e ⁻¹' U} = e ⁻¹' {β | cell s α β ∉ U} := rfl
  rw [RowLarge, RowLarge, this, countable_preimage_equiv]

/-- The homeomorphism induced by a permutation of the countable ordinals. -/
def lift (e : Equiv.Perm OmegaOne) : TopologyByExample.MisraE0 ≃ₜ TopologyByExample.MisraE0 :=
  (liftEquiv e).toHomeomorph fun U ↦ by
    simp only [isOpen_iff, OpenCondition, rowLarge_preimage]
    rfl

/-- The homeomorphism `lift e` sends `cell s α β` to `cell s α (e β)`. -/
@[simp] theorem lift_cell (e : Equiv.Perm OmegaOne) (s : Bool) (α β : OmegaOne) :
    lift e (cell s α β) = cell s α (e β) :=
  rfl

end MisraE0

/-! ### Appert space -/

namespace Appert

open TopologyByExample.Appert Set Filter Topology

/-- If `k ≤ e k + d` for every `k`, the image under `e` of a set of density zero has density
zero: at most `d` more elements of `s` than below `n` are sent below `n`. -/
theorem isDensityZero_image_of_le_add {s : Set ℕ} (hs : IsDensityZero s) {e : ℕ → ℕ} {d : ℕ}
    (he : ∀ k, k ≤ e k + d) : IsDensityZero (e '' s) := by
  have hbound (n : ℕ) : countBelow (e '' s) n ≤ countBelow s n + d := by
    have hsub : e '' s ∩ Iio n ⊆ e '' (s ∩ Iio n ∪ Ico n (n + d)) := by
      rintro _ ⟨⟨k, hk, rfl⟩, hkn⟩
      have hk' : k < n + d := lt_of_le_of_lt (he k) (Nat.add_lt_add_right hkn d)
      by_cases h : k < n
      · exact ⟨k, Or.inl ⟨hk, h⟩, rfl⟩
      · exact ⟨k, Or.inr ⟨not_lt.1 h, hk'⟩, rfl⟩
    have hfin : (s ∩ Iio n ∪ Ico n (n + d)).Finite :=
      ((finite_Iio n).inter_of_right s).union (finite_Ico n (n + d))
    calc countBelow (e '' s) n ≤ (e '' (s ∩ Iio n ∪ Ico n (n + d))).ncard :=
          ncard_le_ncard hsub (hfin.image e)
      _ ≤ (s ∩ Iio n ∪ Ico n (n + d)).ncard := ncard_image_le hfin
      _ ≤ (s ∩ Iio n).ncard + (Ico n (n + d)).ncard := ncard_union_le _ _
      _ = countBelow s n + d := by rw [ncard_Ico_nat, Nat.add_sub_cancel_left]; rfl
  refine squeeze_zero (fun _ ↦ by positivity)
    (countBelow_div_le (f := fun n ↦ (countBelow s n : ℝ) + d) fun n ↦ by
      exact_mod_cast hbound n) ?_
  simp only [add_div]
  simpa using hs.add (tendsto_const_div_atTop_nhds_zero_nat (d : ℝ))

/-- The bijection of Appert space given by a permutation of `ℕ`. -/
def permEquiv (σ : Equiv.Perm ℕ) : Equiv.Perm TopologyByExample.Appert :=
  equivNat.trans (σ.trans equivNat.symm)

/-- The bijection `permEquiv σ` sends `n` to `σ n`. -/
@[simp] theorem permEquiv_ofNat (σ : Equiv.Perm ℕ) (n : ℕ) :
    permEquiv σ (ofNat n) = ofNat (σ n) :=
  rfl

private theorem isOpen_preimage_permEquiv (σ : Equiv.Perm ℕ) (d : ℕ) (h0 : σ 0 = 0)
    (h2 : ∀ k, k ≤ σ.symm k + d) {s : Set TopologyByExample.Appert} (hs : IsOpen s) :
    IsOpen (permEquiv σ ⁻¹' s) := by
  rw [isOpen_iff] at hs ⊢
  intro hp
  have hpt : permEquiv σ point = point := by
    change ofNat (σ 0) = ofNat 0
    rw [h0]
  rw [mem_preimage, hpt] at hp
  have hT := isDensityZero_image_of_le_add (hs hp) h2
  rw [Equiv.image_symm_eq_preimage] at hT
  exact hT

/-- A permutation of `ℕ` fixing `0`, such that neither it nor its inverse moves any number down by
more than `d`, is a homeomorphism of Appert space. -/
def permHomeomorph (σ : Equiv.Perm ℕ) (d : ℕ) (h0 : σ 0 = 0) (h1 : ∀ k, k ≤ σ k + d)
    (h2 : ∀ k, k ≤ σ.symm k + d) : TopologyByExample.Appert ≃ₜ TopologyByExample.Appert :=
  (permEquiv σ).toHomeomorph fun s ↦ by
    refine ⟨fun h ↦ ?_, isOpen_preimage_permEquiv σ d h0 h2⟩
    have h0' : σ.symm 0 = 0 := by rw [Equiv.symm_apply_eq]; exact h0.symm
    have hs : permEquiv σ.symm ⁻¹' (permEquiv σ ⁻¹' s) = s := by
      ext x
      have hx : permEquiv σ (permEquiv σ.symm x) = x := by
        change equivNat.symm (σ (σ.symm (equivNat x))) = x
        simp
      simp only [mem_preimage, hx]
    rw [← hs]
    exact isOpen_preimage_permEquiv σ.symm d h0' (by simpa using h1) h

/-- The homeomorphism `permHomeomorph σ` sends `n` to `σ n`. -/
@[simp] theorem permHomeomorph_ofNat (σ : Equiv.Perm ℕ) (d : ℕ) (h0 : σ 0 = 0)
    (h1 : ∀ k, k ≤ σ k + d) (h2 : ∀ k, k ≤ σ.symm k + d) (n : ℕ) :
    permHomeomorph σ d h0 h1 h2 (ofNat n) = ofNat (σ n) :=
  rfl

end Appert

end TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms
