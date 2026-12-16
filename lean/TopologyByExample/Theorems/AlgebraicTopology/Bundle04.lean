/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

import Mathlib.Topology.Homotopy.Product
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.TietzeExtension
import TopologyByExample.ForbiddenTriples.LocalSpheres
public import TopologyByExample.Operators.ConsolidatedPart04
import all TopologyByExample.Slices.FiniteT0.BundlePart01
public import TopologyByExample.Slices.FiniteT0.BundlePart05
public import TopologyByExample.Spaces.General.Bundle26
import all TopologyByExample.Spaces.General.Bundle26
public import TopologyByExample.Spaces.CWManifoldLandmarks
import all TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle01
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle03
import all TopologyByExample.Theorems.AlgebraicTopology.Bundle03
import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle13
import all TopologyByExample.Theorems.Connectedness.Bundle13
public import TopologyByExample.Theorems.DomainTheory.Bundle04
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle21
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Polish.Bundle02
import all TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle07

/-!
# `TopologyByExample.Theorems.AlgebraicTopology.Bundle04`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.HomologyPairs
section _Consolidated_001

/-!
# Two-level spaces with large fundamental groups

For any group G, a space with two upper points and lower points indexed
by G has a path-connected covering with group G. This gives small
Alexandrov spaces with large fundamental groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Two isolated points above a discrete set of lower points. -/
inductive TwoTops (G : Type*)
  | a
  | b
  | lower (g : G)

namespace TwoTops

variable {G : Type*}

instance : Nontrivial (TwoTops G) := ⟨a, b, by simp⟩

instance : TopologicalSpace (TwoTops G) where
  IsOpen U := ∀ g, lower g ∈ U → a ∈ U ∧ b ∈ U
  isOpen_univ := by simp
  isOpen_inter U V hu hv g hg :=
    ⟨⟨(hu g hg.1).1, (hv g hg.2).1⟩, (hu g hg.1).2, (hv g hg.2).2⟩
  isOpen_sUnion S hs g hg := by
    obtain ⟨U, hu, h⟩ := hg
    exact ⟨⟨U, hu, (hs U hu g h).1⟩, U, hu, (hs U hu g h).2⟩

/-- Each point has a neighbourhood of at most three points. -/
theorem locallyFinite : LocallyFiniteSpace (TwoTops G) := by
  refine ⟨fun x ↦ ?_⟩
  let U : Set (TwoTops G) := {x, a, b}
  have ho : IsOpen U := fun _ _ ↦ ⟨by simp [U], by simp [U]⟩
  exact ⟨U, ho.mem_nhds (by simp [U]), by simp [U]⟩

/-- After the isolated points are removed every remaining point is isolated. -/
theorem rank : FiniteCantorBendixsonRankSpace (TwoTops G) := by
  have ha : IsOpen ({a} : Set (TwoTops G)) := fun g h ↦ by simp at h
  have hb : IsOpen ({b} : Set (TwoTops G)) := fun g h ↦ by simp at h
  let D := cbDerivedSet (univ : Set (TwoTops G))
  have hn (x : TwoTops G) (h : IsOpen ({x} : Set _)) : x ∉ D := by
    intro hx
    obtain ⟨y, hy, -, hn⟩ := mem_closure_iff.mp hx.2 {x} h rfl
    exact hn hy
  refine ⟨2, eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  change x ∈ cbDerivedSet D at hx
  have ho : IsOpen ({x, a, b} : Set _) := fun _ _ ↦ ⟨by simp, by simp⟩
  obtain ⟨y, hy, hyd, hne⟩ := mem_closure_iff.mp hx.2 _ ho (by simp)
  rcases hy with rfl | rfl | rfl
  · exact hne rfl
  · exact hn a ha hyd
  · exact hn b hb hyd

/-- Each point in the cover carries a sheet index. -/
structure Cover (G : Type*) where
  /-- Projection onto the base. -/
  proj : TwoTops G
  /-- The index at the first upper point. -/
  sheet : G

namespace Cover

variable [Group G]

instance : TopologicalSpace (Cover G) where
  IsOpen U := ∀ i g, (⟨lower i, g⟩ : Cover G) ∈ U →
    ⟨a, g⟩ ∈ U ∧ ⟨b, g * i⟩ ∈ U
  isOpen_univ := by simp
  isOpen_inter U V hu hv i g h :=
    ⟨⟨(hu i g h.1).1, (hv i g h.2).1⟩, (hu i g h.1).2, (hv i g h.2).2⟩
  isOpen_sUnion S hs i g h := by
    obtain ⟨U, hu, h⟩ := h
    exact ⟨⟨U, hu, (hs U hu i g h).1⟩, U, hu, (hs U hu i g h).2⟩

instance : MulAction G (Cover G) where
  smul g x := ⟨x.proj, g * x.sheet⟩
  one_smul x := by change (⟨x.proj, 1 * x.sheet⟩ : Cover G) = x; simp
  mul_smul g h x := by
    change (⟨x.proj, g * h * x.sheet⟩ : Cover G) = ⟨x.proj, g * (h * x.sheet)⟩
    rw [mul_assoc]

private theorem quotient : IsQuotientMap (proj (G := G)) where
  surjective x := ⟨⟨x, 1⟩, rfl⟩
  eq_coinduced := by
    ext U
    constructor
    · exact fun h i _ hi ↦ h i hi
    exact fun h i hi ↦ h i 1 hi

/-- Left translation of the sheets makes this a regular covering. -/
theorem covering : IsQuotientCoveringMap (proj (G := G)) G where
  toIsQuotientMap := quotient
  continuous_const_smul g := by
    refine continuous_def.mpr fun U hu i h hi ↦ ?_
    obtain ⟨ha, hb⟩ := hu i (g * h) hi
    exact ⟨ha, show (⟨b, g * (h * i)⟩ : Cover G) ∈ U from by rwa [← mul_assoc]⟩
  apply_eq_iff_mem_orbit := by
    rintro ⟨x, g⟩ ⟨y, h⟩
    constructor
    · rintro (rfl : x = y)
      exact ⟨g * h⁻¹, show (⟨x, g * h⁻¹ * h⟩ : Cover G) = ⟨x, g⟩ from by simp⟩
    rintro ⟨k, hk⟩
    exact (congrArg proj hk).symm
  disjoint := by
    rintro ⟨x, g⟩
    let i := match x with
      | lower k => k
      | _ => 1
    let U : Set (Cover G) := {⟨x, g⟩, ⟨a, g⟩, ⟨b, g * i⟩}
    have ho : IsOpen U := by
      intro j h hj
      obtain ⟨rfl, rfl⟩ : lower j = x ∧ h = g := by simpa [U] using hj
      simp [U, i]
    refine ⟨U, ho.mem_nhds (by simp [U]), fun h he ↦ ?_⟩
    obtain ⟨_, ⟨⟨z, k⟩, hz, rfl⟩, hk⟩ := he
    change (⟨z, h * k⟩ : Cover G) ∈ U at hk
    cases x <;> cases z <;> simp [U, i] at hz hk <;> try grind
    all_goals
      apply mul_right_cancel (b := k)
      rw [one_mul]
      grind

private theorem step (i g : G) :
    Joined (⟨a, g⟩ : Cover G) ⟨lower i, g⟩ ∧
    Joined (⟨lower i, g⟩ : Cover G) ⟨b, g * i⟩ := by
  have ha : (⟨a, g⟩ : Cover G) ⤳ ⟨lower i, g⟩ :=
    specializes_iff_forall_open.mpr fun _ hu h ↦ (hu i g h).1
  have hb : (⟨b, g * i⟩ : Cover G) ⤳ ⟨lower i, g⟩ :=
    specializes_iff_forall_open.mpr fun _ hu h ↦ (hu i g h).2
  exact ⟨(ha.joinedIn (F := univ) trivial trivial).joined,
    (hb.joinedIn (F := univ) trivial trivial).joined.symm⟩

/-- Every second upper point is adjacent through a lower point to the
first upper point in the identity sheet. -/
theorem pathConnected : PathConnectedSpace (Cover G) := by
  have h (g : G) : Joined (⟨a, 1⟩ : Cover G) ⟨b, g⟩ := by
    simpa using (step g 1).1.trans (step g 1).2
  have ha (g : G) : Joined (⟨a, 1⟩ : Cover G) ⟨a, g⟩ := by
    have hg : Joined (⟨a, g⟩ : Cover G) ⟨b, g⟩ := by
      simpa using (step 1 g).1.trans (step 1 g).2
    exact (h g).trans hg.symm
  have hh (p : Cover G) : Joined (⟨a, 1⟩ : Cover G) p := by
    rcases p with ⟨_ | _ | i, g⟩
    · exact ha g
    · exact h g
    exact (ha g).trans (step i g).1
  exact ⟨⟨⟨a, 1⟩⟩, fun p q ↦ (hh p).symm.trans (hh q)⟩

end Cover

/-- Every group is a quotient of the fundamental group of the
corresponding two-level space. -/
theorem quotient [Group G] :
    ∃ f : FundamentalGroup (TwoTops G) a →* G, Function.Surjective f := by
  have : PathConnectedSpace (Cover G) := Cover.pathConnected
  let e : Cover.proj ⁻¹' {a} := ⟨(⟨a, 1⟩ : Cover G), rfl⟩
  exact ⟨(mulOppositeInvEquiv G).toMonoidHom.comp
    (Cover.covering.fundamentalGroupToMulOpposite e),
    (mulOppositeInvEquiv G).surjective.comp
      (Cover.covering.fundamentalGroupToMulOpposite_surjective e)⟩

/-- The base is path connected as the image of the connected covering. -/
theorem pathConnected [Group G] : PathPreconnectedSpace (TwoTops G) := by
  have : PathConnectedSpace (Cover G) := Cover.pathConnected
  have : PathConnectedSpace (TwoTops G) := (Cover.covering (G := G)).surjective.pathConnectedSpace
    Cover.covering.continuous
  infer_instance

/-- The two-level space associated with the free group on countably many letters. -/
abbrev CountableCrown := TwoTops (FreeGroup ℕ)

/-- The upper points and countably many lower points give a countably infinite space. -/
theorem countablyInfinite : Cardinal.mk CountableCrown = Cardinal.aleph0 := by
  classical
  have : Countable (FreeGroup ℕ) := Function.Injective.countable FreeGroup.toWord_injective
  let f : CountableCrown → Bool ⊕ FreeGroup ℕ
    | a => .inl false
    | b => .inl true
    | lower i => .inr i
  have : Countable CountableCrown := Function.Injective.countable (f := f) (by
    rintro (_ | _ | i) (_ | _ | j) <;> simp [f])
  have : Infinite CountableCrown := Infinite.of_injective (fun n : ℕ ↦ lower (FreeGroup.of n))
    (fun _ _ h ↦ FreeGroup.of_injective (lower.inj h))
  exact Cardinal.mk_eq_aleph0 _

/-- A nonabelian quotient obstructs commutativity. -/
theorem not_abelian : ¬ AbelianFundamentalGroupSpace CountableCrown := by
  intro h
  obtain ⟨f, hf⟩ := quotient (G := FreeGroup ℕ)
  obtain ⟨x, y, hxy⟩ := freeGroup_not_abelian (ι := ℕ)
  obtain ⟨u, rfl⟩ := hf x
  obtain ⟨v, rfl⟩ := hf y
  exact hxy (by rw [← map_mul, h.out, map_mul])

/-- A quotient free on infinitely many generators rules out finite generation. -/
theorem not_fg : ¬ FinitelyGeneratedFundamentalGroupSpace CountableCrown := by
  intro h
  have := h.out a
  obtain ⟨f, hf⟩ := quotient (G := FreeGroup ℕ)
  exact freeGroup_not_fg_of_infinite (Group.fg_of_surjective (f := f) hf)

/-- Removing the two upper points leaves a full-sized T₁ subspace. -/
theorem not_toronto : ¬ TorontoSpace CountableCrown := by
  classical
  intro h
  have : Infinite CountableCrown := Infinite.of_injective (fun n : ℕ ↦ lower (FreeGroup.of n))
    (fun _ _ h ↦ FreeGroup.of_injective (lower.inj h))
  let s : Set CountableCrown := ({a, b} : Set CountableCrown)ᶜ
  have hcard : Cardinal.mk s = Cardinal.mk CountableCrown := by
    simpa [s] using (Cardinal.mk_compl_finset_of_infinite ({a, b} : Finset CountableCrown))
  have : T1Space s := by
    refine ⟨fun x ↦ ?_⟩
    rcases x with ⟨_ | _ | g, hx⟩
    · simp [s] at hx
    · simp [s] at hx
    have ho : IsOpen ({lower g} : Set CountableCrown)ᶜ :=
      fun _ _ ↦ ⟨by simp, by simp⟩
    have he : ({⟨lower g, hx⟩} : Set s) = Subtype.val ⁻¹' {lower g} := by
      ext q
      simp [Subtype.ext_iff]
    rw [he]
    exact (isOpen_compl_iff.mp ho).preimage continuous_subtypeVal
  obtain ⟨e⟩ := h.out s (Cardinal.eq.mp hcard.symm)
  have : T1Space CountableCrown := e.isEmbedding.t1Space
  have ho := (isClosed_singleton (x := (a : CountableCrown))).isOpen_compl
  exact (ho 1 (by simp)).1 rfl

end TwoTops

namespace LocalHomotopy

variable {X : Type*} [TopologicalSpace X]

open Function

private theorem factor_loop {x : X} (p : Path x x) :
    ∃ f : C(Circle, X), ∀ t, f (Bouquet.unitToCircle t) = p t := by
  let f (z : Circle) := p (surjInv Bouquet.surjective_unitToCircle z)
  have he (t : unitInterval) : f (Bouquet.unitToCircle t) = p t := by
    have h := surjInv_eq Bouquet.surjective_unitToCircle (Bouquet.unitToCircle t)
    rcases Bouquet.unitToCircle_eq_iff.mp h with h | ⟨h, rfl⟩ | ⟨h, rfl⟩
    · simp [f, h]
    · simp [f, h]
    · simp [f, h]
  have hc : Continuous f := by
    rw [Bouquet.isQuotientMap_unitToCircle.continuous_iff,
      show f ∘ Bouquet.unitToCircle = p from funext he]
    exact p.continuous
  exact ⟨⟨f, hc⟩, he⟩

/-- A free contraction of the circle map associated with a loop
makes the based loop class trivial. -/
theorem simplyConnected_of_weak (h : WeakContractible X) : SimplyConnectedSpace X := by
  have : Nonempty X := h.1
  have : PathPreconnectedSpace X := Classical.byContradiction (ForbiddenTriples.a12_1 X h)
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨PathPreconnectedSpace.pathConnectedSpace, fun x p ↦ ?_⟩
  obtain ⟨f, hf⟩ := factor_loop p
  let e := circleHomeomorphEuclSphereOne
  have hn : f.Nullhomotopic := by
    convert! (h.2 1 (f.comp e.symm.toContinuousMap)).comp_left e.toContinuousMap using 1
  obtain ⟨y, ⟨H⟩⟩ := hn
  let q : Path (Bouquet.unitToCircle 0) (Bouquet.unitToCircle 0) :=
    ⟨⟨_, Bouquet.continuous_unitToCircle⟩, rfl,
      Bouquet.unitToCircle_eq_iff.mpr (.inr (.inr ⟨rfl, rfl⟩))⟩
  have hc := cancel_path _ (H.evalAt (Bouquet.unitToCircle 0))
    (Path.Homotopic.map_trans_evalAt H q)
  exact contract_image _ p (ContinuousMap.id _) ((hf 0).trans p.source) hc hf

end LocalHomotopy

namespace LocalHomotopy

open SeparationQuotient Function

variable {X : Type*} [TopologicalSpace X]

/-- A space is homotopy equivalent to its Kolmogorov quotient. -/
theorem separationEquiv (X : Type*) [TopologicalSpace X] :
    Nonempty (ContinuousMap.HomotopyEquiv X (SeparationQuotient X)) := by
  classical
  let q : C(X, SeparationQuotient X) := ⟨mk, continuous_mk⟩
  let f := surjInv (surjective_mk (X := X))
  have he (z : SeparationQuotient X) : mk (f z) = z := surjInv_eq surjective_mk z
  have hf : Continuous f := isInducing_mk.continuous_iff.mpr
    (show Continuous (mk ∘ f) by rw [show mk ∘ f = id from funext he]; exact continuous_id)
  let i : C(SeparationQuotient X, X) := ⟨f, hf⟩
  refine ⟨q, i, ⟨{
    toFun := fun z ↦ if z.1 = 0 then i (q z.2) else z.2
    continuous_toFun := ?_
    map_zero_left := fun _ ↦ ite_eq_left rfl
    map_one_left := fun _ ↦ ite_eq_right one_ne_zero }⟩, ?_⟩
  · refine (continuous_congr_of_inseparable (g := Prod.snd) ?_).mpr continuous_snd
    intro z
    split
    · exact mk_eq_mk.mp (he (q z.2))
    exact Inseparable.rfl
  · rw [show q.comp i = ContinuousMap.id _ from ContinuousMap.ext he]

