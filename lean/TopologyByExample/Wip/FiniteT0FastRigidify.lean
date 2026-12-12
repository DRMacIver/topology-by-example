/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Size
public import TopologyByExample.Wip.FiniteT0FastCap

/-!
# Making finite orders rigid by successive decorations

Start with one leaf above every point. At each subsequent stage add one leaf
above each maximal point and each original point with a given bit set in its
label. Automorphisms restrict to the previous stage preserving the selected
nonmaximal points. After a logarithmic number of stages the bits distinguish
all original points, which also determines every leaf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.Rigidify

open Decoration Set

variable {X : Type} [PartialOrder X] {S : Set X}

private theorem old (h : ∀ x, IsMax x → x ∈ S) (x : X) :
    ¬ IsMax (of x : Decoration X S) := by
  intro hm
  have mx : IsMax x := fun _ he ↦ of_le_of.mp (hm (of_le_of.mpr he))
  let t : S := ⟨x, h x mx⟩
  exact not_top_le_of t x (hm (of_le_top.mpr (le_refl x)))

private theorem maps_old (h : ∀ x, IsMax x → x ∈ S) {e : Equiv.Perm (Decoration X S)}
    (he : PreservesOrder e) (x : X) : ∃ y : X, e (of x) = of y := by
  cases hy : e (of x) with
  | of y => exact ⟨y, rfl⟩
  | top t => exact (old h x ((isMax_apply_iff_of_preservesOrder he _).mp
      (hy.symm ▸ isMax_top t))).elim

private theorem leaves {e : Equiv.Perm (Decoration X S)} (he : PreservesOrder e)
    {f : Equiv.Perm X} (hf : PreservesOrder f) (ho : ∀ x, e (of x) = of (f x))
    (t : S) : ∃ u : S, e (top t) = top u ∧ f t = u.val := by
  have hl := (he _ _).mpr (of_le_top.mpr (le_refl t.val) : (of t.val : Decoration X S) ≤ top t)
  rw [ho] at hl
  cases hu : e (top t) with
  | of y =>
    obtain ⟨x, rfl⟩ := f.surjective y
    exact (not_top_le_of t x (le_of_eq (e.injective (hu.trans (ho x).symm)))).elim
  | top u =>
    rw [hu] at hl
    refine ⟨u, rfl, le_antisymm (of_le_top.mp hl) ?_⟩
    obtain ⟨x, hx⟩ := f.surjective u.val
    rw [← hx, hf]
    apply (of_le_top (S := S) (x := t)).mp
    rw [← he, ho, hu, hx]
    exact of_le_top.mpr le_rfl

