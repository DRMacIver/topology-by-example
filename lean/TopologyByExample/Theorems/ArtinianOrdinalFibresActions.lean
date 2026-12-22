/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalFibres
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.ArtinianChains
import all TopologyByExample.Theorems.InseparableActions

/-!
# Homeomorphisms of ordinals with indiscrete fibres

The homeomorphism group is the product of the symmetric groups on the fibres.
This gives criteria for the homeomorphism fixed-point property and nontrivial
point stabilizers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Function Set
open Cardinal hiding univ

namespace TopologyByExample.OrdinalFibres

universe u

variable {a : Ordinal.{u}} {F : LowerOrdinal a → Type u}

/-- Every homeomorphism preserves every level. -/
@[simp] theorem index_homeomorph (e : OrdinalFibres F ≃ₜ OrdinalFibres F) (x : OrdinalFibres F) :
    index (e x) = index x :=
  inseparable_iff.mp (ArtinianSpace.inseparable_image e x)

/-- Act by an independent permutation on each level. -/
def permHomeomorph :
    (∀ i, Equiv.Perm (F i)) →* (OrdinalFibres F ≃ₜ OrdinalFibres F) where
  toFun σ := ⟨Equiv.sigmaCongrRight σ, inducing.continuous_iff.mpr inducing.continuous,
    inducing.continuous_iff.mpr inducing.continuous⟩
  map_one' := rfl
  map_mul' _ _ := rfl

@[simp] theorem permHomeomorph_apply (σ : ∀ i, Equiv.Perm (F i)) (i : LowerOrdinal a) (v : F i) :
    permHomeomorph σ (point i v) = point i (σ i v) := rfl

