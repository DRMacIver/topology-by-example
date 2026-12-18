/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Duplicating leaves on a free orbit

Exchanging the two leaves at just one point fails to commute with a
symmetry that moves the point. A failure of semiregularity above the
chosen points persists when adding leaves there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.TwinTips

open Decoration FastCap FiniteT0

variable {X : Type} [PartialOrder X] {S : Set X}

/-- Mark the same old points a second time. -/
def again (S : Set X) : Set (Decoration X S) := {z | match z with
  | of x => x ∈ S
  | top _ => False}

/-- Add two leaves above each member of the chosen set. -/
abbrev Space (S : Set X) := Decoration (Decoration X S) (again S)

private def base (x : X) : Space S := of (of x)

private def leaf (x : S) : Bool → Space S
  | false => of (top x)
  | true => top ⟨of x.val, x.property⟩

omit [PartialOrder X] in
private theorem cases {p : Space S → Prop} (hb : ∀ x, p (base x))
    (hl : ∀ x b, p (leaf x b)) : ∀ z, p z := by
  rintro ((x | t) | ⟨x | t, h⟩)
  · exact hb x
  · exact hl t false
  · exact hl ⟨x, h⟩ true
  · exact False.elim h

private theorem base_leaf {x : X} {y : S} {b : Bool} : base x ≤ leaf y b ↔ x ≤ y.val := by
  cases b <;> rfl

private theorem leaf_base (x : S) (y : X) (b : Bool) : ¬ leaf x b ≤ base y := by
  cases b <;> exact id

private theorem leaf_le {x y : S} {b c : Bool} :
    leaf x b ≤ leaf y c ↔ x = y ∧ b = c := by
  cases b <;> cases c <;> simp [leaf, Subtype.ext_iff]

private theorem leaf_inj {x y : S} {b c : Bool} (h : leaf x b = leaf y c) : x = y ∧ b = c :=
  leaf_le.mp h.le

open Classical in
private noncomputable def flip (x : S) : Equiv.Perm (Space S) :=
  Equiv.swap (leaf x false) (leaf x true)

open Classical in
private theorem flip_base (x : S) (y : X) : flip x (base y) = base y :=
  Equiv.swap_apply_of_ne_of_ne (fun h ↦ leaf_base x y false h.ge)
    (fun h ↦ leaf_base x y true h.ge)

open Classical in
private theorem flip_leaf (x y : S) (b : Bool) :
    flip x (leaf y b) = leaf y (if y = x then !b else b) := by
  by_cases h : y = x
  · subst y
    cases b <;> simp [flip]
  · rw [ite_eq_right h]
    exact Equiv.swap_apply_of_ne_of_ne (fun eq ↦ h (leaf_inj eq).1)
      (fun eq ↦ h (leaf_inj eq).1)

private theorem flip_ok (x : S) : PreservesOrder (flip x) := by
  classical
  apply cases
  · intro y
    apply cases
    · intro z
      rw [flip_base, flip_base]
    · intro z c
      rw [flip_base, flip_leaf, base_leaf, base_leaf]
  · intro y b
    apply cases
    · intro z
      rw [flip_base, flip_leaf]
      exact iff_of_false (leaf_base _ _ _) (leaf_base _ _ _)
    · intro z c
      rw [flip_leaf, flip_leaf, leaf_le, leaf_le]
      by_cases h : y = z
      · subst z
        split <;> simp
      · simp [h]

private theorem symmetries {f : Equiv.Perm X} (hf : PreservesOrder f)
    (hm : ∀ x, f x ≠ x) (hs : ∀ x, f x ∈ S ↔ x ∈ S) (x : S) :
    ¬ OrderAutomorphismsCommute (Space S) ∧ ¬ OrderAutomorphismFixedPointProperty (Space S) := by
  classical
  let g := extend f hs
  have hg : PreservesOrder g := preservesOrder_extend hs hf
  have keep : ∀ z, g z ∈ again S ↔ z ∈ again S := by
    rintro (y | t)
    · exact hs y
    · exact Iff.rfl
  let e := extend g keep
  have he : PreservesOrder e := preservesOrder_extend keep hg
  let j (y : S) : S := ⟨f y, (hs y).mpr y.property⟩
  have ne (y : S) : j y ≠ y := fun eq ↦ hm y (congrArg Subtype.val eq)
  have el (y : S) (b : Bool) : e (leaf y b) = leaf (j y) b := by cases b <;> rfl
  constructor
  · intro h
    have hh := h (flip x) e (flip_ok x) he (leaf x true)
    rw [el, flip_leaf, ite_eq_right (ne x), flip_leaf, ite_eq_left rfl, el] at hh
    exact Ne.symm Bool.false_ne_true (leaf_inj hh).2
  · intro h
    obtain ⟨z, hz⟩ := h e he
    revert hz
    revert z
    apply cases
    · exact fun y eq ↦ hm y (of_injective (of_injective eq))
    · intro y b eq
      rw [el] at eq
      exact ne y (leaf_inj eq).1

private theorem not_semi {x y : X} (hn : ¬ x ≤ y)
    (hu : ∀ z, y < z → x ≤ z) (hnm : ¬ IsMax y)
    (hs : ∀ t ∈ S, ¬ y ≤ t) : ¬ SemiregularSpace (Space S) := by
  intro h
  apply hn
  change (base x : Space S) ≤ base y
  apply semiregularSpace_iff_common_upper_bounds.mp h
  apply cases
  · intro z hz
    change y ≤ z at hz
    rcases hz.eq_or_lt with rfl | lt
    · obtain ⟨u, he⟩ := not_isMax_iff.mp hnm
      exact ⟨base u, hu _ he, he.le⟩
    · exact ⟨base z, hu _ lt, le_rfl⟩
  · exact fun t _ ht ↦ (hs t t.property (base_leaf.mp ht)).elim

