/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitFrameProduct
public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitFrameLower
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# One extra minimal point under a leaf

Add the leaf above a minimal point, then the new minimal point below the
leaf. The altered principal ideal has just two minima. The new minimum
can be recognised by its unique strict upper bound. Both additions thus
preserve rigidity of a suitable model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.FrameOrder

open Set FastCap Decoration FiniteT0

variable {X Y : Type} [PartialOrder X] [PartialOrder Y]

/-- No maximal point admits a greatest strict predecessor. -/
def NoBeat (X : Type) [PartialOrder X] : Prop := ∀ x : X, IsMax x → ¬ IsDownBeatPoint x

/-- Every minimum of a product has two independent directions of increase. -/
theorem no_beat_dual [OrderBot Y] [Nontrivial Y] (hl : ShortLeaves X) :
    NoBeat (X × Y)ᵒᵈ := by
  intro p hp
  change X × Y at p
  obtain ⟨x, y⟩ := p
  obtain ⟨mx, my⟩ := Prod.isMin_iff.mp (show IsMin (x, y) from hp)
  obtain ⟨a, hxa, _, ht⟩ := hl x mx
  have ha : x ≠ a := by
    rintro rfl
    simp [mx.Iic_eq] at ht
  obtain ⟨b, hb⟩ := not_isMax_iff.mp (show ¬ IsMax y from fun h ↦
    not_isMax_bot ((show y = ⊥ from le_bot_iff.mp (my bot_le)) ▸ h))
  rintro ⟨q, hq, hg⟩
  have hx : (x, y) < (a, y) :=
    lt_of_le_not_ge ⟨hxa, le_rfl⟩ (fun h ↦ ha (le_antisymm hxa h.1))
  have hy : (x, y) < (x, b) := lt_of_le_not_ge ⟨le_rfl, hb.le⟩ (fun h ↦ hb.not_ge h.2)
  exact hq.not_ge ⟨(hg (OrderDual.toDual (x, b)) hy).1, (hg (OrderDual.toDual (a, y)) hx).2⟩