/-- The homeomorphism group is the direct product of the permutation groups. -/
noncomputable def permEquiv :
    (∀ i, Equiv.Perm (F i)) ≃* (OrdinalFibres F ≃ₜ OrdinalFibres F) := by
  refine MulEquiv.ofBijective permHomeomorph ⟨?_, ?_⟩
  · intro σ τ he
    funext i
    ext x
    exact point_injective i (congrArg (fun e : OrdinalFibres F ≃ₜ OrdinalFibres F ↦
      e (point i x)) he)
  intro e
  let f (i : LowerOrdinal a) := fibreEquiv (F := F) i
  let g (i : LowerOrdinal a) : Equiv.Perm {x : OrdinalFibres F // index x = i} :=
    e.toEquiv.subtypeEquiv (fun x ↦ by change index x = i ↔ index (e x) = i; rw [index_homeomorph])
  refine ⟨fun i ↦ (f i).trans ((g i).trans (f i).symm), ?_⟩
  apply _root_.Homeomorph.ext
  rintro ⟨i, v⟩
  exact congrArg Subtype.val ((f i).apply_symm_apply (g i (f i v)))

@[simp] theorem permEquiv_apply (σ : ∀ i, Equiv.Perm (F i)) (i : LowerOrdinal a) (v : F i) :
    permEquiv σ (point i v) = point i (σ i v) := rfl

/-- Every family of independent permutations comes from a homeomorphism,
and this exhausts the group. -/
theorem homeomorphisms :
    Nonempty ((∀ i, Equiv.Perm (F i)) ≃* (OrdinalFibres F ≃ₜ OrdinalFibres F)) :=
  ⟨permEquiv⟩

/-- The homeomorphism fixed-point property holds exactly when a level is a singleton. -/
theorem hfpp_iff [∀ i, Nonempty (F i)] :
    HomeomorphismFixedPointProperty (OrdinalFibres F) ↔ ∃ i, Subsingleton (F i) := by
  constructor
  · intro h
    by_contra! hn
    choose σ hσ using fun i ↦ HomeoGroups.exists_derangement (F i)
    obtain ⟨⟨i, x⟩, hx⟩ := h.out (permEquiv σ)
    exact hσ i x (point_injective i hx)
  rintro ⟨i, hi⟩
  constructor
  intro e
  obtain ⟨σ, rfl⟩ := permEquiv.surjective e
  obtain ⟨x⟩ := ‹∀ j, Nonempty (F j)› i
  exact ⟨point i x, congrArg (point i) (Subsingleton.elim (σ i x) x)⟩

private theorem two_lt_iff {Y : Type u} (x : Y) :
    2 < #Y ↔ ∃ y z : Y, y ≠ x ∧ z ≠ x ∧ y ≠ z := by
  constructor
  · intro h
    obtain ⟨y, hy⟩ := (Cardinal.two_le_iff' x).mp h.le
    by_contra! hn
    exact h.ne' ((mk_eq_two_iff' x).mpr ⟨y, hy, fun z hz ↦ hn z y hz hy⟩)
  rintro ⟨y, z, hy, hz, hyz⟩
  refine lt_of_le_of_ne ((Cardinal.two_le_iff' x).mpr ⟨y, hy⟩) fun h ↦ ?_
  exact hyz (((mk_eq_two_iff' x).mp h.symm).unique hy hz)

/-- The stabilizer of a point is nontrivial exactly when its deletion
leaves a level containing at least two points. -/
theorem stabilizer_iff (i : LowerOrdinal a) (x : F i) :
    (∃ e : OrdinalFibres F ≃ₜ OrdinalFibres F,
      e (point i x) = point i x ∧ e ≠ Homeomorph.refl _) ↔
    2 < #(F i) ∨ ∃ j ≠ i, Nontrivial (F j) := by
  classical
  constructor
  · rintro ⟨e, hx, he⟩
    have hm : ∃ y, e y ≠ y := by
      by_contra! hn
      exact he (_root_.Homeomorph.ext hn)
    obtain ⟨⟨j, y⟩, hy⟩ := hm
    obtain ⟨σ, rfl⟩ := permEquiv.surjective e
    have hσ : σ j y ≠ y := fun h ↦ hy (congrArg (point j) h)
    by_cases hji : j = i
    · subst j
      have hv : σ i x = x := point_injective i hx
      have hne : y ≠ x := by rintro rfl; exact hσ hv
      exact Or.inl ((two_lt_iff x).mpr ⟨σ i y, y,
        fun h ↦ hne ((σ i).injective (h.trans hv.symm)), hne, hσ⟩)
    exact Or.inr ⟨j, hji, ⟨⟨_, _, hσ⟩⟩⟩
  have aux (σ : ∀ i, Equiv.Perm (F i)) (h : σ i x = x)
      (j : LowerOrdinal a) (y : F j) (hy : σ j y ≠ y) :
      ∃ e : OrdinalFibres F ≃ₜ OrdinalFibres F,
        e (point i x) = point i x ∧ e ≠ Homeomorph.refl _ := by
    refine ⟨permEquiv σ, congrArg (point i) h, fun he ↦ hy (point_injective j ?_)⟩
    exact congrArg (fun e : OrdinalFibres F ≃ₜ OrdinalFibres F ↦ e (point j y)) he
  rintro (h | ⟨j, hj, h⟩)
  · obtain ⟨y, z, hy, hz, hyz⟩ := (two_lt_iff x).mp h
    refine aux (update 1 i (Equiv.swap y z)) ?_ i y ?_
    · rw [update_self, Equiv.swap_apply_of_ne_of_ne hy.symm hz.symm]
    rw [update_self, Equiv.swap_apply_left]
    exact hyz.symm
  obtain ⟨y, z, hyz⟩ := exists_pair_ne (F j)
  refine aux (update 1 j (Equiv.swap y z)) ?_ j y ?_
  · rw [update_of_ne hj.symm]
    rfl
  rw [update_self, Equiv.swap_apply_left]
  exact hyz.symm

/-- All stabilizers are nontrivial exactly when there are two nonsingleton
levels or one level containing at least three points. -/
theorem stabilizers [Nonempty (OrdinalFibres F)] [∀ i, Nonempty (F i)] :
    (∀ x : OrdinalFibres F, ∃ e : OrdinalFibres F ≃ₜ OrdinalFibres F,
      e x = x ∧ e ≠ Homeomorph.refl _) ↔
    (∃ i, 2 < #(F i)) ∨ ∃ i j, i ≠ j ∧ Nontrivial (F i) ∧ Nontrivial (F j) := by
  constructor
  · intro h
    by_cases hd : ∃ i, 2 < #(F i)
    · exact Or.inl hd
    have hs (i : LowerOrdinal a) : ∃ j ≠ i, Nontrivial (F j) := by
      obtain ⟨x⟩ := ‹∀ i, Nonempty (F i)› i
      exact ((stabilizer_iff i x).mp (h (point i x))).resolve_left (fun hi ↦ hd ⟨i, hi⟩)
    obtain ⟨x⟩ := ‹Nonempty (OrdinalFibres F)›
    obtain ⟨i, -, hi⟩ := hs (index x)
    obtain ⟨j, hj, hn⟩ := hs i
    exact Or.inr ⟨i, j, hj.symm, hi, hn⟩
  rintro h ⟨k, x⟩
  apply (stabilizer_iff k x).mpr
  rcases h with ⟨i, hi⟩ | ⟨i, j, hij, hi, hj⟩
  · by_cases h : i = k
    · subst i
      exact Or.inl hi
    exact Or.inr ⟨i, h, one_lt_iff_nontrivial.mp (Cardinal.one_lt_two.trans hi)⟩
  by_cases h : i = k
  · subst i
    exact Or.inr ⟨j, hij.symm, hj⟩
  exact Or.inr ⟨i, h, hi⟩

end TopologyByExample.OrdinalFibres
