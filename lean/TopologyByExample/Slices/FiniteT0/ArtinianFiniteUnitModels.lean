/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitRigidSeed
public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPairs
import all TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMarkers
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import all TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Operators.CoreProductTransfers
import Mathlib.Tactic.FinCases

/-!
# Independent choices in the finite contractible case

Begin with a rigid model and change its action using products with
rooted orders. After a product, attach leaves either to all points
or to all nonmaximal points to choose the semiregularity sign. A final
product with a rigid rooted order removes cut points when desired.
Throughout, the dimension bound and the existence of contractions
relative to each basepoint are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open Set FastCap Decoration RootedProduct

/-- The rooted order to be used as a second factor. -/
def Marker (g a s : Bool) : Prop :=
  ∃ (Y : Type) (_ : PartialOrder Y) (_ : OrderBot Y) (_ : TopologicalSpace Y)
    (_ : Topology.IsUpperSet Y) (_ : Finite Y) (_ : Nontrivial Y) (_ : SemiregularSpace Y),
    FilterDivisibility Y ∧ (RigidSpace Y ↔ g = true) ∧
    (AbelianHomeomorphismGroup Y ↔ a = true) ∧ (Stabilizers Y ↔ s = true)

namespace Marker

open Markers

private theorem of_code {g a s : Bool} (c : Code)
    (hc : (∃ x y : c.Space, x ≠ y ∧ ∀ z : c.Space, x ≤ z) ∧ c.checkSemiregular = true ∧
      ∀ x : c.Space, (sizes x).1 = 2 → ¬ (sizes x).2 ∣ c.n)
    (hg : RigidSpace c.Space ↔ g = true) (ha : AbelianHomeomorphismGroup c.Space ↔ a = true)
    (hs : Stabilizers c.Space ↔ s = true) : Marker g a s := by
  obtain ⟨⟨x, y, hxy, hx⟩, ht, hf⟩ := hc
  let : OrderBot c.Space := { bot := x, bot_le := hx }
  exact ⟨c.Space, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    ⟨x, y, hxy⟩, Code.checkSemiregular_eq_true_iff.mp ht, criterion hf, hg, ha, hs⟩

/-- A rigid marker leaves all three action signs unchanged. -/
theorem trivial : Marker true true false := by
  have ha : AbelianHomeomorphismGroup fixed.Space := by
    constructor
    intro u v
    rw [rigid_fixed.out u, rigid_fixed.out v]
  have hn : ¬ Stabilizers fixed.Space := by
    intro h
    obtain ⟨_, _, hu⟩ := h ⟨0, by decide⟩
    exact hu (rigid_fixed.out _)
  exact of_code fixed (by decide +kernel) (iff_of_true rigid_fixed rfl)
    (iff_of_true ha rfl) (iff_of_false hn Bool.false_ne_true)

/-- A single reflection introduces a nonidentity symmetry. -/
theorem reflection : Marker false true false :=
  of_code paired (by decide +kernel) (iff_of_false not_rigid_paired Bool.false_ne_true)
    (iff_of_true abelian_paired rfl) (iff_of_false not_stabilizers_paired Bool.false_ne_true)

/-- Two independent reflections give nontrivial stabilizers everywhere. -/
theorem reflections : Marker false true true := by
  have hn : ¬ RigidSpace pairs.Space := by
    intro h
    obtain ⟨_, _, hu⟩ := stabilizers_pairs ⟨0, by decide⟩
    exact hu (h.out _)
  exact of_code pairs (by decide +kernel) (iff_of_false hn Bool.false_ne_true)
    (iff_of_true abelian_pairs rfl) (iff_of_true stabilizers_pairs rfl)

/-- The cycle introduces noncommuting symmetries while retaining a trivial stabilizer. -/
theorem nonabelian : Marker false false false := by
  have hn : ¬ RigidSpace cycle.Space := by
    intro h
    apply not_abelian_cycle
    constructor
    intro u v
    rw [h.out u, h.out v]
  exact of_code cycle (by decide +kernel) (iff_of_false hn Bool.false_ne_true)
    (iff_of_false not_abelian_cycle Bool.false_ne_true)
    (iff_of_false not_stabilizers_cycle Bool.false_ne_true)

end Marker

