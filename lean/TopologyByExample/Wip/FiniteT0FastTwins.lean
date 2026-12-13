/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastPacked

/-!
# Adjoining two maximal points above every point

First adjoin one maximal point over each old point. The nonmaximal points are
now exactly the old points, so semiregularization gives each a second successor.
Every symmetry permutes the old points and carries the pair at each point
onto the pair at its image. The swaps within the pairs commute with each other.
They commute with every symmetry precisely when the original order is rigid.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Twins

open Decoration FastCap

variable {X : Type*} [PartialOrder X]

/-- The intermediate order with one new maximal point over every point. -/
abbrev First (X : Type*) := Decoration X Set.univ

/-- The order with a pair of new maximal points over every point. -/
abbrev Space (X : Type*) [PartialOrder X] := Decoration (First X) {y | ¬ IsMax y}

private theorem old (x : X) : ¬ IsMax (of x : First X) :=
  fun h ↦ not_top_le_of ⟨x, trivial⟩ x (h (of_le_top.mpr le_rfl))

private def base (x : X) : Space X := of (of x)

private def leaf (x : X) : Bool → Space X
  | false => of (top ⟨x, trivial⟩)
  | true => top ⟨of x, old x⟩

private theorem cases {p : Space X → Prop} (hb : ∀ x, p (base x))
    (hl : ∀ x b, p (leaf x b)) : ∀ z, p z := by
  rintro ((x | ⟨x, -⟩) | ⟨x | t, h⟩)
  · exact hb x
  · exact hl x false
  · exact hl x true
  · exact (h (isMax_top t)).elim

private theorem base_le {x y : X} : base x ≤ base y ↔ x ≤ y := Iff.rfl

private theorem base_inj {x y : X} (h : base x = base y) : x = y :=
  of_injective (of_injective h)

private theorem base_leaf {x y : X} {b : Bool} : base x ≤ leaf y b ↔ x ≤ y := by
  cases b <;> rfl

private theorem leaf_base (x y : X) (b : Bool) : ¬ leaf x b ≤ base y := by
  cases b <;> exact id

private theorem leaf_le {x y : X} {b c : Bool} :
    leaf x b ≤ leaf y c ↔ x = y ∧ b = c := by
  cases b <;> cases c <;> simp [leaf, Subtype.ext_iff]

private theorem leaf_inj {x y : X} {b c : Bool} (h : leaf x b = leaf y c) : x = y ∧ b = c :=
  leaf_le.mp h.le

private theorem max_leaf (x : X) (b : Bool) : IsMax (leaf x b) := by
  intro y
  revert y
  apply cases
  · exact fun y h ↦ (leaf_base x y b h).elim
  · intro y c h
    obtain ⟨rfl, rfl⟩ := leaf_le.mp h
    exact le_rfl

private theorem not_max (x : X) : ¬ IsMax (base x) :=
  fun h ↦ leaf_base x x false (h (base_leaf.mpr le_rfl))

private theorem maps_base {e : Equiv.Perm (Space X)} (he : PreservesOrder e) (x : X) :
    ∃ y, e (base x) = base y := by
  have hn := mt (isMax_apply_iff_of_preservesOrder he _).mp (not_max x)
  generalize e (base x) = z at hn ⊢
  revert z
  apply cases
  · exact fun y _ ↦ ⟨y, rfl⟩
  · exact fun y b h ↦ (h (max_leaf y b)).elim

private theorem restrict {e : Equiv.Perm (Space X)} (he : PreservesOrder e) :
    ∃ f : Equiv.Perm X, PreservesOrder f ∧ ∀ x, e (base x) = base (f x) := by
  choose g hg using maps_base he
  choose j hj using maps_base he.symm
  refine ⟨⟨g, j, fun x ↦ base_inj (by rw [← hj, ← hg, e.symm_apply_apply]),
    fun x ↦ base_inj (by rw [← hg, ← hj, e.apply_symm_apply])⟩, ?_, hg⟩
  intro x y
  change g x ≤ g y ↔ x ≤ y
  rw [← base_le, ← hg, ← hg, he, base_le]