variable [ZeroDimensionalSpace X]

/-- The Kolmogorov quotient of a zero-dimensional space has only constant paths. -/
theorem pathlessQuotient : TotallyPathDisconnectedSpace (SeparationQuotient X) := by
  let f := surjInv (surjective_mk (X := X))
  have he (z : SeparationQuotient X) : mk (f z) = z := surjInv_eq surjective_mk z
  have hf : Continuous f := isInducing_mk.continuous_iff.mpr
    (show Continuous (mk ∘ f) by rw [show mk ∘ f = id from funext he]; exact continuous_id)
  refine ⟨fun x y h ↦ ?_⟩
  obtain ⟨p⟩ := h.map hf
  have hi := indistinguishable p.toContinuousMap 0 1
  have he' : mk (f x) = mk (f y) := mk_eq_mk.mpr (by simpa using hi)
  rwa [he, he] at he'

/-- In a space with a clopen basis, first homology vanishes. -/
theorem trivialFirst_of_zeroDimensional : TrivialFirstHomologySpace X := by
  have : TotallyPathDisconnectedSpace (SeparationQuotient X) := pathlessQuotient
  exact (CWComplexes.trivialFirstHomologySpace_iff_of_homotopyEquiv
    (separationEquiv X).some).mpr TotallyPathDisconnectedSpace.trivialFirstHomologySpace

/-- All integral singular homology groups of a zero-dimensional space are torsion-free. -/
theorem torsionFreeHomology_of_zeroDimensional : TorsionFreeHomologySpace X := by
  have : TotallyPathDisconnectedSpace (SeparationQuotient X) := pathlessQuotient
  exact (CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv
    (separationEquiv X).some).mpr TotallyPathDisconnectedSpace.torsionFreeHomologySpace

/-- A nonempty zero-dimensional space cannot have vanishing Euler characteristic. -/
theorem noEulerZero_of_zeroDimensional [Nonempty X] : ¬ EulerCharacteristicZeroSpace X := by
  have : TotallyPathDisconnectedSpace (SeparationQuotient X) := pathlessQuotient
  exact fun h ↦ TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace
    ((CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (separationEquiv X).some).mp h)

end LocalHomotopy

namespace DoorSpace

open CWComplexes

variable {X : Type*} [TopologicalSpace X] [DoorSpace X]

private theorem component_biconnected (x : X) : BiconnectedSpace (pathComponent x) := by
  have : DoorSpace (pathComponent x) := of_embedding IsEmbedding.subtypeVal
  have : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  exact biconnected_of_connected_door

open scoped unitInterval
open HomotopyGroup

/-- A based cube lies in the contractible path component of its base point. -/
theorem subsingleton_homotopyGroup (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  have : BiconnectedSpace (pathComponent x) := component_biconnected x
  let y : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  have hv (p : GenLoop (Fin n) X x) (t : Fin n → I) : p.val t ∈ pathComponent x := by
    let : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))
    exact (isPathConnected_range p.val.continuous).subset_pathComponent
      ⟨0, p.property _ ⟨⟨0, hn⟩, Or.inl rfl⟩⟩ (mem_range_self t)
  let lift (p : GenLoop (Fin n) X x) : GenLoop (Fin n) (pathComponent x) y :=
    ⟨⟨fun t ↦ ⟨p.val t, hv p t⟩, p.val.continuous.subtype_mk _⟩,
      fun t ht ↦ Subtype.ext (p.property t ht)⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  have hh : GenLoop.Homotopic (lift p) (lift q) :=
    Quotient.exact ((BiconnectedSpace.subsingleton_homotopyGroup y n hn).elim ⟦lift p⟧ ⟦lift q⟧)
  obtain ⟨H⟩ := hh
  change p.val.HomotopicRel q.val (Cube.boundary (Fin n))
  exact ⟨{
    toFun := fun u ↦ (H u).val
    continuous_toFun := continuous_subtypeVal.comp H.continuous
    map_zero_left := fun t ↦ congrArg Subtype.val (H.apply_zero t)
    map_one_left := fun t ↦ congrArg Subtype.val (H.apply_one t)
    prop' := fun s t ht ↦ congrArg Subtype.val (H.prop' s t ht)
  }⟩

private theorem trivial_piOne (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := subsingleton_homotopyGroup x 1 Nat.one_pos
  exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).symm.injective.subsingleton

/-- Every door space has finite fundamental groups. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := trivial_piOne x; infer_instance⟩

/-- Every door space has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (trivial_piOne x).elim _ _⟩

/-- Every door space is aspherical. -/
theorem aspherical : AsphericalSpace X :=
  ⟨fun x n hn ↦ subsingleton_homotopyGroup x n (by omega)⟩

private theorem separated_subsingleton (s t : Set X) (hs : IsPreconnected s)
    (ht : IsPreconnected t) (hd : Disjoint s t) : s.Subsingleton ∨ t.Subsingleton := by
    by_contra! h
    obtain ⟨U, hu, hsu, x, hx, hxu⟩ := door_open s h.1.not_subsingleton
    obtain ⟨V, hv, htv, y, hy, hyv⟩ := door_open t h.2.not_subsingleton
    let A := s ∩ U ∪ t ∩ Vᶜ
    have d := disjoint_left.mp hd
    rcases DoorSpace.out A with ho | hc
    · obtain ⟨z, hz, hzv, hza⟩ := ht V A hv ho (by unfold A; grind) htv
        ⟨y, hy, Or.inr ⟨hy, hyv⟩⟩
      rcases hza with h | h
      · exact d h.1 hz
      exact h.2 hzv
    · have hxa : x ∉ A := fun h ↦ h.elim (fun h ↦ hxu h.2) (fun h ↦ d hx h.1)
      obtain ⟨z, hz, hzu, hza⟩ := hs U Aᶜ hu hc.isOpen_compl (by unfold A; grind)
        hsu ⟨x, hx, hxa⟩
      exact hza (Or.inl ⟨hz, hzu⟩)

/-- A door space has no positive singular homology. -/
theorem subsingleton_singularHomology (R : Type) [CommRing R] {n : ℕ} (hn : 1 ≤ n) :
    Subsingleton (SingularHomology R X n) := by
  by_cases ht : TotallyPathDisconnectedSpace X
  · exact TotallyPathDisconnectedSpace.singularHomology_subsingleton R (by omega)
  rw [totallyPathDisconnectedSpace_iff] at ht
  push Not at ht
  obtain ⟨x, y, hxy, he⟩ := ht
  have : BiconnectedSpace (pathComponent x) := component_biconnected x
  have : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  have : ContractibleSpace (pathComponent x) := BiconnectedSpace.contractible
  have : TotallyDisconnectedSpace ((pathComponent x)ᶜ : Set X) := by
    apply totallyDisconnectedSpace_subtype_iff.mpr
    intro s hs hc
    have hd : Disjoint (pathComponent x) s := disjoint_left.mpr fun _ ha hb ↦ hs hb ha
    exact (separated_subsingleton _ _ isPathConnected_pathComponent.isConnected.isPreconnected
      hc hd).resolve_left fun h ↦ he (h (mem_pathComponent_self x) hxy)
  have : Subsingleton (SingularHomology R (pathComponent x) n) :=
    contractible_singularHomology_subsingleton R hn
  have : Subsingleton (SingularHomology R ((pathComponent x)ᶜ : Set X) n) :=
    totallyDisconnected_singularHomology_subsingleton R hn
  let e := (CWComplexes.sumHomologyEquiv R _ _ n).trans
    (BiconnectedSpace.sumIso x R n).toLinearEquiv
  exact e.symm.injective.subsingleton

/-- Every door space has trivial first homology. -/
theorem trivialFirstHomology : TrivialFirstHomologySpace X :=
  ⟨subsingleton_singularHomology ℤ le_rfl⟩

/-- All integral homology groups of a door space are torsion-free. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := singularHomologyZeroEquivFinsupp ℤ X
    apply e.injective
    have h : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [map_zero]
    ext i
    simpa [hk] using congrArg (fun v : ZerothHomotopy X →₀ ℤ ↦ v i) h
  | succ n =>
    have := subsingleton_singularHomology (X := X) ℤ (n := n + 1) (by omega)
    exact Subsingleton.elim _ _

/-- A nonempty door space cannot have vanishing Euler characteristic. -/
theorem not_eulerCharacteristicZero [Nonempty X] : ¬EulerCharacteristicZeroSpace X := by
  rintro ⟨N, hv, hf, he⟩
  have : Finite (ZerothHomotopy X) := by
    have := hf 0
    exact (Module.finite_finsupp_self_iff.mp
      (Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℚ X))).resolve_left
        (not_subsingleton ℚ)
  have hpos : 0 < Module.finrank ℚ (SingularHomology ℚ X 0) := by
    let := Fintype.ofFinite (ZerothHomotopy X)
    rw [(singularHomologyZeroEquivFinsupp ℚ X).finrank_eq, Module.finrank_finsupp_self]
    exact Fintype.card_pos
  rw [Finset.sum_eq_single 0] at he
  · simp only [pow_zero, one_mul, Int.natCast_eq_zero] at he
    exact hpos.ne' he
  · intro n _ hn
    have := subsingleton_singularHomology (X := X) ℚ (n := n) (by omega)
    simp [Module.finrank_zero_of_subsingleton]
  · intro hn
    have := hv 0 (le_of_not_gt (mt Finset.mem_range.mpr hn))
    simp [Module.finrank_zero_of_subsingleton]

end DoorSpace

namespace HasCofiniteTopology

open scoped unitInterval
open unitInterval

variable {X : Type*} [TopologicalSpace X] [HasCofiniteTopology X]

