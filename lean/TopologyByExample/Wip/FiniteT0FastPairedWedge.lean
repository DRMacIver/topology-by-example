/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0Concrete
public import TopologyByExample.Wip.FiniteT0FastPerfectWedge
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertProduct
public import TopologyByExample.Slices.FiniteT0.ConstructionsSemiregular

/-!
# Attaching summands in pairs

Choose a maximal point and its image under a free involution. Attach one
copy of a second space at each of these two points and exchange the copies.
The resulting involution is still free. This changes the Euler characteristic
by twice the reduced Euler characteristic of the attached space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PerfectWedge

open Wedge FiniteT0 Set

variable {X Y : Type} [PartialOrder X] [PartialOrder Y] [TopologicalSpace X]
    [TopologicalSpace Y] [Topology.IsUpperSet X] [Topology.IsUpperSet Y]
    [Finite X] [Finite Y] {l r perfect : Bool} {m n : ℤ}

/-- The data retained at each attachment. -/
structure Piece (X : Type) [TopologicalSpace X] [Finite X]
    (tf : Bool) (χ : ℤ) (perfect : Bool := true) : Prop where
  connected : PathConnectedSpace X
  homotopy : (values tf perfect).Agrees X
  number : eulerNumber X = χ
  wide : ¬ DimAtMostOneSpace X

/-- Two axes meeting at the chosen points. -/
@[expose] def axes (x : X) (y : Y) : Set (X × Y) := {z | z.2 = y ∨ z.1 = x}

theorem axes_data [PathConnectedSpace X] [PathConnectedSpace Y] {x : X} {y : Y}
    (hx : IsMax x) (hy : IsMax y) (hd : ¬ DimAtMostOneSpace X) :
    PathConnectedSpace (axes x y) ∧ ¬ DimAtMostOneSpace (axes x y) ∧
      ∃ (A B : Set (axes x y)) (p : axes x y), IsOpenWedge A B p ∧
        Nonempty (A ≃ₜ X) ∧ Nonempty (B ≃ₜ Y) := by
  let A : Set (axes x y) := {z | z.val.2 = y}
  let B : Set (axes x y) := {z | z.val.1 = x}
  let p : axes x y := ⟨(x, y), Or.inl rfl⟩
  have h : IsOpenWedge A B p := by
    apply isOpenWedge_of_isUpperSet
    · intro z w hzw hz
      exact le_antisymm (hy (le_trans (le_of_eq (Eq.symm hz)) hzw.2))
        (le_trans (le_of_eq (Eq.symm hz)) hzw.2)
    · intro z w hzw hz
      exact le_antisymm (hx (le_trans (le_of_eq (Eq.symm hz)) hzw.1))
        (le_trans (le_of_eq (Eq.symm hz)) hzw.1)
    · exact eq_univ_of_forall fun z ↦ z.property
    · exact Set.ext fun z ↦ ⟨fun hz ↦ Subtype.ext (Prod.ext hz.2 hz.1),
        fun hz ↦ (show z = p from hz).symm ▸ (show p ∈ A ∩ B from ⟨rfl, rfl⟩)⟩
  let f : A ≃ₜ X := {
    toFun z := z.val.val.1
    invFun u := ⟨⟨(u, y), Or.inl rfl⟩, rfl⟩
    left_inv z := Subtype.ext (Subtype.ext (Prod.ext rfl (Eq.symm z.property)))
    right_inv _ := rfl
    continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).fst
    continuous_invFun := ((continuous_id.prodMk continuous_const).subtype_mk _).subtype_mk _ }
  let g : B ≃ₜ Y := {
    toFun z := z.val.val.2
    invFun v := ⟨⟨(x, v), Or.inr rfl⟩, rfl⟩
    left_inv z := Subtype.ext (Subtype.ext (Prod.ext (Eq.symm z.property) rfl))
    right_inv _ := rfl
    continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).snd
    continuous_invFun := ((continuous_const.prodMk continuous_id).subtype_mk _).subtype_mk _ }
  have ha : IsPathConnected A := isPathConnected_iff_pathConnectedSpace.mpr
    (f.symm.surjective.pathConnectedSpace f.symm.continuous)
  have hb : IsPathConnected B := isPathConnected_iff_pathConnectedSpace.mpr
    (g.symm.surjective.pathConnectedSpace g.symm.continuous)
  have ht : PathConnectedSpace (axes x y) :=
    pathConnectedSpace_iff_univ.mpr (h.union_eq ▸ ha.union hb ⟨p, h.mem_inter⟩)
  refine ⟨ht, ?_, A, B, p, h, ⟨f⟩, ⟨g⟩⟩
  intro hdim
  apply hd
  apply FinitePoset.dimAtMostOneSpace_iff.mpr
  intro z
  by_cases mz : IsMin z
  · have hs : (minimalBelow z).Subsingleton := fun u hu v hv ↦
      (le_antisymm hu.2 (mz hu.2)).trans (le_antisymm (mz hv.2) hv.2)
    exact (ncard_le_one_iff_subsingleton.mpr hs).trans (by decide)
  let embed (u : X) : axes x y := ⟨(u, y), Or.inl rfl⟩
  refine le_trans ?_ (FinitePoset.dimAtMostOneSpace_iff.mp hdim (embed z))
  refine ncard_le_ncard_of_injOn embed (fun u hu ↦ ⟨?_, hu.2, le_rfl⟩)
    (fun u _ v _ e ↦ congrArg (fun t : axes x y ↦ t.val.1) e)
  intro v hv
  rcases v.property with k | k
  · exact ⟨hu.1 hv.1, le_of_eq (Eq.symm k)⟩
  · have hxu : x ≤ u := (le_of_eq (Eq.symm k)).trans hv.1
    exact (mz ((le_antisymm hu.2 ((hx (hxu.trans hu.2)).trans hxu)) ▸ hu.1)).elim

