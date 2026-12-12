/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastRigidify

/-!
# Rigid semiregular representatives

An extra leaf below every point makes each non-isolated maximum cease to be
a down beat point. We can then add leaves above the nonmaximal points. These
new leaves are precisely the maximal down beat points, so automorphisms
preserve the old space. The second step gives semiregularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.Rigidify

open Decoration Set FastCap FiniteT0

variable {X : Type} [PartialOrder X]

private abbrev Below (X : Type) := (Decoration Xᵒᵈ univ)ᵒᵈ

private def base (x : X) : Below X := of (OrderDual.toDual x)

private def leaf (x : X) : Below X := top ⟨OrderDual.toDual x, trivial⟩

omit [PartialOrder X] in
private theorem leaf_inj : Function.Injective (leaf (X := X)) := by
  intro x y h
  exact congrArg Subtype.val (top.inj h)

private theorem leaf_le {x y : X} : leaf x ≤ base y ↔ x ≤ y := Iff.rfl

private theorem base_le {x y : X} : base x ≤ base y ↔ x ≤ y := Iff.rfl

private theorem not_le (x y : X) : ¬ base x ≤ leaf y := not_top_le_of _ _

private theorem leaf_min (x : X) : IsMin (leaf x) :=
  isMax_top (P := Xᵒᵈ) (S := univ) ⟨OrderDual.toDual x, trivial⟩

private theorem base_max {x : X} : IsMax (base x) ↔ IsMax x :=
  isMin_of (S := univ) (p := OrderDual.toDual x)

omit [PartialOrder X] in
private theorem casesBelow {P : Below X → Prop} (b : ∀ x, P (base x))
    (l : ∀ x, P (leaf x)) (z : Below X) : P z := by
  change Decoration Xᵒᵈ univ at z
  cases z with
  | of x => exact b (OrderDual.ofDual x)
  | top t => exact l (OrderDual.ofDual t.val)

private def project : ComparableRetraction (Below X) X where
  r := (collapse (univ : Set Xᵒᵈ)).r
  i := base
  mr := fun _ _ h ↦ (collapse (univ : Set Xᵒᵈ)).mr h
  mi := fun _ _ h ↦ base_le.mpr h
  fix _ := rfl
  comparable := Or.inr (casesBelow (fun _ ↦ le_rfl) (fun _ ↦ leaf_le.mpr le_rfl))

private theorem rigid_dual (hr : OrderRigid X) : OrderRigid Xᵒᵈ :=
  fun e he ↦ hr e (fun x y ↦ he y x)

private theorem noBeat (hn : ∀ x : X, IsMax x → ¬ IsMin x) :
    ∀ y : Below X, IsMax y → ¬ IsDownBeatPoint y := by
  apply casesBelow
  · intro x hx
    rintro ⟨z, hz, greatest⟩
    have hl := greatest (leaf x) (lt_of_le_not_ge (leaf_le.mpr le_rfl) (not_le x x))
    have eq : z = leaf x := by
      clear greatest; revert z
      apply casesBelow
      · intro y hy hxy
        exact (hy.not_ge (base_le.mpr (leaf_le.mp hxy))).elim
      · intro y _ hxy
        exact ((leaf_min y).eq_of_ge hxy)
    apply hn x (base_max.mp hx)
    intro a ha
    by_contra h
    exact not_le a x (eq ▸ greatest (base a)
      (lt_of_le_not_ge (base_le.mpr ha) (fun h' ↦ h (base_le.mp h'))))
  · intro x h
    exact (not_le x x (h (leaf_le.mpr le_rfl))).elim

