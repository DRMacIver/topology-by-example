/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitColumns
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import all TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Operators.CoreProductTransfers
import Mathlib.Tactic.TypeStar

/-!
# Finite products preserving the homotopy data

A short leaf allows one to use a rooted product to remove cut points
with precise control of the symmetry group. Such leaves are available
in the single, twin and rigid semiregular decorations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open Set Decoration FastCap

/-- A model with a short leaf and a cut point in the connected case. -/
def Supported (r : Slices.Row 32) (s : Bool) : Prop :=
  ∃ (X : Type) (_ : PartialOrder X) (_ : TopologicalSpace X)
    (_ : Topology.IsUpperSet X) (_ : Finite X),
    (∀ i, (coordinate i).holds X ↔ r i = true) ∧
    (HasCutPoint X ↔ r 13 = true) ∧ (Stabilizers X ↔ s = true) ∧ ShortLeaf X

variable {X : Type} [PartialOrder X] {r : Slices.Row 32} {s c : Bool}

/-- Forget the chosen leaf. -/
theorem Supported.realises (hr : Supported r s) : Realises r (r 13) s := by
  obtain ⟨A, _, _, _, _, h, hc, hs, _⟩ := hr
  exact ⟨A, inferInstance, inferInstance, t0Space_of_isUpperSet, h, hc, hs⟩

/-- The principal ideal of a leaf attached to a minimal point has size two. -/
theorem leaf_of_minimum {S : Set X} {x : X} (hx : IsMin x) (hs : x ∈ S) :
    ShortLeaf (Decoration X S) := by
  let t : S := ⟨x, hs⟩
  refine ⟨top t, isMax_top t, ?_⟩
  have hi : Iic (top t : Decoration X S) = {top t, of x} := by
    ext y
    change y ≤ (top t : Decoration X S) ↔ y = top t ∨ y = of x
    cases y with
    | top u => simp only [top_le_top, top.injEq, reduceCtorEq, or_false]
    | of y =>
      simp only [of_le_top, reduceCtorEq, of.injEq, false_or]
      exact ⟨fun h ↦ le_antisymm h (hx h), fun h ↦ h.le⟩
  rw [hi]
  exact ncard_pair (fun h ↦ not_top_le_of t x h.le)

private theorem minimum [Finite X] [Nonempty X] : ∃ x : X, IsMin x := by
  obtain ⟨x, -, hx⟩ := Finite.exists_le_maximal (α := Xᵒᵈ) (p := fun _ ↦ True)
    (a := OrderDual.toDual (Classical.arbitrary X)) trivial
  exact ⟨OrderDual.ofDual x, fun _ h ↦ hx.2 trivial h⟩

/-- Two leaves over each point ensure both a short leaf and a nontrivial
stabilizer at every point. -/
theorem supportedTwins (hr : r ∈ realisedRows) (hn : r 8 = false) (he : r 11 = false) :
    Supported (Twins.twinRow r) true := by
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  have : Nontrivial A := by
    by_contra! hs
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace A))))
  obtain ⟨x, hx⟩ := minimum (X := A)
  have hs := Twins.twin_agrees h hn he
  exact ⟨Twins.Space A, inferInstance, inferInstance, inferInstance, inferInstance,
    hs, twin_cut.trans (hs 13), iff_of_true twin_stabilizers rfl,
    leaf_of_minimum (isMin_of.mpr hx) (Twins.old x)⟩

