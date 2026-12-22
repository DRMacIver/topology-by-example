/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitModels
import all TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitColumns
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import all TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Operators.CoreProductTransfers

/-!
# Rigid products of possibly disconnected orders

Recognise one column in every connected component using a maximal point
covering a minimum. Rigidity of the second factor then forces all those
columns to induce the same permutation. This allows one to remove cut
points before prescribing the sizes of the indiscrete fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.FrameOrder

open Set FastCap Decoration RootedProduct

variable {X Y : Type} [PartialOrder X] [PartialOrder Y]

/-- Every minimal point has a leaf above it. -/
def ShortLeaves (X : Type) [PartialOrder X] : Prop :=
  ∀ x : X, IsMin x → ∃ a : X, x ≤ a ∧ IsMax a ∧ Nat.card (Iic a) = 2

/-- A decoration whose support includes all minima has enough leaves. -/
theorem short {S : Set X} (hs : ∀ x, IsMin x → x ∈ S) :
    ShortLeaves (Decoration X S) := by
  rintro (x | t) hx
  · have h := isMin_of.mp hx
    let t : S := ⟨x, hs x h⟩
    refine ⟨top t, of_le_top.mpr le_rfl, isMax_top t, ?_⟩
    have hi : Iic (top t : Decoration X S) = {top t, of x} := by
      ext y
      change y ≤ (top t : Decoration X S) ↔ y = top t ∨ y = of x
      cases y with
      | top u => simp only [top_le_top, top.injEq, reduceCtorEq, or_false]
      | of y =>
        simp only [of_le_top, reduceCtorEq, of.injEq, false_or]
        exact ⟨fun l ↦ le_antisymm l (h l), fun l ↦ l.le⟩
    rw [hi]
    exact ncard_pair (fun l ↦ not_top_le_of t x l.le)
  exact (not_top_le_of t t.val (hx (of_le_top.mpr le_rfl))).elim

/-- One rigid rooted factor works for all connected components at once. -/
theorem rigid_product [Finite X] [Finite Y] [OrderBot Y] (hl : ShortLeaves X)
    (hd : FilterDivisibility Y) (hx : OrderRigid X) (hy : OrderRigid Y) : OrderRigid (X × Y) := by
  intro e he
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
  let u := Equiv.ofBijective f ⟨hi, Finite.surjective_of_injective hi⟩
  rintro ⟨x, y⟩
  exact Prod.ext ((Columns.fst_fixed he (hm x) y).trans (hx u hf x)) (hm x y)

/-- Both coordinates can be increased separately at a minimal point. -/
theorem two_above [OrderBot Y] [Nontrivial Y] (hl : ShortLeaves X)
    (p : X × Y) (hp : IsMin p) : ∃ a b, p < a ∧ p < b ∧ a ≠ b := by
  obtain ⟨x, y⟩ := p
  obtain ⟨mx, my⟩ := Prod.isMin_iff.mp hp
  obtain ⟨a, hxa, _, ht⟩ := hl x mx
  have ha : x ≠ a := by
    rintro rfl
    simp [mx.Iic_eq] at ht
  obtain ⟨b, hb⟩ := not_isMax_iff.mp (show ¬ IsMax y from fun h ↦
    not_isMax_bot ((show y = ⊥ from le_bot_iff.mp (my bot_le)) ▸ h))
  exact ⟨(a, y), (x, b), lt_of_le_not_ge ⟨hxa, le_rfl⟩ (fun h ↦ ha (le_antisymm hxa h.1)),
    lt_of_le_not_ge ⟨le_rfl, hb.le⟩ (fun h ↦ hb.not_ge h.2),
    fun h ↦ ha (congrArg Prod.fst h.symm)⟩

variable {r : Slices.Row 32} {p s : Bool}

/-- The order is rigid and retains the prescribed homotopy and dimension data. -/
structure Form (X : Type) [TopologicalSpace X] (r : Slices.Row 32) (p s : Bool) : Prop where
  /-- The ordinary finite-space coordinates. -/
  row : ∀ i, (coordinate i).holds X ↔ decoratedRow r true true s true i = true
  /-- The extra coordinate testing contractions relative to each point. -/
  pointed : Contracts X ↔ p = true

theorem abelian (h : OrderRigid X) : OrderAutomorphismsCommute X := by
  intro f g hf hg x
  rw [h f hf, h g hg, h g hg, h f hf]

theorem fixed [Nonempty X] (h : OrderRigid X) : OrderAutomorphismFixedPointProperty X :=
  fun f hf ↦ ⟨Classical.arbitrary X, h f hf _⟩

namespace Form

variable [TopologicalSpace X]

