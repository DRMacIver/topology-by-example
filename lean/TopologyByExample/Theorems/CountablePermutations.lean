/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Finiteness
public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Analysis.Real.Cardinality

/-!
# Commuting copies in the group of countably supported permutations

Represent a finitely generated subgroup on row zero of an integer-indexed
array of copies of the real line. Act diagonally on the positive rows,
then shift the columns in the support of the subgroup down by one row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Equiv

namespace TopologyByExample.CountablePermutations

/-- The subgroup of permutations of the real line moving only countably many points. -/
def supported : Subgroup (Perm ℝ) where
  carrier := {g | {x | g x ≠ x}.Countable}
  one_mem' := by simp
  mul_mem' := by
    intro f g hf hg
    change {x | f x ≠ x}.Countable at hf
    change {x | g x ≠ x}.Countable at hg
    refine (hf.union hg).mono fun x hx ↦ ?_
    by_cases h : g x = x
    · exact Or.inl fun h' ↦ hx (show f (g x) = x by rw [h, h'])
    · exact Or.inr h
  inv_mem' := by
    intro f hf
    change {x | f x ≠ x}.Countable at hf
    refine hf.mono ?_
    intro x hx
    exact fun he ↦ hx (f.symm_apply_eq.mpr (Eq.symm he))

/-- The group of countably supported permutations. -/
abbrev G := ↥supported

/-- A transposition gives a nonidentity element of order two. -/
theorem torsion : ∃ g : G, g ≠ 1 ∧ g ^ 2 = 1 := by
  let g : G := ⟨swap 0 1, by
    have h : ({0, 1} : Set ℝ).Countable := by simp
    refine h.mono fun x hx ↦ ?_
    by_cases h : x = 0
    · exact Or.inl h
    · exact Or.inr (by_contra fun hn ↦ hx (swap_apply_of_ne_of_ne h hn))⟩
  refine ⟨g, ?_, ?_⟩
  · intro h
    have he : swap (0 : ℝ) 1 0 = 0 := congrArg (fun f : G ↦ f.val 0) h
    exact one_ne_zero ((swap_apply_left (0 : ℝ) 1).symm.trans he)
  · rw [pow_two]
    exact Subtype.ext (Equiv.ext fun x ↦ swap_apply_self _ _ x)

private theorem mul_val (g h : G) (x : ℝ) : (g * h).val x = g.val (h.val x) := rfl

private theorem common_support (H : Subgroup G) (hf : H.FG) :
    ∃ S : Set ℝ, S.Countable ∧ ∀ h ∈ H, ∀ x ∉ S, h.val x = x := by
  obtain ⟨A, rfl, ha⟩ := H.fg_iff.mp hf
  let S := ⋃ g ∈ A, {x | g.val x ≠ x}
  refine ⟨S, ha.countable.biUnion (fun g _ ↦ g.property), ?_⟩
  intro h hh x hx
  induction hh using Subgroup.closure_induction with
  | mem g hg => exact by_contra fun h ↦ hx (mem_iUnion₂.mpr ⟨g, hg, h⟩)
  | one => rfl
  | mul f g _ _ ihf ihg => rw [mul_val, ihg, ihf]
  | inv g _ ih => exact g.val.symm_apply_eq.mpr ih.symm

private abbrev Row := ℤ × ℝ

open Cardinal in
private theorem rows {S : Set ℝ} (hs : S.Countable) :
    ∃ e : ℝ ≃ Row, ∀ x ∈ S, e x = (0, x) := by
  let f : S ↪ Row := ⟨fun x ↦ (0, x.val), fun _ _ h ↦ Subtype.ext (congrArg Prod.snd h)⟩
  have h : #S < #ℝ := by
    rw [mk_real]
    exact (mk_le_aleph0_iff.mpr hs.to_subtype).trans_lt aleph0_lt_continuum
  have he : #ℝ = #(ℤ × ℝ) := by
    rw [mk_prod, lift_id, lift_id, mk_real, mk_int, aleph0_mul_continuum]
  obtain ⟨e, he'⟩ := extend_function_of_lt f h (Cardinal.eq.mp he)
  exact ⟨e, fun x hx ↦ he' ⟨x, hx⟩⟩