/-- A product with no cut point and no maximal down beat point. -/
def ProductModel (d p g a t s : Bool) : Prop :=
  ∃ (X : Type) (_ : PartialOrder X) (_ : TopologicalSpace X)
    (_ : Topology.IsUpperSet X) (_ : Finite X),
    (∀ i, (coordinate i).holds X ↔ unitRow d g a t i = true) ∧
    ¬ HasCutPoint X ∧ (Stabilizers X ↔ s = true) ∧ (Contracts X ↔ p = true) ∧
    ∀ x : X, IsMax x → ¬ IsDownBeatPoint x

variable {d p g a t s : Bool}

/-- Multiply by a marker. The two group signs take conjunctions and the
stabilizer sign takes disjunction. -/
theorem LeafModel.product (hl : LeafModel d p g a t s) {u v w : Bool}
    (hm : Marker u v w) : ProductModel d p (g && u) (a && v) t (s || w) := by
  obtain ⟨X, _, _, _, _, h, _, hs, hp, hx⟩ := hl
  obtain ⟨Y, _, _, _, _, _, _, _, hy, hu, hv, hw⟩ := hm
  let : Topology.IsUpperSet (X × Y) := Topology.IsUpperSet.prod
  have nn : ¬ NormalSpace X := fun hh ↦ Bool.false_ne_true ((h 8).mp hh)
  have ne : ¬ ExtremallyDisconnected X := fun hh ↦ Bool.false_ne_true ((h 11).mp hh)
  have : Nontrivial X := by
    by_contra! hs
    exact nn inferInstance
  have : PreconnectedSpace X := (h 13).mpr rfl
  have : PreconnectedSpace Y := FiniteT0.preconnectedSpace_iff_comparability.mpr
    fun y z ↦ .trans y ⊥ z (.symm _ _ (.rel _ _ bot_le)) (.rel _ _ bot_le)
  have hh : ¬ HasCutPoint (X × Y) := by
    intro k
    obtain ⟨q, hq⟩ := k.exists_point
    obtain ⟨x, x', hhx⟩ := exists_pair_ne X
    obtain ⟨y, y', hhy⟩ := exists_pair_ne Y
    apply hq
    simpa [Set.sdiff_eq] using
      PolishSpaces.isPreconnected_prod_diff_singleton isPreconnected_univ isPreconnected_univ
        (mem_univ x) (mem_univ x') hhx (mem_univ y) (mem_univ y') hhy q
  refine ⟨X × Y, inferInstance, inferInstance, inferInstance, inferInstance, ?_, hh, ?_,
    Contracts.product.trans hp, noBeat (Rigidify.noIsolated nn)⟩
  · apply projection.row (rig := g && u) (ab := a && v) (semi := t) (hf := true) h
    · exact fun k ↦ nn (normal k)
    · exact fun k ↦ ne (extremal k)
    · exact dimension.trans (h 12)
    · rw [← rigidSpace_iff, Columns.rigid hx hy, hu, Bool.and_eq_true]
      exact and_congr (h 6) Iff.rfl
    · rw [← abelianHomeomorphismGroup_iff, Columns.abelian hx hy, hv, Bool.and_eq_true]
      exact and_congr (h 7) Iff.rfl
    · rw [CoreProductTransfers.semiregularSpace_prod_iff,
        and_iff_left (inferInstance : SemiregularSpace Y)]
      exact h 10
    · exact homeomorphismFixedPointProperty_iff.symm.trans ((Columns.hfpp hx hy).trans (h 20))
  rw [Columns.stabilizers hx hy, hs, hw, Bool.or_eq_true]

