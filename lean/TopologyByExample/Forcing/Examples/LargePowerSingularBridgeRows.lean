/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularPredicate
public import TopologyByExample.Cardinals.LargePowerSingularFamily
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Coding branches of height ω₁ by binary relations

The branch labels are indexed by the elements of the initial ordinal of
ℵ_ω. Membership in a relation records the binary value at each level.
Distinct rows correspond to distinct branches. We identify the levels
in order, so a first splitting coordinate is the same in both descriptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Function
open TopologyByExample.Cardinals.SingularTests (I Branch)

namespace TopologyByExample.Forcing.Singular.Bridge

/-- The ordinal indexing the branches. -/
abbrev A := alephOmegaIn (Set.univ : Set ZFSet.{0})

/-- The ordinal indexing the levels. -/
abbrev H := aleph1In (Set.univ : Set ZFSet.{0})

/-- Identify the levels with the members of ω₁, in order. -/
def level : I ≃o H :=
  toZFSetOrderIsoOfEq (o := (aleph 1).ord) (by rw [H, ord_aleph, aleph1In_univ])

theorem level_mem {i j : I} : (level i).val ∈ (level j).val ↔ i < j := by
  rw [level, coe_toZFSetOrderIsoOfEq, coe_toZFSetOrderIsoOfEq, toZFSetOrderIso_mem_iff]

theorem exists_level {x : ZFSet.{0}} (hx : x ∈ H) : ∃ i : I, (level i).val = x := by
  obtain ⟨i, hi⟩ := level.surjective ⟨x, hx⟩
  exact ⟨i, congrArg Subtype.val hi⟩

theorem level_injective : Injective fun i ↦ (level i).val :=
  Subtype.val_injective.comp level.injective

theorem level_above (i : I) : ∃ j : I, i < j := by
  by_contra! h
  have hs : (Set.Iic i : Set I) = Set.univ := Set.eq_univ_of_forall h
  have hl := Cardinal.mk_Iic_lt i (by rw [mk_ord_toType, Ordinal.type_toType])
    ((aleph0_le_aleph _).trans_eq (mk_ord_toType _).symm)
  rw [hs, mk_univ] at hl
  exact lt_irrefl _ hl

theorem mk_le_card {X : Type} {Y : ZFSet.{0}} {g : X → Y} (h : Injective g) :
    #X ≤ Y.card := by
  have h' := lift_mk_le'.mpr ⟨⟨g, h⟩⟩
  simpa only [ZFSet.cardinalMk_coe_sort, lift_lift, lift_le] using h'

theorem card_le_mk {X : Type} {Y : ZFSet.{0}} {g : Y → X} (h : Injective g) :
    Y.card ≤ #X := by
  have h' := lift_mk_le'.mpr ⟨⟨g, h⟩⟩
  simpa only [ZFSet.cardinalMk_coe_sort, lift_lift, lift_le] using h'

theorem card_range_le {X : Type} (g : X → ZFSet.{0}) : (ZFSet.range g).card ≤ #X := by
  simpa only [lift_id] using ZFSet.lift_card_range_le (f := g)

theorem mk_le_card_range {X : Type} {g : X → ZFSet.{0}} (hg : Injective g) :
    #X ≤ (ZFSet.range g).card :=
  mk_le_card (g := fun x ↦ ⟨g x, ZFSet.mem_range.mpr ⟨x, rfl⟩⟩)
    fun _ _ h ↦ hg (congrArg Subtype.val h)

theorem enum {X : Type} (hX : #X = aleph Ordinal.omega0) : Nonempty (X ≃ A) := by
  apply lift_mk_eq'.mp
  rw [ZFSet.cardinalMk_coe_sort, card_alephOmegaIn_univ, hX, lift_lift]

/-- A relation stores the bits of a set of branches in its rows. -/
structure Rows (B : Set Branch) (R : ZFSet.{0}) where
  /-- Identify each branch with its index. -/
  index : B ≃ A
  /-- The meaning of each pair in the relation. -/
  bit : ∀ b : B, ∀ i : I, ZFSet.pair (index b).val (level i).val ∈ R ↔ b.val i = true

variable {B : Set Branch} {R : ZFSet.{0}}

theorem Rows.same_bit (r : Rows B R) (a b : B) (i : I) :
    (ZFSet.pair (r.index a).val (level i).val ∈ R ↔
      ZFSet.pair (r.index b).val (level i).val ∈ R) ↔ a.val i = b.val i := by
  rw [r.bit, r.bit, ← Bool.eq_iff_iff]

theorem Rows.separated (r : Rows B R) : Separated A H R := by
  intro a ha b hb he
  obtain ⟨x, hx⟩ := r.index.surjective ⟨a, ha⟩
  obtain ⟨y, hy⟩ := r.index.surjective ⟨b, hb⟩
  have h : x = y := by
    refine Subtype.ext (funext fun i ↦ (r.same_bit x y i).mp ?_)
    rw [hx, hy]
    exact he _ (level i).property
  exact congrArg Subtype.val (hx.symm.trans ((congrArg r.index h).trans hy))

theorem of_separated (h : Separated A H R) :
    ∃ B : Set Branch, #B = aleph Ordinal.omega0 ∧ Nonempty (Rows B R) := by
  classical
  let X := (aleph.{0} Ordinal.omega0).ord.ToType
  obtain ⟨e⟩ := enum (mk_ord_toType (aleph.{0} Ordinal.omega0))
  let bits (x : X) (i : I) := decide (ZFSet.pair (e x).val (level i).val ∈ R)
  have hi : Injective bits := by
    intro x y he
    apply e.injective
    refine Subtype.ext (h _ (e x).property _ (e y).property ?_)
    intro z hz
    obtain ⟨i, rfl⟩ := exists_level hz
    simpa [bits] using (Bool.eq_iff_iff.mp (congrFun he i))
  let d := Equiv.ofInjective bits hi
  refine ⟨Set.range bits, (mk_range_eq _ hi).trans (mk_ord_toType _),
    ⟨⟨d.symm.trans e, fun b i ↦ ?_⟩⟩⟩
  obtain ⟨x, rfl⟩ := d.surjective b
  rw [Equiv.trans_apply, Equiv.symm_apply_apply]
  exact (decide_eq_true_iff).symm

theorem to_rows (hB : #B = aleph Ordinal.omega0) : ∃ R, Nonempty (Rows B R) := by
  obtain ⟨e⟩ := enum hB
  let D := {p : B × I // p.1.val p.2 = true}
  let g (p : D) := ZFSet.pair (e p.val.1).val (level p.val.2).val
  refine ⟨ZFSet.range g, ⟨⟨e, fun b i ↦ ⟨fun h ↦ ?_,
    fun h ↦ ZFSet.mem_range.mpr ⟨⟨(b, i), h⟩, rfl⟩⟩⟩⟩⟩
  obtain ⟨p, hp⟩ := ZFSet.mem_range.mp h
  obtain ⟨hb, hi⟩ := ZFSet.pair_inj.mp hp
  rw [← e.injective (Subtype.ext hb), ← level_injective hi]
  exact p.property

assert_standard_axioms of_separated
assert_standard_axioms to_rows

end TopologyByExample.Forcing.Singular.Bridge