/-- Any decoration of such a rigid order is rigid. -/
theorem NoBeat.decorate {S : Set X} (hb : NoBeat X) (hg : OrderRigid X) :
    OrderRigid (Decoration X S) := by
  intro e he x
  obtain ⟨f, hf, h, _⟩ := Rigidify.restrict (Rigidify.semi_old hb) he
  cases x with
  | of x => exact (h x).trans (congrArg of (hg f hf x))
  | top t =>
    obtain ⟨u, hu, hu'⟩ := Rigidify.leaves he hf h t
    exact hu.trans (congrArg top (Subtype.ext (hu'.symm.trans (hg f hf _))))

/-- Adding maxima creates no new least strict upper bound above an old minimum
as long as the minimum was not already a maximum. -/
theorem no_beat_upper {S : Set X} (hb : NoBeat Xᵒᵈ)
    (hn : ∀ x : X, IsMax x → ¬ IsMin x) : NoBeat (Decoration X S)ᵒᵈ := by
  intro p hp
  change Decoration X S at p
  cases p with
  | top t => exact (not_top_le_of t t.val
      ((show IsMin (top t : Decoration X S) from hp) (of_le_top.mpr le_rfl))).elim
  | of x =>
    have hx := isMin_of.mp (show IsMin (of x : Decoration X S) from hp)
    rintro ⟨q, hq, hg⟩
    change Decoration X S at q
    cases q with
    | top t =>
      obtain ⟨u, hu⟩ := not_isMax_iff.mp (fun h ↦ hn x h hx)
      exact not_top_le_of t u (hg (OrderDual.toDual (of u))
        (lt_of_le_not_ge hu.le hu.not_ge))
    | of y =>
      apply hb (OrderDual.toDual x) hx
      exact ⟨OrderDual.toDual y, lt_of_le_not_ge hq.le hq.not_ge, fun z hz ↦
        hg (OrderDual.toDual (of (OrderDual.ofDual z))) (lt_of_le_not_ge hz.le hz.not_ge)⟩

/-- The order with one extra minimal point attached under a specified point. -/
abbrev Lower (a : X) := (Decoration Xᵒᵈ {OrderDual.toDual a})ᵒᵈ

namespace Lower

variable {a : X}

/-- The original inclusion. -/
def old (a x : X) : Lower a := of (OrderDual.toDual x)

/-- The additional minimum. -/
def tip (a : X) : Lower a := top ⟨OrderDual.toDual a, rfl⟩

omit [PartialOrder X] in
theorem cases {P : Lower a → Prop} (h : ∀ x : X, P (old a x)) (t : P (tip a))
    (z : Lower a) : P z := by
  change Decoration Xᵒᵈ {OrderDual.toDual a} at z
  cases z with
  | of x => exact h (OrderDual.ofDual x)
  | top u =>
    obtain ⟨u, hu⟩ := u
    obtain rfl := mem_singleton_iff.mp hu
    exact t

omit [PartialOrder X] in
theorem old_inj : Function.Injective (old a) := fun _ _ h ↦ of_injective h

theorem old_le {x y : X} : old a x ≤ old a y ↔ x ≤ y := Iff.rfl

theorem tip_le {x : X} : tip a ≤ old a x ↔ a ≤ x := Iff.rfl

theorem not_le (x : X) : ¬ old a x ≤ tip a := not_top_le_of _ _

theorem min (a : X) : IsMin (tip a) :=
  isMax_top (P := Xᵒᵈ) (S := {OrderDual.toDual a}) ⟨OrderDual.toDual a, rfl⟩

theorem max {x : X} : IsMax (old a x) ↔ IsMax x :=
  isMin_of (S := {OrderDual.toDual a}) (p := OrderDual.toDual x)

theorem minimum {x : X} (h : ¬ a ≤ x) : IsMin (old a x) ↔ IsMin x := by
  refine ⟨fun k _ l ↦ old_le.mp (k (old_le.mpr l)), ?_⟩
  intro k y
  revert y
  apply cases
  · exact fun _ l ↦ old_le.mpr (k (old_le.mp l))
  exact fun l ↦ (h (tip_le.mp l)).elim

/-- The retraction collapsing the new point onto its unique strict upper
bound when the attachment point is maximal. -/
def project (a : X) : ComparableRetraction (Lower a) X where
  r := (collapse ({OrderDual.toDual a} : Set Xᵒᵈ)).r
  i := old a
  mr := fun _ _ h ↦ (collapse ({OrderDual.toDual a} : Set Xᵒᵈ)).mr h
  mi := fun _ _ h ↦ old_le.mpr h
  fix _ := rfl
  comparable := Or.inr (cases (fun _ ↦ le_rfl) (tip_le.mpr le_rfl))

theorem rigid (hb : NoBeat Xᵒᵈ) (hg : OrderRigid X) : OrderRigid (Lower a) := by
  have h : OrderRigid Xᵒᵈ := fun e he x ↦ hg e (fun _ _ ↦ he _ _) x
  exact fun e he x ↦ hb.decorate h e (fun _ _ ↦ he _ _) x

theorem noBeat {b : X} (ha : IsMax a) (hl : b < a)
    (hb : ∀ x : X, x ≠ a → IsMax x → ¬ IsDownBeatPoint x) :
    NoBeat (Lower a) := by
  apply cases
  · intro x hx
    have hm := max.mp hx
    rintro ⟨y, hy, hg⟩
    revert y
    apply cases
    · intro z hz hzg
      by_cases he : x = a
      · subst x
        exact hz.not_ge (tip_le.mp (hzg (tip a)
          (lt_of_le_not_ge (tip_le.mpr le_rfl) (not_le _))))
      exact hb x he hm ⟨z, lt_of_le_not_ge hz.le hz.not_ge,
        fun w hw ↦ hzg (old a w) (lt_of_le_not_ge hw.le hw.not_ge)⟩
    · intro ht ht'
      have he : a = x := ha.eq_of_le (tip_le.mp ht.le)
      subst x
      exact not_le b (ht' (old a b) (lt_of_le_not_ge hl.le hl.not_ge))
  intro h
  exact (not_le a (h (tip_le.mpr le_rfl))).elim

theorem minima {x : X} (hn : ¬ a ≤ x) :
    minimalBelow (old a x) = old a '' minimalBelow x := by
  ext y
  constructor
  · revert y
    apply cases
    · exact fun z h ↦ ⟨z, ⟨(minimum (fun k ↦ hn (k.trans h.2))).mp h.1, h.2⟩, rfl⟩
    exact fun h ↦ (hn (tip_le.mp h.2)).elim
  rintro ⟨z, hz, rfl⟩
  exact ⟨(minimum (fun h ↦ hn (h.trans hz.2))).mpr hz.1, hz.2⟩

variable [TopologicalSpace X] [Topology.IsUpperSet X]
  [TopologicalSpace (Lower a)] [Topology.IsUpperSet (Lower a)]

theorem contracts : Contracts (Lower a) ↔ Contracts X := by
  apply Contracts.of_minimal (project a)
  · exact cases (fun _ ↦ le_rfl) (tip_le.mpr le_rfl)
  exact cases (fun _ h ↦ (h rfl).elim) (fun _ ↦ min a)

variable [Finite X]

theorem dimension {b : X} (ha : IsMax a) (hl : b < a) (hu : ∀ x, x < a → x = b) :
    DimAtMostOneSpace (Lower a) ↔ DimAtMostOneSpace X := by
  rw [FinitePoset.dimAtMostOneSpace_iff, FinitePoset.dimAtMostOneSpace_iff]
  have hn : ¬ IsMin a := fun h ↦ hl.not_ge (h hl.le)
  have hb (x : X) (hx : x ∈ minimalBelow a) : x = b :=
    hu x (lt_of_le_not_ge hx.2 (fun h ↦ hn ((le_antisymm hx.2 h) ▸ hx.1)))
  constructor
  · intro h x
    by_cases he : a ≤ x
    · have e := ha.eq_of_le he
      subst x
      apply le_trans (ncard_le_ncard (show minimalBelow a ⊆ {b} from
        fun z hz ↦ hb z hz))
      simp
    have h' := h (old a x)
    rwa [minima he, ncard_image_of_injective _ old_inj] at h'
  intro h
  apply cases
  · intro x
    by_cases he : a ≤ x
    · have e := ha.eq_of_le he
      subst x
      have sub : minimalBelow (old a a) ⊆ {tip a, old a b} := by
        intro z
        revert z
        apply cases
        · intro z hz
          have hm : IsMin z := fun _ l ↦ old_le.mp (hz.1 (old_le.mpr l))
          exact Or.inr (congrArg _ (hb _ ⟨hm, hz.2⟩))
        exact fun _ ↦ Or.inl rfl
      exact (ncard_le_ncard sub).trans_eq (ncard_pair (fun h ↦ not_le b h.ge))
    rw [minima he, ncard_image_of_injective _ old_inj]
    exact h x
  apply le_trans (ncard_le_ncard (show minimalBelow (tip a) ⊆ {tip a} from
    fun z hz ↦ le_antisymm hz.2 (min a hz.2)))
  simp

theorem normal {b : X} (hl : b < a) (h : NormalSpace (Lower a)) : NormalSpace X := by
  rw [normalSpace_iff_unique_minimum_below] at h ⊢
  intro x y z my mz hy hz
  have hm (u : X) (mu : IsMin u) : IsMin (old a u) :=
    (minimum (a := a) (fun h ↦ hl.not_ge (h.trans (mu (hl.le.trans h))))).mpr mu
  exact old_inj (h (old a x) _ _ (hm _ my) (hm _ mz) hy hz)

theorem extremal (h : ExtremallyDisconnected (Lower a)) : ExtremallyDisconnected X := by
  rw [extremallyDisconnected_iff_unique_maximum_above] at h ⊢
  intro x y z my mz hy hz
  exact old_inj (h (old a x) _ _ (max.mpr my) (max.mpr mz) hy hz)

omit [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X] in
theorem not_semiregular (ha : IsMax a) : ¬ SemiregularSpace (Lower a) := by
  intro h
  apply not_le a (semiregularSpace_iff_common_upper_bounds.mp h (old a a) (tip a) ?_)
  apply cases
  · exact fun _ l ↦ ⟨_, le_rfl, old_le.mpr (ha (tip_le.mp l))⟩
  exact fun _ ↦ ⟨_, le_rfl, tip_le.mpr le_rfl⟩

end Lower

end TopologyByExample.FinitePoset.Extended.FrameOrder