private theorem leaf_image {e : Equiv.Perm (Space X)} (he : PreservesOrder e)
    {x y : X} (h : e (base x) = base y) (b : Bool) : ∃ c, e (leaf x b) = leaf y c := by
  have hm := (isMax_apply_iff_of_preservesOrder he _).mpr (max_leaf x b)
  have hb (a : X) : base a ≤ e (leaf x b) ↔ a ≤ y := by
    obtain ⟨z, hz⟩ := maps_base he.symm a
    have hz' : e (base z) = base a := by rw [← hz, e.apply_symm_apply]
    rw [← base_le (x := a) (y := y), ← h, ← hz', he, he, base_leaf, base_le]
  generalize e (leaf x b) = t at hm hb ⊢
  revert t
  apply cases
  · exact fun z h' ↦ (not_max z h').elim
  · intro z c _ hz
    have hzy := (hz z).mp (base_leaf.mpr le_rfl)
    have hyz := base_leaf.mp ((hz y).mpr le_rfl)
    exact ⟨c, by rw [le_antisymm hzy hyz]⟩

private def extendOne (f : Equiv.Perm X) : Equiv.Perm (First X) :=
  Decoration.extend f (fun _ ↦ Iff.rfl)

private theorem extendOne_ok {f : Equiv.Perm X} (hf : PreservesOrder f) :
    PreservesOrder (extendOne f) := preservesOrder_extend _ hf

private def lift (f : Equiv.Perm X) (hf : PreservesOrder f) : Equiv.Perm (Space X) :=
  Decoration.extend (extendOne f) (fun x ↦
    not_congr (isMax_apply_iff_of_preservesOrder (extendOne_ok hf) x))

private theorem lift_ok {f : Equiv.Perm X} (hf : PreservesOrder f) :
    PreservesOrder (lift f hf) := preservesOrder_extend _ (extendOne_ok hf)

private theorem lift_leaf {f : Equiv.Perm X} (hf : PreservesOrder f) (x : X) (b : Bool) :
    lift f hf (leaf x b) = leaf (f x) b := by cases b <;> rfl

open Classical in
private noncomputable def flip (x : X) : Equiv.Perm (Space X) :=
  Equiv.swap (leaf x false) (leaf x true)

open Classical in
private theorem flip_base (x y : X) : flip x (base y) = base y :=
  Equiv.swap_apply_of_ne_of_ne (fun h ↦ leaf_base x y false h.ge)
    (fun h ↦ leaf_base x y true h.ge)

open Classical in
private theorem flip_leaf (x y : X) (b : Bool) :
    flip x (leaf y b) = leaf y (if y = x then !b else b) := by
  by_cases h : y = x
  · subst y
    cases b <;> simp [flip]
  · rw [ite_eq_right h]
    exact Equiv.swap_apply_of_ne_of_ne (fun eq ↦ h (leaf_inj eq).1)
      (fun eq ↦ h (leaf_inj eq).1)

private theorem flip_ok (x : X) : PreservesOrder (flip x) := by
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

theorem not_rigid [Nonempty X] : ¬ OrderRigid (Space X) := by
  intro h
  let x := Classical.arbitrary X
  have eq := h _ (flip_ok x) (leaf x false)
  rw [flip_leaf, ite_eq_left rfl] at eq
  exact Bool.false_ne_true (leaf_inj eq).2.symm

private theorem action {e : Equiv.Perm (Space X)} (he : PreservesOrder e)
    (hr : OrderRigid X) (x : X) :
    ∃ c : Bool, ∀ b, e (leaf x b) = leaf x (b ^^ c) := by
  obtain ⟨f, hf, h⟩ := restrict he
  have hb : e (base x) = base x := (h x).trans (congrArg base (hr f hf x))
  obtain ⟨i, hi⟩ := leaf_image he hb false
  obtain ⟨j, hj⟩ := leaf_image he hb true
  have hn : i ≠ j := fun h ↦ Bool.false_ne_true (leaf_inj
    (e.injective (hi.trans ((congrArg (leaf x) h).trans hj.symm)))).2
  refine ⟨i, ?_⟩
  intro b
  cases i <;> cases j <;> cases b <;> first | contradiction | exact hi | exact hj