private theorem restrict
    (h : ∀ {g : Equiv.Perm (Decoration X S)}, PreservesOrder g →
      ∀ x : X, ∃ y : X, g (of x) = of y)
    {e : Equiv.Perm (Decoration X S)} (he : PreservesOrder e) :
    ∃ f : Equiv.Perm X, PreservesOrder f ∧ (∀ x, e (of x) = of (f x)) ∧
      (∀ x, f x ∈ S ↔ x ∈ S) ∧ ((∀ x, f x = x) → ∀ y, e y = y) := by
  choose g hg using h he
  choose j hj using h he.symm
  let f : Equiv.Perm X := ⟨g, j,
    fun x ↦ of_injective (S := S) (by rw [← hj, ← hg, e.symm_apply_apply]),
    fun x ↦ of_injective (S := S) (by rw [← hg, ← hj, e.apply_symm_apply])⟩
  have hf : PreservesOrder f := by
    intro x y
    change g x ≤ g y ↔ x ≤ y
    rw [← of_le_of (S := S), ← hg, ← hg, he, of_le_of]
  have ht := leaves he hf hg
  refine ⟨f, hf, hg, ?_, ?_⟩
  · intro x
    constructor
    · intro hx
      have hi : ∀ y, e.symm (of y) = of (f.symm y) := by
        intro y
        apply e.injective
        rw [e.apply_symm_apply, show e (of (f.symm y)) = of (f (f.symm y)) from hg _,
          f.apply_symm_apply]
      obtain ⟨u, _, hu⟩ := leaves he.symm hf.symm hi ⟨f x, hx⟩
      change f.symm (f x) = u.val at hu
      rw [f.symm_apply_apply] at hu
      exact hu.symm ▸ u.property
    intro hx
    obtain ⟨u, _, hu⟩ := ht ⟨x, hx⟩
    exact hu.symm ▸ u.property
  · rintro fix (x | t)
    · exact (hg x).trans (congrArg of (fix x))
    · obtain ⟨u, hu, hf'⟩ := ht t
      exact hu.trans (congrArg top (Subtype.ext (hf'.symm.trans (fix t))))

theorem all_rigid (hr : OrderRigid X) : OrderRigid (Decoration X univ) := by
  intro e he
  obtain ⟨f, hf, _, _, h⟩ := restrict (maps_old fun _ _ ↦ trivial) he
  exact h (hr f hf)

private theorem beat {e : Equiv.Perm X} (he : PreservesOrder e) {x : X}
    (h : IsDownBeatPoint (e x)) : IsDownBeatPoint x := by
  obtain ⟨a, ha, hmax⟩ := h
  obtain ⟨y, rfl⟩ := e.surjective a
  have lt (z : X) : e z < e x ↔ z < x := by rw [lt_iff_le_not_ge, he, he, lt_iff_le_not_ge]
  exact ⟨y, (lt y).mp ha, fun z hz ↦ (he _ _).mp (hmax _ ((lt z).mpr hz))⟩

theorem semi_rigid (hr : OrderRigid X) (hb : ∀ x : X, IsMax x → ¬ IsDownBeatPoint x) :
    OrderRigid (Decoration X {x | ¬ IsMax x}) := by
  let S := {x : X | ¬ IsMax x}
  have keep {g : Equiv.Perm (Decoration X S)} (hg : PreservesOrder g) (x : X) :
      ∃ y : X, g (of x) = of y := by
    cases hy : g (of x) with
    | of y => exact ⟨y, rfl⟩
    | top t =>
      have mx := (isMax_apply_iff_of_preservesOrder hg _).mp (hy.symm ▸ isMax_top t)
      have h := beat hg (x := of x) (hy.symm ▸ isDownBeatPoint_top t)
      exfalso
      apply hb x (fun _ h ↦ of_le_of.mp (mx (of_le_of.mpr h)))
      obtain ⟨y, hlt, greatest⟩ := h
      cases y with
      | top u => exact (not_top_le_of _ _ hlt.le).elim
      | of y =>
        refine ⟨y, lt_of_le_not_ge (of_le_of.mp hlt.le) (fun h ↦ hlt.not_ge (of_le_of.mpr h)),
          fun z hz ↦ of_le_of.mp (greatest (of z) ?_)⟩
        exact lt_of_le_not_ge (of_le_of.mpr hz.le) (fun h ↦ hz.not_ge (of_le_of.mp h))
  intro e he
  obtain ⟨f, hf, _, _, h⟩ := restrict keep he
  exact h (hr f hf)

/-- A finite sequence of decorations, viewed as operations on orders. -/
inductive Steps (A : Type) [PartialOrder A] : (B : Type) → [PartialOrder B] → Prop
  | refl : Steps A A
  | add {B : Type} [PartialOrder B] (h : Steps A B) (s : Set B) : Steps A (Decoration B s)

private theorem mark {A : Type} [PartialOrder A] (n : ℕ) (s : List (Set X))
    (hs : s.length = n) (ha : Steps A X) [Finite X]
    (hn : ∀ t ∈ s, ∀ x ∈ t, ¬ IsMax x)
    (fix : ∀ f : Equiv.Perm X, PreservesOrder f →
      (∀ t ∈ s, ∀ x, f x ∈ t ↔ x ∈ t) → ∀ y, f y = y) :
    ∃ (Y : Type) (_ : PartialOrder Y), Finite Y ∧ Steps A Y ∧ OrderRigid Y := by
  induction n generalizing X with
  | zero =>
    rw [List.length_eq_zero_iff.mp hs] at fix
    exact ⟨X, inferInstance, inferInstance, ha, fun f hf ↦ fix f hf (by simp)⟩
  | succ n ih =>
    cases s with
    | nil => simp at hs
    | cons a s =>
      let U := {x : X | IsMax x ∨ x ∈ a}
      have hm : ∀ x, IsMax x → x ∈ U := fun _ hx ↦ Or.inl hx
      refine ih (s.map (fun t ↦ (of (S := U)) '' t)) (by simpa using hs) (ha.add U)
        (fun t ht x hx ↦ ?_) ?_
      · obtain ⟨t, _, rfl⟩ := List.mem_map.mp ht
        obtain ⟨y, _, rfl⟩ := hx
        exact old hm y
      intro e he hfix
      obtain ⟨f, hf, ho, hu, hend⟩ := restrict (maps_old hm) he
      apply hend
      apply fix f hf
      intro t ht x
      rcases List.mem_cons.mp ht with rfl | ht
      · have h := hu x
        change IsMax (f x) ∨ f x ∈ t ↔ IsMax x ∨ x ∈ t at h
        rw [isMax_apply_iff_of_preservesOrder hf] at h
        by_cases hx : IsMax x
        · exact iff_of_false (fun hh ↦ hn t (by simp) _ hh
            ((isMax_apply_iff_of_preservesOrder hf _).mpr hx)) (fun hh ↦ hn t (by simp) x hh hx)
        simpa [hx] using h
      · have h := hfix (of '' t) (List.mem_map.mpr ⟨t, ht, rfl⟩) (of x)
        rw [ho, of_injective.mem_set_image, of_injective.mem_set_image] at h
        exact h

theorem exists_rigid (A : Type) [PartialOrder A] [Finite A] :
    ∃ (Y : Type) (_ : PartialOrder Y), Finite Y ∧ Steps A Y ∧ OrderRigid Y := by
  classical
  let := Fintype.ofFinite A
  let l := Fintype.equivFin A
  let n := Nat.size (Fintype.card A)
  let bit (i : ℕ) := (of (S := univ)) '' {x : A | (l x).val.testBit i = true}
  have hm : ∀ x : A, IsMax x → x ∈ (univ : Set A) := fun _ _ ↦ trivial
  refine mark n ((List.range n).map bit) (by simp) (Steps.refl.add univ) ?_ ?_
  · intro t ht x hx
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp ht
    obtain ⟨y, _, rfl⟩ := hx
    exact old hm y
  intro e he hfix
  obtain ⟨f, _, ho, _, hend⟩ := restrict (maps_old hm) he
  apply hend
  intro x
  apply l.injective
  apply Fin.ext
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < n
  · have h := hfix (bit i) (List.mem_map.mpr ⟨i, List.mem_range.mpr hi, rfl⟩) (of x)
    unfold bit at h
    rw [ho, of_injective.mem_set_image, of_injective.mem_set_image] at h
    exact Bool.eq_iff_iff.mpr h
  have lt (y : A) : (l y).val < 2 ^ i :=
    (l y).isLt.trans ((Nat.lt_size_self _).trans_le
      (Nat.pow_le_pow_right (by decide) (le_of_not_gt hi)))
  rw [Nat.testBit_lt_two_pow (lt _), Nat.testBit_lt_two_pow (lt _)]

assert_standard_axioms exists_rigid

open FastCap

/-- Making the order rigid forces every homeomorphism to have a fixed point.
The final cap ensures failure of semiregularity. -/
@[expose] def rigidRow (r : Slices.Row 32) := decoratedRow r true true false true

private theorem transfer {A : Type} [PartialOrder A] [TopologicalSpace A]
    [Topology.IsUpperSet A] [Finite A] {r : Slices.Row 32}
    (h : ∀ i, (coordinate i).holds A ↔ r i = true) (hn : r 8 = false) (he : r 11 = false)
    (steps : Steps A X) :
    ∃ (_ : TopologicalSpace X) (_ : Topology.IsUpperSet X) (_ : Finite X) (s : Slices.Row 32),
      (∀ i, (coordinate i).holds X ↔ s i = true) ∧ s 8 = false ∧ s 11 = false ∧
        rigidRow s = rigidRow r := by
  classical
  induction steps with
  | refl => exact ⟨inferInstance, inferInstance, inferInstance, r, h, hn, he, rfl⟩
  | @add B _ _ S ih =>
    obtain ⟨_, _, _, s, hs, h8, h11, eq⟩ := ih
    have h' := decorated (S := S) hs h8 h11 decide_eq_true_iff.symm decide_eq_true_iff.symm
      decide_eq_true_iff.symm decide_eq_true_iff.symm
    exact ⟨inferInstance, inferInstance, inferInstance, _, h', rfl, rfl, eq⟩

theorem exists_capped {r : Slices.Row 32} (hr : r ∈ realisedRows) (hn : r 8 = false)
    (he : r 11 = false) :
    ∃ (Y : Type) (_ : PartialOrder Y) (_ : Finite Y),
      ∀ i, (coordinate i).holds (Cap Y) ↔ rigidRow r i = true := by
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  obtain ⟨Y, _, _, steps, hy⟩ := exists_rigid A
  obtain ⟨_, _, _, s, hs, h8, h11, eq⟩ := transfer h hn he steps
  have : Nonempty Y := by
    by_contra! hem
    exact Bool.false_ne_true (h8.symm.trans ((hs 8).mp (inferInstanceAs (NormalSpace Y))))
  have rig : OrderRigid (Cap Y) := rigid_iff.mpr hy
  have ab : OrderAutomorphismsCommute (Cap Y) := by
    intro f g hf hg x
    rw [rig f hf, rig g hg, rig g hg, rig f hf]
  have fp : OrderAutomorphismFixedPointProperty (Cap Y) := by
    intro f hf
    exact ⟨of (Classical.arbitrary Y), rig f hf _⟩
  rw [← eq]
  exact ⟨Y, inferInstance, inferInstance, decorated hs h8 h11
    (iff_of_true rig rfl) (iff_of_true ab rfl) (iff_of_false not_semiregular Bool.false_ne_true)
    (iff_of_true fp rfl)⟩

theorem rigid_mem {r : Slices.Row 32} (hr : r ∈ realisedRows) (hn : r 8 = false)
    (he : r 11 = false) : rigidRow r ∈ realisedRows := by
  obtain ⟨Y, _, _, h⟩ := exists_capped hr hn he
  exact ⟨Cap Y, inferInstance, inferInstance, inferInstance, h⟩

assert_standard_axioms rigid_mem

/-- Set the rigidity, commutativity and homeomorphism fixed-point bits. -/
@[expose] def word (w : ℕ) := 1048768 ||| (4293406720 &&& w)

theorem word_eq (w : ℕ) (i : Fin 32) :
    rigidRow (wordRow32 w) i = wordRow32 (word w) i := by
  unfold word wordRow32
  rw [Nat.testBit_or, Nat.testBit_and]
  fin_cases i <;> rfl

theorem rigid_word {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ word w = v) :
    wordRow32 v ∈ realisedRows := by
  rw [← hc.2.2, ← funext (word_eq w)]
  exact rigid_mem hw hc.1 hc.2.1

assert_standard_axioms rigid_word

end TopologyByExample.FinitePoset.Rigidify