private theorem belowRow [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X]
    {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) (hd : r 12 = false)
    (hr : OrderRigid X) (hm : ∀ x : X, IsMax x → ¬ IsMin x) :
    decoratedRow r true true true true ∈ realisedRows := by
  classical
  let : TopologicalSpace (Below X) := Topology.upperSet _
  let : Topology.IsUpperSet (Below X) := ⟨rfl⟩
  have nn : ¬ NormalSpace (Below X) := by
    intro hh
    apply Bool.false_ne_true (hn.symm.trans ((h 8).mp ?_))
    apply normalSpace_iff_unique_minimum_below.mpr
    intro x a b _ _ ax bx
    exact leaf_inj (normalSpace_iff_unique_minimum_below.mp hh (base x) _ _
      (leaf_min a) (leaf_min b) (leaf_le.mpr ax) (leaf_le.mpr bx))
  have ne : ¬ ExtremallyDisconnected (Below X) := by
    intro hh
    apply Bool.false_ne_true (he.symm.trans ((h 11).mp ?_))
    apply extremallyDisconnected_iff_unique_maximum_above.mpr
    intro x a b ma mb xa xb
    have eq := extremallyDisconnected_iff_unique_maximum_above.mp hh (base x) _ _
      (base_max.mpr ma) (base_max.mpr mb) (base_le.mpr xa) (base_le.mpr xb)
    exact congrArg project.r eq
  have nd : ¬ DimAtMostOneSpace (Below X) := by
    intro hh
    apply Bool.false_ne_true (hd.symm.trans ((h 12).mp ?_))
    apply FinitePoset.dimAtMostOneSpace_iff.mpr
    intro x
    refine le_trans ?_ (FinitePoset.dimAtMostOneSpace_iff.mp hh (base x))
    exact ncard_le_ncard_of_injOn leaf
      (fun a ha ↦ ⟨leaf_min a, leaf_le.mpr ha.2⟩) leaf_inj.injOn
  have mid := (project (X := X)).row h nn ne (iff_of_false nd (by simp [hd]))
    decide_eq_true_iff.symm decide_eq_true_iff.symm decide_eq_true_iff.symm decide_eq_true_iff.symm
  let s := {x : Below X | ¬ IsMax x}
  have rig : OrderRigid (Decoration (Below X) s) :=
    semi_rigid (rigid_dual (all_rigid (rigid_dual hr))) (noBeat hm)
  have ab : OrderAutomorphismsCommute (Decoration (Below X) s) := by
    intro f g hf hg x
    rw [rig f hf, rig g hg, rig g hg, rig f hf]
  have fp : OrderAutomorphismFixedPointProperty (Decoration (Below X) s) := by
    have : Nonempty X := by
      by_contra! hem
      exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace X))))
    exact fun f hf ↦ ⟨of (base (Classical.arbitrary X)), rig f hf _⟩
  have result := decorated (S := s) (rig := true) (ab := true) (semi := true) (hf := true)
    mid rfl rfl (iff_of_true rig rfl) (iff_of_true ab rfl)
    (iff_of_true (Decoration.semiregularSpace fun _ ↦ Iff.rfl) rfl) (iff_of_true fp rfl)
  exact ⟨Decoration (Below X) s, inferInstance, inferInstance, inferInstance, result⟩

theorem rigid_semi_mem {r : Slices.Row 32} (hr : r ∈ realisedRows) (hn : r 8 = false)
    (he : r 11 = false) (hd : r 12 = false) :
    decoratedRow r true true true true ∈ realisedRows := by
  obtain ⟨A, _, _, h⟩ := exists_capped hr hn he
  have hy : OrderRigid (Cap A) := rigidSpace_iff.mp ((h 6).mpr rfl)
  have hm : ∀ x : Cap A, IsMax x → ¬ IsMin x := by
    rintro (x | t) hx
    · have mx : IsMax x := fun _ he ↦ of_le_of.mp (hx (of_le_of.mpr he))
      exact (not_top_le_of ⟨x, mx⟩ x (hx (of_le_top.mpr (le_refl x)))).elim
    · exact not_isMin_top t
  exact belowRow (r := rigidRow r) h rfl rfl hd hy hm

assert_standard_axioms rigid_semi_mem

/-- Packed version for the table generator. -/
theorem semi_word {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 12 = false ∧
      (1024 ||| word w) = v) : wordRow32 v ∈ realisedRows := by
  have eq : decoratedRow (wordRow32 w) true true true true = wordRow32 (1024 ||| word w) := by
    funext i
    unfold wordRow32 word
    simp only [Nat.testBit_or, Nat.testBit_and]
    fin_cases i <;> rfl
  rw [← hc.2.2.2, ← eq]
  exact rigid_semi_mem hw hc.1 hc.2.1 hc.2.2.1

assert_standard_axioms semi_word

end TopologyByExample.FinitePoset.Rigidify