theorem abelian_iff : OrderAutomorphismsCommute (Space X) ↔ OrderRigid X := by
  constructor
  · intro h f hf x
    have eq := h _ _ (lift_ok hf) (flip_ok x) (leaf x false)
    rw [flip_leaf, ite_eq_left rfl, lift_leaf, lift_leaf, flip_leaf] at eq
    by_contra hne
    rw [ite_eq_right hne] at eq
    exact Bool.false_ne_true (leaf_inj eq).2.symm
  · intro h e d he hd
    apply cases
    · intro x
      have fix {g : Equiv.Perm (Space X)} (hg : PreservesOrder g) : g (base x) = base x := by
        obtain ⟨f, hf, hl⟩ := restrict hg
        rw [hl, h f hf]
      simp only [fix he, fix hd]
    · intro x b
      obtain ⟨i, hi⟩ := action he h x
      obtain ⟨j, hj⟩ := action hd h x
      rw [hj, hi, hi, hj]
      cases i <;> cases j <;> cases b <;> rfl

theorem hfpp_iff : OrderAutomorphismFixedPointProperty (Space X) ↔
    OrderAutomorphismFixedPointProperty X := by
  constructor
  · intro h f hf
    obtain ⟨t, ht⟩ := h _ (lift_ok hf)
    revert ht
    revert t
    apply cases
    · exact fun x eq ↦ ⟨x, base_inj eq⟩
    · intro x b eq
      rw [lift_leaf] at eq
      exact ⟨x, (leaf_inj eq).1⟩
  · intro h e he
    obtain ⟨f, hf, hl⟩ := restrict he
    obtain ⟨x, hx⟩ := h f hf
    exact ⟨base x, by rw [hl, hx]⟩

/-- The new group is abelian precisely when the old group is trivial. -/
def twinRow (r : Slices.Row 32) := decoratedRow r false (r 6) true (r 20)

theorem twin_agrees {A : Type} [PartialOrder A] [TopologicalSpace A]
    [Topology.IsUpperSet A] [Finite A] {r : Slices.Row 32}
    (h : ∀ i, (coordinate i).holds A ↔ r i = true) (hn : r 8 = false)
    (he : r 11 = false) :
    ∀ i, (coordinate i).holds (Space A) ↔ twinRow r i = true := by
  classical
  have : Nonempty A := by
    by_contra! hem
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace A))))
  have mid := decorated (S := Set.univ) (r := r) h hn he
    decide_eq_true_iff.symm decide_eq_true_iff.symm
    decide_eq_true_iff.symm decide_eq_true_iff.symm
  have result := decorated (S := {y : First A | ¬ IsMax y}) (rig := false) (ab := r 6)
    (semi := true) (hf := r 20) mid rfl rfl
    (iff_of_false not_rigid Bool.false_ne_true)
    (abelian_iff.trans (rigidSpace_iff.symm.trans (h 6)))
    (iff_of_true (Decoration.semiregularSpace fun _ ↦ Iff.rfl) rfl)
    (hfpp_iff.trans (homeomorphismFixedPointProperty_iff.symm.trans (h 20)))
  exact result

theorem twin_mem {r : Slices.Row 32} (hr : r ∈ realisedRows) (hn : r 8 = false)
    (he : r 11 = false) : twinRow r ∈ realisedRows := by
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  exact ⟨Space A, inferInstance, inferInstance, inferInstance,
    twin_agrees h hn he⟩

/-- Preserve the invariant coordinates, shift the rigidity bit and set semiregularity. -/
def word (w : ℕ) := 1024 ||| (4294455296 &&& w ||| 128 &&& (w <<< 1))

theorem word_eq (w : ℕ) (i : Fin 32) :
    twinRow (wordRow32 w) i = wordRow32 (word w) i := by
  unfold word wordRow32
  simp only [Nat.testBit_or, Nat.testBit_and, Nat.testBit_shiftLeft]
  fin_cases i <;> first | rfl | exact (Bool.or_false _).symm

theorem twin_word {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ word w = v) :
    wordRow32 v ∈ realisedRows := by
  rw [← hc.2.2, ← funext (word_eq w)]
  exact twin_mem hw hc.1 hc.2.1

end TopologyByExample.FinitePoset.Twins