omit [PartialOrder X] in
theorem not_normal (h : Form X r p s) : ¬ NormalSpace X :=
  fun k ↦ Bool.false_ne_true ((h.row 8).mp k)

omit [PartialOrder X] in
theorem not_extremal (h : Form X r p s) : ¬ ExtremallyDisconnected X :=
  fun k ↦ Bool.false_ne_true ((h.row 11).mp k)

omit [PartialOrder X] in
theorem nontrivial [Finite X] (h : Form X r p s) : Nontrivial X := by
  by_contra! hs
  exact h.not_normal inferInstance

variable [Topology.IsUpperSet X]

theorem rigid (h : Form X r p s) : OrderRigid X :=
  rigidSpace_iff.mp ((h.row 6).mpr rfl)

variable [Finite X] [Finite Y] [TopologicalSpace Y] [Topology.IsUpperSet Y]

/-- Attach one leaf over every point of a rigid model. -/
theorem single (h : ∀ i, (coordinate i).holds X ↔ r i = true) (hp : Contracts X ↔ p = true)
    (hn : r 8 = false) (he : r 11 = false) (hg : r 6 = true) :
    Form (Single.Space X) r p false := by
  have : Nontrivial X := by
    by_contra! hs
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace X))))
  have hr := rigidSpace_iff.mp ((h 6).mpr hg)
  exact ⟨decorated (S := univ) h hn he
    (Single.rigid.trans (iff_of_true hr rfl)) (Single.abelian.trans (iff_of_true (abelian hr) rfl))
    (iff_of_false Single.not_semi Bool.false_ne_true)
    (Single.hfpp.trans (iff_of_true (fixed hr) rfl)), (Contracts.decoration _).trans hp⟩

/-- Sufficient conditions for a comparable retraction to preserve the required data. -/
theorem extend {t : Bool} (h : Form X r p s) (d : ComparableRetraction Y X)
    (hn : ¬ NormalSpace Y) (he : ¬ ExtremallyDisconnected Y)
    (hd : DimAtMostOneSpace Y ↔ DimAtMostOneSpace X) (hg : OrderRigid Y)
    (hs : SemiregularSpace Y ↔ t = true) (hp : Contracts Y ↔ Contracts X) :
    Form Y r p t := by
  have : Nontrivial Y := by
    by_contra! hs
    exact hn inferInstance
  have h' := d.row h.row hn he (hd.trans (h.row 12)) (iff_of_true hg rfl)
    (iff_of_true (abelian hg) rfl) hs (iff_of_true (fixed hg) rfl)
  rw [decorate_twice] at h'
  exact ⟨h', hp.trans h.pointed⟩

variable [OrderBot Y] [Nontrivial Y] [Topology.IsUpperSet (X × Y)]

/-- A rigid rooted product preserving semiregularity. -/
theorem product [SemiregularSpace Y] (h : Form X r p s) (hl : ShortLeaves X)
    (hd : FilterDivisibility Y) (hy : RigidSpace Y) : Form (X × Y) r p s := by
  have : Nontrivial X := h.nontrivial
  apply h.extend projection (fun k ↦ h.not_normal (normal k))
    (fun k ↦ h.not_extremal (extremal k)) dimension
    (rigid_product hl hd h.rigid (rigidSpace_iff.mp hy)) _ Contracts.product
  rw [CoreProductTransfers.semiregularSpace_prod_iff,
    and_iff_left (inferInstance : SemiregularSpace Y)]
  exact h.row 10

omit [Finite Y] in
/-- A product with a nontrivial rooted order has no cut points. -/
theorem no_cut (h : Form X r p s) : ¬ HasCutPoint (X × Y) := by
  intro hc
  have : Nontrivial X := h.nontrivial
  have : PreconnectedSpace X :=
    projection.connected.mp hc.toPreconnectedSpace
  have : PreconnectedSpace Y := FiniteT0.preconnectedSpace_iff_comparability.mpr
    fun y z ↦ .trans y ⊥ z (.symm _ _ (.rel _ _ bot_le)) (.rel _ _ bot_le)
  obtain ⟨q, hq⟩ := hc.exists_point
  obtain ⟨x, x', hhx⟩ := exists_pair_ne X
  obtain ⟨y, y', hhy⟩ := exists_pair_ne Y
  apply hq
  simpa [Set.sdiff_eq] using
    PolishSpaces.isPreconnected_prod_diff_singleton isPreconnected_univ isPreconnected_univ
      (mem_univ x) (mem_univ x') hhx (mem_univ y) (mem_univ y') hhy q

end Form

end TopologyByExample.FinitePoset.Extended.FrameOrder