/-- Attach leaves at all points or just the nonmaximal points. -/
theorem ProductModel.leaves (hm : ProductModel d p g a t s) (b : Bool) :
    LeafModel d p g a b s := by
  obtain ⟨X, _, _, _, _, h, _, hs, hp, hb⟩ := hm
  have nn : ¬ NormalSpace X := fun hh ↦ Bool.false_ne_true ((h 8).mp hh)
  have : Nontrivial X := by
    by_contra! hs
    exact nn inferInstance
  have : PreconnectedSpace X := (h 13).mpr rfl
  obtain ⟨x, -, hx⟩ := Finite.exists_le_maximal (α := Xᵒᵈ) (p := fun _ ↦ True)
    (a := OrderDual.toDual (Classical.arbitrary X)) trivial
  have hmin : IsMin (OrderDual.ofDual x) := fun _ h ↦ hx.2 trivial h
  cases b with
  | false =>
    have h' := decorated (S := univ) h rfl rfl
      (Single.rigid.trans (rigidSpace_iff.symm.trans (h 6)))
      (Single.abelian.trans (abelianHomeomorphismGroup_iff.symm.trans (h 7)))
      (iff_of_false Single.not_semi Bool.false_ne_true)
      (Single.hfpp.trans (homeomorphismFixedPointProperty_iff.symm.trans (h 20)))
    exact ⟨Single.Space X, inferInstance, inferInstance, inferInstance, inferInstance, h',
      (cut_of_minimum hmin trivial).mpr ((h' 13).mpr rfl), Single.stabilizers.trans hs,
      (Contracts.decoration univ).trans hp, leaf_of_minimum hmin trivial⟩
  | true =>
    have hu : OrderDual.ofDual x ∈ {z | ¬ IsMax z} :=
      fun ha ↦ Rigidify.noIsolated nn _ ha hmin
    have h' := decorated (S := {z | ¬ IsMax z}) h rfl rfl
      ((Leaves.rigid hb).trans (rigidSpace_iff.symm.trans (h 6)))
      ((Leaves.abelian hb).trans (abelianHomeomorphismGroup_iff.symm.trans (h 7)))
      (iff_of_true Semiregularization.semiregularSpace rfl)
      ((Leaves.hfpp hb).trans (homeomorphismFixedPointProperty_iff.symm.trans (h 20)))
    exact ⟨Semiregularization X, inferInstance, inferInstance, inferInstance, inferInstance, h',
      (cut_of_minimum hmin hu).mpr ((h' 13).mpr rfl), (Leaves.stabilizers hb).trans hs,
      (Contracts.decoration _).trans hp, leaf_of_minimum hmin hu⟩

/-- Choose all three group signs in a model admitting another marker product. -/
theorem LeafModel.exists_model (d p g a t s : Bool)
    (hg : g = true → a = true ∧ s = false) : LeafModel d p g a t s := by
  have h := (Seed.exists_seed d p).rigid
  cases g with
  | true =>
    obtain ⟨rfl, rfl⟩ := hg rfl
    exact (h.product Marker.trivial).leaves t
  | false =>
    cases a <;> cases s
    · exact (h.product Marker.nonabelian).leaves t
    · exact (((h.product Marker.nonabelian).leaves t).product Marker.reflections).leaves t
    · exact (h.product Marker.reflection).leaves t
    · exact (h.product Marker.reflections).leaves t

/-- The final rigid product is optional, so the cut sign is independent. -/
theorem LeafModel.choose (h : LeafModel d p g a t s) (c : Bool) :
    Pointed (unitRow d g a t) c s p := by
  cases c with
  | true =>
    obtain ⟨X, _, _, _, _, hr, hc, hs, hp, _⟩ := h
    exact ⟨X, inferInstance, inferInstance, t0Space_of_isUpperSet,
      hr, iff_of_true hc rfl, hs, hp⟩
  | false =>
    have h' := h.product Marker.trivial
    simp only [Bool.and_true, Bool.or_false] at h'
    obtain ⟨X, _, _, _, _, hr, hc, hs, hp, _⟩ := h'
    exact ⟨X, inferInstance, inferInstance, t0Space_of_isUpperSet,
      hr, iff_of_false hc Bool.false_ne_true, hs, hp⟩

/-- The finite coordinates in a packed form. -/
def unitBits (d g a t : Bool) : ℕ :=
  2146967552 ||| (if d then 4096 else 0) ||| (if g then 64 else 0) |||
    (if a then 128 else 0) ||| (if t then 1024 else 0)

private theorem unitBits_eq (d g a t : Bool) :
    unitRow d g a t = wordRow32 (unitBits d g a t) := by
  funext i
  cases d <;> cases g <;> cases a <;> cases t <;> fin_cases i <;> rfl

/-- Packed recipe for a finite contractible T₀ order that is neither normal
nor extremally disconnected. It requires no input realisation. -/
theorem unitWord {v : ℕ} {c s p : Bool}
    (hc : (v.testBit 6 = true → v.testBit 7 = true ∧ s = false) ∧
      unitBits (v.testBit 12) (v.testBit 6) (v.testBit 7) (v.testBit 10) = v) :
    Pointed (wordRow32 v) c s p := by
  have h := (LeafModel.exists_model (v.testBit 12) p (v.testBit 6) (v.testBit 7)
    (v.testBit 10) s hc.1).choose c
  rwa [unitBits_eq, hc.2] at h

end TopologyByExample.FinitePoset.Extended