private theorem ext_rows (e : ℝ ≃ Row) {g h : G}
    (he : ∀ k x, g.val (e.symm (k, x)) = h.val (e.symm (k, x))) : g = h := by
  refine Subtype.ext (Equiv.ext fun y ↦ ?_)
  obtain ⟨⟨k, x⟩, rfl⟩ := e.symm.surjective y
  exact he k x

private def transfer (e : ℝ ≃ Row) (p : Perm Row) {S : Set ℝ} (hs : S.Countable)
    (hp : ∀ k x, x ∉ S → p (k, x) = (k, x)) : G := by
  refine ⟨e.symm.permCongr p, ?_⟩
  refine ((countable_univ.prod hs).image e.symm).mono fun y hy ↦ ?_
  obtain ⟨⟨k, x⟩, rfl⟩ := e.symm.surjective y
  refine ⟨(k, x), ⟨mem_univ _, ?_⟩, rfl⟩
  by_contra hx
  apply hy
  rw [permCongr_apply, symm_symm, apply_symm_apply, hp _ _ hx]

private def positive (g : G) : Perm Row where
  toFun p := (p.1, if 0 < p.1 then g.val p.2 else p.2)
  invFun p := (p.1, if 0 < p.1 then g.val.symm p.2 else p.2)
  left_inv := by rintro ⟨k, x⟩; by_cases h : 0 < k <;> simp [h]
  right_inv := by rintro ⟨k, x⟩; by_cases h : 0 < k <;> simp [h]

private def diagonal (e : ℝ ≃ Row) (g : G) : G :=
  transfer e (positive g) (S := {x | g.val x ≠ x}) g.property fun k x hx ↦ by
    have h : g.val x = x := not_not.mp hx
    simp [positive, h]

private theorem diagonal_apply (e : ℝ ≃ Row) (g : G) (k : ℤ) (x : ℝ) :
    (diagonal e g).val (e.symm (k, x)) = e.symm (k, if 0 < k then g.val x else x) := by
  change e.symm (positive g (e (e.symm (k, x)))) = _
  rw [apply_symm_apply]
  rfl

private def copy (e : ℝ ≃ Row) : G →* G where
  toFun := diagonal e
  map_one' := by
    apply ext_rows e
    intro k x
    rw [diagonal_apply]
    simp
  map_mul' g h := by
    apply ext_rows e
    intro k x
    simp only [mul_val, diagonal_apply]
    split <;> rfl

private theorem copy_apply (e : ℝ ≃ Row) (g : G) (k : ℤ) (x : ℝ) :
    (copy e g).val (e.symm (k, x)) = e.symm (k, if 0 < k then g.val x else x) :=
  diagonal_apply e g k x

private theorem copy_injective (e : ℝ ≃ Row) : Function.Injective (copy e) := by
  intro f g h
  refine Subtype.ext (Equiv.ext fun x ↦ ?_)
  have he := congrArg (fun p : G ↦ p.val (e.symm (1, x))) h
  simpa only [copy_apply, zero_lt_one, ↓reduceIte, e.symm.injective.eq_iff,
    Prod.mk.injEq, true_and] using he

variable {S : Set ℝ} {e : ℝ ≃ ℤ × ℝ} {h : G}

private theorem preserves (fixes : ∀ x ∉ S, h.val x = x) {x : ℝ} (hx : x ∈ S) :
    h.val x ∈ S := by
  by_contra hn
  have he : h.val x = x := h.val.injective (fixes _ hn)
  exact hn (he.symm ▸ hx)

private theorem row_zero (he : ∀ x ∈ S, e x = (0, x)) (fixes : ∀ x ∉ S, h.val x = x)
    (k : ℤ) (x : ℝ) :
    h.val (e.symm (k, x)) = e.symm (k, if k = 0 then h.val x else x) := by
  by_cases ha : e.symm (k, x) ∈ S
  · have heq := he _ ha
    rw [apply_symm_apply] at heq
    obtain ⟨hk, hx⟩ := Prod.mk.inj heq
    have hx' : x ∈ S := hx.symm ▸ ha
    subst k
    rw [ite_eq_left rfl, ← he x hx', ← he _ (preserves fixes hx'), symm_apply_apply,
      symm_apply_apply]
  rw [fixes _ ha]
  by_cases hk : k = 0
  · subst k
    have hx : x ∉ S := fun hx ↦ ha (by rw [← he x hx, symm_apply_apply]; exact hx)
    rw [fixes _ hx, ite_self]
  rw [ite_eq_right hk]

