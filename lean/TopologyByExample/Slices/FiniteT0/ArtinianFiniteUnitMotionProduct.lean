/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMotionTests
import all TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitColumns
import all TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Operators.CoreProductTransfers

/-!
# Removing cuts while preserving the marked action

After taking a product with a rigid rooted order, the motion operates on
the first coordinate alone. The marked points occupy whole columns.
A short leaf in each connected component ensures that every symmetry
of the product comes from a symmetry of the first factor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Moving

open Set FastCap FrameOrder RootedProduct

variable {X Y : Type} [PartialOrder X] [PartialOrder Y] [Finite X] [Finite Y] [OrderBot Y]
  {P : X → Prop} {L A B H D : Prop} {r : Slices.Row 32} {p s : Bool}

/-- With a rigid second factor every component induces the same second projection. -/
theorem split (hl : ShortLeaves X) (hd : FilterDivisibility Y)
    (hy : OrderRigid Y) {e : Equiv.Perm (X × Y)} (he : PreservesOrder e) :
    ∃ f : Equiv.Perm X, PreservesOrder f ∧ ∀ x y, e (x, y) = (f x, y) := by
  have hm (x : X) : Columns.Matches e (Equiv.refl Y) x := by
    obtain ⟨m, hmx, hmin⟩ := Finite.exists_le_maximal (α := Xᵒᵈ) (p := fun _ ↦ True)
      (a := OrderDual.toDual x) trivial
    obtain ⟨a, ha, hmax, ht⟩ := hl (OrderDual.ofDual m) (fun _ l ↦ hmin.2 trivial l)
    obtain ⟨g, hg, h⟩ := Columns.first_column he hd hmax ht
    have hg' : g = Equiv.refl _ := Equiv.ext (hy g hg)
    rw [hg'] at h hg
    exact (Columns.propagate he hg (.trans _ (OrderDual.ofDual m) _
      (.symm _ _ (.rel _ _ ha)) (.rel _ _ hmx))).mp h
  let f (x : X) := (e (x, ⊥)).1
  have hf (x z : X) : f x ≤ f z ↔ x ≤ z :=
    ⟨fun h ↦ ((he (x, ⊥) (z, ⊥)).mp ⟨h, (hm x ⊥).le.trans (hm z ⊥).ge⟩).1,
      fun h ↦ ((he (x, ⊥) (z, ⊥)).mpr ⟨h, le_rfl⟩).1⟩
  have hi : Function.Injective f := fun x z h ↦ le_antisymm
    ((hf _ _).mp h.le) ((hf _ _).mp h.ge)
  exact ⟨Equiv.ofBijective f ⟨hi, Finite.surjective_of_injective hi⟩, hf,
    fun x y ↦ Prod.ext (Columns.fst_fixed he (hm x) y) (hm x y)⟩

/-- Use the original permutation in every layer of the product. -/
def Action.product (a : Action P L) (hl : L → ShortLeaves X) (hd : FilterDivisibility Y)
    (hy : OrderRigid Y) : Action (fun z : X × Y ↦ P z.1) L where
  e := Equiv.prodCongr a.e (Equiv.refl Y)
  order _ _ := and_congr (a.order _ _) Iff.rfl
  twice x := Prod.ext (a.twice _) rfl
  keep x := a.keep x.1
  move x h k := a.move x.1 h (congrArg Prod.fst k)
  support l x h := Prod.ext (a.support l x.1 h) rfl
  orbit l e he z := by
    obtain ⟨f, hf, he⟩ := split (hl l) hd hy he
    obtain ⟨x, y⟩ := z
    rw [he]
    exact (a.orbit l f hf x).imp (fun k ↦ Prod.ext k rfl) (fun k ↦ Prod.ext k rfl)

variable [TopologicalSpace X] [Topology.IsUpperSet X]

/-- Reset the cut-point sign to false. -/
theorem Body.product (f : Body X r p s) (a : Action P L)
    (h : Marks P A B H D) (hl : L → ShortLeaves X) : Model r p s A B H D False L := by
  obtain ⟨Z, _, _, _, _, _, _, _, hd, hu, _, _⟩ := Marker.trivial
  let : Topology.IsUpperSet (X × Z) := Topology.IsUpperSet.prod
  have : Nontrivial X := by
    by_contra! hs
    exact f.not_normal inferInstance
  obtain ⟨m, _, hm⟩ := Finite.exists_le_maximal (p := fun _ : Z ↦ True)
    (a := ⊥) trivial
  have hmax : IsMax m := fun _ l ↦ hm.2 trivial l
  have hs : SemiregularSpace (X × Z) ↔ s = true := by
    rw [CoreProductTransfers.semiregularSpace_prod_iff,
      and_iff_left (inferInstance : SemiregularSpace Z)]
    exact f.semi
  have f' := f.extend projection RootedProduct.dimension.mpr hs Contracts.product
  let a' := a.product hl hd (rigidSpace_iff.mp (hu.mpr rfl))
  refine f'.model a' (h.product hmax) (iff_false_intro ?_)
  rintro ⟨hc, q, hq, -⟩
  have : PreconnectedSpace X := projection.connected.mp hc
  have : PreconnectedSpace Z := FiniteT0.preconnectedSpace_iff_comparability.mpr
    fun y z ↦ .trans y ⊥ z (.symm _ _ (.rel _ _ bot_le)) (.rel _ _ bot_le)
  obtain ⟨x, x', hhx⟩ := exists_pair_ne X
  obtain ⟨y, y', hhy⟩ := exists_pair_ne Z
  apply hq
  simpa [Set.sdiff_eq] using
    PolishSpaces.isPreconnected_prod_diff_singleton isPreconnected_univ isPreconnected_univ
      (mem_univ x) (mem_univ x') hhx (mem_univ y) (mem_univ y') hhy q

end TopologyByExample.FinitePoset.Extended.Moving