end TopologyByExample.FinitePoset.PerfectWedge

namespace TopologyByExample.FinitePoset.FixedWedge

open PerfectWedge

/-- The first maximal point in the given enumeration. -/
@[expose] def firstMax (p : Model) [Nonempty p.carrier] : {x : p.carrier // IsMax x} :=
  letI := p.maxDec
  let xs := p.points.filter fun x ↦ decide (IsMax x)
  let ys := xs.attachWith IsMax (fun _ h ↦ of_decide_eq_true (List.mem_filter.mp h).2)
  ys.head (by
    obtain ⟨x⟩ := ‹Nonempty p.carrier›
    obtain ⟨y, _, hy⟩ := Finite.exists_le_maximal (p := fun _ ↦ True) (a := x) trivial
    have hm : IsMax y := fun _ h ↦ hy.2 trivial h
    exact List.ne_nil_of_mem (show (⟨y, hm⟩ : {x // IsMax x}) ∈ ys from
      (List.mem_attachWith _ _).mpr (List.mem_filter.mpr ⟨p.complete _, decide_eq_true hm⟩)))

/-- Enumerate both axes, skipping the common point on the second axis. -/
@[expose] def joined (a b : Model) (x : a.carrier) (y : b.carrier) : Model :=
  letI : DecidableEq b.carrier := fun u v ↦
    decidable_of_iff (b.label u = b.label v) b.label.injective.eq_iff
  let l : a.carrier → axes x y := fun z ↦ ⟨(z, y), Or.inl rfl⟩
  let r : b.carrier → axes x y := fun z ↦ ⟨(x, z), Or.inr rfl⟩
  let part : axes x y ↪ a.carrier ⊕ b.carrier :=
    ⟨fun z ↦ if z.val.2 = y then Sum.inl z.val.1 else Sum.inr z.val.2, by
      apply Function.LeftInverse.injective (g := Sum.elim l r)
      rintro ⟨⟨u, v⟩, h⟩
      change v = y ∨ u = x at h
      by_cases hv : v = y
      · subst v
        simp [l]
      · obtain rfl := h.resolve_left hv
        simp [hv, r]⟩
  { carrier := axes x y
    width := a.width + b.width
    label := part.trans ((a.label.sumMap b.label).trans finSumFinEquiv.toEmbedding)
    points := a.points.map l ++ (b.points.filter fun z ↦ decide (z ≠ y)).map r
    nodup := by
      have hl : Function.Injective l := fun _ _ h ↦ congrArg (fun z ↦ z.val.1) h
      have hr : Function.Injective r := fun _ _ h ↦ congrArg (fun z ↦ z.val.2) h
      refine List.nodup_append.mpr ⟨a.nodup.map hl, (b.nodup.filter _).map hr, ?_⟩
      intro z hz w hz' hzw
      subst w
      obtain ⟨u, _, rfl⟩ := List.mem_map.mp hz
      obtain ⟨v, hv, eq⟩ := List.mem_map.mp hz'
      exact (of_decide_eq_true (List.mem_filter.mp hv).2) (congrArg (fun z ↦ z.val.2) eq)
    complete := by
      rintro ⟨⟨u, v⟩, h⟩
      change v = y ∨ u = x at h
      by_cases hv : v = y
      · subst v
        exact List.mem_append_left _ (List.mem_map_of_mem (f := l) (a.complete u))
      · obtain rfl := h.resolve_left hv
        exact List.mem_append_right _ (List.mem_map_of_mem (f := r)
          (List.mem_filter.mpr ⟨b.complete v, decide_eq_true hv⟩))
    compareLE := fun z w ↦
      decidable_of_iff (z.val.1 ≤ w.val.1 ∧ z.val.2 ≤ w.val.2) Iff.rfl }

end TopologyByExample.FinitePoset.FixedWedge

namespace TopologyByExample.FinitePoset.PerfectWedge

open FiniteT0

/-- Data needed on the attached copies. They may be rationally acyclic. -/
structure Side (r : Bool) (n : ℤ) (perfect : Bool) where
  /-- The enumerated summand. -/
  model : Model
  /-- The point where each copy is attached. -/
  anchor : {x : model.carrier // IsMax x}
  /-- The summand is connected. -/
  connected : PathConnectedSpace model.carrier
  /-- The summand is aspherical. -/
  aspherical : AsphericalSpace model.carrier
  /-- First homology of the summand. -/
  first : TrivialFirstHomologySpace model.carrier ↔ perfect = true
  /-- Torsion in integral homology of the summand. -/
  torsion : TorsionFreeHomologySpace model.carrier ↔ r = true
  /-- Euler characteristic of the summand. -/
  number : eulerNumber model.carrier = n

/-- An enumerated space with the indicated invariants and a free involution. -/
structure Free (tf : Bool) (χ : ℤ) (perfect : Bool := true) where
  /-- The underlying order. -/
  model : Model
  /-- One of the two exchanged attachment points. -/
  anchor : {x : model.carrier // IsMax x}
  /-- The symmetry. -/
  turn : Equiv.Perm model.carrier
  /-- The properties of the underlying order. -/
  piece : Piece model.carrier tf χ perfect
  /-- The symmetry acts by order automorphisms. -/
  order : PreservesOrder turn
  /-- The symmetry acts freely. -/
  moves : ∀ z, turn z ≠ z
  /-- Applying the symmetry twice fixes every point. -/
  twice : ∀ z, turn (turn z) = z

variable {l r perfect : Bool} {m n : ℤ}

theorem attachSide {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
    [Finite X] (a : Piece X l m perfect) (b : Side r n perfect) {x : X}
    (hx : IsMax x) : Piece (axes x b.anchor.val) (l && r) (m + n - 1) perfect := by
  have := a.connected
  have := b.connected
  have := t0Space_of_isUpperSet (α := X)
  obtain ⟨ht, hd, A, B, p, h, ⟨f⟩, ⟨g⟩⟩ := axes_data hx b.anchor.property a.wide
  refine ⟨ht, ?_, by rw [euler h f g, a.number, b.number], hd⟩
  simpa using agreesRight h f g a.homotopy b.aspherical b.first b.torsion

/-- Attach two copies at exchanged maximal points and exchange the copies. -/
@[expose] def Free.attachPair (a : Free l m perfect) (b : Side r n perfect) :
    Free (l && r) (m + 2 * (n - 1)) perfect := by
  let e := a.turn
  have c := a.piece
  have ho : PreservesOrder e := a.order
  have hf : ∀ z, e z ≠ z := a.moves
  have ht : ∀ z, e (e z) = z := a.twice
  let x := a.anchor.val
  let y := b.anchor.val
  have hx : IsMax x := a.anchor.property
  have hy : IsMax y := b.anchor.property
  let q : axes x y := ⟨(e x, y), Or.inl rfl⟩
  have hq : IsMax q := fun _ h ↦
    (((Decoration.isMax_apply_iff_of_preservesOrder ho x).mpr hx).prodMk hy) h
  let T := axes q y
  have d : Piece T (l && r) (m + 2 * (n - 1)) perfect := by
    have hh := attachSide (attachSide c b hx) b hq
    rw [show (l && r && r) = (l && r) by cases l <;> cases r <;> rfl,
      show m + n - 1 + n - 1 = m + 2 * (n - 1) by ring] at hh
    exact hh
  have left (z : T) : (e z.val.1.val.1, z.val.2) ∈ axes x y := by
    rcases z.property with h | h
    · exact Or.inl h
    · change z.val.1 = q at h
      rw [h]
      exact Or.inr (ht x)
  let turn (z : T) : T := ⟨(⟨_, left z⟩, z.val.1.val.2), by
    rcases z.val.1.property with h | h
    · exact Or.inl h
    · have hz : z.val.2 = y := by
        rcases z.property with k | k
        · exact k
        · exact (hf x ((congrArg (fun t : axes x y ↦ t.val.1) k).symm.trans h)).elim
      exact Or.inr (Subtype.ext (Prod.ext (congrArg e h) hz))⟩
  have twice (z : T) : turn (turn z) = z :=
    Subtype.ext (Prod.ext (Subtype.ext (Prod.ext (ht _) rfl)) rfl)
  let z : T := ⟨(q, y), Or.inl rfl⟩
  have hz : IsMax z := fun _ h ↦ ⟨hq h.1, hy h.2⟩
  let p := FixedWedge.joined a.model b.model x y
  let u := FixedWedge.joined p b.model q y
  refine ⟨u, ⟨z, hz⟩, ⟨turn, turn, twice, twice⟩, d, ?_, ?_, twice⟩
  · intro u v
    exact ⟨fun h ↦ ⟨⟨(ho _ _).mp h.1.1, h.2⟩, h.1.2⟩,
      fun h ↦ ⟨⟨(ho _ _).mpr h.1.1, h.2⟩, h.1.2⟩⟩
  · exact fun z h ↦ hf _ (congrArg (fun t : T ↦ t.val.1.val.1) h)

assert_standard_axioms Free.attachPair

end TopologyByExample.FinitePoset.PerfectWedge