private theorem single_start (h : ¬ TotallyPathDisconnectedSpace X) :
    ∃ q : C(I, X), ∀ t, q t = q 0 ↔ t = 0 := by
  have : T1Space X := t1
  rw [totallyPathDisconnectedSpace_iff] at h
  push Not at h
  obtain ⟨x, y, ⟨p⟩, hxy⟩ := h
  have hc : IsClosed (p ⁻¹' {x}) := isClosed_singleton.preimage p.continuous
  obtain ⟨a, ha, hm⟩ := hc.isCompact.exists_isMaxOn ⟨0, p.source⟩ continuous_id.continuousOn
  have ha' : a ≠ 1 := by
    rintro rfl
    exact hxy ((show p 1 = x from ha).symm.trans p.target)
  let r (t : I) := σ (σ t * σ a)
  have hr : Continuous r := by unfold r; fun_prop
  have he : p (r 0) = x := by simpa [r] using (show p a = x from ha)
  refine ⟨⟨p ∘ r, p.continuous.comp hr⟩, fun t ↦ ⟨fun ht ↦ ?_, by rintro rfl; rfl⟩⟩
  have hl : r t ≤ a := hm (show p (r t) = x from Eq.trans ht he)
  have hl' : σ a ≤ σ t * σ a := by
    simpa [r] using strictAnti_symm.antitone hl
  simpa [ha'] using eq_one_or_eq_zero_of_le_mul hl'

private theorem continuous_of_closed_fibres {Y : Type*} [TopologicalSpace Y] {f : Y → X}
    (hf : ∀ x, IsClosed (f ⁻¹' {x})) : Continuous f := by
  refine continuous_iff_isClosed.mpr fun s hs ↦ ?_
  rcases eq_empty_or_nonempty sᶜ with h | h
  · rw [compl_empty_iff.mp h]
    simp
  have hs' : s.Finite := by simpa using (out _).mp hs.isOpen_compl h
  rw [show f ⁻¹' s = ⋃ x ∈ s, f ⁻¹' {x} by ext; simp]
  exact hs'.isClosed_biUnion fun x _ ↦ hf x

/-- In a cofinite space admitting a nonconstant path, maps from closed
subsets of metric spaces extend to the whole space. -/
theorem extend (h : ¬ TotallyPathDisconnectedSpace X) {Y : Type*} [MetricSpace Y]
    {s : Set Y} (hs : IsClosed s) {f : Y → X} (hf : ContinuousOn f s) :
    ∃ g : C(Y, X), EqOn g f s := by
  classical
  have : T1Space X := t1
  obtain ⟨q, hq⟩ := single_start h
  rcases eq_empty_or_nonempty s with rfl | hn
  · exact ⟨ContinuousMap.const _ (q 0), eqOn_empty _ _⟩
  let r (y : Y) : I := ⟨min (Metric.infDist y s) 1,
    le_min Metric.infDist_nonneg zero_le_one, min_le_right _ _⟩
  have hr : Continuous r := ((Metric.continuous_infDist_pt s).min continuous_const).subtype_mk _
  have he (y : Y) : q (r y) = q 0 ↔ y ∈ s := by
    rw [hq, hs.mem_iff_infDist_zero hn, ← Subtype.coe_inj]
    change min (Metric.infDist y s) 1 = 0 ↔ _
    rcases le_total (Metric.infDist y s) 1 with h | h
    · rw [min_eq_left h]
    rw [min_eq_right h]
    constructor <;> intro h' <;> linarith
  let g := s.piecewise f (q ∘ r)
  refine ⟨⟨g, continuous_of_closed_fibres fun x ↦ ?_⟩,
    fun y hy ↦ piecewise_eq_of_mem _ _ _ hy⟩
  have hc := hf.preimage_isClosed_of_isClosed hs (isClosed_singleton (x := x))
  by_cases hx : x = q 0
  · have heq : g ⁻¹' {x} = s ∩ f ⁻¹' {x} := by
      ext y
      by_cases hy : y ∈ s <;> simp [g, hy, hx, he]
    rwa [heq]
  have heq : g ⁻¹' {x} = (s ∩ f ⁻¹' {x}) ∪ (q ∘ r) ⁻¹' {x} := by
    ext y
    by_cases hy : y ∈ s
    · simp [g, hy, (he y).mpr hy, Ne.symm hx]
    simp [g, hy]
  rw [heq]
  exact hc.union (isClosed_singleton.preimage (q.continuous.comp hr))

/-- Maps from a metric space that agree on a closed set are relatively
homotopic when the target has the cofinite topology and a nonconstant path. -/
theorem homotopicRel (h : ¬ TotallyPathDisconnectedSpace X) {Y : Type*} [MetricSpace Y]
    (f g : C(Y, X)) {s : Set Y} (hs : IsClosed s) (hfg : EqOn f g s) :
    f.HomotopicRel g s := by
  classical
  let S : Set (I × Y) := Prod.fst ⁻¹' {0} ∪ Prod.fst ⁻¹' {1} ∪ Prod.snd ⁻¹' s
  have ha : IsClosed (Prod.fst ⁻¹' {0} : Set (I × Y)) :=
    isClosed_singleton.preimage continuous_fst
  have hb : IsClosed (Prod.fst ⁻¹' {1} : Set (I × Y)) :=
    isClosed_singleton.preimage continuous_fst
  have hc : IsClosed (Prod.snd ⁻¹' s : Set (I × Y)) := hs.preimage continuous_snd
  let k (p : I × Y) := if p.1 = 1 then g p.2 else f p.2
  have hk : ContinuousOn k S := by
    refine (continuousOn_union_iff_of_isClosed (ha.union hb) hc).mpr
      ⟨(continuousOn_union_iff_of_isClosed ha hb).mpr ⟨?_, ?_⟩, ?_⟩
    · exact (f.continuous.comp continuous_snd).continuousOn.congr fun z hz ↦
        ite_eq_right (ne_of_eq_of_ne (show z.1 = 0 from hz) zero_ne_one)
    · exact (g.continuous.comp continuous_snd).continuousOn.congr fun z hz ↦ ite_eq_left hz
    exact (f.continuous.comp continuous_snd).continuousOn.congr fun z hz ↦
      by simp [k, hfg (show z.2 ∈ s from hz)]
  obtain ⟨H, hH⟩ := extend h ((ha.union hb).union hc) hk
  refine ⟨{ H with
    map_zero_left := fun y ↦
      (hH (show ((0 : I), y) ∈ S by simp [S])).trans (ite_eq_right zero_ne_one)
    map_one_left := fun y ↦ (hH (show ((1 : I), y) ∈ S by simp [S])).trans (ite_eq_left rfl)
    prop' := fun t y hy ↦ (hH (show (t, y) ∈ S from Or.inr hy)).trans
      (by simp [k, hfg hy]) }⟩

/-- Every cofinite topology with a nonconstant path is weakly contractible. -/
theorem weakContractible (h : ¬ TotallyPathDisconnectedSpace X) :
    LocalHomotopy.WeakContractible X := by
  obtain ⟨q, -⟩ := single_start h
  refine ⟨⟨q 0⟩, fun n f ↦ ⟨q 0, ?_⟩⟩
  obtain ⟨H⟩ := homotopicRel h f (ContinuousMap.const _ (q 0)) isClosed_empty (eqOn_empty _ _)
  exact ⟨H.toHomotopy⟩

/-- All positive homotopy groups vanish in any cofinite topology. -/
theorem subsingleton_homotopyGroup (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  by_cases h : TotallyPathDisconnectedSpace X
  · have : NeZero n := ⟨hn.ne'⟩
    exact TotallyPathDisconnectedSpace.subsingleton_homotopyGroup x
  have hc : IsClosed (Cube.boundary (Fin n)) := by
    have he : Cube.boundary (Fin n) =
        ⋃ i : Fin n, (fun y : Fin n → I ↦ y i) ⁻¹' ({0, 1} : Set I) := by
      ext y
      simp [Cube.boundary]
    rw [he]
    exact isClosed_iUnion_of_finite fun i ↦ (show IsClosed ({0, 1} : Set I) by simp).preimage
      (continuous_apply i)
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  exact homotopicRel h p.val q.val hc fun y hy ↦ (p.property y hy).trans (q.property y hy).symm

/-- The cofinite topology is aspherical. -/
theorem aspherical : AsphericalSpace X :=
  ⟨fun x n hn ↦ subsingleton_homotopyGroup x n (by omega)⟩

private theorem trivialPiOne (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := subsingleton_homotopyGroup x 1 Nat.one_pos
  exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).symm.injective.subsingleton

/-- All fundamental groups in a cofinite topology are finite. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := trivialPiOne x; infer_instance⟩

/-- All fundamental groups in a cofinite topology are torsion-free. -/
theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (trivialPiOne x).elim _ _⟩

/-- First integral homology vanishes in any cofinite topology. -/
theorem trivialFirstHomology : TrivialFirstHomologySpace X := by
  by_cases h : TotallyPathDisconnectedSpace X
  · exact TotallyPathDisconnectedSpace.trivialFirstHomologySpace
  have := LocalHomotopy.simplyConnected_of_weak (weakContractible h)
  exact simplyConnected_trivialFirstHomology

end HasCofiniteTopology

namespace LineWithOrigins

noncomputable section

open TwoTops WithOrigins Function

variable {G J : Type*} [Group G]

private def signMap {Y : Type*} (u v w : Y) (t : ℝ) : Y :=
  if t = 0 then w else if t < 0 then u else v

private theorem continuous_sign {Y : Type*} [TopologicalSpace Y] (u v w : Y)
    (h : ∀ U : Set Y, IsOpen U → w ∈ U → u ∈ U ∧ v ∈ U) : Continuous (signMap u v w) := by
  apply continuous_def.mpr
  intro U hu
  by_cases hw : w ∈ U
  · have he : signMap u v w ⁻¹' U = univ := by
      obtain ⟨hx, hy⟩ := h U hu hw
      ext t
      simp only [mem_preimage, signMap]
      split_ifs <;> simp [hx, hy, hw]
    rw [he]
    exact isOpen_univ
  have he : signMap u v w ⁻¹' U =
      (Iio 0 ∩ { _t : ℝ | u ∈ U }) ∪ (Ioi 0 ∩ { _t : ℝ | v ∈ U }) := by
    ext t
    rcases lt_trichotomy t 0 with ht | ht | ht
    · simp [signMap, ht, ht.ne, ht.not_gt]
    · simp [signMap, ht, hw]
    simp [signMap, ht, ht.ne', ht.not_gt]
  have hc (z : Y) : IsOpen { _t : ℝ | z ∈ U } := by by_cases hz : z ∈ U <;> simp [hz]
  rw [he]
  exact (isOpen_Iio.inter (hc _)).union (isOpen_Ioi.inter (hc _))

omit [Group G] in
private def collapse (k : J → G) : C(LineWithOrigins J, TwoTops G) where
  toFun := Quotient.lift (fun z : Σ _ : J, ℝ ↦ signMap a b (lower (k z.1)) z.2)
    (by
      rintro ⟨i, t⟩ ⟨j, s⟩ ⟨h, hh⟩
      change t = s at h
      subst s
      by_cases ht : t = 0
      · rw [show i = j from hh ht]
      simp [signMap, ht])
  continuous_toFun := continuous_def.mpr fun U hu ↦ WithOrigins.isOpen_iff.mpr fun i ↦
    continuous_def.mp (continuous_sign (a : TwoTops G) b (lower (k i))
      (fun _ hv h ↦ hv (k i) h)) U hu

private def liftLine (i g : G) : C(ℝ, Cover G) :=
  ⟨signMap ⟨a, g⟩ ⟨b, g * i⟩ ⟨lower i, g⟩, continuous_sign _ _ _ (fun _ hu h ↦ hu i g h)⟩

private abbrev matching (k : J → G) :=
  {z : LineWithOrigins J × Cover G // collapse k z.1 = z.2.proj}

private def crossing (k : J → G) (j : J) (h : G) : ℝ → matching k :=
  fun t ↦ ⟨(chart j t, liftLine (k j) h t), by
    change signMap a b (lower (k j)) t = (liftLine (k j) h t).proj
    simp only [signMap, liftLine, ContinuousMap.coe_mk]
    split_ifs <;> rfl⟩

private theorem joined_sheets (k : J → G) (hk : Surjective k) (j : J) (g : G)
    :
    ∃ p q : matching k, Joined p q ∧
      p.val = (chart j (-1), ⟨a, 1⟩) ∧ q.val = (chart j (-1), ⟨a, g⟩) := by
  obtain ⟨i, hi⟩ := hk g
  obtain ⟨l, hl⟩ := hk 1
  have hc (u : J) (v : G) : Continuous (crossing k u v) :=
    ((continuous_chart u).prodMk (liftLine (k u) v).continuous).subtype_mk _
  have hj (u : J) (v : G) : Joined (crossing k u v (-1)) (crossing k u v 1) :=
    (PathConnectedSpace.joined (-1 : ℝ) 1).map (hc u v)
  have hm : crossing k i 1 1 = crossing k l g 1 := by
    apply Subtype.ext
    exact Prod.ext (mk_eq_mk_of_ne one_ne_zero i l)
      (by norm_num [crossing, liftLine, signMap, hi, hl])
  refine ⟨_, _, (hj i 1).trans (hm.symm ▸ (hj l g).symm), ?_, ?_⟩
  · exact Prod.ext (mk_eq_mk_of_ne (neg_ne_zero.mpr one_ne_zero) i j)
      (by norm_num [crossing, liftLine, signMap])
  exact Prod.ext (mk_eq_mk_of_ne (neg_ne_zero.mpr one_ne_zero) l j)
    (by norm_num [crossing, liftLine, signMap])

/-- Labelling the origins surjectively by a group realises the group
as a quotient of the fundamental group of the line. -/
theorem quotient_group (k : J → G) (hk : Surjective k) :
    ∃ x : LineWithOrigins J, ∃ f : FundamentalGroup (LineWithOrigins J) x →* G,
      Surjective f := by
  obtain ⟨j, -⟩ := hk 1
  let x : LineWithOrigins J := chart j (-1)
  let e : Cover.proj ⁻¹' {collapse k x} :=
    ⟨(⟨a, 1⟩ : Cover G), by
      change a = signMap a b (lower (k j)) (-1)
      simp [signMap]⟩
  let ψ := Cover.covering.fundamentalGroupToMulOpposite e
  let f := ψ.comp (FundamentalGroup.map (collapse k) x)
  refine ⟨x, (mulOppositeInvEquiv G).toMonoidHom.comp f,
    (mulOppositeInvEquiv G).surjective.comp (show Surjective f from ?_)⟩
  intro y
  obtain ⟨g, rfl⟩ := MulOpposite.op_surjective y
  obtain ⟨p, q, ⟨δ⟩, hp, hq⟩ := joined_sheets k hk j g
  let γ : Path x x :=
    ⟨⟨fun t ↦ (δ t).val.1, continuous_fst.comp (continuous_subtypeVal.comp δ.continuous)⟩,
      by change (δ 0).val.1 = x; rw [δ.source, hp],
      by change (δ 1).val.1 = x; rw [δ.target, hq]⟩
  let Γ : C(unitInterval, Cover G) := ⟨fun t ↦ (δ t).val.2,
    continuous_snd.comp (continuous_subtypeVal.comp δ.continuous)⟩
  refine ⟨FundamentalGroup.fromPath ⟦γ⟧, ?_⟩
  exact Cover.covering.fundamentalGroupToMulOpposite_apply_mk_eq (e := e)
    (γ := γ.map (collapse k).continuous) (Γ := Γ) (g := g)
    (funext fun t ↦ (δ t).property.symm)
    (by change (δ 0).val.2 = _; rw [δ.source, hp])
    (by change (δ 1).val.2 = _; rw [δ.target, hq]; change _ = (⟨a, g * 1⟩ : Cover G); simp)

variable [Infinite J]

/-- Infinitely many origins give a quotient free on countably many generators. -/
theorem free_quotient :
    ∃ x : LineWithOrigins J, ∃ f : FundamentalGroup (LineWithOrigins J) x →* FreeGroup ℕ,
      Surjective f := by
  classical
  have : Countable (FreeGroup ℕ) := Function.Injective.countable FreeGroup.toWord_injective
  obtain ⟨f, hf⟩ := exists_surjective_nat (FreeGroup ℕ)
  exact quotient_group _ (hf.comp (invFun_surjective (Infinite.natEmbedding J).injective))

/-- The fundamental group is nonabelian for infinitely many origins. -/
theorem not_abelian : ¬ AbelianFundamentalGroupSpace (LineWithOrigins J) := by
  intro h
  obtain ⟨p, f, hf⟩ := free_quotient (J := J)
  obtain ⟨x, y, hxy⟩ := freeGroup_not_abelian (ι := ℕ)
  obtain ⟨u, rfl⟩ := hf x
  obtain ⟨v, rfl⟩ := hf y
  exact hxy (by rw [← map_mul, h.out, map_mul])

/-- Infinitely many origins preclude finite generation of the fundamental group. -/
theorem not_fg : ¬ FinitelyGeneratedFundamentalGroupSpace (LineWithOrigins J) := by
  intro h
  obtain ⟨p, f, hf⟩ := free_quotient (J := J)
  have := h.out p
  exact freeGroup_not_fg_of_infinite (Group.fg_of_surjective (f := f) hf)

end

end LineWithOrigins

/-- A quotient free on infinitely many letters gives a first homology
quotient free abelian on those letters. -/
theorem not_fgHomology_of_freeQuotient {X : Type*} [TopologicalSpace X]
    [PathConnectedSpace X] {x : X} {f : FundamentalGroup X x →* FreeGroup ℕ}
    (hf : Function.Surjective f) : ¬ FinitelyGeneratedHomologySpace X := by
  let g := (freeGroupAbelianizationEquiv ℕ).toMonoidHom.comp
    ((Group.Abelianization.of : FreeGroup ℕ →* _).comp f)
  have hg : Function.Surjective g := (freeGroupAbelianizationEquiv ℕ).surjective.comp
    ((Group.Abelianization.surjective_of _).comp hf)
  have hl : Function.Surjective (Group.Abelianization.lift g) := by
    intro y
    obtain ⟨z, rfl⟩ := hg y
    exact ⟨Group.Abelianization.of z, Group.Abelianization.lift_apply_of g z⟩
  let F := (Group.Abelianization.lift g).comp (hurewiczH1 x).symm.toMonoidHom
  let A : SingularHomology ℤ X 1 →+ (ℕ →₀ ℤ) :=
    { toFun := fun v ↦ (F (Multiplicative.ofAdd v)).toAdd
      map_zero' := by simp
      map_add' := by intros; simp }
  let L : SingularHomology ℤ X 1 →ₗ[ℤ] (ℕ →₀ ℤ) :=
    { A with
      map_smul' := fun n v ↦
        (congrArg A (int_smul_eq_zsmul (SingularHomology ℤ X 1).isModule n v)).trans
          (map_zsmul A n v) }
  have hs : Function.Surjective L := by
    intro v
    obtain ⟨w, hw⟩ := (hl.comp (hurewiczH1 x).symm.surjective) (Multiplicative.ofAdd v)
    exact ⟨w.toAdd, congrArg Multiplicative.toAdd hw⟩
  intro h
  have := h.fg 1
  have hfin : Module.Finite ℤ (ℕ →₀ ℤ) := Module.Finite.of_surjective L hs
  have : Finite ℕ := (Module.finite_finsupp_self_iff.mp hfin).resolve_left (not_subsingleton ℤ)
  exact _root_.not_finite ℕ

/-- The countable two-level space has infinitely generated first homology. -/
theorem TwoTops.not_fgHomology : ¬ FinitelyGeneratedHomologySpace TwoTops.CountableCrown := by
  have : PathPreconnectedSpace TwoTops.CountableCrown := TwoTops.pathConnected
  have : PathConnectedSpace TwoTops.CountableCrown := PathPreconnectedSpace.pathConnectedSpace
  obtain ⟨_, hf⟩ := TwoTops.quotient (G := FreeGroup ℕ)
  exact not_fgHomology_of_freeQuotient hf

/-- Infinitely many origins preclude finite generation of integral homology. -/
theorem LineWithOrigins.not_fgHomology {J : Type*} [Infinite J] :
    ¬ FinitelyGeneratedHomologySpace (LineWithOrigins J) := by
  obtain ⟨x, _, hf⟩ := LineWithOrigins.free_quotient (J := J)
  have : Nonempty (LineWithOrigins J) := ⟨x⟩
  have : PathPreconnectedSpace (LineWithOrigins J) := WithOrigins.pathPreconnectedSpace
  have : PathConnectedSpace (LineWithOrigins J) := PathPreconnectedSpace.pathConnectedSpace
  exact not_fgHomology_of_freeQuotient hf

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.FiniteHomotopyExamples
section _Consolidated_002

/-!
# Sign triples and finite homotopy examples

The nonzero triples of signs, ordered by filling in zero coordinates, form
a simply connected finite space. Dividing by simultaneous sign reversal
gives a finite quotient with fundamental group of order two. A shrinking bouquet of
four-point circles gives a countable space in which arbitrarily small loops need not contract.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
noncomputable section

namespace TopologyByExample.SignTriples

/-- A coordinate which can be zero, positive or negative. -/
inductive Sign
  /-- A zero coordinate. -/
  | zero
  /-- The two nonzero signs. -/
  | mark (b : Bool)
  deriving DecidableEq, Fintype

open Sign

instance : PartialOrder Sign where
  le x y := x = zero ∨ x = y
  le_refl _ := Or.inr rfl
  le_trans := by
    rintro x y z (rfl | rfl) h
    · exact Or.inl rfl
    exact h
  le_antisymm := by
    rintro x y (rfl | rfl) h
    · exact (h.elim id id).symm
    rfl

private theorem bottom (u : Sign) : zero ≤ u := Or.inl rfl

private theorem persist {a b : Sign} (h : a ≤ b) (ha : a ≠ zero) : a = b :=
  (show a = zero ∨ a = b from h).resolve_left ha

private theorem stay {a b : Sign} (h : a ≤ b) (ha : a ≠ zero) : b ≠ zero :=
  (persist h ha) ▸ ha

/-- Nonzero triples of signs, ordered by filling in zeros. -/
abbrev Sheet := {v : Sign × Sign × Sign // v.1 ≠ zero ∨ v.2.1 ≠ zero ∨ v.2.2 ≠ zero}

instance : TopologicalSpace Sheet := Topology.upperSet Sheet

instance : Topology.IsUpperSet Sheet := ⟨rfl⟩

private theorem upper_subspace {s : Set Sheet} (hs : IsOpen s) : Topology.IsUpperSet s := by
  constructor
  ext U
  change IsOpen U ↔ IsUpperSet U
  rw [hs.isOpenEmbedding_subtypeVal.isOpen_iff_image_isOpen,
    Topology.IsUpperSet.isOpen_iff_isUpperSet]
  constructor
  · intro h x y hxy hx
    obtain ⟨z, hz, he⟩ := h (show x.val ≤ y.val from hxy) ⟨x, hx, rfl⟩
    exact (Subtype.ext he : z = y) ▸ hz
  rintro h _ y hxy ⟨x, hx, rfl⟩
  have hy := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs hxy x.property
  exact ⟨⟨y, hy⟩, h (show x ≤ ⟨y, hy⟩ from hxy) hx, rfl⟩

private def cap (b : Bool) : Set Sheet :=
  {v | v.val.1 ≠ zero ∨ v.val.2.1 ≠ zero ∨ v.val.2.2 = mark b}

private theorem open_cap (b : Bool) : IsOpen (cap b) := by
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  rintro x y h (hx | hx | hx)
  · exact Or.inl (stay h.1 hx)
  · exact Or.inr (Or.inl (stay h.2.1 hx))
  exact Or.inr (Or.inr ((persist h.2.2 (by simp [hx])).symm.trans hx))

private def keep (b : Bool) (z : Sign) : Sign := if z = mark b then z else zero

private theorem keep_le (b : Bool) (z : Sign) : keep b z ≤ z := by
  unfold keep
  split
  · exact le_rfl
  exact bottom _

private theorem mono_keep (b : Bool) : Monotone (keep b) := by
  intro x y h
  by_cases hx : x = zero
  · subst x
    exact (keep_le b zero).trans (bottom _)
  exact le_of_eq (congrArg _ (persist h hx))

private def fill (b : Bool) (z : Sign → Sign) (hz : z (mark b) = mark b)
    (v : cap b) : cap b :=
  let hv : v.val.val.1 ≠ zero ∨ v.val.val.2.1 ≠ zero ∨ z v.val.val.2.2 = mark b :=
    v.property.imp_right (Or.imp_right fun h ↦ (congrArg z h).trans hz)
  ⟨⟨(v.val.val.1, v.val.val.2.1, z v.val.val.2.2),
    hv.imp_right (Or.imp_right fun h ↦ by simp [h])⟩, hv⟩

private def pole (b : Bool) : cap b :=
  ⟨⟨(zero, zero, mark b), by simp⟩, Or.inr (Or.inr rfl)⟩

private theorem cap_contractible (b : Bool) : ContractibleSpace (cap b) := by
  have := upper_subspace (open_cap b)
  let f : C(cap b, cap b) :=
    ⟨fill b (keep b) (by simp [keep]),
      by
        apply Topology.IsUpperSet.monotone_iff_continuous.mp
        intro x y h
        exact ⟨h.1, h.2.1, mono_keep b h.2.2⟩⟩
  let g : C(cap b, cap b) :=
    ⟨fill b (fun _ ↦ mark b) rfl,
      by
        apply Topology.IsUpperSet.monotone_iff_continuous.mp
        intro x y h
        exact ⟨h.1, h.2.1, le_rfl⟩⟩
  have h {u v : C(cap b, cap b)} (hu : ∀ x, v x ≤ u x) : u.Homotopic v :=
    SpecializationContractions.homotopic_of_specializes fun x ↦
      Topology.IsUpperSet.specializes_iff_le.mpr (hu x)
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨pole b, ?_⟩
  have h₁ : (ContinuousMap.id _).Homotopic f := h fun _ ↦ ⟨le_rfl, le_rfl, keep_le _ _⟩
  have h₂ : g.Homotopic f := by
    refine h fun x ↦ ⟨le_rfl, le_rfl, ?_⟩
    change keep b _ ≤ mark b
    unfold keep
    split
    · exact le_of_eq (by assumption)
    exact bottom _
  exact (h₁.trans h₂.symm).trans (h fun _ ↦ ⟨bottom _, bottom _, le_rfl⟩)

private abbrev Band := ↥(cap false ∩ cap true)

private def east (b : Bool) : Band :=
  ⟨⟨(mark b, zero, zero), by simp⟩, by simp [cap]⟩

private def north (b : Bool) : Band :=
  ⟨⟨(zero, mark b, zero), by simp⟩, by simp [cap]⟩

private theorem band_join (x y : Band) (h : x ≤ y) : Joined x y := by
  have hs : y ⤳ x := (subtype_specializes_iff _ _).mpr
    (Topology.IsUpperSet.specializes_iff_le.mpr h)
  exact (hs.joinedIn (F := univ) trivial trivial).joined.symm

private theorem east_north (b c : Bool) : Joined (east b) (north c) := by
  let p : Band := ⟨⟨(mark b, mark c, zero), by simp⟩, by simp [cap]⟩
  exact (band_join (east b) p ⟨le_rfl, bottom _, le_rfl⟩).trans
    (band_join (north c) p ⟨bottom _, le_rfl, le_rfl⟩).symm

private theorem band_pc : PathConnectedSpace Band := by
  have h (v : Band) : Joined (east true) v := by
    have h₁ : v.val.val.1 ≠ zero ∨ v.val.val.2.1 ≠ zero := by
      by_contra! hn
      have h0 : v.val.val.2.2 = mark false := by simpa [cap, hn.1, hn.2] using v.property.1
      have h1 : v.val.val.2.2 = mark true := by simpa [cap, hn.1, hn.2] using v.property.2
      exact Bool.false_ne_true (Sign.mark.inj (h0.symm.trans h1))
    rcases h₁ with hx | hy
    · cases he : v.val.val.1 with
      | zero => exact (hx he).elim
      | mark b =>
        exact ((east_north true true).trans (east_north b true).symm).trans
          (band_join (east b) v ⟨le_of_eq he.symm, bottom _, bottom _⟩)
    cases he : v.val.val.2.1 with
    | zero => exact (hy he).elim
    | mark b =>
      exact (east_north true b).trans
        (band_join (north b) v ⟨bottom _, le_of_eq he.symm, bottom _⟩)
  exact ⟨⟨east true⟩, fun x y ↦ (h x).symm.trans (h y)⟩

/-- The complements of the two poles are contractible and their intersection path connected. -/
theorem simplyConnected : SimplyConnectedSpace Sheet := by
  have hu : cap false ∪ cap true = univ := by
    apply eq_univ_of_forall
    intro v
    rcases v.property with hx | hy | hz
    · exact Or.inl (Or.inl hx)
    · exact Or.inl (Or.inr (Or.inl hy))
    cases he : v.val.2.2 with
    | zero => exact (hz he).elim
    | mark b =>
      cases b
      · exact Or.inl (Or.inr (Or.inr he))
      exact Or.inr (Or.inr (Or.inr he))
  have : ContractibleSpace (cap true) := cap_contractible true
  have : ContractibleSpace (cap false) := cap_contractible false
  have : SimplyConnectedSpace (cap true) := SimplyConnectedSpace.ofContractible _
  have : SimplyConnectedSpace (cap false) := SimplyConnectedSpace.ofContractible _
  have := band_pc
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (open_cap false) (open_cap true) hu

/-- Reverse a single sign. -/
def flip : Sign → Sign
  | zero => zero
  | mark b => mark (!b)

/-- Nonzero entries stay nonzero under sign reversal. -/
theorem flip_ne {x : Sign} (h : x ≠ zero) : flip x ≠ zero := by
  cases x <;> simp_all [flip]

private theorem flip_flip (x : Sign) : flip (flip x) = x := by
  cases x <;> simp [flip]

private theorem flip_mono : Monotone flip := by
  rintro x y (rfl | rfl)
  · exact bottom _
  exact le_rfl

/-- Simultaneous sign reversal of a nonzero triple. -/
def opposite (x : Sheet) : Sheet :=
  ⟨(flip x.val.1, flip x.val.2.1, flip x.val.2.2),
    x.property.imp flip_ne (Or.imp flip_ne flip_ne)⟩

private theorem opposite_opposite (x : Sheet) : opposite (opposite x) = x := by
  apply Subtype.ext
  simp [opposite, flip_flip]

private theorem continuous_opposite : Continuous opposite := by
  apply Topology.IsUpperSet.monotone_iff_continuous.mp
  intro x y h
  exact ⟨flip_mono h.1, flip_mono h.2.1, flip_mono h.2.2⟩

private theorem incompatible {u v : Sign} (hne : u ≠ zero) (h : u ≤ v) (h' : u ≤ flip v) :
    False := by
  have he := (persist h hne).symm.trans (persist h' hne)
  have hv := stay h hne
  cases v with
  | zero => exact hv rfl
  | mark b => cases b <;> cases he

private theorem sign_cases (g : Multiplicative (ZMod 2)) :
    g = 1 ∨ g = Multiplicative.ofAdd (1 : ZMod 2) := by
  exact (zmod2_eq_zero_or_one g.toAdd).imp (fun h ↦ Multiplicative.toAdd.injective h)
    (fun h ↦ Multiplicative.toAdd.injective h)

/-- The order-two action generated by simultaneous sign reversal. -/
scoped instance signAction : MulAction (Multiplicative (ZMod 2)) Sheet where
  smul g v := if g.toAdd = 0 then v else opposite v
  one_smul v := ite_eq_left rfl
  mul_smul g h v := by
    change (if (g * h).toAdd = 0 then v else opposite v) =
      (if g.toAdd = 0 then (if h.toAdd = 0 then v else opposite v)
        else opposite (if h.toAdd = 0 then v else opposite v))
    rcases sign_cases g with rfl | rfl <;> rcases sign_cases h with rfl | rfl <;>
      simp [opposite_opposite, show (1 : ZMod 2) + 1 = 0 by decide]

/-- Nonzero sign triples modulo simultaneous reversal of all signs. -/
abbrev Space := Quotient (MulAction.orbitRel (Multiplicative (ZMod 2)) Sheet)

/-- Send a nonzero sign triple to its unordered antipodal pair. -/
def project : Sheet → Space := Quotient.mk _

/-- The sign quotient has exactly the indicated fibres. -/
theorem project_eq_iff {x y : Sheet} :
    project x = project y ↔ x = y ∨ x = opposite y := by
  unfold project
  rw [Quotient.eq'']
  change x ∈ MulAction.orbit (Multiplicative (ZMod 2)) y ↔ _
  constructor
  · rintro ⟨g, hg⟩
    rcases sign_cases g with rfl | rfl
    · exact Or.inl (hg.symm.trans (one_smul _ _))
    · exact Or.inr (hg.symm.trans (ite_eq_right one_ne_zero))
  · rintro (rfl | rfl)
    · exact ⟨1, one_smul _ _⟩
    · exact ⟨Multiplicative.ofAdd (1 : ZMod 2), ite_eq_right one_ne_zero⟩

/-- The two sign choices form a covering, locally separated by any nonzero coordinate. -/
theorem quotient_covering : IsQuotientCoveringMap project (Multiplicative (ZMod 2)) where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    rcases sign_cases g with rfl | rfl
    · simp only [one_smul]
      exact continuous_id
    · change Continuous (fun v ↦ if (1 : ZMod 2) = 0 then v else opposite v)
      simpa using continuous_opposite
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint e := by
    have ho : IsOpen (Ici e) := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici _)
    refine ⟨_, ho.mem_nhds self_mem_Ici, fun g h ↦ ?_⟩
    rcases sign_cases g with rfl | rfl
    · rfl
    obtain ⟨_, ⟨x, hx, rfl⟩, hy⟩ := h
    change e ≤ if (1 : ZMod 2) = 0 then x else opposite x at hy
    simp only [one_ne_zero, ↓reduceIte] at hy
    change e ≤ x at hx
    exfalso
    rcases e.property with he | he | he
    · exact incompatible he hx.1 hy.1
    · exact incompatible he hx.2.1 hy.2.1
    exact incompatible he hx.2.2 hy.2.2

/-- The antipodal orbit space is finite. -/
theorem finite : Finite Space := Finite.of_surjective _ quotient_covering.surjective

/-- Two different pairs are represented by positive points on different axes. -/
theorem nontrivial : Nontrivial Space := by
  let a := (east true).val
  let b := (north true).val
  refine ⟨project a, project b, fun h ↦ ?_⟩
  rcases project_eq_iff.mp h with he | he <;>
    have h' := congrArg (fun x : Sheet ↦ x.val.1) he <;>
    cases h'

/-- The orbit space has at least one point. -/
theorem nonempty : Nonempty Space := ⟨project (east true).val⟩

/-- There are at least two nonzero sign triples. -/
theorem sheet_nontrivial : Nontrivial Sheet := by
  have := nontrivial
  exact quotient_covering.surjective.nontrivial

/-- At least one nonzero sign triple exists. -/
theorem sheet_nonempty : Nonempty Sheet := ⟨(east true).val⟩

/-- The finite orbit space inherits T₀ from its covering charts. -/
theorem t0 : T0Space Space := by
  refine T0Space.of_open_cover fun x ↦ ?_
  obtain ⟨v, rfl⟩ := quotient_covering.surjective x
  obtain ⟨e, hv, he⟩ := quotient_covering.isCoveringMap.isLocalHomeomorph v
  exact ⟨e.target, by rw [he]; exact e.map_source hv, e.open_target,
    e.toHomeomorphSourceTarget.t0Space⟩

private theorem pathConnected : PathConnectedSpace Space := by
  have := simplyConnected
  exact quotient_covering.surjective.pathConnectedSpace quotient_covering.continuous

/-- The finite orbit space is path connected. -/
theorem path_connected : PathPreconnectedSpace Space :=
  ⟨pathConnected.joined⟩

/-- The fundamental group at each basepoint is cyclic of order two. -/
theorem fundamentalGroup (x : Space) :
    Nonempty (FundamentalGroup Space x ≃* Multiplicative (ZMod 2)) := by
  have := simplyConnected
  obtain ⟨v, hv⟩ := quotient_covering.surjective x
  exact ⟨(quotient_covering.fundamentalGroupEquiv (x := x) ⟨v, hv⟩).trans
    MulOpposite.opMulEquiv.symm⟩

/-- Each fundamental group is finite. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.1

/-- Each fundamental group is abelian. -/
theorem abelianFundamentalGroup : AbelianFundamentalGroupSpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.1

/-- Sign reversal represents an element of order two. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.1

/-- The integral first homology has an element of order two. -/
theorem not_torsionFreeHomology : ¬TorsionFreeHomologySpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.2.2.1

end TopologyByExample.SignTriples

namespace TopologyByExample.FiniteCircleEarring

/-- A sequence of four-point circles with one closed point in common. -/
inductive Space
  /-- The common closed point. -/
  | hub
  /-- The other closed point of each circle. -/
  | tip (n : ℕ)
  /-- The first isolated point of each circle. -/
  | left (n : ℕ)
  /-- The second isolated point of each circle. -/
  | right (n : ℕ)
  deriving DecidableEq

open Space

instance : Countable Space := by
  let f : Space → Unit ⊕ ℕ ⊕ ℕ ⊕ ℕ
    | hub => .inl ()
    | tip n => .inr (.inl n)
    | left n => .inr (.inr (.inl n))
    | right n => .inr (.inr (.inr n))
  exact Function.Injective.countable (f := f) (by
    rintro (_ | _ | _ | _) (_ | _ | _ | _) <;> simp [f])

instance : Infinite Space := Infinite.of_injective tip (fun _ _ h ↦ tip.inj h)

instance : TopologicalSpace Space where
  IsOpen U := (∀ n, hub ∈ U ∨ tip n ∈ U → left n ∈ U ∧ right n ∈ U) ∧
    (hub ∈ U → Uᶜ.Finite)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨fun n hn ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨hl, hr⟩ := hu.1 n (hn.imp And.left And.left)
      obtain ⟨hl', hr'⟩ := hv.1 n (hn.imp And.right And.right)
      exact ⟨⟨hl, hl'⟩, hr, hr'⟩
    rw [compl_inter]
    exact (hu.2 h.1).union (hv.2 h.2)
  isOpen_sUnion S hs := by
    constructor
    · intro n hn
      obtain ⟨U, hu, h⟩ : ∃ U ∈ S, hub ∈ U ∨ tip n ∈ U := by
        rcases hn with ⟨U, hu, h⟩ | ⟨U, hu, h⟩
        · exact ⟨U, hu, Or.inl h⟩
        exact ⟨U, hu, Or.inr h⟩
      exact ⟨⟨U, hu, (hs U hu).1 n h |>.1⟩, U, hu, (hs U hu).1 n h |>.2⟩
    rintro ⟨U, hu, h⟩
    exact ((hs U hu).2 h).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hu))

/-- The bouquet has countably infinitely many points. -/
theorem countablyInfinite : Cardinal.mk Space = Cardinal.aleph0 := Cardinal.mk_eq_aleph0 _

private def block (n : ℕ) : Set Space := {tip n, left n, right n}

private theorem open_block (n : ℕ) : IsOpen (block n) := by
  refine ⟨fun m h ↦ ?_, by simp [block]⟩
  have : m = n := by simpa [block] using h
  simp [this, block]

private theorem mem_block (x : Space) (hx : x ≠ hub) : ∃ n, x ∈ block n := by
  cases x with
  | hub => contradiction
  | tip n | left n | right n => exact ⟨n, by simp [block]⟩

private theorem compact_of_hub {K : Set Space} (h : hub ∈ K) : IsCompact K := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U hu hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov h)
  have hf : (K \ U i).Finite := ((hu i).2 hi).subset fun _ hx ↦ hx.2
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover U hu
    (show K \ U i ⊆ ⋃ j, U j from sdiff_subset.trans hcov)
  refine ⟨insert i s, fun x hx ↦ ?_⟩
  by_cases hxi : x ∈ U i
  · exact mem_biUnion (Finset.mem_insert_self _ _) hxi
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hs ⟨hx, hxi⟩)
  exact mem_biUnion (Finset.mem_insert_of_mem hj) hxj

private theorem finite_of_compact {K : Set Space} (h : IsCompact K) (hh : hub ∉ K) :
    K.Finite := by
  have hc : K ⊆ ⋃ n, block n := fun x hx ↦
    mem_iUnion.mpr (mem_block x (fun he ↦ hh (he ▸ hx)))
  obtain ⟨s, hs⟩ := h.elim_finite_subcover block open_block hc
  exact (s.finite_toSet.biUnion fun n _ ↦ show (block n).Finite by
    unfold block
    exact toFinite _).subset hs

/-- Every set containing the centre is compact. -/
theorem compact : CompactSpace Space := ⟨compact_of_hub (mem_univ _)⟩

/-- Compact sets are finite or contain the centre, and this condition is stable
under binary intersections. -/
theorem coherent : CoherentSpace Space := by
  refine ⟨fun K L hk _ hl _ ↦ ?_⟩
  by_cases hK : hub ∈ K
  · by_cases hL : hub ∈ L
    · exact compact_of_hub ⟨hK, hL⟩
    exact ((finite_of_compact hl hL).subset inter_subset_right).isCompact
  exact ((finite_of_compact hk hK).subset inter_subset_left).isCompact

/-- Compact open sets form a basis at the centre and on the finite branches. -/
theorem compactOpenBasis : PrespectralSpace Space := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx hu ↦ ?_⟩
  by_cases h : x = hub
  · exact ⟨U, ⟨hu, compact_of_hub (h ▸ hx)⟩, hx, subset_rfl⟩
  obtain ⟨n, hn⟩ := mem_block x h
  have hf : (block n).Finite := by unfold block; exact toFinite _
  exact ⟨U ∩ block n, ⟨hu.inter (open_block n), (hf.subset inter_subset_right).isCompact⟩,
    ⟨hx, hn⟩, inter_subset_left⟩

/-- Three rounds of deleting isolated points suffice. -/
theorem rank : FiniteCantorBendixsonRankSpace Space := by
  let D := cbDerivedSet (univ : Set Space)
  have h {x : Space} (hx : IsOpen ({x} : Set Space)) : x ∉ D := by
    intro hn
    obtain ⟨y, hy, _, hne⟩ := mem_closure_iff.mp hn.2 _ hx rfl
    exact hne hy
  have hl (n : ℕ) : left n ∉ D := h ⟨by simp, by simp⟩
  have hr (n : ℕ) : right n ∉ D := h ⟨by simp, by simp⟩
  have hh {x : Space} (hx : x ∈ cbDerivedSet D) : x = hub := by
    by_contra hn
    obtain ⟨n, hn⟩ := mem_block _ hn
    obtain ⟨y, hy, hyd, hne⟩ := mem_closure_iff.mp hx.2 _ (open_block n) hn
    simp only [block, mem_insert_iff, mem_singleton_iff] at hn hy
    rcases hn with rfl | rfl | rfl
    · rcases hy with rfl | rfl | rfl
      · exact hne rfl
      · exact hl _ hyd
      exact hr _ hyd
    · exact hl _ hx.1
    exact hr _ hx.1
  refine ⟨3, eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  change x ∈ cbDerivedSet (cbDerivedSet D) at hx
  obtain ⟨y, _, hy, hne⟩ := mem_closure_iff.mp hx.2 _ isOpen_univ trivial
  exact hne ((hh hy).trans (hh hx.1).symm)

open TwoTops

private abbrev G := Multiplicative (ZMod 2)

private def other : G := Multiplicative.ofAdd 1

private theorem other_ne : other ≠ 1 := fun h ↦ one_ne_zero
  (show (1 : ZMod 2) = 0 from congrArg Multiplicative.toAdd h)

private def branch (n : ℕ) : TwoTops G → Space
  | a => left n
  | b => right n
  | TwoTops.lower i => if i = 1 then hub else tip n

private def collapse (n : ℕ) : Space → TwoTops G
  | hub => lower 1
  | tip m => if m = n then lower other else lower 1
  | left m => if m = n then a else lower 1
  | right m => if m = n then b else lower 1

private theorem retract (n : ℕ) : Function.LeftInverse (collapse n) (branch n) := by
  rintro (_ | _ | i)
  · simp [branch, collapse]
  · simp [branch, collapse]
  rcases SignTriples.sign_cases i with rfl | he
  · simp [branch, collapse]
  change i = other at he
  simp [he, branch, collapse, other_ne]

private theorem continuous_branch (n : ℕ) : Continuous (branch n) := by
  apply continuous_def.mpr
  intro U hu i hi
  change (if i = 1 then hub else tip n) ∈ U at hi
  apply hu.1 n
  split at hi
  · exact Or.inl hi
  exact Or.inr hi

private theorem continuous_collapse (n : ℕ) : Continuous (collapse n) := by
  apply continuous_def.mpr
  intro U hu
  constructor
  · intro m hm
    by_cases h : m = n
    · subst m
      rcases hm with hm | hm
      · simpa [collapse] using hu 1 hm
      have hi : lower other ∈ U := by simpa [collapse] using hm
      simpa [collapse] using hu other hi
    simpa [collapse, h] using (show lower (1 : G) ∈ U by simpa [collapse, h] using hm)
  intro hh
  have hf : (block n).Finite := by unfold block; exact toFinite _
  refine hf.subset fun x hx ↦ ?_
  by_contra hn
  apply hx
  change lower 1 ∈ U at hh
  cases x with
  | hub => exact hh
  | tip m | left m | right m =>
    have hm : m ≠ n := by simpa [block] using hn
    simpa [collapse, hm] using hh

/-- The circles join all points to the centre. -/
theorem pathConnected : PathPreconnectedSpace Space := by
  have h : PathPreconnectedSpace (TwoTops G) := TwoTops.pathConnected
  have hj (n : ℕ) (x : TwoTops G) : Joined hub (branch n x) := by
    have he : branch n (lower 1) = hub := by simp [branch]
    exact he ▸ (h.joined (lower 1) x).map (continuous_branch n)
  have hh (v : Space) : Joined hub v := by
    cases v with
    | hub => exact Joined.refl _
    | tip n => simpa [branch, other_ne] using hj n (lower other)
    | left n => exact hj n a
    | right n => exact hj n b
  exact ⟨fun x y ↦ (hh x).symm.trans (hh y)⟩

/-- Every neighbourhood of the centre contains an entire branch and its
essential loop survives under the retraction to that branch. -/
theorem not_semiSimple : ¬LocalHomotopy.SemiSimple Space := by
  intro h
  obtain ⟨V, hv, hc⟩ := h hub
  obtain ⟨U, hu, ho, hh⟩ := mem_nhds_iff.mp hv
  have hf : (tip ⁻¹' Uᶜ).Finite := (ho.2 hh).preimage fun _ _ _ _ he ↦ tip.inj he
  obtain ⟨n, hn⟩ := hf.exists_notMem
  have ht : tip n ∈ U := by simpa using hn
  have hi : ∀ v, branch n v ∈ V := by
    rintro (_ | _ | i)
    · exact hu (ho.1 n (Or.inl hh)).1
    · exact hu (ho.1 n (Or.inl hh)).2
    apply hu
    simp only [branch]
    split <;> assumption
  have hs : Subsingleton (FundamentalGroup (TwoTops G) (lower 1)) := by
    apply LocalHomotopy.subsingleton_of_loops
    intro p
    apply LocalHomotopy.contract_section ⟨branch n, continuous_branch n⟩
      ⟨collapse n, continuous_collapse n⟩ (retract n) (lower 1) V _ p (fun _ ↦ hi _)
    change ∀ q : Path (branch n (lower 1)) (branch n (lower 1)),
      (∀ t, q t ∈ V) → q.Homotopic (Path.refl (branch n (lower 1)))
    rw [show branch n (lower 1) = hub by simp [branch]]
    exact hc
  have : PathPreconnectedSpace (TwoTops G) := TwoTops.pathConnected
  have : PathConnectedSpace (TwoTops G) := PathPreconnectedSpace.pathConnectedSpace
  let e := FundamentalGroup.fundamentalGroupMulEquivOfPathConnected
    (X := TwoTops G) (x₀ := a) (x₁ := lower 1)
  have : Subsingleton (FundamentalGroup (TwoTops G) a) := e.injective.subsingleton
  obtain ⟨f, hf⟩ := TwoTops.quotient (G := G)
  exact other_ne (hf.subsingleton.elim _ _)

end TopologyByExample.FiniteCircleEarring

namespace TopologyByExample.FiniteOpens

variable {X : Type*} [TopologicalSpace X]

/-- The number of open sets bounds the order of a shrinking of every finite open cover. -/
theorem finiteDimensional (h : Finite (Opens X)) : FiniteDimensionalSpace X := by
  classical
  refine ⟨Nat.card (Opens X), fun m U hu hc ↦ ?_⟩
  let u : Fin m → Opens X := fun i ↦ ⟨U i, hu i⟩
  choose f hf using fun p : range u ↦ p.property
  let V : Fin m → Set X := fun i ↦ if i ∈ range f then U i else ∅
  refine ⟨V, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · unfold V
    split
    · exact hu i
    exact isOpen_empty
  · unfold V
    split
    · exact subset_rfl
    exact empty_subset _
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x)
    let p : range u := ⟨u i, i, rfl⟩
    have he : U (f p) = U i := congrArg (fun v : Opens X ↦ v.carrier) (hf p)
    have hr : f p ∈ range f := ⟨p, rfl⟩
    exact mem_iUnion.mpr ⟨f p, by simp only [V, hr, ↓reduceIte, he, hi]⟩
  have sub : {i | x ∈ V i} ⊆ range f := by
    intro i hi
    by_contra hn
    simp only [V, mem_ofPred_eq, hn, ↓reduceIte, notMem_empty] at hi
  calc
    _ ≤ (range f).ncard := ncard_le_ncard sub
    _ ≤ Nat.card (range u) := by
      rw [← image_univ]
      exact (ncard_image_le (toFinite _)).trans (ncard_le_card _)
    _ ≤ Nat.card (Opens X) := Nat.card_le_card_of_injective Subtype.val Subtype.val_injective
    _ ≤ _ := Nat.le_succ _

/-- Points with a fixed membership pattern in the open sets form an indiscrete subspace. -/
theorem countableDimensional (h : Finite (Opens X)) : CountableDimensionalSpace X := by
  classical
  let f : X → Set (Opens X) := fun x ↦ {U | x ∈ U}
  obtain ⟨g, hg⟩ := exists_surjective_nat (Set (Opens X))
  let A : ℕ → Set X := fun n ↦ {x | f x = g n}
  refine ⟨A, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨i, hi⟩ := hg (f x)
    exact mem_iUnion.mpr ⟨i, hi.symm⟩
  have : IndiscreteTopology (A n) := by
    apply IndiscreteTopology.of_forall_inseparable
    intro x y
    apply IsInducing.subtypeVal.inseparable_iff.mp
    apply inseparable_iff_forall_isOpen.mpr
    intro U hu
    have he : f x.val = f y.val := x.property.trans y.property.symm
    exact Set.ext_iff.mp he ⟨U, hu⟩
  infer_instance

end TopologyByExample.FiniteOpens

namespace TopologyByExample.SignTriples

open Sign

private def axis (i : Fin 3) : Sheet :=
  ⟨(if i = 0 then mark true else zero, if i = 1 then mark true else zero,
    if i = 2 then mark true else zero), by fin_cases i <;> decide⟩

private def corner : Sheet := ⟨(mark true, mark true, mark true), by simp⟩

private def active (i : Fin 3) : Set Sheet :=
  {v | (i = 0 ∧ v.val.1 ≠ zero) ∨ (i = 1 ∧ v.val.2.1 ≠ zero) ∨
    (i = 2 ∧ v.val.2.2 ≠ zero)}

private theorem active_open (i : Fin 3) : IsOpen (active i) := by
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  rintro x y h (⟨he, hx⟩ | ⟨he, hx⟩ | ⟨he, hx⟩)
  · exact Or.inl ⟨he, stay h.1 hx⟩
  · exact Or.inr (Or.inl ⟨he, stay h.2.1 hx⟩)
  exact Or.inr (Or.inr ⟨he, stay h.2.2 hx⟩)

private theorem axis_unique (i j : Fin 3) (h : project (axis i) ∈ project '' active j) :
    j = i := by
  obtain ⟨v, hv, he⟩ := h
  rcases project_eq_iff.mp he with he | he <;> subst v <;> fin_cases i <;>
    simpa [active, axis, opposite, flip] using hv

private theorem below_corner (i : Fin 3) : axis i ≤ corner := by
  fin_cases i
  · exact ⟨le_rfl, bottom _, bottom _⟩
  · exact ⟨bottom _, le_rfl, bottom _⟩
  exact ⟨bottom _, bottom _, le_rfl⟩

/-- The three coordinate opens force a triple intersection in every shrinking. -/
theorem not_dimAtMostOne : ¬DimAtMostOneSpace Space := by
  intro h
  have hc : (⋃ i, project '' active i) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨v, rfl⟩ := quotient_covering.surjective x
    rcases v.property with h₁ | h₂ | h₃
    · exact mem_iUnion.mpr ⟨0, v, Or.inl ⟨rfl, h₁⟩, rfl⟩
    · exact mem_iUnion.mpr ⟨1, v, Or.inr (Or.inl ⟨rfl, h₂⟩), rfl⟩
    exact mem_iUnion.mpr ⟨2, v, Or.inr (Or.inr ⟨rfl, h₃⟩), rfl⟩
  obtain ⟨V, hv, hs, hcov, hord⟩ := h.out 3 (fun i ↦ project '' active i)
    (fun i ↦ quotient_covering.isCoveringMap.isOpenMap _ (active_open i)) hc
  have hall : {i | project corner ∈ V i} = univ := by
    apply eq_univ_of_forall
    intro i
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ (project (axis i)))
    obtain rfl := axis_unique i j (hs j hj)
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp
      ((hv _).preimage quotient_covering.continuous) (below_corner _) hj
  have hl := hord (project corner)
  rw [hall, ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] at hl
  omega

/-- The fully supported positive triple specialises to a distinct axial pair. -/
theorem not_t1 : ¬T1Space Space := by
  intro h
  have he : project corner = project (axis 0) :=
    specializes_iff_eq.mp ((Topology.IsUpperSet.specializes_iff_le.mpr
      (below_corner 0)).map quotient_covering.continuous)
  have hi : project (axis 0) ∈ project '' active 1 :=
    ⟨corner, Or.inr (Or.inl ⟨rfl, by simp [corner]⟩), he⟩
  exact one_ne_zero (axis_unique 0 1 hi)

end TopologyByExample.SignTriples

end
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SignSphereHomotopy
section _Consolidated_003

/-!
# Higher homotopy of the finite sign spaces

Adapted from Evgenii Pavlov's `TopologyByExample.OpenProblems.Solutions.SphereSigns`.
We use his coordinate extension and relative homotopy arguments with triples
of signs in place of signed supports. The extension result also detects
higher homotopy in the antipodal quotient by lifting along the double cover.

The original proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
This adaptation was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Metric
open scoped unitInterval
noncomputable section

namespace TopologyByExample.SignTriples

open Sign Topology.IsUpperSet

private abbrev E := EuclideanSpace ℝ (Fin 3)
private abbrev S := EuclSphere 2

private def coordAt (x : Sheet) (i : Fin 3) : Sign :=
  if i = 0 then x.val.1 else if i = 1 then x.val.2.1 else x.val.2.2

private theorem le_iff_coord (x y : Sheet) :
    x ≤ y ↔ ∀ i, coordAt x i ≤ coordAt y i := by
  constructor
  · intro h i
    fin_cases i
    · exact h.1
    · exact h.2.1
    exact h.2.2
  intro h
  exact ⟨h 0, h 1, h 2⟩

private def sgn (x : ℝ) : Sign :=
  if 0 < x then mark true else if 0 < -x then mark false else zero

private theorem sgn_pos (x : ℝ) : sgn x = mark true ↔ 0 < x := by
  unfold sgn
  split_ifs <;> simp_all

private theorem sgn_neg (x : ℝ) : sgn x = mark false ↔ 0 < -x := by
  unfold sgn
  split_ifs <;> simp_all
  linarith

private theorem sgn_zero (x : ℝ) : sgn x = zero ↔ x = 0 := by
  unfold sgn
  split_ifs <;> simp_all <;> linarith

private def triple (x : EuclSphere 2) : Sheet :=
  ⟨(sgn (x.val 0), sgn (x.val 1), sgn (x.val 2)), by
    by_contra! h
    have hz : x.val = 0 := by
      ext i
      fin_cases i
      · exact (sgn_zero _).mp h.1
      · exact (sgn_zero _).mp h.2.1
      exact (sgn_zero _).mp h.2.2
    have hn := mem_sphere_zero_iff_norm.mp x.property
    simp [hz] at hn⟩

private theorem read_triple (x : S) (i : Fin 3) : coordAt (triple x) i = sgn (x.val i) := by
  fin_cases i <;> rfl

private theorem continuous_triple : Continuous triple := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  have ho (i : Fin 3) : IsOpen {y : S | coordAt (triple x) i ≤ coordAt (triple y) i} := by
    have h : Continuous fun y : S ↦ y.val i :=
      (PiLp.continuous_apply 2 (fun _ : Fin 3 ↦ ℝ) i).comp continuous_subtypeVal
    simp only [read_triple]
    cases hx : sgn (x.val i) with
    | zero =>
      have hz (t : Sign) : zero ≤ t := Or.inl rfl
      simp [hz]
    | mark b =>
      have he (t : Sign) : mark b ≤ t ↔ t = mark b := by
        change mark b = zero ∨ mark b = t ↔ _
        simp [eq_comm]
      simp only [he]
      cases b
      · simp only [sgn_neg]
        exact isOpen_lt continuous_const h.neg
      simp only [sgn_pos]
      exact isOpen_lt continuous_const h
  have hi := isOpen_iInter_of_finite ho
  refine Filter.mem_of_superset (hi.mem_nhds
    (mem_iInter.mpr (fun i ↦ le_refl (coordAt (triple x) i)))) ?_
  exact fun y hy ↦ isOpen_iff_isUpperSet.mp hu ((le_iff_coord _ _).mpr (mem_iInter.mp hy)) hx

/-- Record the three signs of a point of the two-sphere. -/
def signMap : C(EuclSphere 2, Sheet) := ⟨triple, continuous_triple⟩

private def representative : Sign → ℝ
  | zero => 0
  | mark true => 1
  | mark false => -1

private theorem sgn_rep (s : Sign) : sgn (representative s) = s := by
  cases s with
  | zero => simp [representative, sgn]
  | mark b => cases b <;> norm_num [representative, sgn]

variable {A : Type} [MetricSpace A] {D : Set A}

private theorem part (hd : IsClosed D) (hn : D.Nonempty) {f : A → ℝ}
    (hf : ContinuousOn f D) (ho : IsOpen {x | 0 < f x}) :
    ∃ g : C(A, ℝ), (∀ x ∈ D, g x = max (f x) 0) ∧
      (∀ x, 0 < f x → 0 < g x) ∧ ∀ x, f x ≤ 0 → g x = 0 := by
  let Z := {x | 0 < f x}ᶜ
  let K := D ∪ Z
  have hk : IsClosed K := hd.union ho.isClosed_compl
  have hne : K.Nonempty := hn.mono subset_union_left
  have hc : ContinuousOn (fun x ↦ max (f x) 0) K := by
    refine (hf.sup (continuousOn_const (c := (0 : ℝ)))).union_of_isClosed ?_ hd ho.isClosed_compl
    exact continuousOn_const.congr fun _ hx ↦ max_eq_right (le_of_not_gt hx)
  let F : C(K, ℝ) := ⟨_, continuousOn_iff_continuous_domRestrict.mp hc⟩
  obtain ⟨G, he⟩ := ContinuousMap.exists_restrict_eq hk F
  let g : C(A, ℝ) := ⟨fun x ↦ |G x| + infDist x K,
    G.continuous.abs.add (continuous_infDist_pt _)⟩
  have eq (x : A) (hx : x ∈ K) : g x = max (f x) 0 := by
    have e : G x = max (f x) 0 := DFunLike.congr_fun he ⟨x, hx⟩
    change |G x| + infDist x K = _
    rw [e, infDist_zero_of_mem hx, add_zero, abs_of_nonneg (le_max_right _ _)]
  refine ⟨g, fun x hx ↦ eq x (.inl hx), ?_, ?_⟩
  · intro x hx
    by_cases h : x ∈ K
    · rw [eq x h, max_eq_left hx.le]
      exact hx
    exact add_pos_of_nonneg_of_pos (abs_nonneg _) ((hk.notMem_iff_infDist_pos hne).mp h)
  · intro x hx
    exact (eq x (.inr (not_lt.mpr hx))).trans (max_eq_right hx)

private theorem coord (hd : IsClosed D) (hn : D.Nonempty) {f : A → ℝ}
    (hf : ContinuousOn f D) (hp : IsOpen {x | 0 < f x}) (hm : IsOpen {x | 0 < -f x}) :
    ∃ g : C(A, ℝ), EqOn g f D ∧ ∀ x,
      (0 < g x ↔ 0 < f x) ∧ (0 < -g x ↔ 0 < -f x) := by
  obtain ⟨p, ep, pp, zp⟩ := part hd hn hf hp
  obtain ⟨m, em, pm, zm⟩ := part hd hn hf.neg hm
  refine ⟨p - m, ?_, fun x ↦ ?_⟩
  · intro x hx
    change p x - m x = f x
    rw [ep x hx, em x hx, Pi.neg_apply]
    rcases le_total 0 (f x) with h | h
    · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), sub_zero]
    · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h), zero_sub, neg_neg]
  · simp only [ContinuousMap.sub_apply]
    rcases lt_trichotomy 0 (f x) with h | h | h
    · have := pp x h
      rw [zm x (neg_nonpos.mpr h.le)]
      constructor <;> constructor <;> intro <;> linarith
    · rw [zp x h.ge, zm x (neg_nonpos.mpr h.le)]
      simp [h.symm]
    · have := pm x (neg_pos.mpr h)
      rw [zp x h.le]
      constructor <;> constructor <;> intro <;> linarith

private theorem eq_of_coord (v w : Sheet) (h : ∀ i, coordAt v i = coordAt w i) : v = w :=
  le_antisymm ((le_iff_coord _ _).mpr fun i ↦ (h i).le)
    ((le_iff_coord _ _).mpr fun i ↦ (h i).ge)

/-- Lift a continuous map to the sign space to a sphere-valued map, keeping
a prescribed lift on a nonempty closed subset of a metric space. -/
theorem lift (hd : IsClosed D) (hn : D.Nonempty) (u : C(A, Sheet))
    (v : A → EuclSphere 2) (hv : ContinuousOn v D) (he : ∀ a ∈ D, signMap (v a) = u a) :
    ∃ g : C(A, EuclSphere 2), EqOn g v D ∧ ∀ a, signMap (g a) = u a := by
  classical
  let f (a : A) : E := if a ∈ D then (v a).val
    else WithLp.toLp 2 (fun i ↦ representative (coordAt (u a) i))
  have ev (a : A) (ha : a ∈ D) : f a = (v a).val := ite_eq_left ha
  have hf : ContinuousOn f D := (continuous_subtypeVal.comp_continuousOn hv).congr ev
  have ef (a : A) (i : Fin 3) : sgn (f a i) = coordAt (u a) i := by
    by_cases ha : a ∈ D
    · rw [ev _ ha, ← he a ha]
      exact (read_triple _ i).symm
    rw [show f a = _ from ite_eq_right ha]
    exact sgn_rep _
  have ho (i : Fin 3) (b : Bool) : IsOpen {a | sgn (f a i) = mark b} := by
    have h : IsOpen {x : Sheet | coordAt x i = mark b} := by
      apply isOpen_iff_isUpperSet.mpr
      intro x y h hx
      have hi : coordAt x i = zero ∨ coordAt x i = coordAt y i := (le_iff_coord _ _).mp h i
      exact (hi.resolve_left (by simp [show coordAt x i = mark b from hx])).symm.trans hx
    simp only [ef]
    exact h.preimage u.continuous
  choose w ew hw using fun i : Fin 3 ↦ coord hd hn
    (f := fun a ↦ f a i)
    ((PiLp.continuous_apply 2 (fun _ : Fin 3 ↦ ℝ) i).comp_continuousOn hf)
    (by simpa only [sgn_pos] using ho i true) (by simpa only [sgn_neg] using ho i false)
  let W (a : A) : E := WithLp.toLp 2 (fun i ↦ w i a)
  have hW : Continuous W := (PiLp.continuous_toLp 2 (fun _ : Fin 3 ↦ ℝ)).comp
    (continuous_pi fun i ↦ (w i).continuous)
  have hnW (a : A) : 0 < ‖W a‖ := by
    refine norm_pos_iff.mpr ?_
    intro h
    have hz (i : Fin 3) : coordAt (u a) i = zero := by
      have e : w i a = 0 := congrArg (fun v : E ↦ v i) h
      have h₁ := (hw i a).1
      have h₂ := (hw i a).2
      rw [e] at h₁ h₂
      rw [← ef, sgn_zero]
      exact le_antisymm (le_of_not_gt (fun hp ↦ (lt_irrefl _) (h₁.mpr hp)))
        (le_of_not_gt (fun hn ↦ by simpa using h₂.mpr (neg_pos.mpr hn)))
    exact (u a).property.elim (fun h ↦ h (hz 0))
      (fun h ↦ h.elim (fun h ↦ h (hz 1)) (fun h ↦ h (hz 2)))
  let g : C(A, S) := ⟨fun a ↦ ⟨‖W a‖⁻¹ • W a, mem_sphere_zero_iff_norm.mpr (by
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr (hnW a)),
        inv_mul_cancel₀ (hnW a).ne'])⟩,
    ((hW.norm.inv₀ (fun a ↦ (hnW a).ne')).smul hW).subtype_mk _⟩
  refine ⟨g, ?_, fun a ↦ eq_of_coord _ _ fun i ↦ ?_⟩
  · intro a ha
    have eq : W a = f a := by ext i; exact ew i ha
    apply Subtype.ext
    change ‖W a‖⁻¹ • W a = (v a).val
    rw [eq, ev a ha, mem_sphere_zero_iff_norm.mp (v a).property, inv_one, one_smul]
  rw [← ef a i]
  change coordAt (triple (g a)) i = _
  rw [read_triple]
  change sgn (‖W a‖⁻¹ * w i a) = _
  have hp := inv_pos.mpr (hnW a)
  simp only [sgn, ← mul_neg, mul_pos_iff_of_pos_left hp, (hw i a).1, (hw i a).2]

private theorem reflects [Nonempty A] (hd : IsClosed D) {u v : C(A, S)} {b : S}
    (hu : ∀ x ∈ D, u x = b) (hv : ∀ x ∈ D, v x = b)
    (h : (signMap.comp u).HomotopicRel (signMap.comp v) D) : u.HomotopicRel v D := by
  classical
  obtain ⟨H⟩ := h
  let B := {p : I × A | p.1 = 0}
  let C := {p : I × A | p.1 = 1}
  let T := (Prod.snd : I × A → A) ⁻¹' D
  let F (p : I × A) := if p.1 = 1 then v p.2 else u p.2
  have hB : IsClosed B := isClosed_singleton.preimage continuous_fst
  have hC : IsClosed C := isClosed_singleton.preimage continuous_fst
  have hT : IsClosed T := hd.preimage continuous_snd
  have eB (p : I × A) (hp : p ∈ B) : F p = u p.2 := by
    simp [F, show p.1 = 0 from hp]
  have eC (p : I × A) (hp : p ∈ C) : F p = v p.2 :=
    ite_eq_left (show p.1 = 1 from hp)
  have eT (p : I × A) (hp : p ∈ T) : F p = u p.2 := by
    simp [F, hu _ hp, hv _ hp]
  have hf : ContinuousOn F (B ∪ T ∪ C) :=
    ((u.continuous.comp continuous_snd).continuousOn.congr (fun p hp ↦
      Or.elim hp (eB p) (eT p))).union_of_isClosed
        ((v.continuous.comp continuous_snd).continuousOn.congr eC) (hB.union hT) hC
  have eq : ∀ p ∈ B ∪ T ∪ C, signMap (F p) = H.toContinuousMap p := by
    rintro ⟨t,x⟩ ((ht | hx) | ht)
    · rw [eB _ ht, show t = 0 from ht]
      exact (H.map_zero_left x).symm
    · rw [eT _ hx]
      exact (H.prop' t x hx).symm
    · rw [eC _ ht, show t = 1 from ht]
      exact (H.map_one_left x).symm
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨g, eg, -⟩ := lift ((hB.union hT).union hC)
    ⟨(0, a), .inl (.inl rfl)⟩ H.toContinuousMap F hf eq
  exact ⟨{
    toContinuousMap := g
    map_zero_left := fun x ↦ (eg (.inl (.inl rfl))).trans (eB (0,x) rfl)
    map_one_left := fun x ↦ (eg (.inr rfl)).trans (eC (1,x) rfl)
    prop' := fun t x hx ↦ (eg (.inl (.inr hx))).trans (eT (t,x) hx) }⟩

/-- Nonzero triples of signs retain nontrivial higher homotopy of the two-sphere. -/
theorem not_aspherical : ¬AsphericalSpace Sheet := by
  intro he
  apply CWManifolds.sphere_not_aspherical
  refine ⟨fun b n hn ↦ ⟨fun p r ↦ ?_⟩⟩
  refine Quotient.inductionOn₂ p r fun u v ↦ Quotient.sound ?_
  let proj (w : GenLoop (Fin n) S b) : GenLoop (Fin n) Sheet (signMap b) :=
    ⟨signMap.comp w.val, fun t ht ↦ congrArg signMap (w.property t ht)⟩
  have eq := (he.out (signMap b) n hn).elim
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (signMap b)) (proj u))
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (signMap b)) (proj v))
  have hd : IsClosed (Cube.boundary (Fin n)) := by
    have h : Cube.boundary (Fin n) =
        ⋃ i : Fin n, (fun x : Fin n → I ↦ x i) ⁻¹' {0, 1} := by
      ext x
      simp [Cube.boundary]
    rw [h]
    exact isClosed_iUnion_of_finite fun i ↦ (Set.toFinite _).isClosed.preimage (continuous_apply i)
  exact reflects hd u.property v.property (Quotient.exact eq)

/-- A covering space of an aspherical space would itself be aspherical. -/
theorem quotient_not_aspherical : ¬AsphericalSpace Space := fun _ ↦
  not_aspherical (CWManifolds.aspherical_of_isCoveringMap_aspherical
    quotient_covering.isCoveringMap)

end TopologyByExample.SignTriples

end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.WeakSphere
section _Consolidated_004

/-!
# From nullhomotopies of spheres to based homotopy groups

A sphere map that extends over the ball contracts relative to any chosen
point: take the straight segments to that point in the ball. This turns an
unbased hypothesis on sphere maps into the vanishing of based homotopy groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Metric Topology TopologicalSpace
open scoped OnePoint unitInterval

namespace TopologyByExample.LocalHomotopy

variable {X : Type*} [TopologicalSpace X]

private theorem segment_to_point {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {A : Type*} [TopologicalSpace A] {B : Set A} (v : C(A, closedBall (0 : E) 1))
    (w : closedBall (0 : E) 1) (hw : ∀ a ∈ B, v a = w) :
    v.HomotopicRel (ContinuousMap.const _ w) B := by
  refine ⟨{
    toFun := fun p ↦ ⟨p.1.val • (w : E) + (1 - p.1.val) • (v p.2 : E), ?_⟩
    continuous_toFun := ?_
    map_zero_left := fun a ↦ Subtype.ext (by simp)
    map_one_left := fun a ↦ Subtype.ext (by simp)
    prop' := ?_
  }⟩
  · exact convex_closedBall _ _ w.property (v p.2).property p.1.property.1
      (sub_nonneg.2 p.1.property.2) (add_sub_cancel _ _)
  · fun_prop
  · intro t a ha
    apply Subtype.ext
    change (t : ℝ) • (w : E) + (1 - (t : ℝ)) • (v a : E) = (v a : E)
    rw [hw a ha, ← add_smul, add_sub_cancel, one_smul]

private theorem based (h : WeakContractible X) (x : X) (n : ℕ) [NeZero n]
    (p : GenLoop (Fin n) X x) : GenLoop.Homotopic p GenLoop.const := by
  let e : OnePoint (Fin n → ℝ) ≃ₜ sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1 :=
    onePointEquivSphereOfFinrankEq (by simp)
  let q := CubeBoundary.cubicalSphere (Fin n)
  have hq := IsQuotientMap.of_surjective_continuous
    (CubeBoundary.cubicalSphere_surjective (Fin n)) q.continuous
  have hfac : Function.FactorsThrough p.val q := by
    intro a b hab
    obtain rfl | ⟨ha, hb⟩ := CubeBoundary.eq_or_boundary_of_cubicalSphere_eq (Fin n) hab
    · rfl
    exact (p.property _ ha).trans (p.property _ hb).symm
  let g := (hq.lift p.val hfac).comp e.symm.toContinuousMap
  obtain ⟨y, hy⟩ := h.2 n g
  obtain ⟨F, hF⟩ := SphereExtension.exists_extension_of_nullhomotopic ⟨e ∞⟩ g y hy
  let v := SphereExtension.inclusion.comp (e.toContinuousMap.comp q)
  let w := SphereExtension.inclusion (e ∞)
  have hw : ∀ a ∈ Cube.boundary (Fin n), v a = w := by
    intro a ha
    change SphereExtension.inclusion (e (q a)) = w
    rw [CubeBoundary.cubicalSphere_boundary _ ha]
  have he : F.comp v = p.val := by
    ext a
    change (F.comp SphereExtension.inclusion) (e (q a)) = p.val a
    rw [hF]
    change (hq.lift p.val hfac) (e.symm (e (q a))) = p.val a
    rw [e.symm_apply_apply]
    exact DFunLike.congr_fun (hq.lift_comp p.val hfac) a
  have hew : F w = x := by
    let a : Fin n → I := fun _ ↦ 0
    have ha : a ∈ Cube.boundary (Fin n) := ⟨0, Or.inl rfl⟩
    rw [← hw a ha]
    exact (DFunLike.congr_fun he a).trans (p.property a ha)
  change p.val.HomotopicRel (ContinuousMap.const _ x) (Cube.boundary _)
  have hs := (segment_to_point v w hw).comp_continuousMap F
  rw [he, ContinuousMap.comp_const, hew] at hs
  exact hs

/-- All higher homotopy groups of a weakly contractible space vanish. -/
theorem aspherical_of_weak (h : WeakContractible X) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have : NeZero n := ⟨by omega⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ ?_⟩
  exact (Quotient.sound (based h x n p)).trans (Quotient.sound (based h x n q)).symm

/-- A simply connected aspherical space has zero reduced integral homology. -/
theorem acyclic_of_simple [SimplyConnectedSpace X] [h : AsphericalSpace X] : AcyclicSpace X :=
  acyclic_of_simplyConnected_aspherical h

/-- A weakly contractible space is acyclic. -/
theorem acyclic_of_weak (h : WeakContractible X) : AcyclicSpace X := by
  have := simplyConnected_of_weak h
  exact acyclic_of_simplyConnected_aspherical (aspherical_of_weak h)

/-- Compact subsets of the long ray lie in arcs. -/
theorem longRay_weak : WeakContractible LongRay := by
  apply weakContractible_of_compact_subsets
  intro K hk
  obtain ⟨b, hb⟩ := hk.bddAbove
  obtain ⟨c, hc⟩ := exists_gt b
  obtain ⟨e⟩ := LongRay.nonempty_homeomorph_Icc (bot_le.trans_lt hc)
  exact ⟨Icc ⊥ c, fun _ hz ↦ ⟨bot_le, (hb hz).trans hc.le⟩,
    e.contractibleSpace_iff.mpr ((convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩)⟩

end TopologyByExample.LocalHomotopy

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.ComponentHomology
section _Consolidated_005

/-!
# Coning singular simplices in their path components

If all positive homotopy groups vanish, singular simplices admit coherent cones
in their respective path components. The chosen vertex is allowed to depend on
the component, since every simplex and all its faces lie in the same one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Convexity Topology Function
open scoped unitInterval

namespace TopologyByExample.ComponentHomology

variable {X : Type*} [TopologicalSpace X]

private theorem component_pi
    (h : ∀ (x : X) (n : ℕ), 0 < n → Subsingleton (HomotopyGroup.Pi n X x))
    (x : X) (y : pathComponent x) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n (pathComponent x) y) := by
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  let i : C(pathComponent x, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let extend (p : GenLoop (Fin n) (pathComponent x) y) : GenLoop (Fin n) X y.val :=
    ⟨i.comp p.val, fun t ht ↦ congrArg i (p.property t ht)⟩
  have hh : GenLoop.Homotopic (extend p) (extend q) :=
    Quotient.exact ((h y.val n hn).elim ⟦extend p⟧ ⟦extend q⟧)
  obtain ⟨H⟩ := hh
  have hm (u : I × (Fin n → I)) : H u ∈ pathComponent x := by
    let γ := H.evalAt u.2
    have hj : Joined (γ 0) (γ u.1) := ⟨γ.subpath 0 u.1⟩
    rw [γ.source] at hj
    exact hj.mem_pathComponent (p u.2).property
  exact ⟨{
    toFun := fun u ↦ ⟨H u, hm u⟩
    continuous_toFun := H.continuous.subtype_mk _
    map_zero_left := fun t ↦ Subtype.ext (H.apply_zero t)
    map_one_left := fun t ↦ Subtype.ext (H.apply_one t)
    prop' := fun s t ht ↦ Subtype.ext (H.prop' s t ht)
  }⟩

private theorem extension
    (h : ∀ (x : X) (n : ℕ), 0 < n → Subsingleton (HomotopyGroup.Pi n X x)) (x : X) :
    SimplexBoundaryExtension (pathComponent x) := by
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  exact SimplexGeometry.simplexBoundaryExtension_of_subsingleton_homotopyGroup (component_pi h x)


private def centre {n : ℕ} (s : Simplex X n) : X :=
  surjInv ZerothHomotopy.mk_surjective (ZerothHomotopy.mk (s (Classical.choice inferInstance)))

private theorem in_component {n : ℕ} (s : Simplex X n) (t : Δ n) :
    s t ∈ pathComponent (centre s) := by
  rw [← ZerothHomotopy.preimage_singleton_eq_pathComponent]
  change ZerothHomotopy.mk (s t) = ZerothHomotopy.mk (centre s)
  unfold centre
  rw [surjInv_eq (ZerothHomotopy.mk_surjective (X := X))]
  exact ZerothHomotopy.sound
    ((PathConnectedSpace.somePath _ _).map s.continuous)

private theorem centre_face {n : ℕ} (s : Simplex X (n + 1)) (i : Fin (n + 2)) :
    centre (face s i) = centre s := by
  unfold centre
  apply congrArg
  exact ZerothHomotopy.sound ((PathConnectedSpace.somePath _ _).map s.continuous)

variable (hX : ∀ x : X, SimplexBoundaryExtension (pathComponent x))

private def coneAt (x : X) {n : ℕ} (s : Simplex X n) (hs : ∀ t, s t ∈ pathComponent x) :
    Simplex X (n + 1) :=
  (⟨Subtype.val, continuous_subtypeVal⟩ : C(pathComponent x, X)).comp
    (cone (hX x) ⟨x, mem_pathComponent_self x⟩ n
      ⟨fun t ↦ ⟨s t, hs t⟩, s.continuous.subtype_mk _⟩)

private def componentCone (n : ℕ) (s : Simplex X n) : Simplex X (n + 1) :=
  coneAt hX (centre s) s (in_component s)

private theorem componentCone_zero (n : ℕ) (s : Simplex X n) :
    face (componentCone hX n s) 0 = s := by
  let x := centre s
  let t : Simplex (pathComponent x) n :=
    ⟨fun u ↦ ⟨s u, in_component s u⟩, s.continuous.subtype_mk _⟩
  exact congrArg (ContinuousMap.comp (⟨Subtype.val, continuous_subtypeVal⟩ :
    C(pathComponent x, X))) (cone_face_zero (hX x) ⟨x, mem_pathComponent_self x⟩ n t)

private theorem componentCone_succ (n : ℕ) (s : Simplex X (n + 1)) (i : Fin (n + 2)) :
    face (componentCone hX (n + 1) s) i.succ = componentCone hX n (face s i) := by
  let x := centre s
  let t : Simplex (pathComponent x) (n + 1) :=
    ⟨fun u ↦ ⟨s u, in_component s u⟩, s.continuous.subtype_mk _⟩
  have he : componentCone hX n (face s i) =
      coneAt hX x (face s i) (fun u ↦ in_component s (stdFaceMap i u)) := by
    unfold componentCone
    congr 1
    exact centre_face s i
  rw [he]
  exact congrArg (ContinuousMap.comp (⟨Subtype.val, continuous_subtypeVal⟩ :
    C(pathComponent x, X))) (cone_face_succ (hX x) ⟨x, mem_pathComponent_self x⟩ n t i)

private def coneMap (R : Type) [CommRing R] (n : ℕ) :
    ConcreteChain R X n →ₗ[R] ConcreteChain R X (n + 1) :=
  Finsupp.lmapDomain R R (componentCone hX n)

include hX in
private theorem bounds (R : Type) [CommRing R] (n : ℕ) (c : ConcreteChain R X (n + 1))
    (hc : concreteBoundary R X n c = 0) :
    ∃ b : ConcreteChain R X (n + 2), concreteBoundary R X (n + 1) b = c := by
  have hhomotopy : (concreteBoundary R X (n + 1)).comp (coneMap hX R (n + 1)) +
      (coneMap hX R n).comp (concreteBoundary R X n) = LinearMap.id := by
    apply Finsupp.lhom_ext'
    intro s
    apply LinearMap.ext
    intro r
    simp only [LinearMap.add_apply, LinearMap.comp_apply, Finsupp.lsingle_apply,
      coneMap, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, concreteBoundary_single,
      map_sum, map_smul, LinearMap.id_apply]
    conv_lhs => arg 1; rw [Fin.sum_univ_succ]
    rw [Fin.val_zero, pow_zero, one_smul]
    change Finsupp.single (face (componentCone hX (n + 1) s) 0) r +
      (∑ i : Fin (n + 2), (-1 : R) ^ (i.val + 1) •
        Finsupp.single (face (componentCone hX (n + 1) s) i.succ) r) +
      (∑ i : Fin (n + 2), (-1 : R) ^ i.val • Finsupp.single (componentCone hX n (face s i)) r) = _
    rw [componentCone_zero, add_assoc]
    simp only [componentCone_succ, pow_succ, mul_neg_one, neg_smul, Finset.sum_neg_distrib,
      neg_add_cancel, add_zero]
  refine ⟨coneMap hX R _ c, ?_⟩
  have h := LinearMap.congr_fun hhomotopy c
  simpa only [LinearMap.add_apply, LinearMap.comp_apply, hc, map_zero, add_zero,
    LinearMap.id_apply] using h


open CategoryTheory Limits in
/-- If all positive homotopy groups vanish, so does all positive singular homology,
without assumptions on the path components. -/
theorem vanishing
    (h : ∀ (x : X) (n : ℕ), 0 < n → Subsingleton (HomotopyGroup.Pi n X x))
    (R : Type) [CommRing R] (n : ℕ) : Subsingleton (SingularHomology R X (n + 1)) := by
  apply ModuleCat.isZero_iff_subsingleton.mp
  apply (singularHomologyIsoConcrete R X (n + 1)).isZero_iff.mpr
  let K := concreteSingularChainComplex R X
  have hex : K.ExactAt (n + 1) := by
    rw [K.exactAt_iff' (n + 2) (n + 1) n (by simp) (by simp),
      ShortComplex.moduleCat_exact_iff]
    intro c hc
    change (K.d (n + 1) n) c = 0 at hc
    rw [concreteSingularChainComplex_d_succ] at hc
    obtain ⟨b, hb⟩ := bounds (extension h) R n c hc
    refine ⟨b, ?_⟩
    change K.d (n + 2) (n + 1) b = c
    rwa [concreteSingularChainComplex_d_succ]
  exact hex.isZero_homology

variable [ha : AsphericalSpace X] [hf : FiniteFundamentalGroupSpace X]
  [ht : TorsionFreeFundamentalGroupSpace X]

private theorem trivial (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  by_cases he : n = 1
  · subst n
    have := hf.out x
    have : Subsingleton (FundamentalGroup X x) := by
      have h (g : FundamentalGroup X x) : g = 1 :=
        ht.out x g _ (orderOf_pos g).ne' (pow_orderOf_eq_one g)
      exact ⟨fun a b ↦ (h a).trans (h b).symm⟩
    exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).injective.subsingleton
  exact ha.out x n (by omega)

/-- The first integral homology group vanishes. -/
theorem trivialFirst : TrivialFirstHomologySpace X :=
  ⟨vanishing trivial ℤ 0⟩

/-- All integral homology groups are torsion-free. -/
theorem torsionFree : TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := singularHomologyZeroEquivFinsupp ℤ X
    apply e.injective
    have h : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [map_zero]
    ext i
    simpa [hk] using congrArg (fun v : ZerothHomotopy X →₀ ℤ ↦ v i) h
  | succ n =>
    exact (vanishing trivial ℤ n).elim _ _

/-- Finite generation of total homology amounts to finiteness of the set of path components. -/
theorem fg_iff : FinitelyGeneratedHomologySpace X ↔ Finite (ZerothHomotopy X) := by
  constructor
  · intro h
    have := h.fg 0
    exact (Module.finite_finsupp_self_iff.mp
      (Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℤ X))).resolve_left
        (not_subsingleton ℤ)
  intro h
  refine ⟨⟨1, ?_⟩, ?_⟩
  · rintro (_ | n) hn
    · omega
    exact vanishing trivial ℤ n
  rintro (_ | n)
  · exact Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℤ X).symm
  have := vanishing (X := X) trivial ℤ n
  exact Module.Finite.of_finite

/-- A nonempty space with all positive homotopy groups trivial has nonzero Euler characteristic. -/
theorem not_euler [Nonempty X] : ¬EulerCharacteristicZeroSpace X := by
  rintro ⟨N, hv, hf, he⟩
  have : Finite (ZerothHomotopy X) := by
    have := hf 0
    exact (Module.finite_finsupp_self_iff.mp
      (Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℚ X))).resolve_left
        (not_subsingleton ℚ)
  have hpos : 0 < Module.finrank ℚ (SingularHomology ℚ X 0) := by
    let := Fintype.ofFinite (ZerothHomotopy X)
    rw [(singularHomologyZeroEquivFinsupp ℚ X).finrank_eq, Module.finrank_finsupp_self]
    exact Fintype.card_pos
  rw [Finset.sum_eq_single 0] at he
  · simp only [pow_zero, one_mul, Int.natCast_eq_zero] at he
    exact hpos.ne' he
  · intro n _ hn
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
    have := vanishing (X := X) trivial ℚ m
    simp [Module.finrank_zero_of_subsingleton]
  · intro hn
    have := hv 0 (le_of_not_gt (mt Finset.mem_range.mpr hn))
    simp [Module.finrank_zero_of_subsingleton]

end TopologyByExample.ComponentHomology

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.LongPowerHomotopy
section _Consolidated_006

/-!
# Countable powers and homotopy of ordered spaces

The countable power of the long ray is weakly contractible and has a basis of
simply connected open sets. Its neighbourhoods always have a free coordinate
on which any contraction would contract the long ray itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter ContinuousMap

namespace TopologyByExample.LocalHomotopy

variable {X : Type*} [TopologicalSpace X]

/-- Weak contractibility passes both ways between a space and its countable power. -/
theorem weakContractible_power : WeakContractible (ℕ → X) ↔ WeakContractible X := by
  let i : C(X, ℕ → X) := ⟨fun x _ ↦ x, continuous_pi fun _ ↦ continuous_id⟩
  let r (n : ℕ) : C(ℕ → X, X) := ⟨fun f ↦ f n, continuous_apply n⟩
  constructor
  · intro h
    exact ⟨h.1.map (r 0), fun n f ↦ (h.2 n (i.comp f)).comp_right (r 0)⟩
  intro h
  refine ⟨h.1.map i, fun n f ↦ ?_⟩
  choose p hp using fun k ↦ h.2 n ((r k).comp f)
  let H (k : ℕ) := (hp k).some
  exact ⟨p, ⟨{
    toFun := fun u k ↦ H k u
    continuous_toFun := continuous_pi fun k ↦ (H k).continuous
    map_zero_left := fun v ↦ funext fun k ↦ (H k).apply_zero v
    map_one_left := fun v ↦ funext fun k ↦ (H k).apply_one v
  }⟩⟩

/-- Every neighbourhood of a constant sequence contains a full copy of the factor
in an unrestricted coordinate. -/
theorem semiContractible_power [Nonempty X] :
    SemiContractible (ℕ → X) ↔ ContractibleSpace X := by
  constructor
  · intro h
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨V, hv, hc⟩ := h fun _ ↦ x
    rw [nhds_pi, Filter.mem_pi] at hv
    obtain ⟨F, hF, U, hU, hsub⟩ := hv
    obtain ⟨n, hn⟩ := hF.exists_notMem
    let i (z : X) (m : ℕ) := if m = n then z else x
    have hi : Continuous i := by
      apply continuous_pi
      intro m
      by_cases hm : m = n
      · simp only [i, ite_eq_left hm]
        exact continuous_id
      simpa [i, hm] using (continuous_const : Continuous (fun _ : X ↦ x))
    have him (z : X) : i z ∈ V := by
      apply hsub
      intro m hm
      have he : m ≠ n := by rintro rfl; exact hn hm
      simpa [i, he] using mem_of_mem_nhds (hU m)
    let j : C(X, V) := ⟨fun z ↦ ⟨i z, him z⟩, hi.subtype_mk _⟩
    let r : C(ℕ → X, X) := ⟨fun f ↦ f n, continuous_apply n⟩
    apply (contractible_iff_id_nullhomotopic X).mpr
    convert! (hc.comp_left j).comp_right r using 1
    ext z
    exact (ite_eq_left (rfl : n = n)).symm
  intro h
  have := GapTransfers.contractibleSpace_power_iff.mpr h
  exact semi_of_weak weak_of_contractible

/-- A product of simply connected spaces is simply connected. -/
theorem simplyConnected_pi {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    [∀ i, SimplyConnectedSpace (Y i)] : SimplyConnectedSpace (∀ i, Y i) := by
  apply simply_connected_iff_loops_nullhomotopic.mpr
  refine ⟨⟨inferInstance, fun x y ↦ Joined.pi fun i ↦ PathConnectedSpace.joined _ _⟩,
    fun x p ↦ ?_⟩
  exact ⟨Path.Homotopic.piHomotopy (fun i ↦ p.map (continuous_apply i))
    (fun i ↦ Path.refl (x i)) fun _ ↦ (SimplyConnectedSpace.paths_homotopic _ _).some⟩

private theorem simplyConnected_box (V : ℕ → Set X) (hv : ∀ n, SimplyConnectedSpace (V n)) :
    SimplyConnectedSpace {x : ℕ → X | ∀ n, x n ∈ V n} := by
  let e : {x : ℕ → X | ∀ n, x n ∈ V n} ≃ₜ (∀ i, V i) := {
    toFun := fun x i ↦ ⟨x.val i, x.property i⟩
    invFun := fun y ↦ ⟨fun i ↦ (y i).val, fun i ↦ (y i).property⟩
    left_inv := fun _ ↦ rfl
    right_inv := fun _ ↦ rfl
    continuous_toFun := continuous_pi fun i ↦
      ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _
    continuous_invFun := (continuous_pi fun i ↦
      continuous_subtypeVal.comp (continuous_apply i)).subtype_mk _
  }
  exact e.toHomotopyEquiv.simplyConnectedSpace_iff.mpr simplyConnected_pi

/-- Simply connected factors with a simply connected open basis have the same
kind of basis in their countable power. -/
theorem localSimple_power [SimplyConnectedSpace X] (h : LocalSimple X) : LocalSimple (ℕ → X) := by
  classical
  intro x U hu
  obtain ⟨W, hwu, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp ho x hx
  have hV (n : ℕ) : ∃ S : Set X, x n ∈ S ∧ IsOpen S ∧ (n ∈ F → S ⊆ V n) ∧
      (n ∉ F → S = univ) ∧ SimplyConnectedSpace S := by
    by_cases hn : n ∈ F
    · obtain ⟨S, hm, ho, hs, hc⟩ := h _ _ ((hv n hn).1.mem_nhds (hv n hn).2)
      exact ⟨S, mem_of_mem_nhds hm, ho, fun _ ↦ hs, fun he ↦ (he hn).elim, hc⟩
    exact ⟨univ, trivial, isOpen_univ, fun he ↦ (hn he).elim, fun _ ↦ rfl,
      (Homeomorph.Set.univ X).toHomotopyEquiv.simplyConnectedSpace_iff.mpr inferInstance⟩
  choose S hm ho hsub he hc using hV
  have hop : IsOpen {x : ℕ → X | ∀ n, x n ∈ S n} := by
    have eq : {x : ℕ → X | ∀ n, x n ∈ S n} = (F : Set ℕ).pi S := by
      ext y
      refine ⟨fun h n _ ↦ h n, fun h n ↦ ?_⟩
      by_cases hn : n ∈ F
      · exact h n hn
      simp [he n hn]
    rw [eq]
    exact isOpen_set_pi F.finite_toSet fun n _ ↦ ho n
  exact ⟨_, hop.mem_nhds hm, hop, fun y hy ↦ hwu (hs fun n hn ↦ hsub n hn (hy n)),
    simplyConnected_box S hc⟩

/-- A locally path connected GO-space has a basis of simply connected open sets. -/
theorem localSimple_of_go [GeneralizedOrderedSpace X] [LocallyPathConnectedSpace X] :
    LocalSimple X := by
  intro x U hu
  obtain ⟨V, ⟨hv, hx, hc⟩, hs⟩ := (isOpen_isPathConnected_basis x).mem_iff.mp hu
  have := isPathConnected_iff_pathConnectedSpace.mp hc
  have : GeneralizedOrderedSpace V := generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  have := finite_of_go (X := V)
  have := torsionFree_of_go (X := V)
  exact ⟨V, hv.mem_nhds hx, hv, hs, CWComplexes.pathConnected_finite_torsionFree_simplyConnected⟩

/-- Compact cube ranges in a GO-space carry an order topology, so all its higher
homotopy groups vanish. -/
theorem aspherical_of_go [GeneralizedOrderedSpace X] : AsphericalSpace X := by
  constructor
  intro x n hn
  have : NeZero n := ⟨by omega⟩
  have hc (p : GenLoop (Fin n) X x) : GenLoop.Homotopic p GenLoop.const := by
    let S := range p.val
    have : CompactSpace S := isCompact_iff_compactSpace.mp (isCompact_range p.val.continuous)
    have : GeneralizedOrderedSpace S := generalizedOrdered_of_embedding IsEmbedding.subtypeVal
    have hx : x ∈ S := ⟨0, p.property _ ⟨0, Or.inl rfl⟩⟩
    let y : S := ⟨x, hx⟩
    let q : GenLoop (Fin n) S y :=
      ⟨⟨fun t ↦ ⟨p t, mem_range_self t⟩, p.val.continuous.subtype_mk _⟩,
        fun t ht ↦ Subtype.ext (p.property _ ht)⟩
    have hs := linearlyOrderable_subsingleton_homotopyGroup orderable_of_compact_go y n
    have hh : GenLoop.Homotopic q GenLoop.const := Quotient.exact (hs.elim ⟦q⟧ ⟦GenLoop.const⟧)
    obtain ⟨H⟩ := hh
    exact ⟨H.compContinuousMap (⟨Subtype.val, continuous_subtypeVal⟩ : C(S, X))⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ ?_⟩
  exact (Quotient.sound (hc p)).trans (Quotient.sound (hc q)).symm

/-- The long ray has a basis of simply connected open sets. -/
theorem longRay_local : LocalSimple LongRay := by
  have := locallyPathConnectedSpace_of_exists_linearOrder (X := LongRay)
    ⟨inferInstance, inferInstance⟩
  have := generalizedOrdered_of_orderable (X := LongRay) ⟨inferInstance, inferInstance⟩
  exact localSimple_of_go

/-- Sphere maps into the countable power of the long ray contract coordinatewise. -/
theorem longRay_power_weak : WeakContractible (ℕ → LongRay) :=
  weakContractible_power.mpr longRay_weak

/-- Boxes on the long ray provide a simply connected basis in the power. -/
theorem longRay_power_local : LocalSimple (ℕ → LongRay) := by
  have := HomotopyMore.longRaySimple
  exact localSimple_power longRay_local

/-- No neighbourhood of a constant sequence contracts in the whole power. -/
theorem longRay_power_not_semi : ¬ SemiContractible (ℕ → LongRay) :=
  fun h ↦ HomotopyMore.longRay (semiContractible_power.mp h)

end TopologyByExample.LocalHomotopy

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.SmallHomotopy
section _Consolidated_007

/-!
# Homotopy and dimension of spaces with at most three points

Every path component of such a space is biconnected. A separate counting
argument applied to minimal subcovers bounds the covering dimension.
We also record the separation property forced by a development.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Symmetry of membership in stars makes specialisation symmetric. -/
theorem Develop.r0_homotopy [h : Develop.Developable X] : R0Space X := by
  obtain ⟨V, ho, hd⟩ := h.out
  refine ⟨⟨fun x y h ↦ specializes_iff_forall_open.mpr ?_⟩⟩
  intro U hU hx
  obtain ⟨n, hn⟩ := hd x U (hU.mem_nhds hx)
  exact hn y (h.mem_open (ho n y).1 (ho n y).2) (ho n y).2

namespace SmallHomotopy

/-- A connected space on at most three points cannot be split into two
nonsingleton connected sets. -/
theorem biconnected [PreconnectedSpace X] (h : ¬4 ≤ #X) : BiconnectedSpace X := by
  refine ⟨fun A B _ _ hd hu ↦ ?_⟩
  by_contra hn
  rw [not_or] at hn
  have ha : 2 ≤ #A := two_le_iff_one_lt.mpr
    (lt_of_not_ge (mt mk_le_one_iff_set_subsingleton.mp hn.1))
  have hb : 2 ≤ #B := two_le_iff_one_lt.mpr
    (lt_of_not_ge (mt mk_le_one_iff_set_subsingleton.mp hn.2))
  apply h
  rw [← mk_univ, ← hu, mk_union_of_disjoint hd]
  exact (by norm_num : (4 : Cardinal) = 2 + 2).le.trans (add_le_add ha hb)

/-- All positive homotopy groups are trivial for spaces with at most three points. -/
theorem trivial (h : ¬4 ≤ #X) (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  have : BiconnectedSpace (pathComponent x) :=
    biconnected (fun hx ↦ h (hx.trans (mk_set_le _)))
  let y : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  have hv (p : GenLoop (Fin n) X x) (t : Fin n → I) : p.val t ∈ pathComponent x := by
    let : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))
    exact (isPathConnected_range p.val.continuous).subset_pathComponent
      ⟨0, p.property _ ⟨⟨0, hn⟩, Or.inl rfl⟩⟩ (mem_range_self t)
  let lift (p : GenLoop (Fin n) X x) : GenLoop (Fin n) (pathComponent x) y :=
    ⟨⟨fun t ↦ ⟨p.val t, hv p t⟩, p.val.continuous.subtype_mk _⟩,
      fun t ht ↦ Subtype.ext (p.property t ht)⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  have hh : GenLoop.Homotopic (lift p) (lift q) :=
    Quotient.exact ((BiconnectedSpace.subsingleton_homotopyGroup y n hn).elim ⟦lift p⟧ ⟦lift q⟧)
  obtain ⟨H⟩ := hh
  change p.val.HomotopicRel q.val (Cube.boundary (Fin n))
  exact ⟨{
    toFun := fun u ↦ (H u).val
    continuous_toFun := continuous_subtypeVal.comp H.continuous
    map_zero_left := fun t ↦ congrArg Subtype.val (H.apply_zero t)
    map_one_left := fun t ↦ congrArg Subtype.val (H.apply_one t)
    prop' := fun s t ht ↦ congrArg Subtype.val (H.prop' s t ht)
  }⟩

private theorem pi1 (h : ¬4 ≤ #X) (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := trivial h x 1 Nat.one_pos
  exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).symm.injective.subsingleton

/-- Fundamental groups on at most three points are finite. -/
theorem finite (h : ¬4 ≤ #X) : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := pi1 h x; infer_instance⟩

/-- Fundamental groups on at most three points have no torsion. -/
theorem torsionFree (h : ¬4 ≤ #X) : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (pi1 h x).elim _ _⟩

/-- Higher homotopy groups on at most three points vanish. -/
theorem aspherical (h : ¬4 ≤ #X) : AsphericalSpace X :=
  ⟨fun x n hn ↦ trivial h x n (by omega)⟩

/-- A minimal subcover of a space on at most three points has multiplicity at most two. -/
theorem dimension (h : ¬4 ≤ #X) : DimAtMostOneSpace X := by
  classical
  have : Finite X := by_contra fun hf ↦ h (SmallCardinalities.four_of_not_finite hf)
  let := Fintype.ofFinite X
  have hcard : Fintype.card X < 4 := by
    rw [mk_fintype] at h
    exact_mod_cast lt_of_not_ge h
  refine ⟨fun m U ho hc ↦ ?_⟩
  let A := {J : Set (Fin m) | ∀ x, ∃ i ∈ J, x ∈ U i}
  have ha : Set.univ ∈ A := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, U i)
    exact ⟨i, mem_univ _, hi⟩
  obtain ⟨J, hj, hmin⟩ := (toFinite A).exists_minimal ⟨Set.univ, ha⟩
  let V (i : Fin m) := if i ∈ J then U i else ∅
  refine ⟨V, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · by_cases hi : i ∈ J <;> simp [V, hi, ho i]
  · by_cases hi : i ∈ J <;> simp [V, hi]
  · obtain ⟨i, hi, hx⟩ := hj x
    exact mem_iUnion.mpr ⟨i, by simpa [V, hi] using hx⟩
  let S := {i | x ∈ V i}
  have hi (i : S) : i.val ∈ J ∧ x ∈ U i.val := by
    have h : x ∈ V i.val := i.property
    unfold V at h
    split_ifs at h with e
    · exact ⟨e, h⟩
    contradiction
  have priv (i : S) : ∃ y, y ∈ U i.val ∧ ∀ j : S, y ∈ U j.val → j = i := by
    have hd : J \ {i.val} ∉ A := fun habs ↦ (hmin habs sdiff_subset (hi i).1).2 rfl
    change ¬∀ y, ∃ j ∈ J \ {i.val}, y ∈ U j at hd
    push Not at hd
    obtain ⟨y, hy⟩ := hd
    have he (j : Fin m) (hj : j ∈ J) (hw : y ∈ U j) : j = i.val := by
      by_contra hne
      exact hy j ⟨hj, hne⟩ hw
    obtain ⟨k, hk, hw⟩ := hj y
    exact ⟨y, he k hk hw ▸ hw, fun j hu ↦ Subtype.ext (he _ (hi j).1 hu)⟩
  choose y hy hs using priv
  by_contra hn
  have ne (i : S) : y i ≠ x := by
    intro he
    have he' (j : S) : j = i := hs i j (he.symm ▸ (hi j).2)
    have hsub : S.Subsingleton := fun j hj k hk ↦
      congrArg Subtype.val ((he' ⟨j, hj⟩).trans (he' ⟨k, hk⟩).symm)
    exact (not_lt_of_ge ((ncard_le_one_iff_subsingleton.mpr hsub).trans (by decide)))
      (lt_of_not_ge hn)
  let f : Option S → X
    | none => x
    | some i => y i
  have hf : Function.Injective f := by
    rintro (_ | i) (_ | j) he
    · rfl
    · exact ((ne j) he.symm).elim
    · exact ((ne i) he).elim
    · exact congrArg some (hs j i ((show y i = y j from he) ▸ hy i))
  have hl := Fintype.card_le_of_injective f hf
  rw [Fintype.card_option, ← Nat.card_eq_fintype_card, Nat.card_coe_set_eq] at hl
  rw [not_le] at hn
  change 1 + 1 < S.ncard at hn
  omega

end SmallHomotopy

end TopologyByExample

end

end _Consolidated_007
