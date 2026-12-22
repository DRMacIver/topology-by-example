/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.ForbiddenTriples.LocalSpheres
public import TopologyByExample.Theorems.CutPointExamples
import all TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.DispersionHomotopy
import all TopologyByExample.Theorems.DispersionHomotopy
import all TopologyByExample.Theorems.PairLoops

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
  isOpen_univ := by simp only [mem_univ, and_self, imp_self, implies_true]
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
  have ha : IsOpen ({a} : Set (TwoTops G)) := fun g h ↦ by simp only [mem_singleton_iff,
      reduceCtorEq] at h
  have hb : IsOpen ({b} : Set (TwoTops G)) := fun g h ↦ by simp only [mem_singleton_iff,
      reduceCtorEq] at h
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
  isOpen_univ := by simp only [mem_univ, and_self, imp_self, implies_true]
  isOpen_inter U V hu hv i g h :=
    ⟨⟨(hu i g h.1).1, (hv i g h.2).1⟩, (hu i g h.1).2, (hv i g h.2).2⟩
  isOpen_sUnion S hs i g h := by
    obtain ⟨U, hu, h⟩ := h
    exact ⟨⟨U, hu, (hs U hu i g h).1⟩, U, hu, (hs U hu i g h).2⟩

instance : MulAction G (Cover G) where
  smul g x := ⟨x.proj, g * x.sheet⟩
  one_smul x := by change (⟨x.proj, 1 * x.sheet⟩ : Cover G) = x; simp only [one_mul]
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
      obtain ⟨rfl, rfl⟩ : lower j = x ∧ h = g := by simpa only [mem_insert_iff, mk.injEq,
          reduceCtorEq, false_and, mem_singleton_iff, or_self, or_false, U] using hj
      simp only [mem_insert_iff, mk.injEq, reduceCtorEq, and_true, mem_singleton_iff, left_eq_mul,
          false_and, or_false, or_true, mul_eq_left, and_self, U, i]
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
    simpa only [one_mul] using (step g 1).1.trans (step g 1).2
  have ha (g : G) : Joined (⟨a, 1⟩ : Cover G) ⟨a, g⟩ := by
    have hg : Joined (⟨a, g⟩ : Cover G) ⟨b, g⟩ := by
      simpa only [mul_one] using (step 1 g).1.trans (step 1 g).2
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
    · simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, reduceCtorEq, or_false,
        not_true_eq_false, s] at hx
    · simp only [mem_compl_iff, mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_true,
        not_true_eq_false, s] at hx
    have ho : IsOpen ({lower g} : Set CountableCrown)ᶜ :=
      fun _ _ ↦ ⟨by simp, by simp⟩
    have he : ({⟨lower g, hx⟩} : Set s) = Subtype.val ⁻¹' {lower g} := by
      ext q
      simp only [mem_singleton_iff, Subtype.ext_iff, mem_preimage]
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
    · simp only [h, f]
    · simp only [h, Path.source, Path.target, f]
    · simp only [h, Path.target, Path.source, f]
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
    simpa only [Finsupp.coe_zero, Pi.zero_apply, Finsupp.coe_smul, Pi.smul_apply, Int.nsmul_eq_mul,
        mul_eq_zero, Int.natCast_eq_zero, hk,
        false_or] using congrArg (fun v : ZerothHomotopy X →₀ ℤ ↦ v i) h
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
    simp only [Int.reduceNeg, Module.finrank_zero_of_subsingleton, CharP.cast_eq_zero, mul_zero]
  · intro hn
    have := hv 0 (le_of_not_gt (mt Finset.mem_range.mpr hn))
    simp only [Int.reduceNeg, pow_zero, Module.finrank_zero_of_subsingleton, CharP.cast_eq_zero,
        mul_zero]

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
    simp only [preimage_univ, isClosed_univ]
  have hs' : s.Finite := by simpa only [compl_compl] using (out _).mp hs.isOpen_compl h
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
    · simp only [mem_preimage, hy, piecewise_eq_of_mem, mem_singleton_iff, mem_union,
        mem_inter_iff, true_and, Function.comp_apply, (he y).mpr hy, Ne.symm hx, or_false, g]
    simp only [mem_preimage, hy, not_false_eq_true, piecewise_eq_of_notMem, Function.comp_apply,
        mem_singleton_iff, mem_union, mem_inter_iff, false_and, false_or, g]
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
      by simp only [hfg (show z.2 ∈ s from hz), ite_self, Function.comp_apply, k]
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
      simp only [Cube.boundary, mem_ofPred_eq, mem_iUnion, mem_preimage, mem_insert_iff,
          mem_singleton_iff]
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
    · simp only [mem_preimage, signMap, ht.ne, ↓reduceIte, ht, mem_union, mem_inter_iff, mem_Iio,
        mem_ofPred_eq, true_and, mem_Ioi, ht.not_gt, false_and, or_false]
    · simp only [ht, mem_preimage, signMap, ↓reduceIte, hw, mem_union, mem_inter_iff, mem_Iio,
        lt_self_iff_false, mem_ofPred_eq, false_and, mem_Ioi, or_self]
    simp only [mem_preimage, signMap, ht.ne', ↓reduceIte, ht.not_gt, mem_union, mem_inter_iff,
        mem_Iio, mem_ofPred_eq, false_and, mem_Ioi, ht, true_and, false_or]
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
      map_zero' := by simp only [ofAdd_zero, map_one, toAdd_one]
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