private theorem commute_copy (he : ∀ x ∈ S, e x = (0, x)) (fixes : ∀ x ∉ S, h.val x = x)
    (g : G) : Commute h (copy e g) := by
  refine ext_rows e fun k x ↦ ?_
  simp only [mul_val, copy_apply, row_zero he fixes]
  by_cases hk : k = 0 <;> simp [hk]

private theorem disjoint_copy {H : Subgroup G} (he : ∀ x ∈ S, e x = (0, x))
    (fixes : ∀ h ∈ H, ∀ x ∉ S, h.val x = x) : Disjoint H (copy e).range := by
  refine Subgroup.disjoint_def.mpr ?_
  rintro _ hh ⟨g, rfl⟩
  have hg : g = 1 := by
    refine Subtype.ext (Equiv.ext fun x ↦ ?_)
    have ha := row_zero he (fixes _ hh) 1 x
    rw [copy_apply, ite_eq_left zero_lt_one, ite_eq_right one_ne_zero] at ha
    exact (Prod.mk.inj (e.symm.injective ha)).2
  rw [hg, map_one]

open Classical in
private def down (S : Set ℝ) : Perm Row where
  toFun p := (if p.2 ∈ S then p.1 - 1 else p.1, p.2)
  invFun p := (if p.2 ∈ S then p.1 + 1 else p.1, p.2)
  left_inv := by rintro ⟨k, x⟩; by_cases h : x ∈ S <;> simp [h]
  right_inv := by rintro ⟨k, x⟩; by_cases h : x ∈ S <;> simp [h]

private def shift (e : ℝ ≃ Row) (hs : S.Countable) : G :=
  transfer e (down S) hs fun k x hx ↦ by simp [down, hx]

open Classical in
private theorem shift_apply (e : ℝ ≃ Row) (hs : S.Countable) (k : ℤ) (x : ℝ) :
    (shift e hs).val (e.symm (k, x)) = e.symm (if x ∈ S then k - 1 else k, x) := by
  change e.symm (down S (e (e.symm (k, x)))) = _
  rw [apply_symm_apply]
  rfl

private theorem shift_copy (hs : S.Countable) (he : ∀ x ∈ S, e x = (0, x))
    (fixes : ∀ x ∉ S, h.val x = x) :
    shift e hs * copy e h = h * copy e h * shift e hs := by
  classical
  refine ext_rows e fun k x ↦ ?_
  simp only [mul_val, shift_apply, copy_apply, row_zero he fixes]
  by_cases hx : x ∈ S
  · have hh := preserves fixes hx
    rcases lt_trichotomy k 1 with hk | hk | hk
    · simp only [ite_eq_left hx, ite_eq_right (show ¬0 < k by omega),
        ite_eq_right (show ¬0 < k - 1 by omega), ite_eq_right (show k - 1 ≠ 0 by omega)]
    · simp [hk, hx, hh]
    · simp only [ite_eq_left hx, ite_eq_left hh, ite_eq_left (show 0 < k by omega),
        ite_eq_left (show 0 < k - 1 by omega), ite_eq_right (show k - 1 ≠ 0 by omega)]
  · simp [hx, fixes _ hx]

/-- A commuting copy of the whole group disjoint from a prescribed finitely
generated subgroup. Conjugation by the shift adds the original action to
the diagonal action of that subgroup. -/
theorem copies (H : Subgroup G) (hf : H.FG) :
    ∃ (φ : G →* G) (u : G), Function.Injective φ ∧
      (∀ h ∈ H, ∀ g : G, Commute h (φ g)) ∧ Disjoint H φ.range ∧
      (∀ h ∈ H, u * φ h = h * φ h * u) := by
  obtain ⟨S, hs, fixes⟩ := common_support H hf
  obtain ⟨e, he⟩ := rows hs
  exact ⟨copy e, shift e hs, copy_injective e, fun h hh ↦ commute_copy he (fixes h hh),
    disjoint_copy he fixes, fun h hh ↦ shift_copy hs he (fixes h hh)⟩

end TopologyByExample.CountablePermutations