/-- A single leaf over each point supplies the required pattern without
changing stabilizers. -/
theorem supportedSingle (hr : Realises r c s) (hn : r 8 = false) (he : r 11 = false) :
    Supported (capRow r) s := by
  obtain ⟨A, _, _, _, h, _, hs⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  have : Nontrivial A := by
    by_contra! hs
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace A))))
  obtain ⟨x, hx⟩ := minimum (X := A)
  have h' := decorated (S := univ) h hn he
    (Single.rigid.trans (rigidSpace_iff.symm.trans (h 6)))
    (Single.abelian.trans (abelianHomeomorphismGroup_iff.symm.trans (h 7)))
    (iff_of_false Single.not_semi Bool.false_ne_true)
    (Single.hfpp.trans (homeomorphismFixedPointProperty_iff.symm.trans (h 20)))
  exact ⟨Single.Space A, inferInstance, inferInstance, inferInstance, inferInstance, h',
    (cut_of_minimum hx trivial).trans (h' 13), Single.stabilizers.trans hs,
    leaf_of_minimum hx trivial⟩

/-- A connected rigid model with dimension greater than one can be made
semiregular while retaining a short leaf. -/
theorem supportedRigidSemi (hr : r ∈ realisedRows) (hn : r 8 = false)
    (he : r 11 = false) (hd : r 12 = false) (hg : r 6 = true) (hc : r 13 = true) :
    Supported (decoratedRow r true true true true) false := by
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  have : Nontrivial A := by
    by_contra! hs
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace A))))
  have : PreconnectedSpace A := (h 13).mpr hc
  have hn' : ¬ NormalSpace A := fun h' ↦ Bool.false_ne_true (hn.symm.trans ((h 8).mp h'))
  have rg := rigidSpace_iff.mp ((h 6).mpr hg)
  let m : Rigidify.Marking A true [] := ⟨Equiv.refl _, fun _ _ ↦ Iff.rfl, fun _ ↦ rfl,
    fun _ ↦ iff_of_true rfl rfl, by simp, fun f hf _ x ↦ Or.inl (rg f hf x)⟩
  have hh := Rigidify.belowRow h hn he hd m (Rigidify.noIsolated hn')
  let U := {x : Rigidify.Below A | ¬ IsMax x}
  let B := Decoration (Rigidify.Below A) U
  let x := Classical.arbitrary A
  have hn₁ : Rigidify.leaf x ∈ U := Rigidify.not_maximal_leaf ⟨OrderDual.toDual x, trivial⟩
  have ht : Nontrivial (Rigidify.Below A) := Function.Injective.nontrivial Rigidify.leaf_inj
  have rb : RigidSpace B := (hh 6).mpr rfl
  have ns : ¬ Stabilizers B := by
    intro hs
    obtain ⟨_, _, hne⟩ := hs (of (Rigidify.leaf x))
    exact hne (rb.out _)
  exact ⟨B, inferInstance, inferInstance, inferInstance, inferInstance, hh,
    (cut_of_minimum (Rigidify.leaf_min x) hn₁).trans (hh 13),
    iff_of_false ns Bool.false_ne_true, leaf_of_minimum (Rigidify.leaf_min x) hn₁⟩

namespace RootedProduct

variable {Y : Type} [PartialOrder Y] [OrderBot Y]

/-- Collapse the rooted factor to its least element. -/
def projection : ComparableRetraction (X × Y) X where
  r := Prod.fst
  i x := (x, ⊥)
  mr := fun _ _ h ↦ h.1
  mi := fun _ _ h ↦ ⟨h, le_rfl⟩
  fix _ := rfl
  comparable := Or.inl fun _ ↦ ⟨le_rfl, bot_le⟩

/-- Every minimal point of the product lies above the root of the second factor. -/
theorem minima (x : X) (y : Y) :
    minimalBelow (x, y) = (fun z ↦ (z, (⊥ : Y))) '' minimalBelow x := by
  ext ⟨a, b⟩
  constructor
  · rintro ⟨hm, h⟩
    have hb : b = ⊥ := le_bot_iff.mp ((Prod.isMin_iff.mp hm).2 bot_le)
    exact ⟨a, ⟨(Prod.isMin_iff.mp hm).1, h.1⟩, Prod.ext rfl hb.symm⟩
  rintro ⟨z, ⟨hm, h⟩, he⟩
  cases he
  exact ⟨hm.prodMk isMin_bot, h, bot_le⟩

variable [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]
  [TopologicalSpace Y] [Finite Y] [Topology.IsUpperSet (X × Y)]

/-- The second coordinate adds no minimal points below a given point. -/
theorem dimension : DimAtMostOneSpace (X × Y) ↔ DimAtMostOneSpace X := by
  rw [FinitePoset.dimAtMostOneSpace_iff, FinitePoset.dimAtMostOneSpace_iff]
  have hi : Function.Injective (fun x : X ↦ (x, (⊥ : Y))) := fun _ _ h ↦ congrArg Prod.fst h
  constructor
  · intro h x
    have := h (x, ⊥)
    rwa [minima, ncard_image_of_injective _ hi] at this
  rintro h ⟨x, y⟩
  rw [minima, ncard_image_of_injective _ hi]
  exact h x

/-- Two distinct minima with a common upper bound stay distinct on the root layer. -/
theorem normal (h : NormalSpace (X × Y)) : NormalSpace X := by
  rw [FiniteT0.normalSpace_iff_unique_minimum_below] at h ⊢
  intro x a b h₁ h₂ ha hb
  exact congrArg Prod.fst (h (x, ⊥) _ _ (h₁.prodMk isMin_bot) (h₂.prodMk isMin_bot)
    ⟨ha, le_rfl⟩ ⟨hb, le_rfl⟩)

/-- The original maximal points can all be lifted using one fixed maximal point. -/
theorem extremal (h : ExtremallyDisconnected (X × Y)) : ExtremallyDisconnected X := by
  rw [FiniteT0.extremallyDisconnected_iff_unique_maximum_above] at h ⊢
  obtain ⟨m, -, hm⟩ := Finite.exists_le_maximal (p := fun _ : Y ↦ True)
    (a := ⊥) trivial
  have hmax : IsMax m := fun _ hle ↦ hm.2 trivial hle
  intro x a b h₁ h₂ ha hb
  exact congrArg Prod.fst (h (x, m) _ _ (h₁.prodMk hmax) (h₂.prodMk hmax)
    ⟨ha, le_rfl⟩ ⟨hb, le_rfl⟩)

end RootedProduct

open RootedProduct

/-- Taking a product with a nontrivial semiregular rooted order satisfying the
filter divisibility criterion removes cut points. The group and stabilizer
signs are those for the direct product of the two actions. -/
theorem Supported.prod {Y : Type} [PartialOrder Y] [OrderBot Y] [TopologicalSpace Y]
    [Topology.IsUpperSet Y] [Finite Y] [Nontrivial Y] [SemiregularSpace Y]
    (hr : Supported r s) (hn : r 8 = false) (he : r 11 = false) (hc : r 13 = true)
    (hy : FilterDivisibility Y) {g a t : Bool}
    (hg : RigidSpace Y ↔ g = true) (ha : AbelianHomeomorphismGroup Y ↔ a = true)
    (ht : Stabilizers Y ↔ t = true) :
    Realises (decoratedRow r (r 6 && g) (r 7 && a) (r 10) (r 20)) false (s || t) := by
  obtain ⟨A, _, _, _, _, h, _, hs, hx⟩ := hr
  let : Topology.IsUpperSet (A × Y) := Topology.IsUpperSet.prod
  have : T0Space A := t0Space_of_isUpperSet
  have : Nontrivial A := by
    by_contra! hs
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace A))))
  have : PreconnectedSpace A := (h 13).mpr hc
  have : PreconnectedSpace Y := FiniteT0.preconnectedSpace_iff_comparability.mpr
    fun y z ↦ .trans y ⊥ z (.symm _ _ (.rel _ _ bot_le)) (.rel _ _ bot_le)
  have hcut : ¬ HasCutPoint (A × Y) := by
    intro k
    obtain ⟨p, hp⟩ := k.exists_point
    obtain ⟨u, v, huv⟩ := exists_pair_ne A
    obtain ⟨w, z, hwz⟩ := exists_pair_ne Y
    apply hp
    simpa [Set.sdiff_eq] using
      PolishSpaces.isPreconnected_prod_diff_singleton isPreconnected_univ isPreconnected_univ
        (mem_univ u) (mem_univ v) huv (mem_univ w) (mem_univ z) hwz p
  refine ⟨A × Y, inferInstance, inferInstance, t0Space_of_isUpperSet, ?_,
    iff_of_false hcut Bool.false_ne_true, ?_⟩
  · apply projection.row h
    · exact fun k ↦ Bool.false_ne_true (hn.symm.trans ((h 8).mp (normal k)))
    · exact fun k ↦ Bool.false_ne_true (he.symm.trans ((h 11).mp (extremal k)))
    · exact dimension.trans (h 12)
    · rw [← rigidSpace_iff, Columns.rigid hx hy, hg, Bool.and_eq_true]
      exact and_congr (h 6) Iff.rfl
    · rw [← abelianHomeomorphismGroup_iff, Columns.abelian hx hy, ha, Bool.and_eq_true]
      exact and_congr (h 7) Iff.rfl
    · rw [CoreProductTransfers.semiregularSpace_prod_iff,
        and_iff_left (inferInstance : SemiregularSpace Y)]
      exact h 10
    · exact homeomorphismFixedPointProperty_iff.symm.trans ((Columns.hfpp hx hy).trans (h 20))
  rw [Columns.stabilizers hx hy, hs, ht, Bool.or_eq_true]

/-- The rigid semiregular construction gives a cut at the new minimum
whenever the input is connected, rigid and of dimension above one. -/
theorem rigidSemiWord {w v : ℕ} (hr : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 12 = false ∧
      w.testBit 6 = true ∧ w.testBit 13 = true ∧ (1024 ||| Rigidify.word w) = v) :
    Realises (wordRow32 v) true false := by
  obtain ⟨hn, he, hd, hg, h13, rfl⟩ := hc
  rw [← Rigidify.semi_eq]
  have h' := (supportedRigidSemi hr hn he hd hg h13).realises
  change Realises _ (w.testBit 13) false at h'
  rwa [h13] at h'

end TopologyByExample.FinitePoset.Extended
