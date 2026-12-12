/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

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
    [Finite X] [Finite Y] {l r : Bool} {m n : ℤ}

/-- The data retained at each attachment. -/
structure Piece (X : Type) [TopologicalSpace X] [Finite X] (tf : Bool) (χ : ℤ) : Prop where
  connected : PathConnectedSpace X
  homotopy : (values tf).Agrees X
  number : eulerNumber X = χ

private def axes (x : X) (y : Y) : Set (X × Y) := {z | z.2 = y ∨ z.1 = x}

private theorem attach (a : Piece X l m) (b : Piece Y r n) {x : X} {y : Y}
    (hx : IsMax x) (hy : IsMax y) : Piece (axes x y) (l && r) (m + n - 1) := by
  have := a.connected
  have := b.connected
  have := t0Space_of_isUpperSet (α := X)
  have := t0Space_of_isUpperSet (α := Y)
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
  exact ⟨ht, agrees h f g a.homotopy b.homotopy, by rw [euler h f g, a.number, b.number]⟩

/-- Existence of a space with the indicated invariants and a free involution. -/
@[expose] def Free (tf : Bool) (χ : ℤ) : Prop :=
  ∃ (Z : Type) (_ : PartialOrder Z) (_ : TopologicalSpace Z) (_ : Topology.IsUpperSet Z)
    (_ : Finite Z) (e : Equiv.Perm Z), Piece Z tf χ ∧ PreservesOrder e ∧
    (∀ z, e z ≠ z) ∧ ∀ z, e (e z) = z

theorem Free.attachPair (a : Free l m) (b : Piece Y r n) :
    Free (l && r) (m + 2 * (n - 1)) := by
  obtain ⟨Z, _, _, _, _, e, c, ho, hf, ht⟩ := a
  have := c.connected
  have := b.connected
  obtain ⟨x, -, hmax⟩ := Finite.exists_le_maximal (p := fun _ : Z ↦ True)
    (a := Classical.arbitrary Z) trivial
  obtain ⟨y, -, kmax⟩ := Finite.exists_le_maximal (p := fun _ : Y ↦ True)
    (a := Classical.arbitrary Y) trivial
  have hx : IsMax x := fun _ h ↦ hmax.2 trivial h
  have hy : IsMax y := fun _ h ↦ kmax.2 trivial h
  let q : axes x y := ⟨(e x, y), Or.inl rfl⟩
  have hq : IsMax q := fun _ h ↦
    (((Decoration.isMax_apply_iff_of_preservesOrder ho x).mpr hx).prodMk hy) h
  let T := axes q y
  have d : Piece T (l && r) (m + 2 * (n - 1)) := by
    have hh := attach (attach c b hx hy) b hq hy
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
  refine ⟨T, inferInstance, inferInstance, inferInstance, inferInstance,
    ⟨turn, turn, twice, twice⟩, d, ?_, ?_, twice⟩
  · intro u v
    exact ⟨fun h ↦ ⟨⟨(ho _ _).mp h.1.1, h.2⟩, h.1.2⟩,
      fun h ↦ ⟨⟨(ho _ _).mpr h.1.1, h.2⟩, h.1.2⟩⟩
  · exact fun z h ↦ hf _ (congrArg (fun t : T ↦ t.val.1.val.1) h)

assert_standard_axioms Free.attachPair

end TopologyByExample.FinitePoset.PerfectWedge