/-- Add both sets of leaves in the same order. -/
def model (p : Model) (S : Set p.carrier) (d : DecidablePred (· ∈ S)) : Model :=
  (p.decorate S d).decorate (again S) (fun z ↦ by
    cases z with
    | of x => exact d x
    | top t => exact isFalse id)

private theorem agrees [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X]
    {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) (ha : ¬ OrderAutomorphismsCommute (Space S))
    (hf : ¬ OrderAutomorphismFixedPointProperty (Space S)) (ns : ¬ SemiregularSpace (Space S)) :
    ∀ i, (coordinate i).holds (Space S) ↔ decoratedRow r false false false false i = true := by
  classical
  have mid := decorated (S := S) (r := r) h hn he
    decide_eq_true_iff.symm decide_eq_true_iff.symm
    decide_eq_true_iff.symm decide_eq_true_iff.symm
  have nr : ¬ OrderRigid (Space S) := fun hr ↦
    ha fun f g h₁ h₂ x ↦ by rw [hr f h₁, hr g h₂, hr g h₂, hr f h₁]
  have result := decorated (S := again S) (rig := false) (ab := false) (semi := false) (hf := false)
    mid rfl rfl (iff_of_false nr Bool.false_ne_true) (iff_of_false ha Bool.false_ne_true)
    (iff_of_false ns Bool.false_ne_true) (iff_of_false hf Bool.false_ne_true)
  exact result

open Code

/-- The two selected positions in an explicit order. -/
def pair (c : Code) (a b : c.Space) : Model :=
  model (.ofCode c) {t | t = a ∨ t = b}
    (fun (t : c.Space) ↦ inferInstanceAs (Decidable (t = a ∨ t = b)))

theorem pair_agrees {c : Code} {w v : ℕ} (h : c.RealisesWord32 w)
    (a b x y : c.Space) (g : List ℕ)
    (hg : c.isMapList g = true) (hc : c.columnsOK g true = true)
    (hf : freeList g = true)
    (he : g.getD a.val 0 = b.val ∧ g.getD b.val 0 = a.val)
    (ht : ¬ x ≤ y ∧ (∀ z, y < z → x ≤ z) ∧ (∃ z, y < z) ∧ ¬ y ≤ a ∧ ¬ y ≤ b)
    (hw : w.testBit 8 = false ∧ w.testBit 11 = false ∧
      ∀ i, decoratedRow (wordRow32 w) false false false false i = wordRow32 v i) :
    (pair c a b).Realises v := by
  let s : Set c.Space := {t | t = a ∨ t = b}
  obtain ⟨hm, hr⟩ := columnsOK_sound hg hc
  obtain ⟨f, hp, hv⟩ := exists_perm_of_lists hg hm hr
  have free (u : c.Space) : f u ≠ u := by
    intro eq
    have len : g.length = c.n := by
      simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
      exact hg.1
    have hh := allIdx_eq_true.mp hf u.val (len ▸ u.lt)
    rw [Nat.zero_add, ← List.getD_eq_getElem _ 0, ← hv, eq] at hh
    simp at hh
  have fa : f a = b := Code.Space.ext ((hv a).trans he.1)
  have fb : f b = a := Code.Space.ext ((hv b).trans he.2)
  have keep (z) : f z ∈ s ↔ z ∈ s := by
    change (f z = a ∨ f z = b) ↔ z = a ∨ z = b
    rw [show f z = a ↔ z = b from fb ▸ f.injective.eq_iff,
        show f z = b ↔ z = a from fa ▸ f.injective.eq_iff, or_comm]
  obtain ⟨na, nf⟩ := symmetries hp free keep ⟨a, Or.inl rfl⟩
  obtain ⟨nx, up, nm, ha, hb⟩ := ht
  have ns : ¬ SemiregularSpace (Space s) := not_semi nx up (not_isMax_iff.mpr nm)
    (fun t ht ↦ Or.elim ht (fun e ↦ e.symm ▸ ha) (fun e ↦ e.symm ▸ hb))
  intro i
  rw [← hw.2.2]
  exact agrees (r := wordRow32 w) h hw.1 hw.2.1 na nf ns i

/-- Use a checked permutation that exchanges the two attachment points.
The points x and y certify a failure of semiregularity that survives both decorations. -/
def duplicate {c : Code} {w v : ℕ} (h : c.RealisesWord32 w)
    (a b x y : c.Space) (g : List ℕ)
    (hg : c.isMapList g = true) (hc : c.columnsOK g true = true)
    (hf : freeList g = true)
    (he : g.getD a.val 0 = b.val ∧ g.getD b.val 0 = a.val)
    (ht : ¬ x ≤ y ∧ (∀ z, y < z → x ≤ z) ∧ (∃ z, y < z) ∧ ¬ y ≤ a ∧ ¬ y ≤ b)
    (hw : w.testBit 8 = false ∧ w.testBit 11 = false ∧
      ∀ i, decoratedRow (wordRow32 w) false false false false i = wordRow32 v i) :
    Certified v :=
  ⟨pair c a b, pair_agrees h a b x y g hg hc hf he ht hw⟩

assert_standard_axioms duplicate

end TopologyByExample.FinitePoset.TwinTips
