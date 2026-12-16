/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.Convex.GaugeRescale
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Order.ConditionallyCompleteLattice.Basic
import Mathlib.SetTheory.Cardinal.Free
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Homotopy.Product
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.OrderClosed
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.General.Bundle19
public import TopologyByExample.Spaces.SetTheoretic.Bundle02
import all TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.DomainTheory.Bundle02
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheory.Bundle04
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.General.Bundle12
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle09
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# `TopologyByExample.Theorems.AlgebraicTopology.Bundle01`

Consolidated from 17 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ArcCircleGluing
section _Consolidated_001

/-!
# Gluing two arcs to obtain a simple closed curve

Two injective paths with the same distinct endpoints and with no other common
point give a continuous injection of the circle. The construction uses the
quotient of a closed interval identifying its endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample

/-- A continuous closed loop injective on a half-open period parametrizes a simple closed curve. -/
theorem exists_circle_injection_of_period {X : Type*} [TopologicalSpace X]
    {T : ℝ} (hT : 0 < T) (F : ℝ → X) (hF : ContinuousOn F (Icc 0 T))
    (hends : F 0 = F T) (hinj : InjOn F (Ico 0 T)) :
    ∃ f : C(Circle, X), Function.Injective f := by
  let : Fact (0 < T) := ⟨hT⟩
  let g : C(AddCircle T, X) :=
    ⟨AddCircle.liftIco T 0 F, AddCircle.liftIco_zero_continuous hends hF⟩
  have hg : Function.Injective g := by
    intro x y hxy
    apply (AddCircle.equivIco T 0).injective
    apply Subtype.ext
    apply hinj
    · simpa only [zero_add] using (AddCircle.equivIco T 0 x).property
    · simpa only [zero_add] using (AddCircle.equivIco T 0 y).property
    · exact hxy
  let e := AddCircle.homeomorphCircle (ne_of_gt hT)
  exact ⟨g.comp e.symm.toContinuousMap, hg.comp e.symm.injective⟩

/-- Follow the first arc, then the reverse of the second, with period two. -/
def twoArcLoop {X : Type*} [TopologicalSpace X] {a b : X}
    (p q : Path a b) (t : ℝ) : X :=
  if t ≤ 1 then p.extend t else q.extend (2 - t)

/-- The two arc parametrizations agree at their common endpoint. -/
theorem continuous_twoArcLoop {X : Type*} [TopologicalSpace X] {a b : X}
    (p q : Path a b) : Continuous (twoArcLoop p q) := by
  apply continuous_if_le continuous_id continuous_const p.continuous_extend.continuousOn
    (q.continuous_extend.comp (continuous_const.sub continuous_id)).continuousOn
  intro t ht
  change t = 1 at ht
  subst t
  norm_num

/-- The two-arc loop has equal endpoint values. -/
theorem twoArcLoop_ends {X : Type*} [TopologicalSpace X] {a b : X}
    (p q : Path a b) : twoArcLoop p q 0 = twoArcLoop p q 2 := by
  simp [twoArcLoop]

/-- Away from the common endpoints, the two injective arcs do not meet. -/
theorem twoArcLoop_cross_ne {X : Type*} [TopologicalSpace X] {a b : X}
    (p q : Path a b) (hq : Function.Injective q)
    (hinter : range p ∩ range q ⊆ {a, b}) {s t : ℝ}
    (hs : s ∈ Icc 0 1) (ht : t ∈ Ioo 1 2) : p.extend s ≠ q.extend (2 - t) := by
  intro he
  have hqt : 2 - t ∈ Icc (0 : ℝ) 1 := ⟨by linarith [ht.2], by linarith [ht.1]⟩
  rw [p.extend_apply hs, q.extend_apply hqt] at he
  have hmem := hinter ⟨mem_range_self ⟨s, hs⟩, ⟨⟨2 - t, hqt⟩, he.symm⟩⟩
  rcases mem_insert_iff.mp hmem with ha | hb
  · have hz : (⟨2 - t, hqt⟩ : I) = 0 := hq (he.symm.trans (ha.trans q.source.symm))
    have := congrArg Subtype.val hz
    change 2 - t = 0 at this
    linarith [ht.2]
  · have hb' : p ⟨s, hs⟩ = b := mem_singleton_iff.mp hb
    have hz : (⟨2 - t, hqt⟩ : I) = 1 := hq (he.symm.trans (hb'.trans q.target.symm))
    have := congrArg Subtype.val hz
    change 2 - t = 1 at this
    linarith [ht.1]

/-- Two arcs meeting only at their endpoints parametrize a circle. -/
theorem exists_circle_injection_of_two_arcs {X : Type*} [TopologicalSpace X] {a b : X}
    (p q : Path a b) (hp : Function.Injective p) (hq : Function.Injective q)
    (hinter : range p ∩ range q ⊆ {a, b}) :
    ∃ f : C(Circle, X), Function.Injective f := by
  apply exists_circle_injection_of_period (by norm_num : (0 : ℝ) < 2) (twoArcLoop p q)
    (continuous_twoArcLoop p q).continuousOn (twoArcLoop_ends p q)
  intro s hs t ht he
  by_cases hs1 : s ≤ 1 <;> by_cases ht1 : t ≤ 1
  · simp only [twoArcLoop, ite_eq_left hs1, ite_eq_left ht1] at he
    rw [p.extend_apply ⟨hs.1, hs1⟩, p.extend_apply ⟨ht.1, ht1⟩] at he
    exact congrArg Subtype.val (hp he)
  · exact False.elim (twoArcLoop_cross_ne p q hq hinter ⟨hs.1, hs1⟩
      ⟨lt_of_not_ge ht1, ht.2⟩ (by
        simpa only [twoArcLoop, ite_eq_left hs1, ite_eq_right ht1] using he))
  · exact False.elim (twoArcLoop_cross_ne p q hq hinter ⟨ht.1, ht1⟩
      ⟨lt_of_not_ge hs1, hs.2⟩ (by
        simpa only [twoArcLoop, ite_eq_right hs1, ite_eq_left ht1] using he.symm))
  · simp only [twoArcLoop, ite_eq_right hs1, ite_eq_right ht1] at he
    rw [q.extend_apply ⟨by linarith [hs.2], by linarith⟩,
      q.extend_apply ⟨by linarith [ht.2], by linarith⟩] at he
    have he' := congrArg Subtype.val (hq he)
    change 2 - s = 2 - t at he'
    linarith

end TopologyByExample

end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BinaryHomotopy
section _Consolidated_002

/-!
# Homotopy groups of disjoint sums

At a point of a clopen retract, the inclusion induces isomorphisms of all positive
homotopy groups. Apply this to both summands, retracting the other to the basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology CategoryTheory Function
open scoped unitInterval

universe u

namespace TopologyByExample.CWComplexes

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem fixed {Z : Type*} [TopologicalSpace Z] [PreconnectedSpace Z]
    (i : C(X, Y)) (r : C(Y, X)) (hi : IsClopen (range i)) (hr : LeftInverse r i)
    {x : X} {f : Z → Y} (hf : Continuous f) {z : Z} (hz : f z = i x) (t : Z) :
    i (r (f t)) = f t := by
  have he : f ⁻¹' range i = univ := (hi.preimage hf).eq_univ ⟨z,x,hz.symm⟩
  obtain ⟨a,ha⟩ : f t ∈ range i := (show t ∈ f ⁻¹' range i by rw [he]; trivial)
  rw [← ha, hr a]

private noncomputable def fundamentalEquiv (i : C(X, Y)) (r : C(Y, X))
    (hi : IsClopen (range i)) (hr : LeftInverse r i) (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup Y (i x) where
  toFun := FundamentalGroup.mapOfEq i (rfl : i x = i x)
  invFun := FundamentalGroup.mapOfEq r (hr x)
  left_inv g := by
    rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
    rcases g with ⟨p⟩
    refine Quotient.inductionOn p fun γ ↦ ?_
    apply congrArg End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (hr (γ t)).symm) rfl⟩
  right_inv g := by
    rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
    rcases g with ⟨p⟩
    refine Quotient.inductionOn p fun γ ↦ ?_
    apply congrArg End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl γ).cast
      (by ext t; exact (fixed i r hi hr γ.continuous γ.source t).symm) rfl⟩
  map_mul' := map_mul (FundamentalGroup.mapOfEq i (rfl : i x = i x))

private noncomputable def higherMap (n : ℕ) (i : C(X, Y)) {x : X} {y : Y} (h : i x = y) :
    HomotopyGroup.Pi n X x → HomotopyGroup.Pi n Y y :=
  Quotient.map
    (fun f ↦ ⟨i.comp f.val, fun u hu ↦ (congrArg i (f.property u hu)).trans h⟩)
    (fun _ _ ⟨H⟩ ↦ ⟨{
      toContinuousMap := i.comp H.toContinuousMap
      map_zero_left := fun u ↦ congrArg i (H.map_zero_left u)
      map_one_left := fun u ↦ congrArg i (H.map_one_left u)
      prop' := fun s u hu ↦ congrArg i (H.prop' s u hu)
    }⟩)

private theorem loop_eq {n : ℕ} {x : X} {f g : GenLoop (Fin n) X x}
    (he : ∀ u, f.val u = g.val u) : GenLoop.Homotopic f g := by
  have : f = g := Subtype.ext (ContinuousMap.ext he)
  exact this ▸ GenLoop.Homotopic.refl f

private noncomputable def higherEquiv (i : C(X, Y)) (r : C(Y, X))
    (hi : IsClopen (range i)) (hr : LeftInverse r i) (x : X) (n : ℕ) (hn : 2 ≤ n) :
    HomotopyGroup.Pi n X x ≃ HomotopyGroup.Pi n Y (i x) where
  toFun := higherMap n i rfl
  invFun := higherMap n r (hr x)
  left_inv q := by
    refine Quotient.inductionOn q fun f ↦ ?_
    apply Quotient.sound
    apply loop_eq
    intro u
    exact hr _
  right_inv q := by
    refine Quotient.inductionOn q fun f ↦ ?_
    apply Quotient.sound
    have h0 := f.property 0 ⟨⟨0, by omega⟩, Or.inl rfl⟩
    apply loop_eq
    intro u
    exact fixed i r hi hr f.val.continuous h0 u

private noncomputable def leftFG (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup (X ⊕ Y) (.inl x) :=
  fundamentalEquiv ⟨Sum.inl, continuous_inl⟩
    ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩
    isClopen_range_inl (fun _ ↦ rfl) x

private noncomputable def rightFG (y : Y) :
    FundamentalGroup Y y ≃* FundamentalGroup (X ⊕ Y) (.inr y) :=
  fundamentalEquiv ⟨Sum.inr, continuous_inr⟩
    ⟨Sum.elim (fun _ ↦ y) id, continuous_const.sumElim continuous_id⟩
    isClopen_range_inr (fun _ ↦ rfl) y


omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem sum_forall {P : X ⊕ Y → Prop} {Q : X → Prop} {R : Y → Prop}
    (l : ∀ x, Q x ↔ P (.inl x)) (r : ∀ y, R y ↔ P (.inr y)) :
    (∀ z, P z) ↔ (∀ x, Q x) ∧ (∀ y, R y) :=
  ⟨fun h ↦ ⟨fun x ↦ (l x).mpr (h _), fun y ↦ (r y).mpr (h _)⟩,
    fun h ↦ Sum.rec (fun x ↦ (l x).mp (h.1 x)) (fun y ↦ (r y).mp (h.2 y))⟩

variable {G H : Type*} [Group G] [Group H]

private theorem abelian_of_equiv (e : G ≃* H) (h : ∀ a b : G, a * b = b * a) :
    ∀ a b : H, a * b = b * a := by
  intro a b
  apply e.symm.injective
  rw [map_mul, map_mul, h]

private theorem abelian_iff (e : G ≃* H) :
    (∀ a b : G, a * b = b * a) ↔ (∀ a b : H, a * b = b * a) :=
  ⟨abelian_of_equiv e, abelian_of_equiv e.symm⟩

private theorem fg_iff (e : G ≃* H) : Group.FG G ↔ Group.FG H :=
  ⟨fun _ ↦ Group.fg_of_surjective (f := e.toMonoidHom) e.surjective,
    fun _ ↦ Group.fg_of_surjective (f := e.symm.toMonoidHom) e.symm.surjective⟩

private theorem torsionFree_of_equiv (e : G ≃* H)
    (h : ∀ (a : G) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1) :
    ∀ (a : H) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1 := by
  intro a n hn ha
  apply e.symm.injective
  rw [map_one]
  exact h _ n hn (by rw [← map_pow, ha, map_one])

private theorem torsionFree_iff (e : G ≃* H) :
    (∀ (a : G) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1) ↔
    (∀ (a : H) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1) :=
  ⟨torsionFree_of_equiv e, torsionFree_of_equiv e.symm⟩

private theorem higher_iff (i : C(X, Y)) (r : C(Y, X))
    (hi : IsClopen (range i)) (hr : LeftInverse r i) (x : X) :
    (∀ n : ℕ, 2 ≤ n → Subsingleton (HomotopyGroup.Pi n X x)) ↔
    (∀ n : ℕ, 2 ≤ n → Subsingleton (HomotopyGroup.Pi n Y (i x))) :=
  forall_congr' fun n ↦ forall_congr' fun hn ↦
    (higherEquiv i r hi hr x n hn).subsingleton_congr


/-- `AbelianFundamentalGroupSpace` is preserved and reflected by disjoint sums. -/
theorem sum_abelianFundamentalGroup_iff :
    AbelianFundamentalGroupSpace (X ⊕ Y) ↔
      AbelianFundamentalGroupSpace X ∧ AbelianFundamentalGroupSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : AbelianFundamentalGroupSpace X ↔
      ∀ (x : X) (a b : FundamentalGroup X x), a * b = b * a :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ abelian_iff (leftFG (Y := Y) x))
    (fun y ↦ abelian_iff (rightFG (X := X) y))

/-- `FiniteFundamentalGroupSpace` is preserved and reflected by disjoint sums. -/
theorem sum_finiteFundamentalGroup_iff :
    FiniteFundamentalGroupSpace (X ⊕ Y) ↔
      FiniteFundamentalGroupSpace X ∧ FiniteFundamentalGroupSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : FiniteFundamentalGroupSpace X ↔
      ∀ x : X, Finite (FundamentalGroup X x) :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ Equiv.finite_iff (leftFG (Y := Y) x).toEquiv)
    (fun y ↦ Equiv.finite_iff (rightFG (X := X) y).toEquiv)

/-- `FinitelyGeneratedFundamentalGroupSpace` is preserved and reflected by disjoint sums. -/
theorem sum_finitelyGeneratedFundamentalGroup_iff :
    FinitelyGeneratedFundamentalGroupSpace (X ⊕ Y) ↔
      FinitelyGeneratedFundamentalGroupSpace X ∧ FinitelyGeneratedFundamentalGroupSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : FinitelyGeneratedFundamentalGroupSpace X ↔
      ∀ x : X, Group.FG (FundamentalGroup X x) :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ fg_iff (leftFG (Y := Y) x))
    (fun y ↦ fg_iff (rightFG (X := X) y))

/-- `TorsionFreeFundamentalGroupSpace` is preserved and reflected by disjoint sums. -/
theorem sum_torsionFreeFundamentalGroup_iff :
    TorsionFreeFundamentalGroupSpace (X ⊕ Y) ↔
      TorsionFreeFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : TorsionFreeFundamentalGroupSpace X ↔
      ∀ (x : X) (a : FundamentalGroup X x) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1 :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ torsionFree_iff (leftFG (Y := Y) x))
    (fun y ↦ torsionFree_iff (rightFG (X := X) y))

/-- `AsphericalSpace` is preserved and reflected by disjoint sums. -/
theorem sum_aspherical_iff :
    AsphericalSpace (X ⊕ Y) ↔
      AsphericalSpace X ∧ AsphericalSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : AsphericalSpace X ↔
      ∀ (x : X) (n : ℕ), 2 ≤ n → Subsingleton (HomotopyGroup.Pi n X x) :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ higher_iff (Y := X ⊕ Y) ⟨Sum.inl, continuous_inl⟩
      ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩
      isClopen_range_inl (fun _ ↦ rfl) x)
    (fun y ↦ higher_iff (Y := X ⊕ Y) ⟨Sum.inr, continuous_inr⟩
      ⟨Sum.elim (fun _ ↦ y) id, continuous_const.sumElim continuous_id⟩
      isClopen_range_inr (fun _ ↦ rfl) y)


/-- The fundamental group of a countable power, with arbitrary basepoint. -/
noncomputable def piNatFundamentalEquiv (x : ℕ → X) :
    FundamentalGroup (ℕ → X) x ≃* ((i : ℕ) → FundamentalGroup X (x i)) where
  toFun g i := FundamentalGroup.fromPath (Path.Homotopic.proj i g.toPath)
  invFun g := FundamentalGroup.fromPath (Path.Homotopic.pi fun i ↦ (g i).toPath)
  left_inv g := congrArg FundamentalGroup.fromPath (Path.Homotopic.pi_proj g.toPath)
  right_inv g := funext fun i ↦ congrArg FundamentalGroup.fromPath
    (Path.Homotopic.proj_pi i fun j ↦ (g j).toPath)
  map_mul' g h := funext fun i ↦ map_mul
    (FundamentalGroup.map ⟨_,continuous_apply i⟩ x) g h

/-- A countable power has abelian fundamental groups exactly when its factor does. -/
theorem piNat_abelianFundamentalGroup_iff :
    AbelianFundamentalGroupSpace (ℕ → X) ↔ AbelianFundamentalGroupSpace X := by
  constructor
  · intro h
    refine ⟨fun x a b ↦ ?_⟩
    have H := abelian_of_equiv (piNatFundamentalEquiv (fun _ ↦ x)) (h.out _)
    exact congrFun (H (fun _ ↦ a) (fun _ ↦ b)) 0
  · intro h
    exact ⟨fun x ↦ abelian_of_equiv (piNatFundamentalEquiv x).symm
      (fun a b ↦ funext fun i ↦ h.out (x i) (a i) (b i))⟩

/-- A countable power has torsion-free fundamental groups exactly when its factor does. -/
theorem piNat_torsionFreeFundamentalGroup_iff :
    TorsionFreeFundamentalGroupSpace (ℕ → X) ↔ TorsionFreeFundamentalGroupSpace X := by
  constructor
  · intro h
    refine ⟨fun x a n hn ha ↦ ?_⟩
    have H := torsionFree_of_equiv (piNatFundamentalEquiv (fun _ ↦ x)) (h.out _)
    exact congrFun (H (fun _ ↦ a) n hn (funext fun _ ↦ ha)) 0
  · intro h
    exact ⟨fun x ↦ torsionFree_of_equiv (piNatFundamentalEquiv x).symm
      (fun a n hn ha ↦ funext fun i ↦ h.out (x i) (a i) n hn (congrFun ha i))⟩

private theorem sub_fg_power (h : FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  classical
  obtain ⟨α,hα,f,hf⟩ := Group.fg_iff_exists_freeGroup_hom_surjective_finite.mp
    (h.out (fun _ ↦ x))
  have : Countable (FundamentalGroup (ℕ → X) (fun _ ↦ x)) := hf.countable
  have : Countable (ℕ → FundamentalGroup X x) :=
    (piNatFundamentalEquiv (fun _ ↦ x)).surjective.countable
  obtain ⟨g,hg⟩ := exists_surjective_nat (ℕ → FundamentalGroup X x)
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨n,hn⟩ := hg (fun i ↦ if g i i = a then b else a)
  have he := congrFun hn n
  split at he
  next h => exact h.symm.trans he
  next h => exact (h he).elim

/-- Finite generation in the power forces trivial fundamental groups at all basepoints. -/
theorem piNat_fg_trivial (h : FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) :
    FiniteFundamentalGroupSpace X ∧ AbelianFundamentalGroupSpace X ∧
      TorsionFreeFundamentalGroupSpace X ∧ FiniteFundamentalGroupSpace (ℕ → X) := by
  have hs (x : ℕ → X) : Subsingleton (FundamentalGroup (ℕ → X) x) := by
    have : ∀ i : ℕ, Subsingleton (FundamentalGroup X (x i)) := fun i ↦ sub_fg_power h _
    exact (piNatFundamentalEquiv x).injective.subsingleton
  exact ⟨⟨fun x ↦ by have := sub_fg_power h x; infer_instance⟩,
    ⟨fun x _ _ ↦ (sub_fg_power h x).elim _ _⟩,
    ⟨fun x _ _ _ _ ↦ (sub_fg_power h x).elim _ _⟩,
    ⟨fun x ↦ by have := hs x; infer_instance⟩⟩

/-- For a nonempty path connected factor, finite generation in its countable power
forces simple connectedness of the factor. -/
theorem piNat_fg_simplyConnected [Nonempty X] (hp : PathPreconnectedSpace X)
    (h : FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) : SimplyConnectedSpace X := by
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨⟨inferInstance,hp.joined⟩, fun x p ↦ ?_⟩
  exact Quotient.exact (congrArg FundamentalGroup.toPath
    ((sub_fg_power h x).elim (FundamentalGroup.fromPath ⟦p⟧)
      (FundamentalGroup.fromPath ⟦Path.refl x⟧)))

/-- A countable power is simply connected exactly when its factor is. -/
theorem piNat_simplyConnected_iff :
    SimplyConnectedSpace (ℕ → X) ↔ SimplyConnectedSpace X := by
  constructor
  · intro h
    have : PathConnectedSpace X :=
      (show Surjective (fun z : ℕ → X ↦ z 0) from fun a ↦ ⟨fun _ ↦ a,rfl⟩).pathConnectedSpace
        (continuous_apply 0)
    have := PathConnectedSpace.nonempty (X := X)
    apply piNat_fg_simplyConnected ⟨PathConnectedSpace.joined⟩
    exact ⟨fun x ↦ inferInstance⟩
  · intro h
    rw [simply_connected_iff_loops_nullhomotopic]
    refine ⟨⟨inferInstance,fun x y ↦ Joined.pi fun i ↦ PathConnectedSpace.joined _ _⟩,
      fun x p ↦ ?_⟩
    have : Subsingleton (FundamentalGroup (ℕ → X) x) :=
      (piNatFundamentalEquiv x).injective.subsingleton
    exact Quotient.exact (congrArg FundamentalGroup.toPath
      (Subsingleton.elim (FundamentalGroup.fromPath ⟦p⟧)
        (FundamentalGroup.fromPath ⟦Path.refl x⟧)))

/-- A countable power is aspherical exactly when its factor is. -/
theorem piNat_aspherical_iff :
    AsphericalSpace (ℕ → X) ↔ AsphericalSpace X := by
  constructor
  · intro h
    refine ⟨fun x n hn ↦ ?_⟩
    let i : C(X,ℕ → X) := ⟨fun a _ ↦ a,continuous_pi fun _ ↦ continuous_id⟩
    let r : C(ℕ → X,X) := ⟨fun z ↦ z 0,continuous_apply 0⟩
    have := h.out (i x) n hn
    have hl : LeftInverse (higherMap n r (rfl : r (i x) = x))
        (higherMap n i (rfl : i x = i x)) := by
      intro q
      exact Quotient.inductionOn q fun _ ↦ rfl
    exact hl.injective.subsingleton
  · intro h
    refine ⟨fun x n hn ↦ ⟨fun p q ↦ ?_⟩⟩
    refine Quotient.inductionOn₂ p q fun f g ↦ ?_
    let proj (f : GenLoop (Fin n) (ℕ → X) x) (i : ℕ) : GenLoop (Fin n) X (x i) :=
      ⟨⟨fun u ↦ f.val u i, (continuous_apply i).comp f.val.continuous⟩,
        fun u hu ↦ congrFun (f.property u hu) i⟩
    have hh (i : ℕ) : GenLoop.Homotopic (proj f i) (proj g i) :=
      Quotient.exact ((h.out (x i) n hn).elim ⟦proj f i⟧ ⟦proj g i⟧)
    exact Quotient.sound ⟨ContinuousMap.HomotopyRel.pi fun i ↦ (hh i).some⟩

end TopologyByExample.CWComplexes

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CircleLocallyContractible
section _Consolidated_003

/-!
# The circle is locally contractible

Every point of the circle has a basis of open arcs, each homeomorphic to an open interval and
therefore contractible. The arcs come from the chart of the circle by the open embedding of the
real line, rotated to any prescribed point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample.SatV3

/-- Every point of the circle is the image of `0` under an open embedding of the real line. -/
theorem exists_isOpenEmbedding_real_circle (x : Circle) :
    ∃ e : ℝ → Circle, IsOpenEmbedding e ∧ e 0 = x := by
  obtain ⟨φ⟩ := Circle.nonempty_onePoint_real_homeomorph
  let c : Circle := x * (φ ((0 : ℝ) : OnePoint ℝ))⁻¹
  refine ⟨fun t ↦ c * φ ((t : ℝ) : OnePoint ℝ), ?_, by simp [c]⟩
  exact (Homeomorph.mulLeft c).isOpenEmbedding.comp
    (φ.isOpenEmbedding.comp OnePoint.isOpenEmbedding_coe)

/-- The circle has a basis of open contractible neighbourhoods: images of small open intervals
under the open embeddings of the real line. -/
theorem circle_localContractible : LocalHomotopy.LocalContractible Circle := by
  intro x u hu
  obtain ⟨e, he, rfl⟩ := exists_isOpenEmbedding_real_circle x
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (he.continuous.continuousAt.preimage_mem_nhds hu)
  refine ⟨e '' ball 0 ε, he.isOpenMap.image_mem_nhds (ball_mem_nhds 0 hε),
    he.isOpenMap _ isOpen_ball, image_subset_iff.2 hball, ?_⟩
  have : ContractibleSpace (ball (0 : ℝ) ε) :=
    (convex_ball (0 : ℝ) ε).contractibleSpace ⟨0, mem_ball_self hε⟩
  exact (he.isEmbedding.homeomorphImage (ball (0 : ℝ) ε)).contractibleSpace_iff.1 this

end TopologyByExample.SatV3

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ContractibleOrder
section _Consolidated_004

/-!
# Path-connected and contractible linearly ordered spaces

We prove two structural theorems for linearly ordered topological spaces (LOTS):

1. Every path-connected or locally arc-connected LOTS is first-countable
   (`firstCountableTopology_of_pathPreconnected_orderTopology` and
   `firstCountableTopology_of_locallyInjectivelyPathConnected_orderTopology`).
2. Every contractible LOTS has countable cofinality and coinitiality, and is therefore
   σ-compact, locally compact, separable, second-countable, metrizable, and completely metrizable
   (`sigmaCompactSpace_of_contractibleSpace_orderTopology`,
   `locallyCompactSpace_of_contractibleSpace_orderTopology`,
   `secondCountableTopology_of_contractibleSpace_orderTopology`,
   `isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

private theorem denselyOrdered_of_preconnected
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] : DenselyOrdered X := by
  refine ⟨fun a b hab ↦ ?_⟩
  by_contra h
  push Not at h
  have hIic_eq : Iic a = Iio b := by
    ext x
    simp only [mem_Iic, mem_Iio]
    exact ⟨fun hx ↦ lt_of_le_of_lt hx hab, fun hx ↦ not_lt.mp fun hax ↦ not_le_of_gt hx (h x hax)⟩
  have hIci_eq : Ici b = Ioi a := by
    ext x
    simp only [mem_Ici, mem_Ioi]
    exact ⟨fun hx ↦ lt_of_lt_of_le hab hx, fun hx ↦ h x hx⟩
  have hcov : univ ⊆ Iic a ∪ Ici b := fun x _ ↦
    if hxa : x ≤ a then Or.inl hxa else Or.inr (h x (lt_of_not_ge hxa))
  obtain ⟨c, _, hca, hbc⟩ := PreconnectedSpace.isPreconnected_univ
    (Iic a) (Ici b) (hIic_eq ▸ isOpen_Iio) (hIci_eq ▸ isOpen_Ioi)
    hcov ⟨a, trivial, le_rfl⟩ ⟨b, trivial, le_rfl⟩
  exact not_lt_of_ge (hbc.trans hca) hab

private theorem exists_isLUB_of_preconnected
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] {S : Set X} (hne : S.Nonempty) (hbdd : BddAbove S) :
    ∃ s : X, IsLUB S s := by
  by_cases hmax : ∃ m ∈ S, ∀ s ∈ S, s ≤ m
  · obtain ⟨m, hmS, hm⟩ := hmax
    exact ⟨m, hm, fun y hy ↦ hy hmS⟩
  push Not at hmax
  by_contra hnolub
  let A : Set X := {y | ∃ s ∈ S, y ≤ s}
  let B : Set X := {y | ∀ s ∈ S, s < y}
  have hA_open : IsOpen A := by
    rw [isOpen_iff_mem_nhds]
    intro y ⟨s, hsS, hys⟩
    obtain ⟨s', hs'S, hss'⟩ := hmax s hsS
    exact Filter.mem_of_superset (isOpen_Iio.mem_nhds (lt_of_le_of_lt hys hss'))
      fun z hz ↦ ⟨s', hs'S, hz.le⟩
  have hB_open : IsOpen B := by
    rw [isOpen_iff_mem_nhds]
    intro y hy
    have hyub : y ∈ upperBounds S := fun s hs ↦ (hy s hs).le
    have hnotlb : ¬ y ∈ lowerBounds (upperBounds S) := fun h ↦ hnolub ⟨y, hyub, h⟩
    rw [mem_lowerBounds] at hnotlb
    push Not at hnotlb
    obtain ⟨z, hzub, hzy⟩ := hnotlb
    exact Filter.mem_of_superset (isOpen_Ioi.mem_nhds hzy)
      fun w hw s hs ↦ lt_of_le_of_lt (hzub hs) hw
  have hcov : univ ⊆ A ∪ B := fun y _ ↦ by
    by_cases h : ∀ s ∈ S, s < y
    · exact Or.inr h
    · push Not at h; exact Or.inl h
  have hneA : (univ ∩ A).Nonempty := let ⟨s, hs⟩ := hne; ⟨s, trivial, s, hs, le_rfl⟩
  have hneB : (univ ∩ B).Nonempty := by
    obtain ⟨u, hu⟩ := hbdd
    refine ⟨u, trivial, fun s hs ↦ ?_⟩
    obtain ⟨s', hs'S, hss'⟩ := hmax s hs
    exact lt_of_lt_of_le hss' (hu hs'S)
  obtain ⟨c, _, ⟨s, hsS, hcs⟩, hcB⟩ :=
    PreconnectedSpace.isPreconnected_univ A B hA_open hB_open hcov hneA hneB
  exact not_lt_of_ge hcs (hcB s hsS)

private theorem exists_isGLB_of_preconnected
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] {S : Set X} (hne : S.Nonempty) (hbdd : BddBelow S) :
    ∃ s : X, IsGLB S s := by
  have : PreconnectedSpace Xᵒᵈ :=
    ⟨fun U V hU hV hcov hne1 hne2 ↦
      PreconnectedSpace.isPreconnected_univ (α := X) U V hU hV hcov hne1 hne2⟩
  obtain ⟨s, hs⟩ := exists_isLUB_of_preconnected (X := Xᵒᵈ) hne hbdd
  exact ⟨OrderDual.ofDual s, hs⟩

private theorem isCompact_Icc_of_preconnected'
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] [Nonempty X] (a b : X) : IsCompact (Icc a b) := by
  classical
  let x₀ : X := Classical.arbitrary X
  let c : ConditionallyCompleteLinearOrder X := {
    (inferInstance : LinearOrder X), (inferInstance : Lattice X) with
    sSup S := if h : S.Nonempty ∧ BddAbove S then
      (exists_isLUB_of_preconnected h.1 h.2).choose else x₀
    sInf S := if h : S.Nonempty ∧ BddBelow S then
      (exists_isGLB_of_preconnected h.1 h.2).choose else x₀
    isLUB_csSup S hne hbdd := by
      have h : S.Nonempty ∧ BddAbove S := ⟨hne, hbdd⟩
      simp only [h]
      exact (exists_isLUB_of_preconnected h.1 h.2).choose_spec
    isGLB_csInf S hne hbdd := by
      have h : S.Nonempty ∧ BddBelow S := ⟨hne, hbdd⟩
      simp only [h]
      exact (exists_isGLB_of_preconnected h.1 h.2).choose_spec
    csSup_of_not_bddAbove S h := by
      have h' : ¬ (S.Nonempty ∧ BddAbove S) := fun h1 ↦ h h1.2
      simp [h']
    csInf_of_not_bddBelow S h := by
      have h' : ¬ (S.Nonempty ∧ BddBelow S) := fun h1 ↦ h h1.2
      simp [h']
  }
  exact @isCompact_Icc X _ c.toPreorder
    (@ConditionallyCompleteLinearOrder.toCompactIccSpace X c _ _) a b

private theorem exists_countable_cofinal_Iio_of_path
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    {a x : X} (hax : a < x) (γ : Path a x) :
    ∃ D : Set X, D.Countable ∧ D ⊆ Iio x ∧ ∀ l < x, ∃ d ∈ D, l ≤ d := by
  have hQdense : Dense {t : I | ∃ q : ℚ, (t : ℝ) = q} := by
    intro t
    rw [mem_closure_iff_nhds]
    intro U hU
    rw [Metric.mem_nhds_iff] at hU
    obtain ⟨ε, hε, hball⟩ := hU
    by_cases ht1 : (t : ℝ) < 1
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (lt_min (lt_add_of_pos_right (t : ℝ) hε) ht1)
      have hqI : (q : ℝ) ∈ I :=
        ⟨le_trans t.property.1 hq1.le, (lt_of_lt_of_le hq2 (min_le_right _ _)).le⟩
      refine ⟨⟨q, hqI⟩, hball ?_, q, rfl⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_of_pos (sub_pos.mpr hq1)]
      exact sub_lt_iff_lt_add'.mpr (lt_of_lt_of_le hq2 (min_le_left _ _))
    · have ht1' : (t : ℝ) = 1 := le_antisymm t.property.2 (not_lt.mp ht1)
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (max_lt (sub_lt_self (1 : ℝ) hε) zero_lt_one)
      have hqI : (q : ℝ) ∈ I := ⟨(lt_of_le_of_lt (le_max_right _ _) hq1).le, hq2.le⟩
      refine ⟨⟨q, hqI⟩, hball ?_, q, rfl⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, ht1',
        abs_of_neg (sub_neg.mpr hq2), neg_sub]
      linarith [lt_of_le_of_lt (le_max_left _ _) hq1]
  let Q : Set I := {t : I | ∃ q : ℚ, (t : ℝ) = q}
  have hQcount : Q.Countable := by
    have h1 : (Subtype.val ⁻¹' range (fun q : ℚ ↦ (q : ℝ)) : Set I).Countable :=
      (Set.countable_range (fun q : ℚ ↦ (q : ℝ))).preimage Subtype.val_injective
    refine h1.mono ?_
    rintro t ⟨q, hq⟩
    exact ⟨q, hq.symm⟩
  let D : Set X := (γ '' Q) ∩ Iio x
  refine ⟨D, (hQcount.image γ).mono inter_subset_left, inter_subset_right, fun l hlx ↦ ?_⟩
  let l' : X := max a l
  have hl'x : l' < x := max_lt hax hlx
  have hrange_conn : IsPreconnected (range γ) :=
    image_univ ▸ isPreconnected_univ.image γ γ.continuous.continuousOn
  have hIcc_sub : Icc a x ⊆ range γ :=
    hrange_conn.Icc_subset ⟨0, γ.source⟩ ⟨1, γ.target⟩
  have hU_open : IsOpen (γ ⁻¹' Ioo l' x) := isOpen_Ioo.preimage γ.continuous
  by_cases hbetween : ∃ m : X, l' < m ∧ m < x
  · obtain ⟨m, hl'm, hmx⟩ := hbetween
    have hm_mem : m ∈ range γ := hIcc_sub ⟨le_trans (le_max_left a l) hl'm.le, hmx.le⟩
    obtain ⟨t, ht⟩ := hm_mem
    have hU_ne : (γ ⁻¹' Ioo l' x).Nonempty := ⟨t, by rw [mem_preimage, ht]; exact ⟨hl'm, hmx⟩⟩
    obtain ⟨q, hqU, hqQ⟩ := hQdense.inter_open_nonempty _ hU_open hU_ne
    exact ⟨γ q, ⟨⟨q, hqQ, rfl⟩, hqU.2⟩, (lt_of_le_of_lt (le_max_right a l) hqU.1).le⟩
  · push Not at hbetween
    have hclopen1 : IsOpen (Iic l') := by
      have : Iic l' = Iio x := by
        ext y; simp only [mem_Iic, mem_Iio]
        exact ⟨fun hy ↦ lt_of_le_of_lt hy hl'x,
          fun hy ↦ not_lt.mp fun hly ↦ not_le_of_gt hy (hbetween y hly)⟩
      exact this ▸ isOpen_Iio
    have hclopen2 : IsOpen (Ici x) := by
      have : Ici x = Ioi l' := by
        ext y; simp only [mem_Ici, mem_Ioi]
        exact ⟨fun hy ↦ lt_of_lt_of_le hl'x hy, fun hy ↦ hbetween y hy⟩
      exact this ▸ isOpen_Ioi
    have hcov : range γ ⊆ Iic l' ∪ Ici x := fun y _ ↦
      if hy : y ≤ l' then Or.inl hy else Or.inr (hbetween y (lt_of_not_ge hy))
    obtain ⟨c, _, hcl', hcx⟩ := hrange_conn (Iic l') (Ici x) hclopen1 hclopen2 hcov
      ⟨a, ⟨0, γ.source⟩, le_max_left a l⟩ ⟨x, ⟨1, γ.target⟩, le_rfl⟩
    exact (not_lt_of_ge (hcx.trans hcl') hl'x).elim

private theorem isCountablyGenerated_nhds_of_cofinal_coinitial
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X] (x : X)
    (hL : (∃ a : X, a < x) → ∃ D : Set X, D.Countable ∧ D ⊆ Iio x ∧ ∀ l < x, ∃ d ∈ D, l ≤ d)
    (hR : (∃ b : X, x < b) → ∃ E : Set X, E.Countable ∧ E ⊆ Ioi x ∧ ∀ u > x, ∃ e ∈ E, e ≤ u) :
    (𝓝 x).IsCountablyGenerated := by
  by_cases hlt : ∃ a : X, a < x <;> by_cases hgt : ∃ b : X, x < b
  · obtain ⟨D, hDc, hDsub, hDcof⟩ := hL hlt
    obtain ⟨E, hEc, hEsub, hEcoi⟩ := hR hgt
    have hbasis : (𝓝 x).HasBasis (fun p : X × X ↦ p.1 ∈ D ∧ p.2 ∈ E) (fun p ↦ Ioo p.1 p.2) := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨⟨d, e⟩, ⟨hdD, heE⟩, hsub⟩ ↦
        Filter.mem_of_superset (isOpen_Ioo.mem_nhds ⟨hDsub hdD, hEsub heE⟩) hsub⟩⟩
      obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hs hlt
      obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hs hgt
      obtain ⟨d, hdD, hld⟩ := hDcof l hlx
      obtain ⟨e, heE, heu⟩ := hEcoi u hxu
      refine ⟨(d, e), ⟨hdD, heE⟩, fun y ⟨hdy, hye⟩ ↦ ?_⟩
      rcases le_total y x with hyx | hxy
      · exact hIoc ⟨lt_of_le_of_lt hld hdy, hyx⟩
      · exact hIco ⟨hxy, lt_of_lt_of_le hye heu⟩
    exact HasCountableBasis.isCountablyGenerated ⟨hbasis, hDc.prod hEc⟩
  · obtain ⟨D, hDc, hDsub, hDcof⟩ := hL hlt
    have hmax : ∀ y : X, y ≤ x := fun y ↦ not_lt.mp fun hy ↦ hgt ⟨y, hy⟩
    have hbasis : (𝓝 x).HasBasis (fun d : X ↦ d ∈ D) (fun d ↦ Ioi d) := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨d, hdD, hsub⟩ ↦
        Filter.mem_of_superset (isOpen_Ioi.mem_nhds (hDsub hdD)) hsub⟩⟩
      obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hs hlt
      obtain ⟨d, hdD, hld⟩ := hDcof l hlx
      exact ⟨d, hdD, fun y hdy ↦ hIoc ⟨lt_of_le_of_lt hld hdy, hmax y⟩⟩
    exact HasCountableBasis.isCountablyGenerated ⟨hbasis, hDc⟩
  · obtain ⟨E, hEc, hEsub, hEcoi⟩ := hR hgt
    have hmin : ∀ y : X, x ≤ y := fun y ↦ not_lt.mp fun hy ↦ hlt ⟨y, hy⟩
    have hbasis : (𝓝 x).HasBasis (fun e : X ↦ e ∈ E) (fun e ↦ Iio e) := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨e, heE, hsub⟩ ↦
        Filter.mem_of_superset (isOpen_Iio.mem_nhds (hEsub heE)) hsub⟩⟩
      obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hs hgt
      obtain ⟨e, heE, heu⟩ := hEcoi u hxu
      exact ⟨e, heE, fun y hye ↦ hIco ⟨hmin y, lt_of_lt_of_le hye heu⟩⟩
    exact HasCountableBasis.isCountablyGenerated ⟨hbasis, hEc⟩
  · have hsub : ∀ y : X, y = x := fun y ↦
      le_antisymm (not_lt.mp fun hy ↦ hgt ⟨y, hy⟩) (not_lt.mp fun hy ↦ hlt ⟨y, hy⟩)
    have hnhds : 𝓝 x = ⊤ := by
      rw [eq_top_iff]
      intro s hs
      have : s = univ := eq_univ_iff_forall.mpr fun y ↦ hsub y ▸ mem_of_mem_nhds hs
      rw [this]; exact univ_mem
    rw [hnhds]
    infer_instance

/-- Every path-preconnected linearly ordered topological space is first-countable. -/
theorem firstCountableTopology_of_pathPreconnected_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PathPreconnectedSpace X] : FirstCountableTopology X := by
  refine ⟨fun x ↦ isCountablyGenerated_nhds_of_cofinal_coinitial x ?_ ?_⟩
  · rintro ⟨a, hax⟩
    obtain ⟨γ⟩ := PathPreconnectedSpace.joined a x
    exact exists_countable_cofinal_Iio_of_path hax γ
  · rintro ⟨b, hxb⟩
    obtain ⟨γ⟩ := PathPreconnectedSpace.joined b x
    have h : OrderDual.toDual b < OrderDual.toDual x := hxb
    have γ' : Path (OrderDual.toDual b) (OrderDual.toDual x) := γ
    obtain ⟨D, hDc, hDsub, hDcof⟩ := exists_countable_cofinal_Iio_of_path (X := Xᵒᵈ) h γ'
    refine ⟨OrderDual.ofDual '' D, hDc.image _, fun y hy ↦ ?_, fun u hxu ↦ ?_⟩
    · rcases hy with ⟨d, hd, rfl⟩; exact hDsub hd
    · obtain ⟨d, hdD, hdu⟩ := hDcof (OrderDual.toDual u) hxu
      exact ⟨OrderDual.ofDual d, ⟨d, hdD, rfl⟩, hdu⟩

/-- Every locally arc-connected linearly ordered topological space is first-countable. -/
theorem firstCountableTopology_of_locallyInjectivelyPathConnected_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [LocallyInjectivelyPathConnectedSpace X] : FirstCountableTopology X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨V, hVopen, hxV, _, hVarc⟩ :=
    LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ (mem_univ x)
  have hVpath : PathPreconnectedSpace V := inferInstance
  refine isCountablyGenerated_nhds_of_cofinal_coinitial x ?_ ?_
  · intro hlt
    by_cases hVlt : ∃ a ∈ V, a < x
    · obtain ⟨a, haV, hax⟩ := hVlt
      obtain ⟨γV⟩ := hVpath.joined ⟨a, haV⟩ ⟨x, hxV⟩
      exact exists_countable_cofinal_Iio_of_path hax (γV.map continuous_subtypeVal)
    · push Not at hVlt
      obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds (hVopen.mem_nhds hxV) hlt
      refine ⟨{l}, countable_singleton l, singleton_subset_iff.mpr hlx, fun y hyx ↦ ?_⟩
      by_cases hyl : y ≤ l
      · exact ⟨l, rfl, hyl⟩
      · exact (not_lt_of_ge (hVlt y (hIoc ⟨lt_of_not_ge hyl, hyx.le⟩)) hyx).elim
  · intro hgt
    by_cases hVgt : ∃ b ∈ V, x < b
    · obtain ⟨b, hbV, hxb⟩ := hVgt
      obtain ⟨γV⟩ := hVpath.joined ⟨b, hbV⟩ ⟨x, hxV⟩
      let γ : Path b x := γV.map continuous_subtypeVal
      have h : OrderDual.toDual b < OrderDual.toDual x := hxb
      have γ' : Path (OrderDual.toDual b) (OrderDual.toDual x) := γ
      obtain ⟨D, hDc, hDsub, hDcof⟩ := exists_countable_cofinal_Iio_of_path (X := Xᵒᵈ) h γ'
      refine ⟨OrderDual.ofDual '' D, hDc.image _, fun y hy ↦ ?_, fun u hxu ↦ ?_⟩
      · rcases hy with ⟨d, hd, rfl⟩; exact hDsub hd
      · obtain ⟨d, hdD, hdu⟩ := hDcof (OrderDual.toDual u) hxu
        exact ⟨OrderDual.ofDual d, ⟨d, hdD, rfl⟩, hdu⟩
    · push Not at hVgt
      obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds (hVopen.mem_nhds hxV) hgt
      refine ⟨{u}, countable_singleton u, singleton_subset_iff.mpr hxu, fun y hxy ↦ ?_⟩
      by_cases huy : u ≤ y
      · exact ⟨u, rfl, huy⟩
      · exact (not_lt_of_ge (hVgt y (hIco ⟨hxy.le, lt_of_not_ge huy⟩)) hxy).elim

private theorem exists_countable_cofinal_of_contractible_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ContractibleSpace X] : ∃ f : ℕ → X, ∀ x : X, ∃ n : ℕ, x ≤ f n := by
  classical
  obtain ⟨e⟩ := ContractibleSpace.hequiv_unit (X := X)
  let x₀ : X := e.invFun ()
  obtain ⟨H0⟩ := e.left_inv
  let H := H0.symm
  have hH0 : ∀ x : X, H (0, x) = x := fun x ↦ by
    simp [H]
  have hH1 : ∀ x : X, H (1, x) = x₀ := fun x ↦ by
    simp [H, x₀]
  by_contra hnocof
  push Not at hnocof
  have hbdd_seq : ∀ g : ℕ → X, ∃ M : X, ∀ n : ℕ, g n ≤ M := by
    intro g
    obtain ⟨M, hM⟩ := hnocof g
    exact ⟨M, fun n ↦ (hM n).le⟩
  have hno_max : ∀ y : X, ∃ z : X, y < z := by
    intro y
    obtain ⟨z, hz⟩ := hnocof (fun _ ↦ y)
    exact ⟨z, hz 0⟩
  let T : Set ℝ := {r : ℝ | ∃ hr : r ∈ I, ∃ M : X, ∀ x : X, x₀ ≤ x → H (⟨r, hr⟩, x) ≤ M}
  have h1T : (1 : ℝ) ∈ T :=
    ⟨unitInterval.one_mem, x₀, fun x _ ↦ by
      rw [show (⟨1, unitInterval.one_mem⟩ : I) = 1 from rfl, hH1 x]⟩
  have h0nT : (0 : ℝ) ∉ T := by
    rintro ⟨_, M, hM⟩
    obtain ⟨z, hz⟩ := hno_max (max x₀ M)
    have hx₀z : x₀ ≤ z := le_trans (le_max_left x₀ M) hz.le
    have hMz : M < z := lt_of_le_of_lt (le_max_right x₀ M) hz
    have h0z : H (0, z) = z := hH0 z
    exact not_lt_of_ge (h0z ▸ hM z hx₀z) hMz
  have hT_bdd : BddBelow T := ⟨0, fun r ⟨hr, _⟩ ↦ hr.1⟩
  let t₀ : ℝ := sInf T
  have ht₀_ge : 0 ≤ t₀ := le_csInf ⟨1, h1T⟩ (fun r ⟨hr, _⟩ ↦ hr.1)
  have ht₀_le : t₀ ≤ 1 := csInf_le hT_bdd h1T
  have ht₀_I : t₀ ∈ I := ⟨ht₀_ge, ht₀_le⟩
  have ht₀_T : t₀ ∈ T := by
    have hseq : ∀ n : ℕ, ∃ r ∈ T, r < t₀ + 1 / ((n : ℝ) + 1) := by
      intro n
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      exact exists_lt_of_csInf_lt ⟨1, h1T⟩ (lt_add_of_pos_right t₀ hpos)
    let r : ℕ → ℝ := fun n ↦ (hseq n).choose
    have hrT : ∀ n, r n ∈ T := fun n ↦ (hseq n).choose_spec.1
    have hr_lt : ∀ n, r n < t₀ + 1 / ((n : ℝ) + 1) := fun n ↦ (hseq n).choose_spec.2
    have hr_ge : ∀ n, t₀ ≤ r n := fun n ↦ csInf_le hT_bdd (hrT n)
    let Mseq : ℕ → X := fun n ↦ (hrT n).choose_spec.choose
    have hMseq : ∀ n (x : X), x₀ ≤ x → H (⟨r n, (hrT n).choose⟩, x) ≤ Mseq n :=
      fun n x hx ↦ (hrT n).choose_spec.choose_spec x hx
    obtain ⟨M, hM⟩ := hbdd_seq Mseq
    refine ⟨ht₀_I, M, fun x hx ↦ ?_⟩
    have hr_tendsto : Tendsto (fun n ↦ (⟨r n, (hrT n).choose⟩ : I)) atTop (𝓝 ⟨t₀, ht₀_I⟩) := by
      rw [tendsto_subtype_rng]
      have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 1)) atTop (𝓝 0) :=
        tendsto_one_div_add_atTop_nhds_zero_nat
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        (by simpa using tendsto_const_nhds.add h0) hr_ge (fun n ↦ (hr_lt n).le)
    have hH_tendsto : Tendsto (fun n ↦ H (⟨r n, (hrT n).choose⟩, x)) atTop
        (𝓝 (H (⟨t₀, ht₀_I⟩, x))) :=
      (H.continuous.comp (continuous_id.prodMk continuous_const)).tendsto ⟨t₀, ht₀_I⟩
        |>.comp hr_tendsto
    exact isClosed_Iic.mem_of_tendsto hH_tendsto
      (Eventually.of_forall fun n ↦ (hMseq n x hx).trans (hM n))
  have ht₀_pos : 0 < t₀ := lt_of_le_of_ne ht₀_ge (fun h ↦ h0nT (h ▸ ht₀_T))
  obtain ⟨_, M, hM⟩ := ht₀_T
  obtain ⟨M₀, hMM₀⟩ := hno_max M
  let s : ℕ → I := fun n ↦
    ⟨t₀ - t₀ / ((n : ℝ) + 2), by
      have h2 : (1 : ℝ) ≤ (n : ℝ) + 2 := by linarith
      have hdiv_le : t₀ / ((n : ℝ) + 2) ≤ t₀ := div_le_self ht₀_ge h2
      have hdiv_pos : 0 < t₀ / ((n : ℝ) + 2) := by positivity
      exact ⟨by linarith, by linarith⟩⟩
  have hs_lt : ∀ n : ℕ, (s n : ℝ) < t₀ := fun n ↦ by
    have hdiv_pos : 0 < t₀ / ((n : ℝ) + 2) := by positivity
    change t₀ - t₀ / ((n : ℝ) + 2) < t₀
    linarith
  have hs_nT : ∀ n : ℕ, (s n : ℝ) ∉ T := fun n h ↦
    not_lt_of_ge (csInf_le hT_bdd h) (hs_lt n)
  have hstep : ∀ (n : ℕ) (y : X), x₀ ≤ y → ∃ x : X, y < x ∧ M₀ < H (s n, x) := by
    intro n y hy
    have hKcomp : IsCompact (Icc x₀ y) := isCompact_Icc_of_preconnected' x₀ y
    have himg_comp : IsCompact ((fun x ↦ H (s n, x)) '' Icc x₀ y) :=
      hKcomp.image (H.continuous.comp (continuous_const.prodMk continuous_id))
    have himg_ne : ((fun x ↦ H (s n, x)) '' Icc x₀ y).Nonempty :=
      ⟨H (s n, x₀), x₀, ⟨le_rfl, hy⟩, rfl⟩
    obtain ⟨B, _, hB⟩ := himg_comp.exists_isGreatest himg_ne
    have hnot : ¬ ∀ x : X, x₀ ≤ x → H (s n, x) ≤ max M₀ B := fun hall ↦
      hs_nT n ⟨(s n).property, max M₀ B, hall⟩
    push Not at hnot
    obtain ⟨x, hx₀x, hxgt⟩ := hnot
    refine ⟨x, ?_, lt_of_le_of_lt (le_max_left M₀ B) hxgt⟩
    by_contra hxy
    have hxy' : x ≤ y := not_lt.mp hxy
    have hleB : H (s n, x) ≤ B := hB ⟨x, ⟨hx₀x, hxy'⟩, rfl⟩
    exact not_lt_of_ge (hleB.trans (le_max_right M₀ B)) hxgt
  let seq : ℕ → {x : X // x₀ ≤ x} := fun n ↦ Nat.rec
    ⟨(hstep 0 x₀ le_rfl).choose, (hstep 0 x₀ le_rfl).choose_spec.1.le⟩
    (fun k prev ↦ ⟨(hstep (k + 1) prev.val prev.property).choose,
      prev.property.trans (hstep (k + 1) prev.val prev.property).choose_spec.1.le⟩) n
  let xseq : ℕ → X := fun n ↦ (seq n).val
  have hxseq_ge : ∀ n : ℕ, x₀ ≤ xseq n := fun n ↦ (seq n).property
  have hxseq_mono : StrictMono xseq := strictMono_nat_of_lt_succ fun n ↦
    (hstep (n + 1) (seq n).val (seq n).property).choose_spec.1
  have hxseq_H : ∀ n : ℕ, M₀ < H (s n, xseq n) := by
    intro n
    cases n with
    | zero => exact (hstep 0 x₀ le_rfl).choose_spec.2
    | succ k => exact (hstep (k + 1) (seq k).val (seq k).property).choose_spec.2
  obtain ⟨U, hU⟩ := hbdd_seq xseq
  obtain ⟨xstar, hxstar⟩ := exists_isLUB_of_preconnected (S := range xseq) ⟨xseq 0, 0, rfl⟩ ⟨U, by
    rintro _ ⟨n, rfl⟩; exact hU n⟩
  have hx_tendsto : Tendsto xseq atTop (𝓝 xstar) :=
    tendsto_atTop_isLUB hxseq_mono.monotone hxstar
  have hs_tendsto : Tendsto s atTop (𝓝 ⟨t₀, ht₀_I⟩) := by
    rw [tendsto_subtype_rng]
    have hdiv : Tendsto (fun n : ℕ ↦ t₀ / ((n : ℝ) + 2)) atTop (𝓝 0) := by
      simpa [div_eq_mul_inv, mul_zero] using
        (tendsto_const_nhds (x := t₀)).mul (tendsto_inv_atTop_zero.comp
          (tendsto_natCast_atTop_atTop.atTop_add (tendsto_const_nhds (x := (2 : ℝ)))))
    simpa using tendsto_const_nhds.sub hdiv
  have hH_tendsto : Tendsto (fun n ↦ H (s n, xseq n)) atTop (𝓝 (H (⟨t₀, ht₀_I⟩, xstar))) :=
    (H.continuous.tendsto (⟨t₀, ht₀_I⟩, xstar)).comp (hs_tendsto.prodMk_nhds hx_tendsto)
  have hgeM₀ : M₀ ≤ H (⟨t₀, ht₀_I⟩, xstar) :=
    isClosed_Ici.mem_of_tendsto hH_tendsto (Eventually.of_forall fun n ↦ (hxseq_H n).le)
  have hx₀_le_xstar : x₀ ≤ xstar := (hxseq_ge 0).trans (hxstar.1 ⟨0, rfl⟩)
  have hleM : H (⟨t₀, ht₀_I⟩, xstar) ≤ M := hM xstar hx₀_le_xstar
  exact not_lt_of_ge (hgeM₀.trans hleM) hMM₀

private theorem exists_countable_coinitial_of_contractible_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ContractibleSpace X] : ∃ f : ℕ → X, ∀ x : X, ∃ n : ℕ, f n ≤ x := by
  have : ContractibleSpace Xᵒᵈ := by
    obtain ⟨e⟩ := ContractibleSpace.hequiv_unit (X := X)
    exact ⟨⟨e⟩⟩
  obtain ⟨f, hf⟩ := exists_countable_cofinal_of_contractible_orderTopology (X := Xᵒᵈ)
  exact ⟨fun n ↦ OrderDual.ofDual (f n), fun x ↦ hf (OrderDual.toDual x)⟩

/-- Every contractible linearly ordered topological space is σ-compact. -/
theorem sigmaCompactSpace_of_contractibleSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ContractibleSpace X] : SigmaCompactSpace X := by
  obtain ⟨a, ha⟩ := exists_countable_coinitial_of_contractible_orderTopology (X := X)
  obtain ⟨b, hb⟩ := exists_countable_cofinal_of_contractible_orderTopology (X := X)
  let a' : ℕ → X := fun n ↦ Nat.rec (a 0) (fun k prev ↦ min prev (a (k + 1))) n
  let b' : ℕ → X := fun n ↦ Nat.rec (b 0) (fun k prev ↦ max prev (b (k + 1))) n
  have ha'_le : ∀ n, a' n ≤ a n := fun n ↦ by cases n <;> simp [a']
  have hb'_ge : ∀ n, b n ≤ b' n := fun n ↦ by cases n <;> simp [b']
  have ha'_anti : Antitone a' := antitone_nat_of_succ_le fun n ↦ min_le_left _ _
  have hb'_mono : Monotone b' := monotone_nat_of_le_succ fun n ↦ le_max_left _ _
  refine ⟨fun n ↦ Icc (a' n) (b' n), fun n ↦ isCompact_Icc_of_preconnected' (a' n) (b' n), ?_⟩
  rw [eq_univ_iff_forall]
  intro x
  obtain ⟨n1, hn1⟩ := ha x
  obtain ⟨n2, hn2⟩ := hb x
  let N := max n1 n2
  refine mem_iUnion.mpr ⟨N, ?_, ?_⟩
  · exact (ha'_anti (le_max_left n1 n2)).trans ((ha'_le n1).trans hn1)
  · exact hn2.trans ((hb'_ge n2).trans (hb'_mono (le_max_right n1 n2)))

/-- Every contractible linearly ordered topological space is locally compact. -/
theorem locallyCompactSpace_of_contractibleSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ContractibleSpace X] : LocallyCompactSpace X := by
  have : DenselyOrdered X := denselyOrdered_of_preconnected
  have hcomp : ∀ a b : X, IsCompact (Icc a b) := isCompact_Icc_of_preconnected'
  refine ⟨fun x s hs ↦ ?_⟩
  by_cases hlt : ∃ a : X, a < x <;> by_cases hgt : ∃ b : X, x < b
  · obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hs hlt
    obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hs hgt
    obtain ⟨l', hll', hl'x⟩ := exists_between hlx
    obtain ⟨u', hxu', hu'u⟩ := exists_between hxu
    refine ⟨Icc l' u',
      Filter.mem_of_superset (isOpen_Ioo.mem_nhds ⟨hl'x, hxu'⟩) Ioo_subset_Icc_self,
      ?_, hcomp l' u'⟩
    intro y ⟨hly, hyu⟩
    rcases le_total y x with hyx | hxy
    · exact hIoc ⟨lt_of_lt_of_le hll' hly, hyx⟩
    · exact hIco ⟨hxy, lt_of_le_of_lt hyu hu'u⟩
  · obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hs hlt
    obtain ⟨l', hll', hl'x⟩ := exists_between hlx
    have hmax : ∀ y : X, y ≤ x := fun y ↦ not_lt.mp fun hy ↦ hgt ⟨y, hy⟩
    refine ⟨Icc l' x, Filter.mem_of_superset (isOpen_Ioi.mem_nhds hl'x)
      (fun y hy ↦ ⟨hy.le, hmax y⟩), ?_, hcomp l' x⟩
    intro y ⟨hly, hyx⟩
    exact hIoc ⟨lt_of_lt_of_le hll' hly, hyx⟩
  · obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hs hgt
    obtain ⟨u', hxu', hu'u⟩ := exists_between hxu
    have hmin : ∀ y : X, x ≤ y := fun y ↦ not_lt.mp fun hy ↦ hlt ⟨y, hy⟩
    refine ⟨Icc x u', Filter.mem_of_superset (isOpen_Iio.mem_nhds hxu')
      (fun y hy ↦ ⟨hmin y, hy.le⟩), ?_, hcomp x u'⟩
    intro y ⟨hxy, hyu⟩
    exact hIco ⟨hxy, lt_of_le_of_lt hyu hu'u⟩
  · have hsub : ∀ y : X, y = x := fun y ↦
      le_antisymm (not_lt.mp fun hy ↦ hgt ⟨y, hy⟩) (not_lt.mp fun hy ↦ hlt ⟨y, hy⟩)
    refine ⟨{x}, Filter.mem_of_superset univ_mem (fun y _ ↦ hsub y),
      singleton_subset_iff.mpr (mem_of_mem_nhds hs), isCompact_singleton⟩

/-- Every contractible linearly ordered topological space is separable. -/
theorem separableSpace_of_contractibleSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ContractibleSpace X] : SeparableSpace X := by
  obtain ⟨a, ha⟩ := exists_countable_coinitial_of_contractible_orderTopology (X := X)
  obtain ⟨b, hb⟩ := exists_countable_cofinal_of_contractible_orderTopology (X := X)
  let a' : ℕ → X := fun n ↦ Nat.rec (a 0) (fun k prev ↦ min prev (a (k + 1))) n
  let b' : ℕ → X := fun n ↦ Nat.rec (b 0) (fun k prev ↦ max prev (b (k + 1))) n
  have ha'_le : ∀ n, a' n ≤ a n := fun n ↦ by cases n <;> simp [a']
  have hb'_ge : ∀ n, b n ≤ b' n := fun n ↦ by cases n <;> simp [b']
  have ha'_anti : Antitone a' := antitone_nat_of_succ_le fun n ↦ min_le_left _ _
  have hb'_mono : Monotone b' := monotone_nat_of_le_succ fun n ↦ le_max_left _ _
  obtain ⟨Q, hQc, hQd⟩ := exists_countable_dense I
  let γ : ∀ n : ℕ, Path (a' n) (b' n) := fun n ↦
    (PathConnectedSpace.joined (a' n) (b' n)).somePath
  let f : ℕ → I → X := fun n t ↦ (γ n).toFun t
  let D : Set X := ⋃ n : ℕ, f n '' Q
  refine ⟨⟨D, countable_iUnion fun n ↦ hQc.image (f n), ?_⟩⟩
  intro x
  obtain ⟨n1, hn1⟩ := ha x
  obtain ⟨n2, hn2⟩ := hb x
  let N := max n1 n2
  have hx_mem : x ∈ Icc (a' N) (b' N) :=
    ⟨(ha'_anti (le_max_left n1 n2)).trans ((ha'_le n1).trans hn1),
      hn2.trans ((hb'_ge n2).trans (hb'_mono (le_max_right n1 n2)))⟩
  have hrange_conn : IsPreconnected (range (f N)) :=
    image_univ ▸ isPreconnected_univ.image (f N) (γ N).continuous.continuousOn
  have hx_range : x ∈ range (f N) :=
    hrange_conn.Icc_subset ⟨0, (γ N).source⟩ ⟨1, (γ N).target⟩ hx_mem
  obtain ⟨t, rfl⟩ := hx_range
  have ht_cl : t ∈ closure Q := hQd t
  have himg_cl : f N t ∈ closure (f N '' Q) :=
    image_closure_subset_closure_image (γ N).continuous ⟨t, ht_cl, rfl⟩
  exact closure_mono (subset_iUnion (fun n ↦ f n '' Q) N) himg_cl

/-- Every contractible linearly ordered topological space is second-countable. -/
theorem secondCountableTopology_of_contractibleSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ContractibleSpace X] : SecondCountableTopology X := by
  have : DenselyOrdered X := denselyOrdered_of_preconnected
  have : SeparableSpace X := separableSpace_of_contractibleSpace_orderTopology
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  let B : Set (Set X) :=
    {univ} ∪ (fun p : X × X ↦ Ioo p.1 p.2) '' (D ×ˢ D) ∪
      (fun d : X ↦ Ioi d) '' D ∪ (fun d : X ↦ Iio d) '' D
  have hBc : B.Countable :=
    (((countable_singleton univ).union ((hDc.prod hDc).image _)).union (hDc.image _)).union
      (hDc.image _)
  have hBbasis : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro s (((rfl | ⟨⟨d1, d2⟩, _, rfl⟩) | ⟨d, _, rfl⟩) | ⟨d, _, rfl⟩)
      · exact isOpen_univ
      · exact isOpen_Ioo
      · exact isOpen_Ioi
      · exact isOpen_Iio
    · intro x U hxU hUopen
      have hU : U ∈ 𝓝 x := hUopen.mem_nhds hxU
      by_cases hlt : ∃ a : X, a < x <;> by_cases hgt : ∃ b : X, x < b
      · obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hU hlt
        obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hU hgt
        obtain ⟨m1, hlm1, hm1x⟩ := exists_between hlx
        obtain ⟨m2, hxm2, hm2u⟩ := exists_between hxu
        obtain ⟨d1, ⟨hld1, hd1x⟩, hd1D⟩ :=
          hDd.inter_open_nonempty (Ioo l x) isOpen_Ioo ⟨m1, hlm1, hm1x⟩
        obtain ⟨d2, ⟨hxd2, hd2u⟩, hd2D⟩ :=
          hDd.inter_open_nonempty (Ioo x u) isOpen_Ioo ⟨m2, hxm2, hm2u⟩
        refine ⟨Ioo d1 d2, Or.inl (Or.inl (Or.inr ⟨(d1, d2), ⟨hd1D, hd2D⟩, rfl⟩)),
          ⟨hd1x, hxd2⟩, fun y ⟨hd1y, hyd2⟩ ↦ ?_⟩
        rcases le_total y x with hyx | hxy
        · exact hIoc ⟨lt_trans hld1 hd1y, hyx⟩
        · exact hIco ⟨hxy, lt_trans hyd2 hd2u⟩
      · obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hU hlt
        obtain ⟨m1, hlm1, hm1x⟩ := exists_between hlx
        obtain ⟨d1, ⟨hld1, hd1x⟩, hd1D⟩ :=
          hDd.inter_open_nonempty (Ioo l x) isOpen_Ioo ⟨m1, hlm1, hm1x⟩
        have hmax : ∀ y : X, y ≤ x := fun y ↦ not_lt.mp fun hy ↦ hgt ⟨y, hy⟩
        exact ⟨Ioi d1, Or.inl (Or.inr ⟨d1, hd1D, rfl⟩), hd1x,
          fun y hd1y ↦ hIoc ⟨lt_trans hld1 hd1y, hmax y⟩⟩
      · obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hU hgt
        obtain ⟨m2, hxm2, hm2u⟩ := exists_between hxu
        obtain ⟨d2, ⟨hxd2, hd2u⟩, hd2D⟩ :=
          hDd.inter_open_nonempty (Ioo x u) isOpen_Ioo ⟨m2, hxm2, hm2u⟩
        have hmin : ∀ y : X, x ≤ y := fun y ↦ not_lt.mp fun hy ↦ hlt ⟨y, hy⟩
        exact ⟨Iio d2, Or.inr ⟨d2, hd2D, rfl⟩, hxd2,
          fun y hyd2 ↦ hIco ⟨hmin y, lt_trans hyd2 hd2u⟩⟩
      · have hsub : ∀ y : X, y = x := fun y ↦
          le_antisymm (not_lt.mp fun hy ↦ hgt ⟨y, hy⟩) (not_lt.mp fun hy ↦ hlt ⟨y, hy⟩)
        exact ⟨univ, Or.inl (Or.inl (Or.inl rfl)), trivial, fun y _ ↦ hsub y ▸ hxU⟩
  exact ⟨⟨B, hBc, hBbasis.eq_generateFrom⟩⟩

/-- Every contractible linearly ordered topological space is completely metrizable. -/
theorem isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ContractibleSpace X] : TopologicalSpace.IsCompletelyMetrizableSpace X := by
  have : SecondCountableTopology X := secondCountableTopology_of_contractibleSpace_orderTopology
  have : LocallyCompactSpace X := locallyCompactSpace_of_contractibleSpace_orderTopology
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  exact isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.DoubledCircleArcs
section _Consolidated_005

/-!
# Injective paths on the circle with a multiplied point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter
open scoped unitInterval Real

namespace TopologyByExample.WithOrigins

variable {ι : Type*}

private noncomputable def loop (t : unitInterval) := Circle.exp (2 * π * t.val)

private theorem loop_zero : loop 0 = 1 := by simp [loop]
private theorem loop_one : loop 1 = 1 := by simp [loop]

private theorem continuous_loop : Continuous loop := by unfold loop; fun_prop

private theorem loop_injective_except_one {s t : unitInterval} (hs : s ≠ 1) (ht : t ≠ 1)
    (he : loop s = loop t) : s = t := by
  have hpi : 0 < 2 * π := by positivity
  have hlt {u : unitInterval} (hu : u ≠ 1) : u.val < 1 :=
    lt_of_le_of_ne u.property.2 (fun he ↦ hu (Subtype.ext he))
  have hmem {u : unitInterval} (hu : u ≠ 1) : 2 * π * u.val ∈ Ico 0 (2 * π) :=
    ⟨mul_nonneg hpi.le u.property.1, by nlinarith [mul_lt_mul_of_pos_left (hlt hu) hpi]⟩
  have hh := Circle.exp_injOn_Ico (a := 0) (b := 2 * π) (by simp) (hmem hs) (hmem ht) he
  exact Subtype.ext (mul_left_cancel₀ hpi.ne' hh)

private theorem arc_between_origins (i j : ι) (hij : i ≠ j) :
    ∃ p : Path (origin i : WithOrigins Circle 1 ι) (origin j), Function.Injective p := by
  classical
  let f (t : unitInterval) : WithOrigins Circle 1 ι :=
    if t = 1 then origin j else chart i (loop t)
  have hf : Continuous f := by
    apply continuous_iff_continuousAt.mpr
    intro t
    by_cases h1 : t = 1
    · subst t
      apply ((continuous_chart j).comp continuous_loop).continuousAt.congr_of_eventuallyEq
      filter_upwards [isOpen_ne.mem_nhds (show (1 : unitInterval) ≠ 0 by simp)] with s hs
      by_cases h : s = 1
      · subst s
        simp [f, loop_one, chart_apply, origin]
      · have hn : loop s ≠ 1 := fun he ↦ hs
          (loop_injective_except_one h (by simp) (he.trans loop_zero.symm))
        simpa [f, h, Function.comp_def, chart_apply] using mk_eq_mk_of_ne hn i j
    · apply ((continuous_chart i).comp continuous_loop).continuousAt.congr_of_eventuallyEq
      filter_upwards [isOpen_ne.mem_nhds h1] with s hs
      simp [f, hs]
  let p : Path (origin i) (origin j) :=
    ⟨⟨f, hf⟩, by simp [f, loop_zero, chart_apply, origin], by simp [f]⟩
  refine ⟨p, fun s t he ↦ ?_⟩
  change f s = f t at he
  by_cases hs : s = 1
  · subst s
    by_contra hn
    have ht : t ≠ 1 := Ne.symm hn
    have hr : (origin j : WithOrigins Circle 1 ι) ∈ range (chart i) :=
      ⟨loop t, by simpa [f, ht] using he.symm⟩
    exact hij (origin_mem_range_chart_iff.mp hr).symm
  · by_cases ht : t = 1
    · subst t
      have hr : (origin j : WithOrigins Circle 1 ι) ∈ range (chart i) :=
        ⟨loop s, by simpa [f, hs] using he⟩
      exact (hij (origin_mem_range_chart_iff.mp hr).symm).elim
    · exact loop_injective_except_one hs ht (chart_injective i (by simpa [f, hs, ht] using he))

/-- Replacing the point one of a circle by any number of origins preserves arc connectedness. -/
theorem injectivelyPathConnectedSpace_circle : InjectivelyPathConnectedSpace
    (WithOrigins Circle 1 ι) := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := exists_mk a
  obtain ⟨y, j, rfl⟩ := exists_mk b
  have inChart {x y : Circle} (k : ι) (hne : x ≠ y) :
      ∃ p : Path (mk x k : WithOrigins Circle 1 ι) (mk y k), Function.Injective p := by
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hne
    exact ⟨p.map (continuous_chart k), (chart_injective k).comp hp⟩
  by_cases hx : x = 1
  · subst x
    by_cases hy : y = 1
    · subst y
      exact arc_between_origins i j (fun h ↦ hab (h ▸ rfl))
    · obtain ⟨p, hp⟩ := inChart i (Ne.symm hy)
      exact ⟨p.cast rfl (mk_eq_mk_of_ne hy j i), hp⟩
  · have hxy : x ≠ y := by
      rintro rfl
      exact hab (mk_eq_mk_of_ne hx i j)
    obtain ⟨p, hp⟩ := inChart j hxy
    exact ⟨p.cast (mk_eq_mk_of_ne hx i j) rfl, hp⟩

end TopologyByExample.WithOrigins

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.FixedPointProduct
section _Consolidated_006

/-!
# Products with the Fixed-Point Property and Retract Reflection of Homotopy Properties

This module establishes:

* `TopologyByExample.fixedPointProperty_prod_of_hyperconnected`: if `X` is a Hausdorff space with
  the fixed-point property and `Y` is a nonempty hyperconnected space (every two nonempty open sets
  intersect) with the fixed-point property, then `X × Y` has the fixed-point property.
* `TopologyByExample.torsionFreeFundamentalGroupSpace_of_retract`: a retract of a space with
  torsion-free fundamental group has torsion-free fundamental group.
* `TopologyByExample.asphericalSpace_of_retract`: a retract of an aspherical space is aspherical.
* Product corollaries `not_torsionFreeFundamentalGroupSpace_prod_left` and
  `not_asphericalSpace_prod_left`.

This file was written by Antigravity (Google DeepMind's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

universe u v

/-- A continuous map from a hyperconnected space into a Hausdorff space is constant. -/
theorem continuous_const_of_hyperconnected {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    (hhyp : ∀ U V : Set Y, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty → (U ∩ V).Nonempty)
    {g : Y → X} (hg : Continuous g) (y₁ y₂ : Y) : g y₁ = g y₂ := by
  by_contra hne
  obtain ⟨U, V, hUo, hVo, h1U, h2V, hdisj⟩ := t2_separation hne
  obtain ⟨y, hyU, hyV⟩ := hhyp (g ⁻¹' U) (g ⁻¹' V) (hUo.preimage hg) (hVo.preimage hg)
    ⟨y₁, h1U⟩ ⟨y₂, h2V⟩
  exact Set.disjoint_left.mp hdisj hyU hyV

/-- If `X` is Hausdorff with the fixed-point property and `Y` is nonempty, hyperconnected, and has
the fixed-point property, then `X × Y` has the fixed-point property. -/
theorem fixedPointProperty_prod_of_hyperconnected {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] [hX : FixedPointProperty X] [Nonempty Y] [hY : FixedPointProperty Y]
    (hhyp : ∀ U V : Set Y, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty → (U ∩ V).Nonempty) :
    FixedPointProperty (X × Y) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  have hconst : ∀ x y₁ y₂, (f (x, y₁)).1 = (f (x, y₂)).1 := fun x ↦
    continuous_const_of_hyperconnected hhyp
      (continuous_fst.comp (hf.comp (continuous_const.prodMk continuous_id)))
  have hfst : Continuous (fun x : X ↦ (f (x, y₀)).1) :=
    continuous_fst.comp (hf.comp (continuous_id.prodMk continuous_const))
  obtain ⟨x₀, hx₀⟩ := hX.out _ hfst
  have hsnd : Continuous (fun y : Y ↦ (f (x₀, y)).2) :=
    continuous_snd.comp (hf.comp (continuous_const.prodMk continuous_id))
  obtain ⟨y₁, hy₁⟩ := hY.out _ hsnd
  refine ⟨(x₀, y₁), Prod.ext ?_ hy₁⟩
  calc (f (x₀, y₁)).1 = (f (x₀, y₀)).1 := hconst x₀ y₁ y₀
    _ = x₀ := hx₀

/-- A retract of a space with torsion-free fundamental group has torsion-free fundamental group. -/
theorem torsionFreeFundamentalGroupSpace_of_retract {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (i : C(X, Y)) (r : C(Y, X)) (hri : ∀ x, r (i x) = x)
    [hY : TorsionFreeFundamentalGroupSpace Y] : TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hgn ↦ ?_⟩
  let φ₁ : FundamentalGroup X x →* FundamentalGroup Y (i x) :=
    FundamentalGroup.mapOfEq i rfl
  let φ₂ : FundamentalGroup Y (i x) →* FundamentalGroup X x :=
    FundamentalGroup.mapOfEq r (hri x)
  have hcomp : ∀ h : FundamentalGroup X x, φ₂ (φ₁ h) = h := fun h ↦ by
    have h1 := FundamentalGroup.mapOfEq_apply i (rfl : i x = i x) h
    have h2 := FundamentalGroup.mapOfEq_apply r (hri x) (φ₁ h)
    change φ₂ (φ₁ h) = h
    rw [h2, h1]
    rcases h with ⟨p⟩
    refine Quotient.inductionOn p fun γ ↦ ?_
    apply congrArg CategoryTheory.End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (hri (γ t)).symm) rfl⟩
  have hφ₁_inj : Function.Injective φ₁ := fun a b hab ↦ by
    have := congrArg φ₂ hab
    rwa [hcomp, hcomp] at this
  apply hφ₁_inj
  rw [map_one]
  refine hY.out (i x) (φ₁ g) n hn ?_
  rw [← map_pow, hgn, map_one]

/-- A retract of an aspherical space is aspherical. -/
theorem asphericalSpace_of_retract {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (i : C(X, Y)) (r : C(Y, X)) (hri : ∀ x, r (i x) = x)
    [hY : AsphericalSpace Y] : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  let mapI : HomotopyGroup.Pi n X x → HomotopyGroup.Pi n Y (i x) :=
    Quotient.map'
      (fun f ↦ ⟨i.comp f.val, fun t ht ↦ by simp [f.property t ht]⟩)
      (fun f g ⟨H⟩ ↦ ⟨{
        toContinuousMap := i.comp H.toContinuousMap
        map_zero_left := fun t ↦ by simp
        map_one_left := fun t ↦ by simp
        prop' := fun s t ht ↦ by
          change i (H (s, t)) = i (f t)
          exact congrArg i (H.prop' s t ht)
      }⟩)
  let mapR : HomotopyGroup.Pi n Y (i x) → HomotopyGroup.Pi n X x :=
    Quotient.map'
      (fun f ↦ ⟨r.comp f.val, fun t ht ↦ by simp [f.property t ht, hri x]⟩)
      (fun f g ⟨H⟩ ↦ ⟨{
        toContinuousMap := r.comp H.toContinuousMap
        map_zero_left := fun t ↦ by simp
        map_one_left := fun t ↦ by simp
        prop' := fun s t ht ↦ by
          change r (H (s, t)) = r (f t)
          exact congrArg r (H.prop' s t ht)
      }⟩)
  have hleft : ∀ q : HomotopyGroup.Pi n X x, mapR (mapI q) = q := fun q ↦ by
    refine Quotient.inductionOn q fun f ↦ ?_
    apply Quotient.sound
    refine ⟨{
      toContinuousMap := ContinuousMap.comp f.val ContinuousMap.snd
      map_zero_left := fun t ↦ by simp [hri]
      map_one_left := fun t ↦ by simp
      prop' := fun s t ht ↦ by
        change f t = r (i (f t))
        exact (hri (f t)).symm
    }⟩
  have hsub := hY.out (i x) n hn
  refine ⟨fun a b ↦ ?_⟩
  rw [← hleft a, ← hleft b]
  exact congrArg mapR (Subsingleton.elim (mapI a) (mapI b))

/-- If `X` does not have torsion-free fundamental group and `Y` is nonempty, then `X × Y` does not
have torsion-free fundamental group. -/
theorem not_torsionFreeFundamentalGroupSpace_prod_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y]
    (hX : ¬TorsionFreeFundamentalGroupSpace X) :
    ¬TorsionFreeFundamentalGroupSpace (X × Y) := by
  intro hXY
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  exact hX (torsionFreeFundamentalGroupSpace_of_retract
    ⟨fun x ↦ (x, y₀), continuous_id.prodMk continuous_const⟩
    ⟨Prod.fst, continuous_fst⟩ (fun _ ↦ rfl))

/-- If `X` is not aspherical and `Y` is nonempty, then `X × Y` is not aspherical. -/
theorem not_asphericalSpace_prod_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y]
    (hX : ¬AsphericalSpace X) :
    ¬AsphericalSpace (X × Y) := by
  intro hXY
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  exact hX (asphericalSpace_of_retract
    ⟨fun x ↦ (x, y₀), continuous_id.prodMk continuous_const⟩
    ⟨Prod.fst, continuous_fst⟩ (fun _ ↦ rfl))

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.FixedPointProperty
section _Consolidated_007

/-!
# Fixed points on the open and closed extensions of a T₁ space

A continuous self-map either fixes the added point or is constant, by preservation
of specialisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X]

namespace OpenExtension

/-- The open extension of a T₁ space has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty (OpenExtension X) := by
  constructor
  intro f hf
  cases h : f point with
  | point => exact ⟨point, h⟩
  | coe x =>
    refine ⟨x, ?_⟩
    have hs := (specializes_point (x : OpenExtension X)).map hf
    rw [h] at hs
    cases hy : f x with
    | point => exact (point_specializes_iff.mp (hy ▸ hs)).symm
    | coe y =>
      rw [hy] at hs
      exact congrArg some (some_specializes_some_iff.mp hs).eq

end OpenExtension

namespace ClosedExtension

/-- The closed extension of a T₁ space has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty (ClosedExtension X) := by
  constructor
  intro f hf
  cases h : f point with
  | point => exact ⟨point, h⟩
  | coe x =>
    refine ⟨x, ?_⟩
    have hs := (point_specializes (x : ClosedExtension X)).map hf
    rw [h] at hs
    cases hy : f x with
    | point => exact absurd (hy ▸ hs) (not_some_specializes_point x)
    | coe y =>
      rw [hy] at hs
      exact congrArg some (isEmbedding_some.isInducing.specializes_iff.mp hs).eq.symm

end ClosedExtension

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.HomotopyMore
section _Consolidated_008

/-!
# Contractions in examples

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.HomotopyMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem shortcut (g : I → X) (h : ∀ x : X,
    Continuous (fun t : I ↦ if t = 0 then x else g t)) : ContractibleSpace X := by
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨g 1, ⟨{
    toFun := fun p ↦ if p.1 = 0 then p.2 else g p.1
    map_zero_left := by simp
    map_one_left := by simp
    continuous_toFun := ?_ }⟩⟩
  refine continuous_def.mpr fun U ho ↦ isOpen_iff_mem_nhds.mpr fun ⟨t,x⟩ hx ↦ ?_
  change (if t = 0 then x else g t) ∈ U at hx
  have hw := ((ho.preimage (h x)).preimage (continuous_fst (Y := X))).mem_nhds
    (x := (t, x)) hx
  by_cases he : t = 0
  · rw [ite_eq_left he] at hx
    filter_upwards [hw, (ho.preimage continuous_snd).mem_nhds (x := (t, x)) hx] with p hp hq
    change (if p.1 = 0 then x else g p.1) ∈ U at hp
    change (if p.1 = 0 then p.2 else g p.1) ∈ U
    split
    · exact hq
    · rename_i hn
      rwa [ite_eq_right hn] at hp
  · filter_upwards [hw, (isClosed_singleton.isOpen_compl.preimage continuous_fst).mem_nhds
      (x := (t, x)) he] with p hp hq
    change (if p.1 = 0 then x else g p.1) ∈ U at hp
    change (if p.1 = 0 then p.2 else g p.1) ∈ U
    change p.1 ≠ 0 at hq
    rw [ite_eq_right hq] at hp ⊢; assumption

open Cardinal in
/-- Use a common injective path after time zero. -/
theorem cofinite {A : Type*} (ha : 𝔠 ≤ #A) : ContractibleSpace (_root_.CofiniteTopology A) := by
  obtain ⟨e⟩ : Nonempty (I ↪ A) := by
    rw [← lift_mk_le', mk_unitInterval, lift_continuum, lift_uzero]
    exact ha
  let g := _root_.CofiniteTopology.of ∘ e
  apply shortcut g
  intro x
  refine CofiniteTopology.continuous_of_isClosed_preimage_singleton fun y ↦ ?_
  have hi : Injective g := _root_.CofiniteTopology.of.injective.comp e.injective
  apply Set.Finite.isClosed
  refine ((finite_singleton (0 : I)).union ((subsingleton_singleton (a := y)).preimage
    hi).finite).subset fun t ht ↦ ?_
  by_cases h : t = 0
  · exact .inl h
  exact .inr (by simpa only [mem_preimage, ite_eq_right h] using ht)

open CompactComplement in
/-- A path escaping to infinity tends to every point. -/
theorem compactComplement : ContractibleSpace CompactComplement := by
  apply shortcut (fun t ↦ ofReal (t.val)⁻¹)
  intro x
  apply continuous_iff_continuousAt.mpr
  intro t
  by_cases h : t = 0
  · subst t
    rw [ContinuousAt, ite_eq_left rfl]
    have ht : Tendsto (fun t : I ↦ ofReal (t.val)⁻¹) (𝓝[≠] 0) (𝓝 x) := by
      apply tendsto_nhds_of_tendsto_cocompact
      refine (tendsto_inv_nhdsGT_zero.comp ?_).mono_right atTop_le_cocompact
      exact tendsto_nhdsWithin_iff.mpr ⟨continuous_subtypeVal.continuousWithinAt,
        eventually_mem_nhdsWithin.mono fun y hy ↦
          lt_of_le_of_ne y.property.1 (fun he ↦ hy (Subtype.ext he.symm))⟩
    intro s hs
    rw [mem_map]
    filter_upwards [eventually_nhdsWithin_iff.mp (ht.eventually hs)] with y hy
    change (if y = 0 then x else ofReal (y.val)⁻¹) ∈ s
    split
    · exact mem_of_mem_nhds hs
    · exact hy (by assumption)
  · refine ContinuousAt.congr (continuous_ofReal.continuousAt.comp
      (continuous_subtypeVal.continuousAt.inv₀ (show t.val ≠ 0 from
        fun he ↦ h (Subtype.ext he)))) ?_
    filter_upwards [isClosed_singleton.isOpen_compl.mem_nhds h] with y hy
    simp [show y ≠ 0 from hy]

open InterlockingInterval in
/-- An initial segment lies in every nonempty open set. -/
theorem interlocking : ContractibleSpace InterlockingInterval := by
  let g (t : I) := if h : t = 0 then mk (1/2) 0 (by norm_num) (by norm_num) else
    mk (t.val / 2) 0 (by
      have : 0 < t.val := lt_of_le_of_ne t.property.1 fun he ↦ h (Subtype.ext he.symm)
      simpa using half_pos this) (by simp only [Nat.cast_zero]; linarith [t.property.2])
  apply shortcut g
  intro x
  apply continuous_generateFrom_iff.mpr
  rintro _ ⟨n, hn, rfl⟩
  have ht : IsOpen {t : I | t.val / 2 < (n : ℝ)⁻¹} :=
    isOpen_lt (continuous_subtypeVal.div_const _) continuous_const
  have he (t : I) (h : t ≠ 0) : g t ∈ S n ↔ t.val / 2 < (n : ℝ)⁻¹ := by
    simp only [g, dite_eq_right h]
    exact or_iff_left (fun h ↦ by
      have : (1 : ℝ) ≤ n := by exact_mod_cast hn
      have : (n : ℝ) < t.val / 2 := h.1
      linarith [t.property.2])
  by_cases hx : x ∈ S n
  · convert ht using 1
    ext t
    by_cases h : t = 0
    · subst t
      simp [hx, hn]
    simpa only [mem_preimage, mem_ofPred_eq, ite_eq_right h] using he t h
  · convert ht.inter (isClosed_singleton (x := (0 : I))).isOpen_compl using 1
    ext t
    by_cases h : t = 0
    · simp [h, hx]
    simp [h, he t h]

/-- Specialization pointwise gives a homotopy. -/
theorem jump {f g : C(X, Y)} (h : ∀ x, f x ⤳ g x) : f.Homotopic g := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hc : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact ⟨{
    toFun := S.piecewise (g ∘ Prod.snd) (f ∘ Prod.snd)
    continuous_toFun := hc.continuous_piecewise_of_specializes (g.continuous.comp continuous_snd)
      (f.continuous.comp continuous_snd) fun z ↦ h z.2
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise] }⟩

open DivisorTopology in
/-- Doubling is a common multiple of the argument and two. -/
theorem divisor : ContractibleSpace DivisorTopology := by
  let f : C(DivisorTopology, DivisorTopology) :=
    ⟨fun x ↦ ⟨2*x.val, by have := x.two_le; omega⟩, continuous_def.mpr fun U ho ↦
      isOpen_iff.mpr fun a b hab hb ↦ isOpen_iff.mp ho _ _ (Nat.mul_dvd_mul_left _ hab) hb⟩
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨two,
    ContinuousMap.Homotopic.trans (g := f) (jump ?_) (jump ?_).symm⟩
  · exact fun x ↦ specializes_iff_forall_open.mpr fun U ho hu ↦
      isOpen_iff.mp ho _ _ (dvd_mul_left _ _) hu
  · exact fun x ↦ specializes_iff_forall_open.mpr fun U ho hu ↦
      isOpen_iff.mp ho _ _ (dvd_mul_right _ _) hu

/-- Contract pointwise in every coordinate. -/
theorem cube : ContractibleSpace ContinuumCube := by
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨fun _ ↦ 0, ⟨{
    toFun := fun p i ↦ unitInterval.symm p.1 * p.2 i
    continuous_toFun := continuous_pi fun i ↦ (unitInterval.continuous_symm.comp
      continuous_fst).mul ((continuous_apply i).comp continuous_snd)
    map_zero_left := by simp
    map_one_left := by simp }⟩⟩

/-- Monotone functions form a convex set in the pointwise topology. -/
theorem helly : ContractibleSpace Helly.Space :=
  Helly.embedding_realMap.toHomeomorph.contractibleSpace_iff.mpr
    (Helly.convex_range.contractibleSpace (range_nonempty _))

open WithOrigins in
/-- On either sheet contract towards zero. -/
theorem telophase : ContractibleSpace Telophase := by
  choose a i he using (fun q : Telophase ↦ exists_mk q)
  let F (p : I × Telophase) : Telophase := mk (unitInterval.symm p.1 * a p.2) (i p.2)
  have hf (t x : I) (j : Bool) :
      F (t, chart j x) = mk (unitInterval.symm t * x) j := by
    obtain ⟨h, h'⟩ := mk_eq_mk_iff.mp (he (mk x j))
    unfold F
    rw [chart_apply, h]
    exact mk_eq_mk_iff.mpr ⟨rfl, fun e ↦ h' (h.trans (le_antisymm unitInterval.le_one'
      (e ▸ unitInterval.mul_le_right)))⟩
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨mk 0 false, ⟨{
    toFun := F
    map_zero_left := ?_
    map_one_left := ?_
    continuous_toFun := ?_ }⟩⟩
  · apply continuous_def.mpr
    intro U ho
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro ⟨t, q⟩ h
    obtain ⟨x, j, rfl⟩ := exists_mk q
    let e := Prod.map (id : I → I) (chart j : I → Telophase)
    have he : IsOpenMap e := IsOpenMap.id.prodMap (isOpenMap_chart _)
    have hc : Continuous (F ∘ e) := by
      have hh : F ∘ e = fun p : I × I ↦ chart j (unitInterval.symm p.1 * p.2) :=
        funext fun _ ↦ hf _ _ _
      rw [hh]
      exact (continuous_chart j).comp
        ((unitInterval.continuous_symm.comp continuous_fst).mul continuous_snd)
    exact mem_of_superset ((he _ (ho.preimage hc)).mem_nhds ⟨(t,x), h, rfl⟩)
      (image_preimage_subset e (F ⁻¹' U))
  · intro x
    simpa [F] using he x
  · intro x
    simp only [F, unitInterval.symm_one, zero_mul]
    exact mk_eq_mk_of_ne zero_ne_one _ _

open RadialInterval in
/-- The contraction is continuous on each parametrized line, as a map into
the space of paths. -/
theorem radialInterval : ContractibleSpace RadialInterval := by
  let F (x : RadialInterval) (t : I) := lineMap (toRI.symm x) (unitInterval.symm t)
  have hf (x) : Continuous (F x) := by
    by_cases h : toRI.symm x = 0
    · simpa [F, lineMap, h] using (continuous_const (X := I) (y := toRI 0))
    exact (continuous_lineMap h).comp
      (continuous_subtypeVal.comp unitInterval.continuous_symm)
  let G (x) : C(I, RadialInterval) := ⟨F x, hf x⟩
  have hg : Continuous G := by
    refine continuous_of_lineMap fun u hu ↦ ContinuousMap.continuous_of_continuous_uncurry _ ?_
    have he : uncurry (fun x t ↦ G (lineMap u x) t) =
        fun p : ℝ × I ↦ lineMap u ((unitInterval.symm p.2).val * p.1) := by
      ext p
      simp [uncurry, G, F, lineMap, mul_assoc]
    simp only [comp_apply, he]
    exact (continuous_lineMap hu).comp (((continuous_subtypeVal.comp
      unitInterval.continuous_symm).comp continuous_snd).mul continuous_fst)
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨toRI 0, ⟨{
    toFun := fun p ↦ G p.2 p.1
    continuous_toFun := (ContinuousMap.continuous_uncurry_of_continuous
      (⟨G, hg⟩ : C(RadialInterval, C(I, RadialInterval)))).comp continuous_swap
    map_zero_left := fun x ↦ by simp [G, F, lineMap]
    map_one_left := fun x ↦ by simp [G, F, lineMap] }⟩⟩

open RadialMetric in
/-- Off zero, nearby points are on the same line. At zero all directions
have the same distance formula. -/
theorem radialMetric : ContractibleSpace RadialMetric := by
  let F (p : I × RadialMetric) := ((unitInterval.symm p.1).val : ℂ) * toRad.symm p.2
  have hf : Continuous F := by
    unfold F
    exact (((continuous_subtypeVal.comp unitInterval.continuous_symm).comp
      continuous_fst).ofReal).mul (continuous_symm_toRad.comp continuous_snd)
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨toRad 0, ⟨{
    toFun := fun p ↦ toRad (F p)
    map_zero_left := fun x ↦ by simp [F]
    map_one_left := fun x ↦ by simp [F]
    continuous_toFun := ?_ }⟩⟩
  apply continuous_iff_continuousAt.mpr
  intro p
  have hc : ∀ᶠ q in 𝓝 p, Coll (toRad.symm q.2) (toRad.symm p.2) := by
    by_cases h : toRad.symm p.2 = 0
    · exact Eventually.of_forall fun q ↦ by rw [h]; apply coll_zero_right
    filter_upwards [continuous_snd.continuousAt (x := p)
      (Metric.ball_mem_nhds p.2 (norm_pos_iff.mpr h))] with q hq
    by_contra he
    change rdist (toRad.symm q.2) (toRad.symm p.2) < _ at hq
    rw [rdist_of_not_coll he] at hq
    exact hq.not_ge (le_add_of_nonneg_left (norm_nonneg _))
  apply tendsto_iff_dist_tendsto_zero.mpr
  refine (tendsto_iff_dist_tendsto_zero.mp (hf.tendsto p)).congr' ?_
  filter_upwards [hc] with q hq
  have he : Coll (F q) (F p) := by
    simp only [F, Coll, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      zero_mul, sub_zero, add_zero]
    unfold Coll at hq
    linear_combination ((unitInterval.symm q.1).val * (unitInterval.symm p.1).val) * hq
  rw [dist_eq, rdist_of_coll he, dist_eq_norm]

open Niemytzki in
/-- First lift vertically into the ordinary upper half-plane. -/
theorem niemytzki : ContractibleSpace Niemytzki := by
  let F (p : I × Niemytzki) := (p.2.toPlane.1, p.2.toPlane.2 + p.1.val)
  have hf : Continuous F := ((continuous_toPlane.comp continuous_snd).fst).prodMk
    ((continuous_toPlane.comp continuous_snd).snd.add (continuous_subtypeVal.comp continuous_fst))
  have hc : Continuous (ofPlane ∘ F) := by
    apply continuous_iff_continuousAt.mpr
    intro p
    by_cases h : 0 < (F p).2
    · exact (continuousAt_ofPlane h).comp (hf.continuousAt)
    have h1 : p.1 = 0 := Subtype.ext (by
      change ¬0 < p.2.toPlane.2 + p.1.val at h
      change p.1.val = 0
      exact le_antisymm (by linarith [p.2.snd_nonneg]) p.1.property.1)
    have h2 : p.2.toPlane.2 = 0 := by
      change ¬0 < p.2.toPlane.2 + p.1.val at h
      linarith [p.2.snd_nonneg, p.1.property.1]
    obtain ⟨t, q⟩ := p
    change t = 0 at h1
    subst t
    obtain ⟨x, rfl⟩ : ∃ x, q = axisPt x := ⟨_, eq_axisPt h2⟩
    have he : (ofPlane ∘ F) (0, axisPt x) = axisPt x := by
      simp [F, axisPt]
    rw [ContinuousAt, he]
    refine (hasBasis_nhds_axisPt x).tendsto_right_iff.mpr fun r hr ↦ ?_
    have hδ := (hasBasis_nhds_axisPt x).mem_of_mem (show 0 < r/4 by positivity)
    filter_upwards [(continuous_subtypeVal.comp continuous_fst).continuousAt
      (x := ((0 : I), axisPt x)) (gt_mem_nhds (show (0 : ℝ) < r/4 by positivity)),
      continuous_snd.continuousAt hδ] with p ht hp
    change p.1.val < r/4 at ht
    change p.2 ∈ insert (axisPt x) (disc x (r/4)) at hp
    change ofPlane (F p) ∈ _
    have ht' := p.1.property.1
    rcases hp with hp | hp
    · rw [show F p = (x, p.1.val) by simp [F, hp]]
      rcases ht'.eq_or_lt with ht' | ht'
      · left
        rw [← ht']
        rfl
      exact .inr (ofPlane_mem_disc ht' (by linarith))
    right
    apply (ofPlane_mem_disc_iff (show 0 ≤ (F p).2 from add_nonneg p.2.snd_nonneg ht')).mpr
    change (p.2.toPlane.1 - x)^2 + p.2.toPlane.2^2 < 2*(r/4)*p.2.toPlane.2 at hp
    change (p.2.toPlane.1 - x)^2 + (p.2.toPlane.2 + p.1.val)^2 < 2*r*(p.2.toPlane.2 + p.1.val)
    have hy : p.2.toPlane.2 < r/2 := by nlinarith [sq_nonneg (p.2.toPlane.1-x)]
    nlinarith [p.2.snd_nonneg]
  let G : C(Niemytzki, Niemytzki) :=
    ⟨fun x ↦ ofPlane (F (1,x)), hc.comp (continuous_const.prodMk continuous_id)⟩
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨ofPlane (0,1),
    ContinuousMap.Homotopic.trans (g := G) ⟨{
      toFun := ofPlane ∘ F
      continuous_toFun := hc
      map_zero_left := fun x ↦ by simp [F]
      map_one_left := fun _ ↦ rfl }⟩ ⟨{
      toFun := fun p ↦ ofPlane ((unitInterval.symm p.1).val * p.2.toPlane.1,
        (unitInterval.symm p.1).val * p.2.toPlane.2 + 1)
      continuous_toFun := ?_
      map_zero_left := fun x ↦ by simp [G, F]
      map_one_left := fun x ↦ by simp }⟩⟩
  let k : I × Niemytzki → ℝ := fun p ↦ (unitInterval.symm p.1).val
  have hk : Continuous k := continuous_subtypeVal.comp (unitInterval.continuous_symm.comp
    continuous_fst)
  apply continuous_iff_continuousAt.mpr
  intro p
  exact (continuousAt_ofPlane (q := (k p * p.2.toPlane.1, k p * p.2.toPlane.2 + 1))
    (by exact add_pos_of_nonneg_of_pos (mul_nonneg (unitInterval.symm p.1).property.1
      p.2.snd_nonneg) one_pos)).comp (f := fun q : I × Niemytzki ↦
      (k q * q.2.toPlane.1, k q * q.2.toPlane.2 + 1)) (x := p)
    (((hk.mul (continuous_toPlane.comp continuous_snd).fst).prodMk
      ((hk.mul (continuous_toPlane.comp continuous_snd).snd).add continuous_const)).continuousAt)

private noncomputable def zig (r : ℝ) : KhalimskyLine := ⟨⌊r⌋ + ⌈r⌉⟩

private theorem zig_le (x : ℝ) : ∀ᶠ y in 𝓝 x, zig x ≤ zig y := by
  filter_upwards [lt_mem_nhds (show (⌈x⌉ : ℝ) - 1 < x by linarith [Int.ceil_lt_add_one x]),
    gt_mem_nhds (Int.lt_floor_add_one x)] with y hy hy'
  have h1 : ⌈x⌉ - 1 ≤ ⌊y⌋ := Int.le_floor.mpr (by push_cast; exact le_of_lt hy)
  have h2 : ⌈y⌉ ≤ ⌊x⌋ + 1 := Int.ceil_le.mpr (by push_cast; exact le_of_lt hy')
  have h3 : ⌊y⌋ ≤ ⌈y⌉ := Int.floor_le_ceil _
  have h4 : ⌊x⌋ ≤ ⌈x⌉ := Int.floor_le_ceil _
  have h5 : ⌊y⌋ = ⌈y⌉ → ⌈x⌉ ≤ ⌊y⌋ ∧ ⌈y⌉ ≤ ⌊x⌋ := by
    intro h
    have he : y = (⌊y⌋ : ℝ) := le_antisymm (h ▸ Int.le_ceil y) (Int.floor_le y)
    rw [← h]
    change (⌈x⌉ : ℝ) - 1 < y at hy
    change y < (⌊x⌋ : ℝ) + 1 at hy'
    constructor
    · by_contra! ha'
      have : (⌊y⌋ : ℝ) + 1 ≤ ⌈x⌉ := by exact_mod_cast Int.add_one_le_of_lt ha'
      linarith
    · by_contra! ha'
      have : (⌊x⌋ : ℝ) + 1 ≤ ⌊y⌋ := by exact_mod_cast Int.add_one_le_of_lt ha'
      linarith
  have h6 : ⌈y⌉ ≤ ⌊y⌋ + 1 := Int.ceil_le.mpr (by
    push_cast; exact (Int.lt_floor_add_one y).le)
  simp only [KhalimskyLine.le_def, zig]
  by_cases h : ⌊y⌋ = ⌈y⌉
  · obtain ⟨_, _⟩ := h5 h
    omega
  omega

private def clip (x y : KhalimskyLine) : KhalimskyLine :=
  ⟨max (-y.toInt) (min y.toInt x.toInt)⟩

private theorem clip_le {a b c d : KhalimskyLine} (h : a ≤ b) (k : c ≤ d) :
    clip a c ≤ clip b d := by
  simp only [KhalimskyLine.le_def, clip] at *
  omega

/-- Clamp the integers to a shrinking symmetric interval, changing
its radius by one at each step. -/
theorem khalimsky : ContractibleSpace KhalimskyLine := by
  let r (t : I) := t.val⁻¹ - 1
  let F (p : I × KhalimskyLine) :=
    if p.1 = 0 then p.2 else clip p.2 (zig (r p.1))
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨⟨0⟩, ⟨{
    toFun := F
    map_zero_left := by simp [F]
    map_one_left := fun x ↦ by
      apply KhalimskyLine.toInt_injective
      simp [F, clip, zig, r]
    continuous_toFun := ?_ }⟩⟩
  apply continuous_iff_continuousAt.mpr
  intro p
  rw [ContinuousAt, Topology.IsUpperSet.nhds_eq_principal_Ici (F p), tendsto_principal]
  have ha : ∀ᶠ q in 𝓝 p, p.2 ≤ q.2 :=
    continuous_snd.continuousAt (KhalimskyLine.isOpen_Ici _ |>.mem_nhds self_mem_Ici)
  by_cases h : p.1 = 0
  · have ht : Tendsto (fun t : I ↦ t.val⁻¹) (𝓝[≠] 0) atTop := by
      refine tendsto_inv_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.mpr
        ⟨continuous_subtypeVal.continuousWithinAt, ?_⟩)
      exact eventually_mem_nhdsWithin.mono fun y hy ↦
        lt_of_le_of_ne y.property.1 (fun he ↦ hy (Subtype.ext he.symm))
    have he := eventually_nhdsWithin_iff.mp (ht.eventually
      (eventually_ge_atTop (((|p.2.toInt| : ℤ) : ℝ) + 1)))
    rw [← h] at he
    filter_upwards [ha, continuous_fst.continuousAt.eventually he] with q hq hq'
    simp only [F, h, ite_true, mem_Ici]
    split
    · exact hq
    · rename_i hn
      have hk : |p.2.toInt| ≤ ⌊r q.1⌋ := Int.le_floor.mpr
        (le_sub_iff_add_le.mpr (hq' (by simpa only [h, mem_compl_iff, mem_singleton_iff] using hn)))
      have hz : clip p.2 (zig (r q.1)) = p.2 := by
        apply KhalimskyLine.toInt_injective
        simp only [clip, zig]
        have := Int.floor_le_ceil (r q.1)
        have := le_abs_self p.2.toInt
        have := neg_le_abs p.2.toInt
        omega
      exact hz ▸ clip_le hq (le_refl (zig (r q.1)))
  · have ht : ContinuousAt r p.1 := (continuous_subtypeVal.continuousAt.inv₀
      (show p.1.val ≠ 0 from fun e ↦ h (Subtype.ext e))).sub continuousAt_const
    filter_upwards [ha, continuous_fst.continuousAt.eventually (ht.eventually (zig_le _)),
      (isClosed_singleton.isOpen_compl.preimage continuous_fst).mem_nhds (x := p) h]
      with q hq hq' he
    simp only [F, ite_eq_right h, ite_eq_right (show q.1 ≠ 0 from he), mem_Ici]
    exact clip_le hq hq'

end TopologyByExample.HomotopyMore

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.HomotopyMoreLong
section _Consolidated_009

/-!
# Long spaces and a branching prefix order

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.HomotopyMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A loop in a simply connected subspace contracts in the whole space. -/
theorem inside {s : Set X} {x : X} (p : Path x x) (hc : ContractibleSpace s)
    (hs : ∀ t, p t ∈ s) : p.Homotopic (.refl x) := by
  obtain ⟨F, _⟩ := (isSimplyConnected_iff_exists_homotopy_refl_forall_mem.mp
    (show IsSimplyConnected s from inferInstanceAs (SimplyConnectedSpace s))).2 x p hs
  exact ⟨F⟩

open Gao in
/-- A loop sees only words with a common prefix. -/
theorem gaoSimple : SimplyConnectedSpace Gao.Space := by
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨⟨inferInstance, PathPreconnectedSpace.joined⟩,
    fun x p ↦ ?_⟩
  have : ContractibleSpace I := (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩
  obtain ⟨k, hk⟩ := (isCompact_iff_bddBelow _).mp (isCompact_range p.continuous)
  obtain ⟨a, ha⟩ := (ones x).finite_toSet.bddBelow
  let b := min (min (k-1) (a-1)) 0
  let z := zero b (min_le_right _ _)
  let S := insert z (range p)
  have hz : HasFocalPoint S := by
    refine ⟨⟨⟨z, mem_insert _ _⟩, fun y ↦ IsInducing.subtypeVal.specializes_iff.mp ?_⟩⟩
    apply specializes_iff_prefix.mpr
    rcases y with ⟨y, rfl | hy⟩
    · exact Prefix.refl _
    have hy' : k ≤ length y := hk (mem_image_of_mem _ hy)
    obtain ⟨q, hq⟩ := (isPathConnected_range p.continuous).joinedIn x
      ⟨0, p.source⟩ y hy
    have he := label_eq_endpoints q (k := k) (fun t ↦ hk (mem_image_of_mem _ (hq t)))
    change Prefix z y
    refine ⟨show b ≤ length y by unfold b; omega, fun i hi ↦ ?_⟩
    change i ≤ b at hi
    have hi' : i < k := by unfold b at hi; omega
    have hm : i ∉ ones y := by
      intro h
      have hs : i ∈ label k y := Finset.mem_filter.mpr ⟨h, hi'⟩
      rw [← he] at hs
      have hx : a ≤ i := ha (Finset.mem_filter.mp hs).1
      unfold b at hi
      omega
    simpa [z, ones, zero] using (show i ∉ y.val.2 from hm)
  exact inside (s := S) p HasFocalPoint.contractible (fun t ↦ .inr (mem_range_self t))

section Order
variable {A : Type*} [ConditionallyCompleteLinearOrder A] [TopologicalSpace A]
    [OrderTopology A] [NoMaxOrder A]
    (hb : ∀ S : Set A, S.Countable → BddAbove S)

omit [NoMaxOrder A] in
include hb in
private theorem meet {ι : Type*} [Countable ι] (C : ι → Set A) (hc : ∀ i, IsClosed (C i))
    (hu : ∀ i, ¬ BddAbove (C i)) (a : A) : ∃ x ≥ a, ∀ i, x ∈ C i := by
  choose f hf hlt using fun i ↦ not_bddAbove_iff.mp (hu i)
  choose g hg using fun x ↦ hb _ ((countable_range (fun i ↦ f i x)).insert x)
  let s : ℕ → A := Nat.rec a (fun _ x ↦ g x)
  have h := isLUB_csSup (range_nonempty s) (hb _ (countable_range s))
  refine ⟨_, h.1 (mem_range_self 0), fun i ↦ ?_⟩
  have h' : IsLUB (range (f i ∘ s)) (sSup (range s)) := by
    constructor
    · rintro _ ⟨n, rfl⟩
      exact (hg (s n) (.inr (mem_range_self i))).trans (h.1 (mem_range_self (n+1)))
    · intro b hb
      refine h.2 ?_
      rintro _ ⟨n, rfl⟩
      exact (hlt i (s n)).le.trans (hb (mem_range_self n))
  exact closure_minimal (range_subset_iff.mpr fun n ↦ hf i (s n)) (hc i)
    (h'.mem_closure (range_nonempty _))

include hb in
private theorem long_not : ¬ContractibleSpace A := by
  intro h
  obtain ⟨a, ⟨F⟩⟩ := id_nullhomotopic A
  obtain ⟨D, hd, ht⟩ := exists_countable_dense I
  let L (t : I) (b : A) := {x : A | F (t,x) ≤ b}
  have hc (t b) : IsClosed (L t b) :=
    isClosed_le (F.continuous.comp (continuous_const.prodMk continuous_id)) continuous_const
  let T := {t ∈ D | ∃ b, ¬ BddAbove (L t b)}
  have : Countable T := (hd.mono (show T ⊆ D from fun _ h ↦ h.1)).to_subtype
  choose b hu using fun t : T ↦ t.property.2
  obtain ⟨c, hc'⟩ := hb _ ((countable_range b).insert a)
  obtain ⟨d, hcd⟩ := exists_gt c
  obtain ⟨e, hde⟩ := exists_gt d
  have : Countable (D \ T : Set I) := (hd.mono sdiff_subset).to_subtype
  have hu' (t : (D \ T : Set I)) : BddAbove (L t e) := by
    by_contra h
    exact t.property.2 ⟨t.property.1, e, h⟩
  choose r hr using hu'
  obtain ⟨m, hm⟩ := hb _ ((countable_range r).insert e)
  obtain ⟨n, hmn⟩ := exists_gt m
  obtain ⟨x, hx, he⟩ := meet hb (fun t : T ↦ L t (b t)) (fun _ ↦ hc _ _) hu n
  have hmx := hmn.trans_le hx
  have hf : Continuous fun t ↦ F (t,x) :=
    F.continuous.comp (continuous_id.prodMk continuous_const)
  have hs : D ⊆ (fun t ↦ F (t,x)) ⁻¹' (Ioo c e)ᶜ := by
    intro t ht h
    change F (t,x) ∈ Ioo c e at h
    by_cases hk : t ∈ T
    · exact h.1.not_ge (le_trans (he ⟨t, hk⟩) (hc' (.inr (mem_range_self _))))
    exact hmx.not_ge (le_trans (hr ⟨t, ht, hk⟩ h.2.le) (hm (.inr (mem_range_self _))))
  have hw : d ∈ Icc (F (1,x)) (F (0,x)) := by
    rw [show F (1,x) = a from F.map_one_left x, show F (0,x) = x from F.map_zero_left x]
    exact ⟨(hc' (.inl rfl)).trans hcd.le, hde.le.trans ((hm (.inl rfl)).trans hmx.le)⟩
  obtain ⟨t, rt⟩ := intermediate_value_univ 1 0 hf hw
  exact closure_minimal hs (isOpen_Ioo.isClosed_compl.preimage hf) (ht t)
    (show F (t,x) ∈ Ioo c e by rw [show F (t,x) = d from rt]; exact ⟨hcd, hde⟩)

end Order

/-- The long ray cannot be contracted. -/
theorem longRay : ¬ContractibleSpace LongRay :=
  long_not (fun _ ↦ LongRay.bddAbove_of_countable)

/-- The same obstruction on the open long ray. -/
theorem openRay : ¬ContractibleSpace OpenLongRay :=
  long_not (fun _ ↦ OpenLongRay.bddAbove_of_countable)

/-- The same obstruction on the long line. -/
theorem longLine : ¬ContractibleSpace LongLine :=
  long_not (fun _ hs ↦ (LongLine.bddAbove_bddBelow_of_countable hs).1)

private theorem arc {X : Type*} [TopologicalSpace X] (e : X ≃ₜ I) : ContractibleSpace X :=
  e.contractibleSpace_iff.mpr ((convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩)

/-- Every loop lies in a closed arc. -/
theorem openRaySimple : SimplyConnectedSpace OpenLongRay := by
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨⟨inferInstance, PathPreconnectedSpace.joined⟩,
    fun x p ↦ ?_⟩
  obtain ⟨a, ha⟩ := (isCompact_range p.continuous).bddBelow
  obtain ⟨b, hb⟩ := (isCompact_range p.continuous).bddAbove
  obtain ⟨c, hc⟩ := exists_gt b
  obtain ⟨D, hd, ht⟩ := OpenLongRay.exists_countable_dense_Iic c
  obtain ⟨e⟩ := nonempty_homeomorph_Icc_of_countable_dense
    (show a < c from lt_of_le_of_lt ((ha (mem_range_self 0)).trans (hb (mem_range_self 0))) hc)
    hd (fun x y _ ↦ ht x y)
  exact inside p (arc e) fun t ↦ ⟨ha (mem_range_self t), (hb (mem_range_self t)).trans hc.le⟩

/-- On the long ray a loop is contained in a compact initial interval. -/
theorem longRaySimple : SimplyConnectedSpace LongRay := by
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨⟨inferInstance, PathPreconnectedSpace.joined⟩,
    fun x p ↦ ?_⟩
  obtain ⟨b, hb⟩ := (isCompact_range p.continuous).bddAbove
  obtain ⟨c, hc⟩ := exists_gt b
  obtain ⟨e⟩ := LongRay.nonempty_homeomorph_Icc (bot_le.trans_lt hc)
  exact inside p (arc e) fun t ↦ ⟨bot_le, (hb (mem_range_self t)).trans hc.le⟩

end TopologyByExample.HomotopyMore

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.MillerGraphCircles
section _Consolidated_010

/-!
# The constructed graph boundaries are actual simple closed curves

The convex gauge homeomorphism carries a nondegenerate rectangle boundary
to the complex unit circle. Composing its inverse with the explicit vertical
homeomorphism identifies each graph boundary with the circle itself. The
image equality is retained, so the constructed separator is exactly the
simple closed curve, not merely a set containing some unrelated circle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Metric

namespace TopologyByExample.MillerGraphs

/-- Every nondegenerate rectangle frame is homeomorphic to the complex unit circle. -/
theorem nonempty_circle_homeomorph_rectangleFrame {a b : ℝ} (hab : a < b) :
    Nonempty (Circle ≃ₜ rectangleFrame a b) := by
  let e : ℂ ≃ₜ (ℝ × ℝ) := Complex.equivRealProdCLM.toHomeomorph
  let R : Set (ℝ × ℝ) := Icc a b ×ˢ Icc (0 : ℝ) 1
  let S : Set ℂ := e ⁻¹' R
  have hRc : IsCompact R := isCompact_Icc.prod isCompact_Icc
  have hRi : interior R = Ioo a b ×ˢ Ioo (0 : ℝ) 1 := by
    simp only [R, interior_prod_eq, interior_Icc]
  have hSc : IsCompact S := e.isCompact_preimage.mpr hRc
  have hSi : (interior S).Nonempty := by
    rw [show interior S = e ⁻¹' interior R from (e.preimage_interior R).symm, hRi]
    refine ⟨e.symm ((a + b) / 2, 1 / 2), ?_⟩
    simp only [mem_preimage, e.apply_symm_apply, mem_prod, mem_Ioo]
    constructor <;> constructor <;> linarith
  have hSconv : Convex ℝ S :=
    ((convex_Icc a b).prod (convex_Icc (0 : ℝ) 1)).linear_preimage
      Complex.equivRealProdCLM.toLinearMap
  obtain ⟨h, _, _, hfront⟩ := exists_homeomorph_image_interior_closure_frontier_eq_unitBall
    hSconv hSi hSc.isBounded
  have hRf : frontier R = rectangleFrame a b := by
    rw [frontier, hRc.isClosed.closure_eq, hRi]
    rfl
  have hSf : e '' frontier S = rectangleFrame a b := by
    rw [show frontier S = e ⁻¹' frontier R from (e.preimage_frontier R).symm,
      e.surjective.image_preimage, hRf]
  let e₁ : frontier S ≃ₜ rectangleFrame a b := (e.image (frontier S)).trans
    (Homeomorph.setCongr hSf)
  let e₂ : frontier S ≃ₜ Circle := (h.image (frontier S)).trans
    (Homeomorph.setCongr hfront)
  exact ⟨e₂.symm.trans e₁⟩

/-- Each actual graph boundary is homeomorphic to the whole circle. -/
theorem nonempty_circle_homeomorph_graphCurve (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b : ℝ} (hab : a < b) : Nonempty (Circle ≃ₜ graphCurve f g hfg a b) := by
  obtain ⟨e⟩ := nonempty_circle_homeomorph_rectangleFrame hab
  exact ⟨e.trans ((verticalHomeomorph f g hfg).image (rectangleFrame a b))⟩

/-- The exact graph boundary is the image of a closed embedding of the circle. -/
theorem exists_circle_embedding_graphCurve (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b : ℝ} (hab : a < b) :
    ∃ e : C(Circle, ℝ × ℝ), IsClosedEmbedding e ∧ range e = graphCurve f g hfg a b := by
  obtain ⟨h⟩ := nonempty_circle_homeomorph_graphCurve f g hfg hab
  let e : C(Circle, ℝ × ℝ) :=
    ⟨fun z ↦ (h z).val, continuous_subtypeVal.comp h.continuous⟩
  have hinj : Function.Injective e := Subtype.val_injective.comp h.injective
  refine ⟨e, e.continuous.isClosedEmbedding hinj, ?_⟩
  apply Subset.antisymm
  · rintro p ⟨z, rfl⟩
    exact (h z).property
  · intro p hp
    obtain ⟨z, hz⟩ := h.surjective ⟨p, hp⟩
    exact ⟨z, congrArg Subtype.val hz⟩

end TopologyByExample.MillerGraphs

end
end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.PathLoopErasure
section _Consolidated_011

/-!
# Closed domains for path loop erasure

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample
namespace PathLoopErasure

variable {L X : Type*} [LinearOrder L]

/-- Endpoints of every gap in a domain have the same image. -/
def EqualGapEnds (f : L → X) (K : Set L) : Prop :=
  ∀ a ∈ K, ∀ b ∈ K, a ≤ b → (∀ t ∈ K, a < t → t < b → False) → f a = f b

/-- On a densely ordered domain, there are no nontrivial gaps in the whole space. -/
theorem equalGapEnds_univ [DenselyOrdered L] (f : L → X) : EqualGapEnds f univ := by
  intro a _ b _ hab hgap
  have he : a = b := le_antisymm hab (le_of_not_gt (by
    intro hab'
    obtain ⟨t, hat, htb⟩ := exists_between hab'
    exact hgap t (mem_univ t) hat htb))
  exact congrArg f he

/-- Deleting the interior of a loop preserves equality at gap endpoints. -/
theorem EqualGapEnds.erase {f : L → X} {K : Set L} (hK : EqualGapEnds f K)
    {a b : L} (ha : a ∈ K) (hb : b ∈ K) (hab : a ≤ b) (he : f a = f b) :
    EqualGapEnds f (K \ Ioo a b) := by
  intro u hu v hv huv hgap
  by_cases hua : u ≤ a
  · by_cases hva : v ≤ a
    · apply hK u hu.1 v hv.1 huv
      intro t ht hut htv
      exact hgap t ⟨ht, fun h ↦ (not_lt_of_ge (le_trans (le_of_lt htv) hva)) h.1⟩ hut htv
    · have hav : a < v := lt_of_not_ge hva
      have hbv : b ≤ v := le_of_not_gt (fun hvb ↦ hv.2 ⟨hav, hvb⟩)
      have huaeq : f u = f a := hK u hu.1 a ha hua (by
        intro t ht hut hta
        exact hgap t ⟨ht, fun h ↦ (not_lt_of_ge (le_of_lt hta)) h.1⟩ hut
          (lt_trans hta hav))
      have hbveq : f b = f v := hK b hb v hv.1 hbv (by
        intro t ht hbt htv
        exact hgap t ⟨ht, fun h ↦ (not_lt_of_ge (le_of_lt hbt)) h.2⟩
          (lt_of_le_of_lt (le_trans hua hab) hbt) htv)
      exact huaeq.trans (he.trans hbveq)
  · have hau : a < u := lt_of_not_ge hua
    have hbu : b ≤ u := le_of_not_gt (fun hub ↦ hu.2 ⟨hau, hub⟩)
    apply hK u hu.1 v hv.1 huv
    intro t ht hut htv
    exact hgap t ⟨ht, fun h ↦ (not_lt_of_ge (le_trans hbu (le_of_lt hut))) h.2⟩ hut htv

/-- A missing closed interval in a compact domain lies between consecutive domain points. -/
theorem exists_gap_around_interval [TopologicalSpace L] [OrderClosedTopology L]
    {K : Set L} (hK : IsCompact K) {a b c d : L}
    (ha : a ∈ K) (hb : b ∈ K) (hac : a ≤ c) (_hcd : c < d) (hdb : d ≤ b)
    (hmiss : ∀ t ∈ K, c ≤ t → t ≤ d → False) :
    ∃ u ∈ K, ∃ v ∈ K, a ≤ u ∧ u ≤ c ∧ d ≤ v ∧ v ≤ b ∧
      ∀ t ∈ K, u < t → t < v → False := by
  obtain ⟨u, hu⟩ := (hK.inter_right isClosed_Icc).exists_isGreatest
    (show (K ∩ Icc a c).Nonempty from ⟨a, ha, le_rfl, hac⟩)
  obtain ⟨v, hv⟩ := (hK.inter_right isClosed_Icc).exists_isLeast
    (show (K ∩ Icc d b).Nonempty from ⟨b, hb, hdb, le_rfl⟩)
  refine ⟨u, hu.1.1, v, hv.1.1, hu.1.2.1, hu.1.2.2, hv.1.2.1, hv.1.2.2, ?_⟩
  intro t ht hut htv
  by_cases htc : t ≤ c
  · exact (not_lt_of_ge (hu.2 ⟨ht, le_trans hu.1.2.1 (le_of_lt hut), htc⟩)) hut
  by_cases hdt : d ≤ t
  · exact (not_lt_of_ge (hv.2 ⟨ht, hdt, le_trans (le_of_lt htv) hv.1.2.2⟩)) htv
  exact hmiss t ht (le_of_not_ge htc) (le_of_not_ge hdt)

/-- Descending intersections of closed domains preserve equality at gap endpoints. -/
theorem EqualGapEnds.iInter [TopologicalSpace L] [OrderTopology L]
    [CompactSpace L] [DenselyOrdered L] [TopologicalSpace X] [T2Space X]
    {ι : Type*} [Nonempty ι] {K : ι → Set L} {f : L → X}
    (hf : Continuous f) (hclosed : ∀ i, IsClosed (K i))
    (hdir : Directed (· ⊇ ·) K) (hgap : ∀ i, EqualGapEnds f (K i)) :
    EqualGapEnds f (⋂ i, K i) := by
  intro a ha b hb hab hnone
  by_contra hne
  have hab' : a < b := lt_of_le_of_ne hab (fun h ↦ hne (congrArg f h))
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := t2_separation hne
  obtain ⟨m, ham, hmb⟩ := exists_between hab'
  obtain ⟨r, har, hUr⟩ := exists_Ico_subset_of_mem_nhds'
    ((hU.preimage hf).mem_nhds haU) ham
  obtain ⟨c, hac, hcr⟩ := exists_between har.1
  obtain ⟨l, hlb, hVl⟩ := exists_Ioc_subset_of_mem_nhds'
    ((hV.preimage hf).mem_nhds hbV) hmb
  obtain ⟨d, hld, hdb⟩ := exists_between hlb.2
  have hcd : c < d := lt_trans (lt_of_lt_of_le hcr har.2)
    (lt_of_le_of_lt hlb.1 hld)
  have hdis : Disjoint (Icc c d) (⋂ i, K i) := by
    rw [Set.disjoint_left]
    intro t ht htK
    exact hnone t htK (lt_of_lt_of_le hac ht.1) (lt_of_le_of_lt ht.2 hdb)
  obtain ⟨i, hi⟩ := isClosed_Icc.isCompact.elim_directed_family_closed K hclosed hdis hdir
  obtain ⟨u, hu, v, hv, hau, huc, hdv, hvb, huv⟩ :=
    exists_gap_around_interval (hclosed i).isCompact (mem_iInter.mp ha i)
      (mem_iInter.mp hb i) hac.le hcd hdb.le (by
        intro t ht hct htd
        exact Set.disjoint_left.mp hi ⟨hct, htd⟩ ht)
  have he : f u = f v := hgap i u hu v hv (le_trans huc (le_trans hcd.le hdv)) huv
  have huU : f u ∈ U := hUr ⟨hau, lt_of_le_of_lt huc hcr⟩
  have hvV : f v ∈ V := hVl ⟨lt_of_lt_of_le hld hdv, hvb⟩
  exact Set.disjoint_left.mp hUV huU (he ▸ hvV)

/-- A continuous map on a compact densely ordered interval has a minimal closed domain
containing both endpoints and preserving equality at gap endpoints. -/
theorem exists_minimal_domain [TopologicalSpace L] [OrderTopology L]
    [CompactSpace L] [DenselyOrdered L] [OrderBot L] [OrderTop L]
    [TopologicalSpace X] [T2Space X] {f : L → X} (hf : Continuous f) :
    ∃ K : Set L, IsClosed K ∧ ⊥ ∈ K ∧ ⊤ ∈ K ∧ EqualGapEnds f K ∧
      ∀ S ⊆ K, IsClosed S → ⊥ ∈ S → ⊤ ∈ S → EqualGapEnds f S → K ⊆ S := by
  let A := {K : Set L | IsClosed K ∧ ⊥ ∈ K ∧ ⊤ ∈ K ∧ EqualGapEnds f K}
  have hA : univ ∈ A := ⟨isClosed_univ, mem_univ _, mem_univ _, equalGapEnds_univ f⟩
  have hbound : ∀ C ⊆ A, IsChain (· ⊆ ·) C → C.Nonempty →
      ∃ S ∈ A, ∀ T ∈ C, S ⊆ T := by
    intro C hCA hchain hne
    let : Nonempty C := hne.to_subtype
    let F : C → Set L := fun s ↦ s.val
    have hcl : ∀ i, IsClosed (F i) := fun i ↦ (hCA i.property).1
    have hdir : Directed (· ⊇ ·) F := by
      intro i j
      rcases hchain.total i.property j.property with hij | hji
      · exact ⟨i, Subset.rfl, hij⟩
      · exact ⟨j, hji, Subset.rfl⟩
    refine ⟨⋂ i, F i, ⟨isClosed_iInter hcl, ?_, ?_, ?_⟩, ?_⟩
    · exact mem_iInter.mpr (fun i ↦ (hCA i.property).2.1)
    · exact mem_iInter.mpr (fun i ↦ (hCA i.property).2.2.1)
    · exact EqualGapEnds.iInter hf hcl hdir (fun i ↦ (hCA i.property).2.2.2)
    · intro S hS
      exact iInter_subset F ⟨S, hS⟩
  obtain ⟨K, _, hK⟩ := zorn_superset_nonempty A hbound univ hA
  exact ⟨K, hK.prop.1, hK.prop.2.1, hK.prop.2.2.1, hK.prop.2.2.2,
    fun S hSK hS hbot htop hgap ↦ hK.le_of_le ⟨hS, hbot, htop, hgap⟩ hSK⟩

/-- A minimal closed gap-preserving domain has no interior point between equal images. -/
theorem no_interior_of_minimal [TopologicalSpace L] [OrderClosedTopology L]
    [OrderBot L] [OrderTop L]
    {f : L → X} {K : Set L} (hclosed : IsClosed K) (hK : EqualGapEnds f K)
    (hbot : ⊥ ∈ K) (htop : ⊤ ∈ K)
    (hminimal : ∀ S ⊆ K, IsClosed S → ⊥ ∈ S → ⊤ ∈ S → EqualGapEnds f S → K ⊆ S)
    {a b : L} (ha : a ∈ K) (hb : b ∈ K) (hab : a ≤ b) (he : f a = f b) :
    ∀ t ∈ K, a < t → t < b → False := by
  have hsub := hminimal (K \ Ioo a b) sdiff_subset
    (hclosed.sdiff isOpen_Ioo)
    ⟨hbot, fun h ↦ (not_lt_of_ge bot_le) h.1⟩
    ⟨htop, fun h ↦ (not_lt_of_ge le_top) h.2⟩ (hK.erase ha hb hab he)
  intro t ht hat htb
  exact (hsub ht).2 ⟨hat, htb⟩

/-- A continuous map has a closed endpoint-retaining domain whose only repeated values
occur across gaps. -/
theorem exists_reduced_domain [TopologicalSpace L] [OrderTopology L]
    [CompactSpace L] [DenselyOrdered L] [OrderBot L] [OrderTop L]
    [TopologicalSpace X] [T2Space X] {f : L → X} (hf : Continuous f) :
    ∃ K : Set L, IsClosed K ∧ ⊥ ∈ K ∧ ⊤ ∈ K ∧ EqualGapEnds f K ∧
      ∀ a ∈ K, ∀ b ∈ K, a ≤ b → f a = f b →
        ∀ t ∈ K, a < t → t < b → False := by
  obtain ⟨K, hcl, hbot, htop, hgap, hmin⟩ := exists_minimal_domain hf
  exact ⟨K, hcl, hbot, htop, hgap,
    fun _ ha _ hb hab he ↦ no_interior_of_minimal hcl hgap hbot htop hmin ha hb hab he⟩

end PathLoopErasure
end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.PathlessHomology
section _Consolidated_012

/-!
# Singular homology of totally path disconnected spaces

Every singular simplex is constant since its domain is path connected. The singular
simplicial set is therefore constant, and the boundary maps alternate between zero and
the identity. This computes singular homology without assuming total disconnectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory Limits AlgebraicTopology Convexity

namespace TopologyByExample.TotallyPathDisconnectedSpace

universe u

variable (X : Type u) [TopologicalSpace X] [TotallyPathDisconnectedSpace X]

/-- Continuous maps from a path connected space to a totally path disconnected space
are precisely the constant maps. -/
def constantMapEquiv (Y : Type*) [TopologicalSpace Y] [PathConnectedSpace Y] :
    X ≃ C(Y, X) where
  toFun := ContinuousMap.const Y
  invFun f := f (Classical.arbitrary Y)
  left_inv _ := rfl
  right_inv f := ContinuousMap.ext fun y ↦ eq_of_joined _ _
    ((PathConnectedSpace.joined (Classical.arbitrary Y) y).map f.continuous)

/-- Constant simplices identify the constant simplicial set on the points with the
singular simplicial set. -/
def constantSingularIso :
    (Functor.const SimplexCategoryᵒᵖ).obj X ≅ TopCat.toSSet.obj (TopCat.of X) :=
  NatIso.ofComponents (fun n ↦ Equiv.toIso
    ((constantMapEquiv X (StdSimplex ℝ (Fin (n.unop.len + 1)))).trans
      ((TopCat.of X).toSSetObjEquiv n).symm))

/-- In the singular chain complex, each degree has one generator per point and
the differentials alternate between zero and the identity. -/
def singularChainsIso (R : Type) [CommRing R] :
    ((singularChainComplexFunctor (ModuleCat.{u} R)).obj
      (ModuleCat.of R (ULift.{u} R))).obj (TopCat.of X) ≅
    ChainComplex.alternatingConst.obj (∐ fun _ : X ↦ ModuleCat.of R (ULift.{u} R)) :=
  ((SSet.chainComplexFunctor (ModuleCat.{u} R)).obj
    (ModuleCat.of R (ULift.{u} R))).mapIso (constantSingularIso X).symm ≪≫
      (alternatingFaceMapComplex _).mapIso (Functor.constComp _ _ _) ≪≫
      alternatingFaceMapComplexConst.app _

variable {X}

/-- All positive singular homology groups of a totally path disconnected space vanish. -/
theorem singularHomology_subsingleton (R : Type) [CommRing R] {n : ℕ} (hn : n ≠ 0) :
    Subsingleton (SingularHomology R X n) := by
  have h := HomologicalComplex.ExactAt.of_iso
    (ChainComplex.alternatingConst_exactAt _ n hn) (singularChainsIso X R).symm
  exact ModuleCat.isZero_iff_subsingleton.mp h.isZero_homology

/-- Every totally path disconnected space has trivial first integral homology. -/
theorem trivialFirstHomologySpace : TrivialFirstHomologySpace X :=
  ⟨singularHomology_subsingleton ℤ one_ne_zero⟩

end TopologyByExample.TotallyPathDisconnectedSpace

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.PuncturedLoops
section _Consolidated_013

/-!
# Null-homotopic punctured loops: boundary versus interior points

We use the following local homeomorphism invariant of a point `p` of a space `X`
(`HasNullHomotopicPuncturedLoops X p`): every neighbourhood `U` of `p` contains a neighbourhood
`V` such that every loop in `V \ {p}` (parametrised by the boundary of a square) is null-homotopic
in `U \ {p}`. Points `(x, 0)` on the edge of the closed half-plane `ℝ × [0, 1)` have it, by a
straight-line homotopy; points `(x, y)` with `y > 0` do not, because the boundary of a square is
not null-homotopic in the punctured plane (a consequence of Brouwer's fixed point theorem in
dimension two). The invariant is preserved by homeomorphisms and, being local, transfers along
open embeddings (`hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding`).

All declarations except the last are adapted from the section on the closed half-plane of
`TopologyByExample.Theorems.PolishSpacesSmallStrata` (a file written by Gemini, Google's AI model,
under the direction of David R. MacIver), where they are private: they are copied essentially
verbatim, made public and moved into this namespace. The transfer along open embeddings
(`hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding`) is added here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4583

open TopologyByExample.PolishSpaces

/-- Boundary of the unit `L∞` square `[-1, 1]²`. -/
abbrev SquareBdy := {p : ℝ × ℝ // max |p.1| |p.2| = 1}

/-- Closed unit `L∞` square `[-1, 1]²`. -/
abbrev SquareDisc := {p : ℝ × ℝ // max |p.1| |p.2| ≤ 1}

/-- Homeomorphism between `SquareDisc` and `Fin 2 → unitInterval`. -/
def squareDiscHomeoFin2I : SquareDisc ≃ₜ (Fin 2 → I) where
  toFun p i := match i with
    | ⟨0, _⟩ => ⟨(p.val.1 + 1) / 2, by
        have h := abs_le.1 (le_trans (le_max_left _ _) p.property)
        constructor <;> linarith⟩
    | ⟨1, _⟩ => ⟨(p.val.2 + 1) / 2, by
        have h := abs_le.1 (le_trans (le_max_right _ _) p.property)
        constructor <;> linarith⟩
  invFun f := ⟨(2 * (f 0 : ℝ) - 1, 2 * (f 1 : ℝ) - 1), by
    rw [max_le_iff, abs_le, abs_le]
    exact ⟨⟨by linarith [(f 0).property.1], by linarith [(f 0).property.2]⟩,
      ⟨by linarith [(f 1).property.1], by linarith [(f 1).property.2]⟩⟩⟩
  left_inv p := Subtype.ext (Prod.ext (by ring) (by ring))
  right_inv f := by
    ext i
    fin_cases i <;> dsimp <;> ring
  continuous_toFun := continuous_pi fun i ↦ by
    fin_cases i
    · exact (((continuous_fst.comp continuous_subtypeVal).add
        continuous_const).div_const 2).subtype_mk _
    · exact (((continuous_snd.comp continuous_subtypeVal).add
        continuous_const).div_const 2).subtype_mk _
  continuous_invFun := Continuous.subtype_mk
    (((continuous_const.mul (continuous_subtypeVal.comp (continuous_apply 0))).sub
      continuous_const).prodMk
      ((continuous_const.mul (continuous_subtypeVal.comp (continuous_apply 1))).sub
        continuous_const)) fun f ↦ by
    dsimp only [Pi.sub_apply, Pi.mul_apply, Function.comp_apply]
    rw [max_le_iff, abs_le, abs_le]
    exact ⟨⟨by linarith [(f 0).property.1], by linarith [(f 0).property.2]⟩,
      ⟨by linarith [(f 1).property.1], by linarith [(f 1).property.2]⟩⟩

/-- `SquareDisc` has the fixed-point property (from Brouwer's theorem for `Fin 2 → I`). -/
theorem squareDisc_fixedPointProperty : FixedPointProperty SquareDisc :=
  (Homeomorph.fixedPointProperty_iff squareDiscHomeoFin2I).2 (fixedPointProperty_fin_unitInterval 2)

/-- `SquareBdy` is compact. -/
theorem squareBdy_compact : CompactSpace SquareBdy := by
  have hcl : IsClosed {p : ℝ × ℝ | max |p.1| |p.2| = 1} :=
    isClosed_eq ((continuous_fst.abs).max (continuous_snd.abs)) continuous_const
  have hsub : {p : ℝ × ℝ | max |p.1| |p.2| = 1} ⊆ Icc (-1 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1 := by
    rintro ⟨x, y⟩ h
    have hx : |x| ≤ 1 := le_trans (le_max_left _ _) h.le
    have hy : |y| ≤ 1 := le_trans (le_max_right _ _) h.le
    exact ⟨abs_le.1 hx, abs_le.1 hy⟩
  have hcmp : IsCompact {p : ℝ × ℝ | max |p.1| |p.2| = 1} :=
    (isCompact_Icc.prod isCompact_Icc).of_isClosed_subset hcl hsub
  exact isCompact_iff_compactSpace.1 hcmp

/-- No null-homotopy of the inclusion `SquareBdy → ℝ × ℝ \ {0}` exists. -/
theorem squareBdy_not_nullhomotopic_in_puncturedPlane :
    ¬∃ (H : I × SquareBdy → ℝ × ℝ), Continuous H ∧
      (∀ t u, H (t, u) ≠ (0, 0)) ∧
      (∀ u, H (0, u) = u.val) ∧
      (∃ c, ∀ u, H (1, u) = c) := by
  rintro ⟨H, hHcont, hHne, hH0, c, hH1⟩
  let _ : CompactSpace SquareBdy := squareBdy_compact
  -- Radial projection `ℝ × ℝ \ {0} → SquareBdy`
  let normInf : ℝ × ℝ → ℝ := fun p ↦ max |p.1| |p.2|
  have hnorm_pos : ∀ p : ℝ × ℝ, p ≠ (0, 0) → 0 < normInf p := fun p hp ↦ by
    by_contra hle; push Not at hle
    have h1 : |p.1| ≤ 0 := le_trans (le_max_left _ _) hle
    have h2 : |p.2| ≤ 0 := le_trans (le_max_right _ _) hle
    exact hp (Prod.ext (abs_nonpos_iff.1 h1) (abs_nonpos_iff.1 h2))
  let rad : ℝ × ℝ → ℝ × ℝ := fun p ↦ (p.1 / normInf p, p.2 / normInf p)
  have hrad_norm : ∀ p : ℝ × ℝ, p ≠ (0, 0) → normInf (rad p) = 1 := fun p hp ↦ by
    have hpos : 0 < normInf p := hnorm_pos p hp
    dsimp [rad, normInf]
    rw [abs_div, abs_div, abs_of_pos hpos]
    rw [show max (|p.1| / max |p.1| |p.2|) (|p.2| / max |p.1| |p.2|) =
        max |p.1| |p.2| / max |p.1| |p.2| from by
      rcases le_total |p.1| |p.2| with h | h
      · rw [max_eq_right h, max_eq_right (div_le_div_of_nonneg_right h (abs_nonneg p.2))]
      · rw [max_eq_left h, max_eq_left (div_le_div_of_nonneg_right h (abs_nonneg p.1))]]
    exact div_self hpos.ne'
  -- Normalized homotopy `G : I × SquareBdy → ℝ × ℝ` landing in `SquareBdy`
  let G : I × SquareBdy → ℝ × ℝ := fun x ↦ rad (H x)
  have hGcont : Continuous G := by
    have hnorm_cont : Continuous (fun x : I × SquareBdy ↦ normInf (H x)) :=
      (continuous_fst.comp hHcont).abs.max (continuous_snd.comp hHcont).abs
    exact ((continuous_fst.comp hHcont).div hnorm_cont
        fun x ↦ (hnorm_pos _ (hHne x.1 x.2)).ne').prodMk
      ((continuous_snd.comp hHcont).div hnorm_cont
        fun x ↦ (hnorm_pos _ (hHne x.1 x.2)).ne')
  have hG0 : ∀ u : SquareBdy, G (0, u) = u.val := fun u ↦ by
    dsimp [G, rad]
    rw [hH0 u]
    have h1 : normInf u.val = 1 := u.property
    simp [h1]
  have hG1 : ∀ u : SquareBdy, G (1, u) = rad c := fun u ↦ by
    dsimp [G]; rw [hH1 u]
  -- Retraction `R : SquareDisc → ℝ × ℝ` landing in `SquareBdy`, followed by antipodal map `-R`
  let R : SquareDisc → ℝ × ℝ := fun p ↦
    if hp : p.val = (0, 0) then rad c
    else
      let s : I := ⟨1 - normInf p.val, sub_nonneg.2 p.property,
        by linarith [hnorm_pos p.val hp]⟩
      G (s, ⟨rad p.val, hrad_norm p.val hp⟩)
  have hR_norm : ∀ p : SquareDisc, normInf (R p) = 1 := fun p ↦ by
    by_cases hp : p.val = (0, 0)
    · simp only [R, hp, ↓reduceDIte]
      have hcne : c ≠ (0, 0) := by
        have u₀ : SquareBdy := ⟨(1, 0), by norm_num⟩
        exact hH1 u₀ ▸ hHne 1 u₀
      exact hrad_norm c hcne
    · simp only [R, hp, ↓reduceDIte]
      exact hrad_norm _ (hHne _ _)
  have hR_bdy : ∀ p : SquareDisc, normInf p.val = 1 → R p = p.val := fun p hp1 ↦ by
    have hp0 : p.val ≠ (0, 0) := fun h ↦ by simp [normInf, h] at hp1
    simp only [R, hp0, ↓reduceDIte]
    have hs0 : (⟨1 - normInf p.val, sub_nonneg.2 p.property,
        by linarith [hnorm_pos p.val hp0]⟩ : I) = 0 := Subtype.ext (by simp [hp1])
    rw [hs0, hG0]
    dsimp [rad]; simp [hp1]
  have hR_cont : Continuous R := by
    rw [continuous_iff_continuousAt]
    intro p
    by_cases hp : p.val = (0, 0)
    · -- Continuity at `(0, 0)` using compactness of `SquareBdy`
      rw [ContinuousAt, Metric.tendsto_nhds]
      intro ε hε
      have hopen_tube : IsOpen {x : I × SquareBdy | dist (G x) (rad c) < ε} :=
        isOpen_lt (hGcont.dist continuous_const) continuous_const
      have h1_mem : ∀ u : SquareBdy, (1, u) ∈ {x : I × SquareBdy | dist (G x) (rad c) < ε} :=
        fun u ↦ by simp [hG1 u, hε]
      have hδ_ex : ∀ u : SquareBdy, ∃ (δ : ℝ) (W : Set SquareBdy),
          0 < δ ∧ IsOpen W ∧ u ∈ W ∧
          ∀ t : I, 1 - δ < (t : ℝ) → ∀ v ∈ W, dist (G (t, v)) (rad c) < ε := fun u ↦ by
        obtain ⟨U₁, U₂, hU₁o, hU₂o, h1U₁, huU₂, hsub⟩ :=
          isOpen_prod_iff.1 hopen_tube 1 u (h1_mem u)
        obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 (hU₁o.mem_nhds h1U₁)
        refine ⟨δ, U₂, hδ, hU₂o, huU₂, fun t ht v hv ↦ hsub ?_⟩
        refine ⟨hball ?_, hv⟩
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
        change -δ < (t : ℝ) - 1 ∧ (t : ℝ) - 1 < δ
        constructor <;> linarith [t.property.2]
      choose δ W hδ hWo huW hWprop using hδ_ex
      have hcov : (univ : Set SquareBdy) ⊆ ⋃ u : SquareBdy, W u := fun u _ ↦
        mem_iUnion.2 ⟨u, huW u⟩
      obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover W hWo hcov
      have hFne : F.Nonempty := by
        have u₀ : SquareBdy := ⟨(1, 0), by norm_num⟩
        obtain ⟨u, huF, _⟩ := mem_iUnion₂.1 (hFcov (mem_univ u₀))
        exact ⟨u, huF⟩
      let δ₀ := F.inf' hFne δ
      have hδ₀ : 0 < δ₀ := (Finset.lt_inf'_iff hFne).2 fun u _ ↦ hδ u
      have hnhds : {q : SquareDisc | normInf q.val < δ₀} ∈ 𝓝 p := by
        have hopen : IsOpen {q : SquareDisc | normInf q.val < δ₀} :=
          isOpen_lt ((continuous_fst.comp continuous_subtypeVal).abs.max
            (continuous_snd.comp continuous_subtypeVal).abs) continuous_const
        exact hopen.mem_nhds (by simp [normInf, hp, hδ₀])
      filter_upwards [hnhds] with q hq
      have hRp : R p = rad c := by simp [R, hp]
      rw [hRp]
      by_cases hq0 : q.val = (0, 0)
      · simp [R, hq0, hε]
      · simp only [R, hq0, ↓reduceDIte]
        let v : SquareBdy := ⟨rad q.val, hrad_norm q.val hq0⟩
        obtain ⟨u, huF, hvW⟩ := mem_iUnion₂.1 (hFcov (mem_univ v))
        have hδle : δ₀ ≤ δ u := Finset.inf'_le δ huF
        exact hWprop u ⟨1 - normInf q.val, sub_nonneg.2 q.property,
          by linarith [hnorm_pos q.val hq0]⟩ (by dsimp; linarith) v hvW
    · -- Continuity away from `(0, 0)`
      have hnhds : {q : SquareDisc | q.val ≠ (0, 0)} ∈ 𝓝 p :=
        (isClosed_singleton.isOpen_compl.preimage continuous_subtypeVal).mem_nhds hp
      let f0 : SquareDisc → ℝ × ℝ := fun q ↦
        G (⟨max 0 (min 1 (1 - normInf q.val)), le_max_left _ _,
            max_le zero_le_one (min_le_left _ _)⟩,
          if hq : q.val = (0, 0) then ⟨(1, 0), by norm_num⟩
          else ⟨rad q.val, hrad_norm q.val hq⟩)
      have hrad_contAt : ContinuousAt (fun q : SquareDisc ↦
          (if hq : q.val = (0, 0) then (⟨(1, 0), by norm_num⟩ : SquareBdy)
           else ⟨rad q.val, hrad_norm q.val hq⟩)) p := by
        rw [ContinuousAt, tendsto_subtype_rng]
        change ContinuousAt (fun q : SquareDisc ↦
          (if hq : q.val = (0, 0) then (⟨(1, 0), by norm_num⟩ : SquareBdy)
           else ⟨rad q.val, hrad_norm q.val hq⟩).val) p
        have hnorm_cont : Continuous (fun q : SquareDisc ↦ normInf q.val) :=
          (continuous_fst.comp continuous_subtypeVal).abs.max
            (continuous_snd.comp continuous_subtypeVal).abs
        have hrad_at : ContinuousAt (fun q : SquareDisc ↦ rad q.val) p :=
          ((continuous_fst.comp continuous_subtypeVal).continuousAt.div hnorm_cont.continuousAt
            (hnorm_pos p.val hp).ne').prodMk
          ((continuous_snd.comp continuous_subtypeVal).continuousAt.div hnorm_cont.continuousAt
            (hnorm_pos p.val hp).ne')
        refine hrad_at.congr ?_
        filter_upwards [hnhds] with q hq
        simp [hq]
      have hs_cont : Continuous (fun q : SquareDisc ↦
          (⟨max 0 (min 1 (1 - normInf q.val)), le_max_left _ _,
            max_le zero_le_one (min_le_left _ _)⟩ : I)) := by
        have hnorm_cont : Continuous (fun q : SquareDisc ↦ normInf q.val) :=
          (continuous_fst.comp continuous_subtypeVal).abs.max
            (continuous_snd.comp continuous_subtypeVal).abs
        exact (continuous_const.max (continuous_const.min
          (continuous_const.sub hnorm_cont))).subtype_mk _
      have hf0_at : ContinuousAt f0 p :=
        hGcont.continuousAt.comp (hs_cont.continuousAt.prodMk hrad_contAt)
      refine hf0_at.congr ?_
      filter_upwards [hnhds] with q hq
      simp only [f0, R, hq, ↓reduceDIte]
      congr 1
      apply Prod.ext
      · apply Subtype.ext
        have h1 : 0 ≤ 1 - normInf q.val := sub_nonneg.2 q.property
        have h2 : 1 - normInf q.val ≤ 1 := by linarith [hnorm_pos q.val hq]
        simp [min_eq_right h2, max_eq_right h1]
      · rfl
  -- Antipodal map composed with retraction has no fixed point on `SquareDisc`
  let F : SquareDisc → SquareDisc := fun p ↦
    ⟨(-(R p).1, -(R p).2), by
      have h := hR_norm p
      dsimp [normInf] at h
      simp [abs_neg, h]⟩
  have hF_cont : Continuous F :=
    ((continuous_fst.comp hR_cont).neg.prodMk (continuous_snd.comp hR_cont).neg).subtype_mk _
  obtain ⟨p, hp⟩ := squareDisc_fixedPointProperty.out F hF_cont
  have hRp_eq : (-(R p).1, -(R p).2) = p.val := congrArg Subtype.val hp
  have hp_norm : normInf p.val = 1 := by
    rw [← hRp_eq]
    have h := hR_norm p
    dsimp [normInf] at h ⊢
    simpa [abs_neg] using h
  have hRp_self : R p = p.val := hR_bdy p hp_norm
  rw [hRp_self] at hRp_eq
  have h1 : -p.val.1 = p.val.1 := congrArg Prod.fst hRp_eq
  have h2 : -p.val.2 = p.val.2 := congrArg Prod.snd hRp_eq
  have hx0 : p.val.1 = 0 := by linarith
  have hy0 : p.val.2 = 0 := by linarith
  simp [normInf, hx0, hy0] at hp_norm

/-- Local punctured-neighbourhood contractibility of `SquareBdy`-loops around a point `p`. -/
def HasNullHomotopicPuncturedLoops (X : Type*) [TopologicalSpace X] (p : X) : Prop :=
  ∀ U ∈ 𝓝 p, ∃ V ∈ 𝓝 p, V ⊆ U ∧
    ∀ (f : SquareBdy → X), Continuous f → (∀ u, f u ∈ V \ {p}) →
      ∃ H : I × SquareBdy → X, Continuous H ∧
        (∀ t u, H (t, u) ∈ U \ {p}) ∧ (∀ u, H (0, u) = f u) ∧ ∃ c, ∀ u, H (1, u) = c

/-- `HasNullHomotopicPuncturedLoops` is invariant under homeomorphisms. -/
theorem hasNullHomotopicPuncturedLoops_of_homeomorph {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) {p : X}
    (h : HasNullHomotopicPuncturedLoops X p) : HasNullHomotopicPuncturedLoops Y (e p) := by
  intro U hU
  have hpre : e ⁻¹' U ∈ 𝓝 p := e.continuous.continuousAt.preimage_mem_nhds hU
  obtain ⟨V, hV, hVU, hloop⟩ := h (e ⁻¹' U) hpre
  refine ⟨e '' V, e.isOpenMap.image_mem_nhds hV, image_subset_iff.2 hVU, fun f hf hfm ↦ ?_⟩
  obtain ⟨H, hHcont, hHmem, hH0, c, hH1⟩ := hloop (e.symm ∘ f) (e.symm.continuous.comp hf)
    fun u ↦ by
      obtain ⟨⟨v, hvV, hvf⟩, hne⟩ := hfm u
      refine ⟨?_, fun heq ↦ hne ?_⟩
      · change e.symm (f u) ∈ V
        rw [← hvf, e.symm_apply_apply]; exact hvV
      · have hfeq : e.symm (f u) = p := heq
        have := congrArg e hfeq
        simpa using this
  refine ⟨e ∘ H, e.continuous.comp hHcont, fun t u ↦ ?_, fun u ↦ by simp [hH0 u], e c,
    fun u ↦ by simp [hH1 u]⟩
  obtain ⟨h1, h2⟩ := hHmem t u
  exact ⟨h1, fun heq ↦ h2 (e.injective heq)⟩

/-- Boundary points `(x, 0)` of `ℝ × Set.Ico 0 1` satisfy `HasNullHomotopicPuncturedLoops`. -/
theorem closedHalfPlane_boundary_loops (x : ℝ) :
    HasNullHomotopicPuncturedLoops (ℝ × Set.Ico (0 : ℝ) 1) (x, ⟨0, le_rfl, zero_lt_one⟩) := by
  intro U hU
  obtain ⟨U₁, hU₁, U₂, hU₂, hUsub⟩ := mem_nhds_prod_iff.1 hU
  obtain ⟨ε₁, hε₁, hball₁⟩ := Metric.mem_nhds_iff.1 hU₁
  rw [nhds_subtype_eq_comap] at hU₂
  obtain ⟨W₂, hW₂, hW₂sub⟩ := Filter.mem_comap.1 hU₂
  obtain ⟨ε₂, hε₂, hball₂⟩ := Metric.mem_nhds_iff.1 hW₂
  let ε := min (min ε₁ ε₂) (1 / 2 : ℝ)
  have hε : 0 < ε := lt_min (lt_min hε₁ hε₂) (by norm_num)
  have hε1 : ε ≤ ε₁ := le_trans (min_le_left _ _) (min_le_left _ _)
  have hε2 : ε ≤ ε₂ := le_trans (min_le_left _ _) (min_le_right _ _)
  have hεhalf : ε ≤ 1 / 2 := min_le_right _ _
  let V : Set (ℝ × Set.Ico (0 : ℝ) 1) :=
    Ioo (x - ε) (x + ε) ×ˢ {t : Set.Ico (0 : ℝ) 1 | (t : ℝ) < ε}
  have hVo : IsOpen V :=
    isOpen_Ioo.prod (isOpen_Iio.preimage continuous_subtypeVal)
  have hVmem : (x, (⟨0, le_rfl, zero_lt_one⟩ : Set.Ico (0 : ℝ) 1)) ∈ V :=
    ⟨⟨by linarith, by linarith⟩, hε⟩
  have hVU : V ⊆ U := by
    rintro ⟨a, t⟩ ⟨⟨ha1, ha2⟩, ht⟩
    have htlt : (t : ℝ) < ε := ht
    refine hUsub ⟨hball₁ ?_, hW₂sub (hball₂ ?_)⟩
    · rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith
    · rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith [t.property.1]
  refine ⟨V, hVo.mem_nhds hVmem, hVU, fun f hf hfm ↦ ?_⟩
  let c : ℝ × Set.Ico (0 : ℝ) 1 := (x, ⟨ε / 2, by linarith, by linarith⟩)
  let H : I × SquareBdy → ℝ × Set.Ico (0 : ℝ) 1 := fun p ↦
    ((1 - (p.1 : ℝ)) * (f p.2).1 + (p.1 : ℝ) * x,
     ⟨(1 - (p.1 : ℝ)) * ((f p.2).2 : ℝ) + (p.1 : ℝ) * (ε / 2), by
        nlinarith [p.1.property.1, p.1.property.2, (f p.2).2.property.1, hε],
      by
        have ht : ((f p.2).2 : ℝ) < ε := (hfm p.2).1.2
        nlinarith [p.1.property.1, p.1.property.2, hεhalf]⟩)
  have hHcont : Continuous H := by
    refine Continuous.prodMk ?_ (Continuous.subtype_mk ?_ _)
    · exact ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
        (continuous_fst.comp (hf.comp continuous_snd))).add
        ((continuous_subtypeVal.comp continuous_fst).mul continuous_const)
    · exact ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
        (continuous_subtypeVal.comp (continuous_snd.comp (hf.comp continuous_snd)))).add
        ((continuous_subtypeVal.comp continuous_fst).mul continuous_const)
  refine ⟨H, hHcont, fun t u ↦ ⟨hVU ?_, ?_⟩, fun u ↦ ?_, c, fun u ↦ ?_⟩
  · refine ⟨⟨?_, ?_⟩, ?_⟩
    · have h1 := (hfm u).1.1.1; dsimp [H]
      have ht0 : 0 ≤ (t : ℝ) := t.property.1
      have ht1 : (t : ℝ) ≤ 1 := t.property.2
      rcases eq_or_lt_of_le ht0 with ht0' | ht0'
      · rw [← ht0']; linarith
      · nlinarith [h1, hε, ht0', ht1]
    · have h2 := (hfm u).1.1.2; dsimp [H]
      have ht0 : 0 ≤ (t : ℝ) := t.property.1
      have ht1 : (t : ℝ) ≤ 1 := t.property.2
      rcases eq_or_lt_of_le ht0 with ht0' | ht0'
      · rw [← ht0']; linarith
      · nlinarith [h2, hε, ht0', ht1]
    · have ht : ((f u).2 : ℝ) < ε := (hfm u).1.2
      have ht0 : 0 ≤ (t : ℝ) := t.property.1
      have ht1 : (t : ℝ) ≤ 1 := t.property.2
      change (1 - (t : ℝ)) * ((f u).2 : ℝ) + (t : ℝ) * (ε / 2) < ε
      rcases eq_or_lt_of_le ht0 with ht0' | ht0'
      · rw [← ht0']; linarith
      · nlinarith [ht, hε, ht0', ht1]
  · intro heq
    by_cases ht0 : (t : ℝ) = 0
    · have ht' : t = 0 := Subtype.ext ht0
      have : H (0, u) = f u := by ext <;> simp [H]
      exact (hfm u).2 (by simpa [ht', this] using heq)
    · have htpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
      have h2 := congrArg (fun q : ℝ × Set.Ico (0 : ℝ) 1 ↦ (q.2 : ℝ)) heq
      dsimp [H] at h2
      nlinarith [t.property.2, (f u).2.property.1]
  · ext <;> simp [H]
  · ext <;> simp [H, c]

/-- Interior points `(x, y)` with `0 < y < 1` of `ℝ × Set.Ico 0 1` fail
`HasNullHomotopicPuncturedLoops`. -/
theorem closedHalfPlane_interior_not_loops (x : ℝ) (y : Set.Ico (0 : ℝ) 1)
    (hy : 0 < (y : ℝ)) :
    ¬HasNullHomotopicPuncturedLoops (ℝ × Set.Ico (0 : ℝ) 1) (x, y) := by
  intro hloops
  let U : Set (ℝ × Set.Ico (0 : ℝ) 1) := univ ×ˢ {t : Set.Ico (0 : ℝ) 1 | 0 < (t : ℝ)}
  have hUo : IsOpen U := isOpen_univ.prod (isOpen_Ioi.preimage continuous_subtypeVal)
  obtain ⟨V, hV, hVU, hnull⟩ := hloops U (hUo.mem_nhds ⟨trivial, hy⟩)
  obtain ⟨U₁, hU₁, U₂, hU₂, hVsub⟩ := mem_nhds_prod_iff.1 hV
  obtain ⟨ε₁, hε₁, hball₁⟩ := Metric.mem_nhds_iff.1 hU₁
  rw [nhds_subtype_eq_comap] at hU₂
  obtain ⟨W₂, hW₂, hW₂sub⟩ := Filter.mem_comap.1 hU₂
  obtain ⟨ε₂, hε₂, hball₂⟩ := Metric.mem_nhds_iff.1 hW₂
  let m := min (min ε₁ ε₂) (min (y : ℝ) (1 - (y : ℝ)))
  let δ := m / 2
  have hm : 0 < m := lt_min (lt_min hε₁ hε₂) (lt_min hy (sub_pos.2 y.property.2))
  have hδ : 0 < δ := half_pos hm
  have hδ1 : δ < ε₁ := by
    have : m ≤ ε₁ := le_trans (min_le_left _ _) (min_le_left _ _)
    dsimp [δ]; linarith
  have hδ2 : δ < ε₂ := by
    have : m ≤ ε₂ := le_trans (min_le_left _ _) (min_le_right _ _)
    dsimp [δ]; linarith
  have hδy : δ < (y : ℝ) := by
    have : m ≤ (y : ℝ) := le_trans (min_le_right _ _) (min_le_left _ _)
    dsimp [δ]; linarith
  have hδ1y : δ < 1 - (y : ℝ) := by
    have : m ≤ 1 - (y : ℝ) := le_trans (min_le_right _ _) (min_le_right _ _)
    dsimp [δ]; linarith
  let f : SquareBdy → ℝ × Set.Ico (0 : ℝ) 1 := fun u ↦
    (x + δ * u.val.1, ⟨(y : ℝ) + δ * u.val.2, by
      have hu2 : |u.val.2| ≤ 1 := le_trans (le_max_right _ _) u.property.le
      have := abs_le.1 hu2
      constructor <;> nlinarith⟩)
  have hf_cont : Continuous f :=
    (continuous_const.add (continuous_const.mul (continuous_fst.comp continuous_subtypeVal))).prodMk
      ((continuous_const.add (continuous_const.mul
        (continuous_snd.comp continuous_subtypeVal))).subtype_mk _)
  have hf_mem : ∀ u : SquareBdy, f u ∈ V \ {(x, y)} := fun u ↦ by
    have hu1 : |u.val.1| ≤ 1 := le_trans (le_max_left _ _) u.property.le
    have hu2 : |u.val.2| ≤ 1 := le_trans (le_max_right _ _) u.property.le
    refine ⟨hVsub ⟨hball₁ ?_, hW₂sub (hball₂ ?_)⟩, fun heq ↦ ?_⟩
    · rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_mul, abs_of_pos hδ]
      nlinarith
    · rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_mul, abs_of_pos hδ]
      nlinarith
    · have h1 : δ * u.val.1 = 0 := by
        have := congrArg Prod.fst heq; dsimp [f] at this; linarith
      have h2 : δ * u.val.2 = 0 := by
        have := congrArg (fun q : ℝ × Set.Ico (0 : ℝ) 1 ↦ (q.2 : ℝ)) heq
        dsimp [f] at this; linarith
      have hu10 : u.val.1 = 0 := (mul_eq_zero.1 h1).resolve_left hδ.ne'
      have hu20 : u.val.2 = 0 := (mul_eq_zero.1 h2).resolve_left hδ.ne'
      have := u.property
      simp [hu10, hu20] at this
  obtain ⟨H, hHcont, hHmem, hH0, c, hH1⟩ := hnull f hf_cont hf_mem
  apply squareBdy_not_nullhomotopic_in_puncturedPlane
  let H' : I × SquareBdy → ℝ × ℝ := fun p ↦
    (((H p).1 - x) / δ, (((H p).2 : ℝ) - (y : ℝ)) / δ)
  have hH'cont : Continuous H' :=
    (((continuous_fst.comp hHcont).sub continuous_const).div_const δ).prodMk
      (((continuous_subtypeVal.comp (continuous_snd.comp hHcont)).sub
        continuous_const).div_const δ)
  refine ⟨H', hH'cont, fun t u heq ↦ ?_, fun u ↦ ?_, (((c.1 - x) / δ), ((c.2 : ℝ) - (y : ℝ)) / δ),
    fun u ↦ by simp [H', hH1 u]⟩
  · have h1 : (H (t, u)).1 = x := by
      have := congrArg Prod.fst heq; dsimp [H'] at this
      have := (div_eq_zero_iff.1 this).resolve_right hδ.ne'; linarith
    have h2 : ((H (t, u)).2 : ℝ) = (y : ℝ) := by
      have := congrArg Prod.snd heq; dsimp [H'] at this
      have := (div_eq_zero_iff.1 this).resolve_right hδ.ne'; linarith
    exact (hHmem t u).2 (Prod.ext h1 (Subtype.ext h2))
  · dsimp [H']
    rw [hH0 u]
    dsimp [f]
    ext <;> field_simp [hδ.ne'] <;> ring


/-- `HasNullHomotopicPuncturedLoops` is local: it transfers in both directions along an open
embedding. -/
theorem hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {φ : Y → X} (hφ : IsOpenEmbedding φ) (p : Y) :
    HasNullHomotopicPuncturedLoops Y p ↔ HasNullHomotopicPuncturedLoops X (φ p) := by
  let e : Y ≃ₜ range φ := hφ.isEmbedding.toHomeomorph
  have he : ∀ y, (e y : X) = φ y := fun y ↦ rfl
  have hlift : ∀ x (hx : x ∈ range φ), φ (e.symm ⟨x, hx⟩) = x := fun x hx ↦ by
    rw [← he, e.apply_symm_apply]
  constructor
  · intro h U hU
    obtain ⟨V, hV, hVU, hloop⟩ := h (φ ⁻¹' U) (hφ.continuous.continuousAt.preimage_mem_nhds hU)
    refine ⟨φ '' V, hφ.isOpenMap.image_mem_nhds hV, image_subset_iff.2 hVU,
      fun f hf hfm ↦ ?_⟩
    have hfr : ∀ u, f u ∈ range φ := fun u ↦ by
      obtain ⟨y, -, hy⟩ := (hfm u).1; exact ⟨y, hy⟩
    let f' : SquareBdy → Y := fun u ↦ e.symm ⟨f u, hfr u⟩
    have hf' : Continuous f' := e.symm.continuous.comp (hf.subtype_mk _)
    have hφf' : ∀ u, φ (f' u) = f u := fun u ↦ hlift _ _
    obtain ⟨H, hHc, hHm, hH0, c, hH1⟩ := hloop f' hf' fun u ↦ by
      obtain ⟨⟨y, hyV, hy⟩, hne⟩ := hfm u
      have : f' u = y := hφ.injective (by rw [hφf', hy])
      refine ⟨this ▸ hyV, fun hp ↦ hne ?_⟩
      rw [← hφf', show f' u = p from hp]; rfl
    refine ⟨φ ∘ H, hφ.continuous.comp hHc, fun t u ↦ ⟨(hHm t u).1, fun hp ↦ (hHm t u).2 ?_⟩,
      fun u ↦ by simp [hH0, hφf'], φ c, fun u ↦ by simp [hH1]⟩
    exact hφ.injective hp
  · intro h U hU
    obtain ⟨V, hV, hVU, hloop⟩ := h (φ '' U) (hφ.isOpenMap.image_mem_nhds hU)
    refine ⟨φ ⁻¹' V, hφ.continuous.continuousAt.preimage_mem_nhds hV, fun y hy ↦ ?_,
      fun f hf hfm ↦ ?_⟩
    · obtain ⟨u, hu, huy⟩ := hVU hy
      exact hφ.injective huy ▸ hu
    obtain ⟨H, hHc, hHm, hH0, c, hH1⟩ := hloop (φ ∘ f) (hφ.continuous.comp hf) fun u ↦
      ⟨(hfm u).1, fun hp ↦ (hfm u).2 (hφ.injective hp)⟩
    have hHr : ∀ x, H x ∈ range φ := fun x ↦ by
      obtain ⟨y, -, hy⟩ := (hHm x.1 x.2).1; exact ⟨y, hy⟩
    let H' : I × SquareBdy → Y := fun x ↦ e.symm ⟨H x, hHr x⟩
    have hH' : Continuous H' := e.symm.continuous.comp (hHc.subtype_mk _)
    have hφH' : ∀ x, φ (H' x) = H x := fun x ↦ hlift _ _
    let u₀ : SquareBdy := ⟨(1, 0), by norm_num⟩
    refine ⟨H', hH', fun t u ↦ ⟨?_, fun hp ↦ ?_⟩, fun u ↦ hφ.injective ?_, H' (1, u₀),
      fun u ↦ hφ.injective ?_⟩
    · obtain ⟨y, hyU, hy⟩ := (hHm t u).1
      have : H' (t, u) = y := hφ.injective (by rw [hφH', hy])
      exact this ▸ hyU
    · exact (hHm t u).2 (by rw [← hφH', show H' (t, u) = p from hp]; rfl)
    · rw [hφH', hH0]; rfl
    · rw [hφH', hφH', hH1, hH1]

end TopologyByExample.OpenProblems.Solutions.TbeOp4583

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.ScaleHurewicz
section _Consolidated_014

/-!
# The finite-power Hurewicz theorem for bounding scales

The Cantor subspace consisting of a bounding scale and all finite-support
points has the Hurewicz property in every finite power. The continuous-image
proof and the zero-dimensional Lindelöf characterization give the actual
covering property. The previously constructed ZFC scale supplies a witness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- Every finite power of the bounding scale plus finite supports is Hurewicz. -/
theorem hurewicz_finite_power {ι : Type} [Finite ι]
    (f : BoundingIndex → ℕ → ℕ) (hf : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : IsUnbounded (range f)) : Hurewicz (ι → withFiniteSupport f) := by
  let : ZeroDimensionalSpace (withFiniteSupport f) :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  apply hurewicz_of_continuous_images_bounded
  intro Ψ hΨ
  exact finite_power_images_bounded f hf hinc hunbounded Ψ hΨ

/-- ZFC supplies an actual increasing scale whose finite-support extension has Hurewicz powers. -/
theorem exists_scale_hurewicz_finite_powers :
    ∃ f : BoundingIndex → ℕ → ℕ, (∀ a, StrictMono (f a)) ∧
      (∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) ∧ IsUnbounded (range f) ∧
      ∀ n : ℕ, Hurewicz (Fin n → withFiniteSupport f) := by
  obtain ⟨f, hf, hi, hu⟩ := exists_bounding_scale
  exact ⟨f, hf, hi, hu, fun _ ↦ hurewicz_finite_power f hf hi hu⟩

end TopologyByExample.ScaleSets

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
section _Consolidated_015

/-!
# Homotopy groups of totally path disconnected spaces

A continuous map from a cube into a totally path disconnected space is constant.
In positive dimension the cube has a boundary point, so a based loop of any such dimension
is determined by its basepoint. This gives triviality of all positive homotopy groups,
including the fundamental group, without assumptions on the number of path components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.TotallyPathDisconnectedSpace

variable {X : Type*} [TopologicalSpace X] [TotallyPathDisconnectedSpace X]

/-- Every cubical loop with at least one coordinate is constant. -/
theorem genLoop_eq_basepoint {ι : Type*} [Nonempty ι] {x : X}
    (f : GenLoop ι X x) (y : ι → unitInterval) : f y = x := by
  let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))
  have h := PathConnectedSpace.joined y (fun _ ↦ 0)
  exact (eq_of_joined _ _ (h.map f.val.continuous)).trans
    (f.property _ ⟨Classical.arbitrary ι, Or.inl rfl⟩)

/-- The homotopy groups in all positive dimensions are trivial. -/
theorem subsingleton_homotopyGroup {ι : Type*} [Nonempty ι] (x : X) :
    Subsingleton (HomotopyGroup ι X x) := by
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun f g ↦ ?_⟩
  have he : f = g := GenLoop.ext f g fun y ↦
    (genLoop_eq_basepoint f y).trans (genLoop_eq_basepoint g y).symm
  rw [he]

/-- A totally path disconnected space is aspherical. -/
theorem asphericalSpace : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have : NeZero n := ⟨by omega⟩
  exact subsingleton_homotopyGroup x

/-- Each fundamental group of a totally path disconnected space is trivial. -/
theorem subsingleton_fundamentalGroup (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := subsingleton_homotopyGroup (ι := Fin 1) x
  exact (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).symm.injective.subsingleton

/-- A totally path disconnected space has abelian fundamental groups. -/
theorem abelianFundamentalGroupSpace : AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (subsingleton_fundamentalGroup x).elim _ _⟩

/-- A totally path disconnected space has finite fundamental groups. -/
theorem finiteFundamentalGroupSpace : FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := subsingleton_fundamentalGroup x
  exact Finite.of_subsingleton

/-- A totally path disconnected space has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (subsingleton_fundamentalGroup x).elim _ _⟩

end TopologyByExample.TotallyPathDisconnectedSpace

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.UltraconnectedFixedPoints
section _Consolidated_016

/-!
# Fixed points and countable dispersion in ultraconnected spaces

If there is no point in every singleton closure, well-order the space and recursively
choose a common specialization of the current point and all earlier choices when possible.
The first choice whose closure misses a given point defines a continuous fixed-point-free
map. A countable dispersion set gives a different covering conclusion by providing a
countable family of compact sets of generalizations.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.UltraconnectedSpace

variable {X : Type*} [TopologicalSpace X] [UltraconnectedSpace X]

/-- A point in every singleton closure exists under the fixed-point hypothesis. -/
theorem exists_common_specialization [FixedPointProperty X] : ∃ z : X, ∀ x, x ⤳ z := by
  classical
  by_contra hn
  push Not at hn
  let r : X → X → Prop := WellOrderingRel
  have hwf : WellFounded r := (inferInstance : IsWellOrder X WellOrderingRel).wf
  let pick : ∀ x, (∀ y, r y x → X) → X := fun x prev ↦
    if h : ∃ z, x ⤳ z ∧ ∀ y hy, prev y hy ⤳ z then h.choose else x
  let p : X → X := hwf.fix pick
  have hp (x : X) : x ⤳ p x := by
    rw [show p x = pick x (fun y _ ↦ p y) from hwf.fix_eq pick x]
    unfold pick
    split
    · exact (Exists.choose_spec ‹∃ z, x ⤳ z ∧ ∀ y, r y x → p y ⤳ z›).1
    · exact specializes_refl _
  let bad (z : X) : Set X := {x | ¬p x ⤳ z}
  have hab (z : X) : (bad z).Nonempty := by
    obtain ⟨x, hx⟩ := hn z
    exact ⟨x, fun h ↦ hx ((hp x).trans h)⟩
  let i (z : X) := hwf.min (bad z) (hab z)
  have miss (z : X) : ¬p (i z) ⤳ z := hwf.min_mem (bad z) (hab z)
  have earlier (z y : X) (hy : r y (i z)) : p y ⤳ p (i z) := by
    obtain ⟨u, hu, hzu⟩ := closure_inter_closure_nonempty (i z) z
    have possible : ∃ t, i z ⤳ t ∧ ∀ j, r j (i z) → p j ⤳ t := by
      refine ⟨u, specializes_iff_mem_closure.mpr hu, fun j hj ↦ ?_⟩
      have h : p j ⤳ z := by
        by_contra hbad
        exact hwf.not_lt_min (bad z) (x := j) hbad hj
      exact h.trans (specializes_iff_mem_closure.mpr hzu)
    rw [show p (i z) = pick (i z) (fun y _ ↦ p y) from hwf.fix_eq pick (i z)]
    unfold pick
    rw [dite_eq_left possible]
    exact possible.choose_spec.2 y hy
  have cont : Continuous (fun z ↦ p (i z)) := by
    refine continuous_def.mpr fun U hU ↦ isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
    refine ⟨(closure {p (i z)})ᶜ, ?_, isClosed_closure.isOpen_compl,
      fun h ↦ miss z (specializes_iff_mem_closure.mpr h)⟩
    intro w hw
    change p (i w) ∈ U
    rcases trichotomous_of WellOrderingRel (i w) (i z) with h | h | h
    · exact (earlier z _ h).mem_open hU hz
    · rw [h]
      exact hz
    · exact (hwf.not_lt_min (bad w) (x := i z)
        (fun hs ↦ hw (specializes_iff_mem_closure.mp hs)) h).elim
  obtain ⟨z, hz⟩ := FixedPointProperty.out _ cont
  apply miss z
  rw [show p (i z) = z from hz]

omit [UltraconnectedSpace X] in
private theorem compact_generalizations (d : X) :
    IsCompact {x : X | x ⤳ d} := by
  simpa only [saturation_singleton_eq, SpecLE, specializes_iff_mem_closure] using
    isCompact_saturation_singleton d

/-- A point of every singleton closure belongs to no proper open set. -/
theorem compact_of_fixedPointProperty [FixedPointProperty X] : CompactSpace X := by
  obtain ⟨z, hz⟩ := exists_common_specialization (X := X)
  exact ⟨(show {x | x ⤳ z} = univ from eq_univ_of_forall hz) ▸ compact_generalizations z⟩

/-- An ultraconnected space with the fixed-point property is contractible: it contracts onto a
point lying in every singleton closure. -/
theorem contractibleSpace_of_fixedPointProperty [FixedPointProperty X] : ContractibleSpace X := by
  obtain ⟨z, hz⟩ := exists_common_specialization (X := X)
  exact SpecializationContractions.contractible_of_extremum z (.inl hz)

/-- A countable dispersion set in an ultraconnected space implies σ-compactness. -/
theorem sigmaCompact_of_countableDispersion [HasCountableDispersionSet X] :
    SigmaCompactSpace X := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  by_cases hall : ∀ x : X, ∃ d ∈ D, x ⤳ d
  · have he : (⋃ d ∈ D, {x | x ⤳ d}) = univ := by
      apply eq_univ_of_forall
      intro x
      obtain ⟨d, hdD, hxd⟩ := hall x
      exact mem_iUnion₂.mpr ⟨d, hdD, hxd⟩
    apply isSigmaCompact_univ_iff.mp
    rw [← he]
    exact isSigmaCompact_biUnion hc (fun d _ ↦ (compact_generalizations d).isSigmaCompact)
  push Not at hall
  obtain ⟨x, hx⟩ := hall
  have hcl : closure ({x} : Set X) ⊆ Dᶜ :=
    fun z hz hD ↦ hx z hD (specializes_iff_mem_closure.mpr hz)
  have hs := hd _ hcl isPreconnected_singleton.closure
  have htop (y : X) : y ⤳ x := by
    obtain ⟨z, hz, hy⟩ := closure_inter_closure_nonempty x y
    have hzx : z = x := hs hz (subset_closure rfl)
    exact specializes_iff_mem_closure.mpr (hzx ▸ hy)
  have he : {y | y ⤳ x} = univ := eq_univ_of_forall htop
  exact isSigmaCompact_univ_iff.mp (he ▸ (compact_generalizations x).isSigmaCompact)

/-- Every open cover contains the entire space as a member, giving a point-star refinement. -/
theorem fullyT4_of_fixedPointProperty [FixedPointProperty X] : FullyT4Space X := by
  obtain ⟨z, hz⟩ := exists_common_specialization (X := X)
  refine ⟨fun U hU he ↦ ?_⟩
  obtain ⟨V, hV, hzV⟩ := mem_sUnion.mp (he.symm ▸ mem_univ z : z ∈ ⋃₀ U)
  exact ⟨U, hU, he, fun _ ↦ ⟨V, hV, fun _ _ _ x _ ↦ (hz x).mem_open (hU V hV) hzV⟩⟩

/-- In a countably compact ultraconnected space every sequence has a common specialization. -/
theorem seqCompact_of_countablyCompact [CountablyCompactSpace X] : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  have finite_case (t : Finset ℕ) : ∃ z, ∀ i ∈ t, u i ⤳ z := by
    induction t using Finset.induction_on with
    | empty => exact ⟨u 0, by simp⟩
    | @insert a t _ ih =>
      obtain ⟨x, hx⟩ := ih
      obtain ⟨z, ha, hz⟩ := exists_specializes (u a) x
      refine ⟨z, fun i hi ↦ ?_⟩
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact ha
      · exact (hx i hi).trans hz
  have h : ∃ z, ∀ i, u i ⤳ z := by
    by_contra! hn
    let U (i : ℕ) := (closure ({u i} : Set X))ᶜ
    have hcov : univ ⊆ ⋃ i, U i := by
      intro z _
      obtain ⟨i, hi⟩ := hn z
      exact mem_iUnion.mpr ⟨i, fun hz ↦ hi (specializes_iff_mem_closure.mpr hz)⟩
    obtain ⟨t, ht⟩ := isCountablyCompact_iff_countable_open_cover.mp
      CountablyCompactSpace.isCountablyCompact_univ U
      (fun _ ↦ isClosed_closure.isOpen_compl) hcov
    obtain ⟨z, hz⟩ := finite_case t
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (ht (mem_univ z))
    exact hzi (specializes_iff_mem_closure.mp (hz i hi))
  obtain ⟨z, hz⟩ := h
  exact ⟨z, mem_univ _, id, strictMono_id, tendsto_def.mpr fun V hU ↦
    univ_mem' fun i ↦ show u i ∈ V from mem_of_mem_nhds ((hz i).nhds_le_nhds hU)⟩

end TopologyByExample.UltraconnectedSpace

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.WarsawCircleHomology
section _Consolidated_017

/-!
# Acyclicity and failure of weak local contractibility of the Warsaw circle

This file proves two properties of the Warsaw circle `TopologyByExample.WarsawCircle`:

* it is acyclic (`warsawCircle_acyclicSpace`);
* it is not weakly locally contractible (`warsawCircle_not_weakLocalContractible`).

Both results rest on the fact that every continuous map from a standard simplex (or interval) into
the Warsaw circle misses some tail `{(x, sin x⁻¹) : 0 < x < δ}` of the oscillating graph, so its
image lies in the truncated arc `W_δ`, which is homeomorphic to a closed interval and hence
contractible. For acyclicity, every positive-degree singular cycle has finite support and therefore
lies in a single `W_δ`, where it bounds. For failure of weak local contractibility, any
path-connected neighbourhood of `(0, 0)` must contain the entire graph and the lower closing arc,
and a contractible neighbourhood would lift the degree-one map to the circle, yielding a
contradiction.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function CategoryTheory
open Convexity

namespace TopologyByExample.SatW1Warsaw

/-! ### Truncated Warsaw arcs and tail-missing for singular simplices -/

/-- Every point of the Warsaw circle inside the upper-left box `{0 < x < 1/2, y > -3/2}` lies on
the oscillating graph. -/
private theorem warsawCircle_box_mem_graph {p : WarsawCircle} (hx0 : 0 < p.val.1)
    (hx1 : p.val.1 < 1 / 2) (hy : -3 / 2 < p.val.2) :
    p.val ∈ SineCurves.graph := by
  have hp : p.val ∈ SineCurves.graph ∪ SineCurves.warsawArc :=
    WarsawCircle.warsawCircle_eq ▸ p.property
  rcases hp with hgr | ((⟨h0, _⟩ | ⟨_, hm2⟩) | ⟨h1, _⟩)
  · exact hgr
  · exact absurd h0 hx0.ne'
  · have : p.val.2 = -2 := hm2
    linarith
  · have : p.val.1 = 1 := h1
    linarith

/-- Every singular simplex in the Warsaw circle misses some tail `{0 < x < δ, y > -3/2}` of the
oscillating graph. -/
private theorem warsawCircle_simplex_misses_tail {n : ℕ}
    (s : C(StdSimplex ℝ (Fin (n + 1)), WarsawCircle)) :
    ∃ δ : ℝ, 0 < δ ∧ δ < 1 / 2 ∧
      ∀ t : StdSimplex ℝ (Fin (n + 1)),
        ¬(0 < (s t).val.1 ∧ (s t).val.1 < δ ∧ -3 / 2 < (s t).val.2) := by
  by_contra h
  push Not at h
  have hseq : ∀ k : ℕ, ∃ t : StdSimplex ℝ (Fin (n + 1)),
      0 < (s t).val.1 ∧ (s t).val.1 < 1 / ((k : ℝ) + 3) ∧ -3 / 2 < (s t).val.2 := fun k ↦ by
    have hk0 : (0 : ℝ) < 1 / ((k : ℝ) + 3) := by positivity
    have hk1 : (1 : ℝ) / ((k : ℝ) + 3) < 1 / 2 :=
      one_div_lt_one_div_of_lt two_pos (by linarith [Nat.cast_nonneg (α := ℝ) k])
    exact h (1 / ((k : ℝ) + 3)) hk0 hk1
  choose t ht using hseq
  let e := StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n + 1))
  have _ : FirstCountableTopology (StdSimplex ℝ (Fin (n + 1))) := e.firstCountableTopology
  obtain ⟨t₀, -, φ, hφ, htend⟩ :=
    isCompact_univ.tendsto_subseq (x := t) (fun _ ↦ mem_univ _)
  have hstend : Tendsto (fun k ↦ (s (t (φ k))).val) atTop (𝓝 (s t₀).val) :=
    (continuous_subtypeVal.comp s.continuous).continuousAt.tendsto.comp htend
  have hfst0 : (s t₀).val.1 = 0 := by
    have h1 : Tendsto (fun k ↦ (s (t (φ k))).val.1) atTop (𝓝 (s t₀).val.1) :=
      continuous_fst.continuousAt.tendsto.comp hstend
    have h0 : Tendsto (fun k ↦ (s (t (φ k))).val.1) atTop (𝓝 0) := by
      refine squeeze_zero (fun k ↦ (ht (φ k)).1.le) (fun k ↦ (ht (φ k)).2.1.le) ?_
      have hdiv : Tendsto (fun m : ℕ ↦ (1 : ℝ) / ((m : ℝ) + 3)) atTop (𝓝 0) :=
        (tendsto_one_div_add_atTop_nhds_zero_nat.comp (tendsto_add_atTop_nat 2)).congr
          fun m ↦ by simp only [Function.comp_apply, Nat.cast_add, Nat.cast_ofNat]; ring_nf
      exact hdiv.comp hφ.tendsto_atTop
    exact tendsto_nhds_unique h1 h0
  have hsnd_ge : (-1 : ℝ) ≤ (s t₀).val.2 := by
    have h2 : Tendsto (fun k ↦ (s (t (φ k))).val.2) atTop (𝓝 (s t₀).val.2) :=
      continuous_snd.continuousAt.tendsto.comp hstend
    refine ge_of_tendsto h2 (Eventually.of_forall fun k ↦ ?_)
    have hk1 : (s (t (φ k))).val.1 < 1 / 2 :=
      (ht (φ k)).2.1.trans
        (one_div_lt_one_div_of_lt two_pos (by linarith [Nat.cast_nonneg (α := ℝ) (φ k)]))
    have hgr := warsawCircle_box_mem_graph (ht (φ k)).1 hk1 (ht (φ k)).2.2
    rw [(SineCurves.of_mem_graph hgr).2]
    exact Real.neg_one_le_sin _
  let Ubox : Set (ℝ × ℝ) := {p | p.1 < 1 / 2 ∧ -3 / 2 < p.2}
  have hUopen : IsOpen Ubox :=
    (isOpen_lt continuous_fst continuous_const).inter (isOpen_lt continuous_const continuous_snd)
  have ht₀U : (s t₀).val ∈ Ubox := ⟨by linarith, by linarith⟩
  have hpre : (fun x : StdSimplex ℝ (Fin (n + 1)) ↦ (s x).val) ⁻¹' Ubox ∈ 𝓝 t₀ :=
    (hUopen.preimage (continuous_subtypeVal.comp s.continuous)).mem_nhds ht₀U
  rw [e.nhds_eq_comap] at hpre
  obtain ⟨V, hV, hVU⟩ := mem_comap.1 hpre
  obtain ⟨r, hr0, hball⟩ := Metric.mem_nhds_iff.1 hV
  have hwtend : Tendsto (fun k ↦ ((t (φ k)).weights : Fin (n + 1) → ℝ)) atTop
      (𝓝 (t₀.weights : Fin (n + 1) → ℝ)) :=
    e.continuous.continuousAt.tendsto.comp htend
  obtain ⟨k, hk⟩ := Metric.tendsto_atTop.1 hwtend r hr0
  have hdist : dist ((t (φ k)).weights : Fin (n + 1) → ℝ) (t₀.weights : Fin (n + 1) → ℝ) < r :=
    hk k le_rfl
  let seg : unitInterval → StdSimplex ℝ (Fin (n + 1)) := fun u ↦
    Convexity.convexCombPair (R := ℝ) (unitInterval.symm u) u
      (unitInterval.nonneg _) (unitInterval.nonneg _) (by simp) t₀ (t (φ k))
  have hseg_w : ∀ (u : unitInterval) (i : Fin (n + 1)),
      (seg u).weights i =
        (1 - (u : ℝ)) * t₀.weights i + (u : ℝ) * (t (φ k)).weights i := by
    intro u i
    simp [seg, StdSimplex.weights_convexCombPair, unitInterval.coe_symm_eq]
  have hseg_cont : Continuous seg := by
    rw [e.continuous_iff]
    refine continuous_pi fun i ↦ ?_
    have hfun : (fun u : unitInterval ↦ (seg u).weights i) =
        fun u : unitInterval ↦ (1 - (u : ℝ)) * t₀.weights i + (u : ℝ) * (t (φ k)).weights i :=
      funext fun u ↦ hseg_w u i
    change Continuous (fun u : unitInterval ↦ (seg u).weights i)
    rw [hfun]
    fun_prop
  have hseg_mem : ∀ u : unitInterval, (s (seg u)).val ∈ SineCurves.warsawCircle ∩ Ubox := by
    intro u
    refine ⟨(s (seg u)).property, hVU (hball ?_)⟩
    rw [Metric.mem_ball, dist_pi_lt_iff hr0]
    intro i
    change dist ((seg u).weights i) (t₀.weights i) < r
    rw [hseg_w u i, Real.dist_eq]
    have hsub : (1 - (u : ℝ)) * t₀.weights i + (u : ℝ) * (t (φ k)).weights i - t₀.weights i =
        (u : ℝ) * ((t (φ k)).weights i - t₀.weights i) := by ring
    rw [hsub, abs_mul, abs_of_nonneg (unitInterval.nonneg u)]
    have hle : |(t (φ k)).weights i - t₀.weights i| < r := by
      have hi := (dist_pi_lt_iff hr0).1 hdist i
      simpa [Real.dist_eq] using hi
    calc (u : ℝ) * |(t (φ k)).weights i - t₀.weights i|
        ≤ 1 * |(t (φ k)).weights i - t₀.weights i| :=
          mul_le_mul_of_nonneg_right (unitInterval.le_one u) (abs_nonneg _)
      _ = |(t (φ k)).weights i - t₀.weights i| := one_mul _
      _ < r := hle
  have hseg0 : seg 0 = t₀ := by
    apply e.injective
    ext i
    change (seg 0).weights i = t₀.weights i
    rw [hseg_w 0 i]
    simp
  have hseg1 : seg 1 = t (φ k) := by
    apply e.injective
    ext i
    change (seg 1).weights i = (t (φ k)).weights i
    rw [hseg_w 1 i]
    simp
  have hjoined : JoinedIn (SineCurves.warsawCircle ∩ Ubox) (s t₀).val (s (t (φ k))).val :=
    ⟨{ toFun := fun u ↦ (s (seg u)).val
       continuous_toFun := (continuous_subtypeVal.comp s.continuous).comp hseg_cont
       source' := by simp [hseg0]
       target' := by simp [hseg1] }, hseg_mem⟩
  have hX0 : ∀ p ∈ SineCurves.warsawCircle ∩ Ubox, 0 ≤ p.1 := by
    rintro p ⟨hpW, -⟩
    have hp : p ∈ SineCurves.graph ∪ SineCurves.warsawArc := WarsawCircle.warsawCircle_eq ▸ hpW
    rcases hp with hgr | ((⟨h0, _⟩ | ⟨⟨hx0, _⟩, _⟩) | ⟨h1, _⟩)
    · exact (SineCurves.of_mem_graph hgr).1.1.le
    · exact (mem_singleton_iff.1 h0).ge
    · exact hx0
    · exact (mem_singleton_iff.1 h1).symm ▸ zero_le_one
  have hXgr : ∀ p ∈ SineCurves.warsawCircle ∩ Ubox, 0 < p.1 → p.2 = Real.sin p.1⁻¹ := by
    rintro p ⟨hpW, h1, h2⟩ hpos
    exact (SineCurves.of_mem_graph (warsawCircle_box_mem_graph (p := ⟨p, hpW⟩) hpos h1 h2)).2
  have hzero := SineCurves.fst_eq_zero_of_joinedIn hX0 hXgr hjoined hfst0
  exact (ht (φ k)).1.ne' hzero

/-- The truncated Warsaw circle `W_δ`: the Warsaw circle with the open tail `{0 < x < δ, y > -3/2}`
removed. -/
private def warsawTrunc (δ : ℝ) : Set WarsawCircle :=
  {p | ¬(0 < p.val.1 ∧ p.val.1 < δ ∧ -3 / 2 < p.val.2)}

private theorem isClosed_warsawTrunc (δ : ℝ) : IsClosed (warsawTrunc δ) := by
  have hopen : IsOpen {p : WarsawCircle | 0 < p.val.1 ∧ p.val.1 < δ ∧ -3 / 2 < p.val.2} :=
    (isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      ((isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
        (isOpen_lt continuous_const (continuous_snd.comp continuous_subtypeVal)))
  exact hopen.isClosed_compl

/-- The piecewise linear parameter on `warsawArc`, mapping `{0} × [-2, 1] ∪ [0, 1] × {-2} ∪
{1} × [-2, sin 1]` bijectively onto `[-3, 4 + sin 1]`. -/
private def arcParam (p : ℝ × ℝ) : ℝ := 2 * p.1 + (2 * p.1 - 1) * (p.2 + 2)

private theorem arcParam_injOn : InjOn arcParam SineCurves.warsawArc := by
  rintro ⟨x, y⟩ hx ⟨u, v⟩ hu h
  simp only [SineCurves.warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at hx hu
  simp only [arcParam] at h
  rcases hx with (⟨rfl, _, _⟩ | ⟨⟨_, _⟩, rfl⟩) | ⟨rfl, _, _⟩ <;>
    rcases hu with (⟨rfl, _, _⟩ | ⟨⟨_, _⟩, rfl⟩) | ⟨rfl, _, _⟩ <;>
    apply Prod.ext <;> dsimp <;> linarith

private theorem arcParam_bounds {p : ℝ × ℝ} (h : p ∈ SineCurves.warsawArc) :
    -3 ≤ arcParam p ∧ arcParam p ≤ 4 + Real.sin 1 := by
  obtain ⟨x, y⟩ := p
  simp only [SineCurves.warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at h
  rcases h with (⟨rfl, _, _⟩ | ⟨⟨_, _⟩, rfl⟩) | ⟨rfl, _, _⟩ <;>
    simp only [arcParam] <;> constructor <;> linarith [Real.neg_one_le_sin 1]

private theorem arcParam_agree {p : ℝ × ℝ} (ha : p ∈ SineCurves.warsawArc)
    (hg : p ∈ SineCurves.graph) : arcParam p = 5 + Real.sin 1 - p.1 := by
  obtain ⟨⟨hx, _⟩, hy⟩ := SineCurves.of_mem_graph hg
  simp only [SineCurves.warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at ha
  have := Real.neg_one_le_sin p.1⁻¹
  rcases ha with (⟨h, _⟩ | ⟨_, h⟩) | ⟨h, _⟩
  · linarith
  · linarith
  · simp only [arcParam, hy, h, inv_one]
    ring

open Classical in
/-- The parameter map `W_δ → ℝ` sending `warsawArc` to `[-3, 4 + sin 1]` and the remaining graph
over `[δ, 1]` to `[4 + sin 1, 5 + sin 1 - δ]`. -/
private def warsawTruncParam (δ : ℝ) (p : warsawTrunc δ) : ℝ :=
  if p.val.val ∈ SineCurves.warsawArc then arcParam p.val.val else 5 + Real.sin 1 - p.val.val.1

private theorem warsawTrunc_mem_graph_of_not_arc {δ : ℝ} (p : warsawTrunc δ)
    (hnot : p.val.val ∉ SineCurves.warsawArc) :
    p.val.val ∈ SineCurves.graph ∧ δ ≤ p.val.val.1 := by
  have hp : p.val.val ∈ SineCurves.graph ∪ SineCurves.warsawArc :=
    WarsawCircle.warsawCircle_eq ▸ p.val.property
  have hgr : p.val.val ∈ SineCurves.graph := hp.resolve_right hnot
  obtain ⟨⟨hx0, _⟩, hy⟩ := SineCurves.of_mem_graph hgr
  have hygt : -3 / 2 < p.val.val.2 := by rw [hy]; linarith [Real.neg_one_le_sin p.val.val.1⁻¹]
  have hle : δ ≤ p.val.val.1 := le_of_not_gt fun hlt ↦ p.property ⟨hx0, hlt, hygt⟩
  exact ⟨hgr, hle⟩

private theorem continuous_warsawTruncParam {δ : ℝ} (hδ0 : 0 < δ) :
    Continuous (warsawTruncParam δ) := by
  let z : warsawTrunc δ → ℝ × ℝ := fun p ↦ p.val.val
  have hz : Continuous z := continuous_subtypeVal.comp continuous_subtypeVal
  let A : Set (warsawTrunc δ) := z ⁻¹' SineCurves.warsawArc
  let B : Set (warsawTrunc δ) := z ⁻¹' SineCurves.closedSineCurve ∩ {p | δ ≤ (z p).1}
  have hA : IsClosed A :=
    (((isClosed_singleton.prod isClosed_Icc).union
      (isClosed_Icc.prod isClosed_singleton)).union
      (isClosed_singleton.prod isClosed_Icc)).preimage hz
  have hB : IsClosed B :=
    (SineCurves.isClosed_closedSineCurve.preimage hz).inter (isClosed_le continuous_const hz.fst)
  have hAB : A ∪ B = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    by_cases h : p.val.val ∈ SineCurves.warsawArc
    · exact Or.inl h
    · obtain ⟨hgr, hle⟩ := warsawTrunc_mem_graph_of_not_arc p h
      exact Or.inr ⟨Or.inl hgr, hle⟩
  have hB_eq : ∀ p ∈ B, warsawTruncParam δ p = 5 + Real.sin 1 - (z p).1 := by
    intro p ⟨hcl, hle⟩
    have hgr : z p ∈ SineCurves.graph := hcl.resolve_right fun hseg ↦
      (hδ0.trans_le hle).ne' hseg.1
    unfold warsawTruncParam
    split_ifs with h
    · exact arcParam_agree h hgr
    · rfl
  rw [← continuousOn_univ, ← hAB, continuousOn_union_iff_of_isClosed hA hB]
  refine ⟨?_, ?_⟩
  · exact (show Continuous fun p ↦ arcParam (z p) by unfold arcParam; fun_prop).continuousOn.congr
      fun p hp ↦ ite_eq_left hp
  · exact (continuous_const.sub hz.fst).continuousOn.congr hB_eq

private theorem injective_warsawTruncParam {δ : ℝ} :
    Function.Injective (warsawTruncParam δ) := by
  intro p q h
  have hgt : ∀ r : warsawTrunc δ, r.val.val ∉ SineCurves.warsawArc →
      4 + Real.sin 1 < warsawTruncParam δ r := by
    intro r hr
    obtain ⟨hgr, _⟩ := warsawTrunc_mem_graph_of_not_arc r hr
    obtain ⟨⟨_, hx1⟩, hy⟩ := SineCurves.of_mem_graph hgr
    have hne1 : r.val.val.1 ≠ 1 := by
      intro h1
      have hy1 : r.val.val.2 = Real.sin 1 := by simpa [h1] using hy
      exact hr (Or.inr ⟨h1, by rw [hy1]; exact ⟨by linarith [Real.neg_one_le_sin 1], le_rfl⟩⟩)
    have hlt1 : r.val.val.1 < 1 := hx1.lt_of_ne hne1
    simp only [warsawTruncParam, hr, ↓reduceIte]
    linarith
  by_cases hp : p.val.val ∈ SineCurves.warsawArc
  · by_cases hq : q.val.val ∈ SineCurves.warsawArc
    · simp only [warsawTruncParam, hp, hq, ↓reduceIte] at h
      exact Subtype.ext (Subtype.ext (arcParam_injOn hp hq h))
    · have h1 := (arcParam_bounds hp).2
      have h2 := hgt q hq
      rw [show warsawTruncParam δ p = arcParam p.val.val from ite_eq_left hp] at h
      linarith
  · by_cases hq : q.val.val ∈ SineCurves.warsawArc
    · have h1 := (arcParam_bounds hq).2
      have h2 := hgt p hp
      rw [show warsawTruncParam δ q = arcParam q.val.val from ite_eq_left hq] at h
      linarith
    · obtain ⟨hgp, _⟩ := warsawTrunc_mem_graph_of_not_arc p hp
      obtain ⟨hgq, _⟩ := warsawTrunc_mem_graph_of_not_arc q hq
      simp only [warsawTruncParam, hp, hq, ↓reduceIte] at h
      have hx : p.val.val.1 = q.val.val.1 := by linarith
      have hy : p.val.val.2 = q.val.val.2 := by
        rw [(SineCurves.of_mem_graph hgp).2, (SineCurves.of_mem_graph hgq).2, hx]
      exact Subtype.ext (Subtype.ext (Prod.ext hx hy))

private theorem warsawTruncParam_mem_Icc {δ : ℝ} (hδ1 : δ ≤ 1)
    (p : warsawTrunc δ) :
    warsawTruncParam δ p ∈ Icc (-3 : ℝ) (5 + Real.sin 1 - δ) := by
  by_cases hp : p.val.val ∈ SineCurves.warsawArc
  · simp only [warsawTruncParam, hp, ↓reduceIte]
    obtain ⟨h1, h2⟩ := arcParam_bounds hp
    exact ⟨h1, by linarith⟩
  · obtain ⟨hgr, hle⟩ := warsawTrunc_mem_graph_of_not_arc p hp
    obtain ⟨⟨_, hx1⟩, _⟩ := SineCurves.of_mem_graph hgr
    simp only [warsawTruncParam, hp, ↓reduceIte]
    exact ⟨by linarith [Real.neg_one_le_sin 1], by linarith⟩

/-- For every `δ ∈ (0, 1]`, the truncated Warsaw circle `W_δ` is homeomorphic to the closed
interval `[-3, 5 + sin 1 - δ]`. -/
private def warsawTruncHomeo {δ : ℝ} (hδ0 : 0 < δ) (hδ1 : δ ≤ 1) :
    warsawTrunc δ ≃ₜ Icc (-3 : ℝ) (5 + Real.sin 1 - δ) := by
  have _ : CompactSpace (warsawTrunc δ) :=
    isCompact_iff_compactSpace.1 (isClosed_warsawTrunc δ).isCompact
  let f : warsawTrunc δ → Icc (-3 : ℝ) (5 + Real.sin 1 - δ) :=
    fun p ↦ ⟨warsawTruncParam δ p, warsawTruncParam_mem_Icc hδ1 p⟩
  have hf_cont : Continuous f := (continuous_warsawTruncParam hδ0).subtype_mk _
  have hf_inj : Function.Injective f := fun p q h ↦
    injective_warsawTruncParam (congrArg Subtype.val h)
  have hf_surj : Function.Surjective f := by
    rintro ⟨u, hu1, hu2⟩
    by_cases h1 : u ≤ 0
    · have harc : ((0 : ℝ), -2 - u) ∈ SineCurves.warsawArc :=
        Or.inl (Or.inl ⟨rfl, by linarith, by linarith⟩)
      have htr : (⟨((0 : ℝ), -2 - u), Or.inr harc⟩ : WarsawCircle) ∈ warsawTrunc δ := by
        intro hbad; exact lt_irrefl _ hbad.1
      refine ⟨⟨⟨(0, -2 - u), Or.inr harc⟩, htr⟩, Subtype.ext ?_⟩
      simp only [f, warsawTruncParam, harc, ↓reduceIte, arcParam]
      ring
    · push Not at h1
      by_cases h2 : u ≤ 2
      · have harc : (u / 2, (-2 : ℝ)) ∈ SineCurves.warsawArc :=
          Or.inl (Or.inr ⟨⟨by linarith, by linarith⟩, rfl⟩)
        have htr : (⟨(u / 2, (-2 : ℝ)), Or.inr harc⟩ : WarsawCircle) ∈ warsawTrunc δ := by
          intro hbad; linarith [hbad.2.2]
        refine ⟨⟨⟨(u / 2, -2), Or.inr harc⟩, htr⟩, Subtype.ext ?_⟩
        simp only [f, warsawTruncParam, harc, ↓reduceIte, arcParam]
        ring
      · push Not at h2
        by_cases h3 : u ≤ 4 + Real.sin 1
        · have harc : ((1 : ℝ), u - 4) ∈ SineCurves.warsawArc :=
            Or.inr ⟨rfl, by linarith, by linarith⟩
          have htr : (⟨((1 : ℝ), u - 4), Or.inr harc⟩ : WarsawCircle) ∈ warsawTrunc δ := by
            intro hbad; linarith [hbad.2.1]
          refine ⟨⟨⟨(1, u - 4), Or.inr harc⟩, htr⟩, Subtype.ext ?_⟩
          simp only [f, warsawTruncParam, harc, ↓reduceIte, arcParam]
          ring
        · push Not at h3
          let x : ℝ := 5 + Real.sin 1 - u
          have hxδ : δ ≤ x := by dsimp [x]; linarith
          have hx0 : 0 < x := hδ0.trans_le hxδ
          have hx1 : x < 1 := by dsimp [x]; linarith
          have hgr : (x, Real.sin x⁻¹) ∈ SineCurves.graph :=
            SineCurves.mk_mem_graph ⟨hx0, hx1.le⟩
          have htr : (⟨(x, Real.sin x⁻¹), Or.inl (Or.inl hgr)⟩ : WarsawCircle) ∈
              warsawTrunc δ := by
            intro hbad; linarith [hbad.2.1]
          have hnot : (x, Real.sin x⁻¹) ∉ SineCurves.warsawArc := by
            rintro ((⟨h0, _⟩ | ⟨_, hm2⟩) | ⟨h1', _⟩)
            · exact hx0.ne' h0
            · have hm2' : Real.sin x⁻¹ = -2 := hm2
              linarith [Real.neg_one_le_sin x⁻¹]
            · exact hx1.ne h1'
          refine ⟨⟨⟨(x, Real.sin x⁻¹), Or.inl (Or.inl hgr)⟩, htr⟩, Subtype.ext ?_⟩
          simp only [f, warsawTruncParam, hnot, ↓reduceIte, x]
          ring
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f ⟨hf_inj, hf_surj⟩) hf_cont

private theorem contractible_warsawTrunc {δ : ℝ} (hδ0 : 0 < δ) (hδ1 : δ ≤ 1) :
    ContractibleSpace (warsawTrunc δ) := by
  have hne : (Icc (-3 : ℝ) (5 + Real.sin 1 - δ)).Nonempty :=
    ⟨-3, le_rfl, by linarith [Real.neg_one_le_sin 1]⟩
  have _ : ContractibleSpace (Icc (-3 : ℝ) (5 + Real.sin 1 - δ)) :=
    (convex_Icc (-3 : ℝ) (5 + Real.sin 1 - δ)).contractibleSpace hne
  exact (warsawTruncHomeo hδ0 hδ1).contractibleSpace_iff.2 inferInstance

/-! ### Acyclicity of the Warsaw circle -/

/-- The Warsaw circle is acyclic: it is path connected, and every positive-degree singular cycle
has finite support and therefore lies in a single contractible truncated arc `W_δ`, where it
bounds. -/
theorem warsawCircle_acyclicSpace : AcyclicSpace WarsawCircle := by
  classical
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  cases n with
  | zero => omega
  | succ m =>
    let K := concreteSingularChainComplex ℤ WarsawCircle
    let eH : SingularHomology ℤ WarsawCircle (m + 1) ≅
        (K.sc (m + 1)).moduleCatLeftHomologyData.H :=
      (singularHomologyIsoConcrete ℤ WarsawCircle (m + 1)) ≪≫
        (K.sc (m + 1)).moduleCatHomologyIso
    suffices hsub : Subsingleton (K.sc (m + 1)).moduleCatLeftHomologyData.H from
      eH.toLinearEquiv.toEquiv.subsingleton
    refine subsingleton_of_forall_eq 0 fun x ↦ ?_
    refine Submodule.Quotient.induction_on _ x fun a ↦ ?_
    by_cases hemp : a.val.support = ∅
    · have ha0 : a.val = 0 := Finsupp.support_eq_empty.1 hemp
      have ha : a = 0 := Subtype.ext ha0
      rw [ha]
      rfl
    · have hne : a.val.support.Nonempty := Finset.ne_empty_iff_nonempty.1 hemp
      let δOf : C(StdSimplex ℝ (Fin (m + 2)), WarsawCircle) → ℝ :=
        fun s ↦ Classical.choose (warsawCircle_simplex_misses_tail s)
      have hδOf : ∀ s, 0 < δOf s ∧ δOf s < 1 / 2 ∧
          ∀ t, ¬(0 < (s t).val.1 ∧ (s t).val.1 < δOf s ∧ -3 / 2 < (s t).val.2) :=
        fun s ↦ Classical.choose_spec (warsawCircle_simplex_misses_tail s)
      let δ : ℝ := a.val.support.inf' hne δOf
      have hδ0 : 0 < δ := (Finset.lt_inf'_iff hne).2 fun s _ ↦ (hδOf s).1
      obtain ⟨s₀, hs₀⟩ := hne
      have hδ1 : δ ≤ 1 :=
        (Finset.inf'_le δOf hs₀).trans ((hδOf s₀).2.1.le.trans (by norm_num))
      let ι : C(warsawTrunc δ, WarsawCircle) := ⟨Subtype.val, continuous_subtypeVal⟩
      have hmem : ∀ s ∈ a.val.support, ∀ t, s t ∈ warsawTrunc δ := by
        intro s hs t hbad
        have hle : δ ≤ δOf s := Finset.inf'_le δOf hs
        exact (hδOf s).2.2 t ⟨hbad.1, hbad.2.1.trans_le hle, hbad.2.2⟩
      let liftSimplex : ∀ s, s ∈ a.val.support →
          C(StdSimplex ℝ (Fin (m + 2)), warsawTrunc δ) :=
        fun s hs ↦ ⟨fun t ↦ ⟨s t, hmem s hs t⟩, s.continuous.subtype_mk (hmem s hs)⟩
      let aChain : ConcreteChain ℤ WarsawCircle (m + 1) := a.val
      let c' : ConcreteChain ℤ (warsawTrunc δ) (m + 1) :=
        ∑ s ∈ aChain.support.attach,
          Finsupp.single (liftSimplex s.val s.property) (aChain s.val)
      have hmap_c' : concreteMapChain ℤ ι (m + 1) c' = aChain := by
        simp only [c', map_sum, concreteMapChain_single]
        have hcomp : ∀ s : {x // x ∈ aChain.support},
            ι.comp (liftSimplex s.val s.property) = s.val := fun s ↦
          ContinuousMap.ext fun _ ↦ rfl
        simp_rw [hcomp]
        rw [Finset.sum_attach aChain.support (fun s ↦ Finsupp.single s (aChain s))]
        exact Finsupp.sum_single aChain
      let L := concreteSingularChainComplex ℤ (warsawTrunc δ)
      let φ : L ⟶ K := concreteSingularChainMap ℤ ι
      have hφ_inj : ∀ k, Function.Injective (φ.f k) := fun k ↦
        Finsupp.mapDomain_injective fun s₁ s₂ h ↦
          ContinuousMap.ext fun t ↦ Subtype.ext (ContinuousMap.congr_fun h t)
      have hc'_ker : (L.sc (m + 1)).g c' = 0 := by
        let q := (ComplexShape.down ℕ).next (m + 1)
        apply hφ_inj q
        rw [map_zero]
        have hcomm := congrArg (fun f : L.X (m + 1) ⟶ K.X q ↦ f c') (φ.comm (m + 1) q)
        change (L.d (m + 1) q ≫ φ.f q) c' = 0
        rw [← hcomm]
        change (K.sc (m + 1)).g ((φ.f (m + 1)) c') = 0
        have hEq : (φ.f (m + 1)) c' = a.val := hmap_c'
        rw [hEq]
        exact a.property
      have _ : ContractibleSpace (warsawTrunc δ) := contractible_warsawTrunc hδ0 hδ1
      have _ : Subsingleton (SingularHomology ℤ (warsawTrunc δ) (m + 1)) :=
        contractible_singularHomology_subsingleton ℤ (Nat.succ_pos m)
      let eL : SingularHomology ℤ (warsawTrunc δ) (m + 1) ≅
          (L.sc (m + 1)).moduleCatLeftHomologyData.H :=
        (singularHomologyIsoConcrete ℤ (warsawTrunc δ) (m + 1)) ≪≫
          (L.sc (m + 1)).moduleCatHomologyIso
      have hsubL : Subsingleton (L.sc (m + 1)).moduleCatLeftHomologyData.H :=
        eL.toLinearEquiv.toEquiv.symm.subsingleton
      have hq0 : (Submodule.Quotient.mk ⟨c', hc'_ker⟩ :
          (L.sc (m + 1)).moduleCatLeftHomologyData.H) = 0 :=
        hsubL.elim _ _
      rw [Submodule.Quotient.mk_eq_zero] at hq0
      obtain ⟨w', hw'⟩ := hq0
      have hw'_val : (L.sc (m + 1)).f w' = c' := congrArg Subtype.val hw'
      rw [Submodule.Quotient.mk_eq_zero]
      let p := (ComplexShape.down ℕ).prev (m + 1)
      refine ⟨(φ.f p) w', Subtype.ext ?_⟩
      change (K.d p (m + 1)) ((φ.f p) w') = a.val
      have hcomm := congrArg (fun f : L.X p ⟶ K.X (m + 1) ↦ f w') (φ.comm p (m + 1))
      change (φ.f p ≫ K.d p (m + 1)) w' = a.val
      rw [hcomm]
      change (φ.f (m + 1)) ((L.sc (m + 1)).f w') = a.val
      rw [hw'_val]
      exact hmap_c'

/-! ### Circle lifting for general contractible spaces -/

/-- Two continuous real lifts of the same map `I → Circle` that agree at `1` are equal. -/
private theorem circle_lift_unique (f₁ f₂ : C(unitInterval, ℝ))
    (hexp : ∀ t, Circle.exp (f₁ t) = Circle.exp (f₂ t)) (h1 : f₁ 1 = f₂ 1) :
    f₁ = f₂ := by
  have hrange : (fun t ↦ f₁ t - f₂ t) '' univ ⊆ range fun k : ℤ ↦ (k : ℝ) * (2 * Real.pi) := by
    rintro _ ⟨t, -, rfl⟩
    have he : Circle.exp (f₁ t - f₂ t) = 1 := by rw [Circle.exp_sub, hexp t, div_self']
    have h1c : Complex.exp (((f₁ t - f₂ t : ℝ) : ℂ) * Complex.I) = 1 := congrArg Subtype.val he
    rw [Complex.exp_eq_one_iff] at h1c
    obtain ⟨k, hk⟩ := h1c
    refine ⟨k, ?_⟩
    have him := congrArg Complex.im hk
    simpa [Complex.mul_im, Complex.I_im, Complex.I_re] using him.symm
  have hconn : _root_.IsPreconnected ((fun t ↦ f₁ t - f₂ t) '' univ) :=
    isPreconnected_univ.image _ (f₁.continuous.sub f₂.continuous).continuousOn
  have hsub : ((fun t ↦ f₁ t - f₂ t) '' univ).Subsingleton := by
    intro u hu v hv
    by_contra huv
    rcases lt_or_gt_of_ne huv with hlt | hlt
    · have hcnt : (Icc u v).Countable :=
        (countable_range _).mono ((hconn.Icc_subset hu hv).trans hrange)
      have hle := hcnt.le_aleph0
      rw [Cardinal.mk_Icc_real hlt] at hle
      exact not_le_of_gt Cardinal.aleph0_lt_continuum hle
    · have hcnt : (Icc v u).Countable :=
        (countable_range _).mono ((hconn.Icc_subset hv hu).trans hrange)
      have hle := hcnt.le_aleph0
      rw [Cardinal.mk_Icc_real hlt] at hle
      exact not_le_of_gt Cardinal.aleph0_lt_continuum hle
  ext t
  have heq : f₁ t - f₂ t = f₁ 1 - f₂ 1 := hsub ⟨t, mem_univ _, rfl⟩ ⟨1, mem_univ _, rfl⟩
  linarith

/-- If two points `z₁, z₂ : Circle` satisfy `dist (z₁ : ℂ) (z₂ : ℂ) < 1`, then `(z₁ / z₂ : ℂ)`
has strictly positive real part. -/
private theorem circle_div_re_pos {z₁ z₂ : Circle} (hd : dist (z₁ : ℂ) (z₂ : ℂ) < 1) :
    0 < ((z₁ / z₂ : Circle) : ℂ).re := by
  have hlt : ‖(z₁ : ℂ) - (z₂ : ℂ)‖ < 1 := by simpa [dist_eq_norm] using hd
  have hsq : ‖(z₁ : ℂ) - (z₂ : ℂ)‖ ^ 2 < 1 := by nlinarith [norm_nonneg ((z₁ : ℂ) - (z₂ : ℂ))]
  have h1 : Complex.normSq (z₁ : ℂ) = 1 := Circle.normSq_coe z₁
  have h2 : Complex.normSq (z₂ : ℂ) = 1 := Circle.normSq_coe z₂
  have hdiv : ((z₁ / z₂ : Circle) : ℂ) = (z₁ : ℂ) * starRingEnd ℂ (z₂ : ℂ) := by
    rw [div_eq_mul_inv, Circle.coe_mul, Circle.coe_inv_eq_conj]
  have hre : ((z₁ / z₂ : Circle) : ℂ).re =
      (z₁ : ℂ).re * (z₂ : ℂ).re + (z₁ : ℂ).im * (z₂ : ℂ).im := by
    rw [hdiv]
    simp [Complex.mul_re, Complex.conj_re, Complex.conj_im]
  have hns : Complex.normSq ((z₁ : ℂ) - (z₂ : ℂ)) = ‖(z₁ : ℂ) - (z₂ : ℂ)‖ ^ 2 :=
    Complex.normSq_eq_norm_sq _
  rw [Complex.normSq_apply] at h1 h2 hns
  simp only [Complex.sub_re, Complex.sub_im] at hns
  nlinarith

/-- Local tube lemma for a homotopy `H : I × X → Circle`: around every `x₀ : X`, there is an
open neighbourhood `V` and a mesh `M > 0` such that `H (s, x)` moves by less than `1` across
every subinterval of length `≤ 1 / M`. -/
private theorem homotopy_tube_mesh {X : Type*} [TopologicalSpace X]
    {f g : C(X, Circle)} (H : f.Homotopy g) (x₀ : X) :
    ∃ (V : Set X) (M : ℕ),
      IsOpen V ∧ x₀ ∈ V ∧ 0 < M ∧
      ∀ x ∈ V, ∀ s t : unitInterval, dist s t ≤ 1 / (M : ℝ) →
        dist ((H (s, x) : Circle) : ℂ) ((H (t, x) : Circle) : ℂ) < 1 := by
  have hloc : ∀ t : unitInterval, ∃ (r : ℝ) (W : Set X),
      0 < r ∧ IsOpen W ∧ x₀ ∈ W ∧
      ∀ s ∈ Metric.ball t r, ∀ x ∈ W,
        dist ((H (s, x) : Circle) : ℂ) ((H (t, x₀) : Circle) : ℂ) < 1 / 2 := by
    intro t
    have hcont : ContinuousAt (fun p : unitInterval × X ↦ ((H p : Circle) : ℂ)) (t, x₀) :=
      (continuous_subtypeVal.comp H.continuous).continuousAt
    have hpre : (fun p : unitInterval × X ↦ ((H p : Circle) : ℂ)) ⁻¹'
        Metric.ball ((H (t, x₀) : Circle) : ℂ) (1 / 2) ∈ 𝓝 (t, x₀) :=
      hcont (Metric.ball_mem_nhds _ (by norm_num))
    rw [nhds_prod_eq, Filter.mem_prod_iff] at hpre
    obtain ⟨U₁, hU₁, U₂, hU₂, hU⟩ := hpre
    obtain ⟨r, hr0, hball⟩ := Metric.mem_nhds_iff.1 hU₁
    obtain ⟨W, hWU₂, hWopen, hx₀W⟩ := mem_nhds_iff.1 hU₂
    exact ⟨r, W, hr0, hWopen, hx₀W, fun s hs x hx ↦ hU ⟨hball hs, hWU₂ hx⟩⟩
  choose r W hr0 hWopen hx₀W hball using hloc
  obtain ⟨T, hTcov⟩ := isCompact_univ.elim_finite_subcover (fun t ↦ Metric.ball t (r t))
    (fun _ ↦ Metric.isOpen_ball) (fun t _ ↦ mem_iUnion.2 ⟨t, Metric.mem_ball_self (hr0 t)⟩)
  let V : Set X := ⋂ t ∈ T, W t
  have hVopen : IsOpen V := isOpen_biInter_finset fun t _ ↦ hWopen t
  have hx₀V : x₀ ∈ V := mem_iInter₂.2 fun t _ ↦ hx₀W t
  obtain ⟨δ, hδ0, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (ι := {t // t ∈ T}) (c := fun t ↦ Metric.ball t.val (r t.val))
    (fun _ ↦ Metric.isOpen_ball) (by
      intro s _
      obtain ⟨t, htT, hst⟩ := mem_iUnion₂.1 (hTcov (mem_univ s))
      exact mem_iUnion.2 ⟨⟨t, htT⟩, hst⟩)
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ0
  let M : ℕ := N + 1
  refine ⟨V, M, hVopen, hx₀V, Nat.succ_pos N, fun x hxV s t hst ↦ ?_⟩
  obtain ⟨⟨u, huT⟩, huball⟩ := hleb s (mem_univ s)
  have hs_in : s ∈ Metric.ball u (r u) := huball (Metric.mem_ball_self hδ0)
  have ht_in : t ∈ Metric.ball u (r u) := by
    apply huball
    rw [Metric.mem_ball, dist_comm]
    exact hst.trans_lt (by simpa [M] using hN)
  have hxWu : x ∈ W u := mem_iInter₂.1 hxV u huT
  have h1 := hball u s hs_in x hxWu
  have h2 := hball u t ht_in x hxWu
  have htri := dist_triangle_right ((H (s, x) : Circle) : ℂ) ((H (t, x) : Circle) : ℂ)
    ((H (u, x₀) : Circle) : ℂ)
  linarith

/-- Every continuous map from a contractible topological space (not necessarily compact) into
`Circle` lifts continuously to `ℝ` through `Circle.exp`. -/
private theorem exists_lift_circle_of_contractible {X : Type*} [TopologicalSpace X]
    [ContractibleSpace X] (g : C(X, Circle)) :
    ∃ G : C(X, ℝ), ∀ x, Circle.exp (G x) = g x := by
  have hnull : g.Nullhomotopic := by
    have hid := id_nullhomotopic X
    have hcomp := hid.comp_right g
    have heq : g.comp (ContinuousMap.id X) = g := by ext x; rfl
    rwa [heq] at hcomp
  obtain ⟨c₀, ⟨H⟩⟩ := hnull
  obtain ⟨θ₀, hθ₀⟩ := Circle.exp_surjective c₀
  have htube := homotopy_tube_mesh H
  -- Given `M > 0` and `x : X` where `H (·, x)` varies by `< 1` on steps of size `≤ 1 / M`,
  -- build the explicit continuous lift `I → ℝ` ending at `θ₀`.
  let pt (M : ℕ) (hM : 0 < M) (k : ℕ) (hk : k ≤ M) : unitInterval :=
    ⟨(k : ℝ) / (M : ℝ), div_nonneg (Nat.cast_nonneg k) (Nat.cast_nonneg M),
      (div_le_one (Nat.cast_pos.2 hM)).2 (by exact_mod_cast hk)⟩
  let liftFormula (M : ℕ) (hM : 0 < M) (x : X) (t : unitInterval) : ℝ :=
    θ₀ + ∑ k : Fin M, Complex.arg
      (((H (max (pt M hM k.val k.isLt.le) t, x) /
        H (max (pt M hM (k.val + 1) k.isLt) t, x) : Circle) : ℂ))
  have hlift_props : ∀ (M : ℕ) (hM : 0 < M) (x : X),
      (∀ s t : unitInterval, dist s t ≤ 1 / (M : ℝ) →
        dist ((H (s, x) : Circle) : ℂ) ((H (t, x) : Circle) : ℂ) < 1) →
      Continuous (liftFormula M hM x) ∧
      liftFormula M hM x 1 = θ₀ ∧
      ∀ t : unitInterval, Circle.exp (liftFormula M hM x t) = H (t, x) := by
    intro M hM x hstep
    have hmax_dist : ∀ (k : Fin M) (t : unitInterval),
        dist (max (pt M hM k.val k.isLt.le) t) (max (pt M hM (k.val + 1) k.isLt) t) ≤
          1 / (M : ℝ) := by
      intro k t
      have hMpos : (0 : ℝ) < M := Nat.cast_pos.2 hM
      have hstep_eq : ((k.val + 1 : ℕ) : ℝ) / (M : ℝ) - (k.val : ℝ) / (M : ℝ) = 1 / (M : ℝ) := by
        push_cast; ring
      have hab : (k.val : ℝ) / (M : ℝ) ≤ ((k.val + 1 : ℕ) : ℝ) / (M : ℝ) := by
        linarith [show (0 : ℝ) < 1 / (M : ℝ) by positivity]
      change |max ((k.val : ℝ) / (M : ℝ)) (t : ℝ) -
          max (((k.val + 1 : ℕ) : ℝ) / (M : ℝ)) (t : ℝ)| ≤ 1 / (M : ℝ)
      rw [abs_of_nonpos (sub_nonpos.2 (max_le_max_right (t : ℝ) hab)), neg_sub]
      have hle : max (((k.val + 1 : ℕ) : ℝ) / (M : ℝ)) (t : ℝ) ≤
          max ((k.val : ℝ) / (M : ℝ)) (t : ℝ) + 1 / (M : ℝ) :=
        max_le (by linarith [le_max_left ((k.val : ℝ) / (M : ℝ)) (t : ℝ)])
          (by linarith [le_max_right ((k.val : ℝ) / (M : ℝ)) (t : ℝ),
            show (0 : ℝ) < 1 / (M : ℝ) by positivity])
      linarith
    have hcont : Continuous (liftFormula M hM x) := by
      have hterm : ∀ k : Fin M, Continuous fun t : unitInterval ↦ Complex.arg
          (((H (max (pt M hM k.val k.isLt.le) t, x) /
            H (max (pt M hM (k.val + 1) k.isLt) t, x) : Circle) : ℂ)) := by
        intro k
        refine continuous_iff_continuousAt.2 fun t ↦ ?_
        have hmap : Continuous fun u : unitInterval ↦
            (((H (max (pt M hM k.val k.isLt.le) u, x) /
              H (max (pt M hM (k.val + 1) k.isLt) u, x) : Circle) : ℂ)) :=
          continuous_subtypeVal.comp
            ((H.continuous.comp ((continuous_const.max continuous_id).prodMk continuous_const)).div'
              (H.continuous.comp ((continuous_const.max continuous_id).prodMk continuous_const)))
        have hslit : (((H (max (pt M hM k.val k.isLt.le) t, x) /
            H (max (pt M hM (k.val + 1) k.isLt) t, x) : Circle) : ℂ)) ∈ Complex.slitPlane :=
          Or.inl (circle_div_re_pos (hstep _ _ (hmax_dist k t)))
        exact ContinuousAt.comp
          (f := fun u : unitInterval ↦
            (((H (max (pt M hM k.val k.isLt.le) u, x) /
              H (max (pt M hM (k.val + 1) k.isLt) u, x) : Circle) : ℂ)))
          (Complex.continuousAt_arg hslit) hmap.continuousAt
      dsimp only [liftFormula]
      fun_prop
    have h1 : liftFormula M hM x 1 = θ₀ := by
      have hmax1 : ∀ (k : ℕ) (hk : k ≤ M), max (pt M hM k hk) 1 = 1 := fun k hk ↦
        max_eq_right (unitInterval.le_one _)
      simp [liftFormula, hmax1, Complex.arg_one]
    have hexp : ∀ t : unitInterval, Circle.exp (liftFormula M hM x t) = H (t, x) := by
      intro t
      have hterm_exp : ∀ k : Fin M,
          Circle.exp (Complex.arg
            (((H (max (pt M hM k.val k.isLt.le) t, x) /
              H (max (pt M hM (k.val + 1) k.isLt) t, x) : Circle) : ℂ))) =
          H (max (pt M hM k.val k.isLt.le) t, x) /
            H (max (pt M hM (k.val + 1) k.isLt) t, x) := by
        intro k
        let w : Circle :=
          H (max (pt M hM k.val k.isLt.le) t, x) / H (max (pt M hM (k.val + 1) k.isLt) t, x)
        apply Circle.ext
        change Complex.exp (Complex.arg (w : ℂ) * Complex.I) = (w : ℂ)
        have hpolar := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
        simpa [Circle.norm_coe w] using hpolar
      have hprod : ∀ m (hm : m ≤ M),
          Circle.exp (∑ k ∈ Finset.univ.filter (fun k : Fin M ↦ k.val < m),
            Complex.arg
              (((H (max (pt M hM k.val k.isLt.le) t, x) /
                H (max (pt M hM (k.val + 1) k.isLt) t, x) : Circle) : ℂ))) =
          H (max (pt M hM 0 (Nat.zero_le M)) t, x) / H (max (pt M hM m hm) t, x) := by
        intro m
        induction m with
        | zero =>
          intro _
          have hemp : Finset.univ.filter (fun k : Fin M ↦ k.val < 0) = ∅ := by ext k; simp
          rw [hemp, Finset.sum_empty, Circle.exp_zero, div_self']
        | succ m ih =>
          intro hm
          let km : Fin M := ⟨m, hm⟩
          have hins : Finset.univ.filter (fun k : Fin M ↦ k.val < m + 1) =
              insert km (Finset.univ.filter (fun k : Fin M ↦ k.val < m)) := by
            ext k
            simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
              Fin.ext_iff, km]
            omega
          have hnotmem : km ∉ Finset.univ.filter (fun k : Fin M ↦ k.val < m) := by simp [km]
          rw [hins, Finset.sum_insert hnotmem, Circle.exp_add, hterm_exp km,
            ih (Nat.le_of_succ_le hm)]
          rw [mul_comm, div_mul_div_cancel]
      have hall : Finset.univ.filter (fun k : Fin M ↦ k.val < M) = Finset.univ := by ext k; simp
      have hpt0 : max (pt M hM 0 (Nat.zero_le M)) t = t :=
        max_eq_right (by simp [pt])
      have hptM : max (pt M hM M le_rfl) t = 1 := by
        have hM1 : pt M hM M le_rfl = 1 :=
          Subtype.ext (div_self (Nat.cast_ne_zero.2 hM.ne'))
        rw [hM1]
        exact max_eq_left (unitInterval.le_one t)
      have hH1 : H (1, x) = c₀ := H.map_one_left x
      change Circle.exp (θ₀ + ∑ k : Fin M, _) = H (t, x)
      rw [Circle.exp_add, hθ₀, ← hall, hprod M le_rfl, hpt0, hptM, hH1, mul_div_cancel]
    exact ⟨hcont, h1, hexp⟩
  -- For each `x : X`, there is a unique continuous lift `L x : C(I, ℝ)` of `H (·, x)`
  -- with `L x 1 = θ₀`.
  have hexists_path_lift : ∀ x : X, ∃ L : C(unitInterval, ℝ),
      L 1 = θ₀ ∧ ∀ t, Circle.exp (L t) = H (t, x) := by
    intro x
    obtain ⟨V, M, _, hxV, hM, hstep⟩ := htube x
    obtain ⟨hcont, h1, hexp⟩ := hlift_props M hM x (hstep x hxV)
    exact ⟨⟨liftFormula M hM x, hcont⟩, h1, hexp⟩
  choose L hL1 hLexp using hexists_path_lift
  let Gfun : X → ℝ := fun x ↦ L x 0
  have hG_cont : Continuous Gfun := by
    refine continuous_iff_continuousAt.2 fun x₀ ↦ ?_
    obtain ⟨V, M, hVopen, hx₀V, hM, hstep⟩ := htube x₀
    have hagree : ∀ x ∈ V, Gfun x = liftFormula M hM x 0 := by
      intro x hxV
      obtain ⟨hcont, h1, hexp⟩ := hlift_props M hM x (hstep x hxV)
      have heq := circle_lift_unique (L x) ⟨liftFormula M hM x, hcont⟩
        (fun t ↦ (hLexp x t).trans (hexp t).symm) ((hL1 x).trans h1.symm)
      exact ContinuousMap.congr_fun heq 0
    have hform_contAt : ContinuousAt (fun x : X ↦ liftFormula M hM x 0) x₀ := by
      have hterm : ∀ k : Fin M, ContinuousAt (fun x : X ↦ Complex.arg
          (((H (max (pt M hM k.val k.isLt.le) 0, x) /
            H (max (pt M hM (k.val + 1) k.isLt) 0, x) : Circle) : ℂ))) x₀ := by
        intro k
        have hmap : Continuous fun x : X ↦
            (((H (max (pt M hM k.val k.isLt.le) 0, x) /
              H (max (pt M hM (k.val + 1) k.isLt) 0, x) : Circle) : ℂ)) :=
          continuous_subtypeVal.comp
            ((H.continuous.comp (continuous_const.prodMk continuous_id)).div'
              (H.continuous.comp (continuous_const.prodMk continuous_id)))
        have hd : dist (max (pt M hM k.val k.isLt.le) 0) (max (pt M hM (k.val + 1) k.isLt) 0) ≤
            1 / (M : ℝ) := by
          have hMpos : (0 : ℝ) < M := Nat.cast_pos.2 hM
          have hstep_eq :
              ((k.val + 1 : ℕ) : ℝ) / (M : ℝ) - (k.val : ℝ) / (M : ℝ) = 1 / (M : ℝ) := by
            push_cast; ring
          have hab : (k.val : ℝ) / (M : ℝ) ≤ ((k.val + 1 : ℕ) : ℝ) / (M : ℝ) := by
            linarith [show (0 : ℝ) < 1 / (M : ℝ) by positivity]
          change |max ((k.val : ℝ) / (M : ℝ)) 0 - max (((k.val + 1 : ℕ) : ℝ) / (M : ℝ)) 0| ≤
            1 / (M : ℝ)
          rw [abs_of_nonpos (sub_nonpos.2 (max_le_max_right (0 : ℝ) hab)), neg_sub]
          have hle : max (((k.val + 1 : ℕ) : ℝ) / (M : ℝ)) 0 ≤
              max ((k.val : ℝ) / (M : ℝ)) 0 + 1 / (M : ℝ) :=
            max_le (by linarith [le_max_left ((k.val : ℝ) / (M : ℝ)) (0 : ℝ)])
              (by linarith [le_max_right ((k.val : ℝ) / (M : ℝ)) (0 : ℝ),
                show (0 : ℝ) < 1 / (M : ℝ) by positivity])
          linarith
        have hslit : (((H (max (pt M hM k.val k.isLt.le) 0, x₀) /
            H (max (pt M hM (k.val + 1) k.isLt) 0, x₀) : Circle) : ℂ)) ∈ Complex.slitPlane :=
          Or.inl (circle_div_re_pos (hstep x₀ hx₀V _ _ hd))
        exact ContinuousAt.comp
          (f := fun x : X ↦
            (((H (max (pt M hM k.val k.isLt.le) 0, x) /
              H (max (pt M hM (k.val + 1) k.isLt) 0, x) : Circle) : ℂ)))
          (Complex.continuousAt_arg hslit) hmap.continuousAt
      dsimp only [liftFormula]
      fun_prop
    exact hform_contAt.congr (Filter.eventuallyEq_iff_exists_mem.2
      ⟨V, hVopen.mem_nhds hx₀V, fun x hx ↦ (hagree x hx).symm⟩)
  refine ⟨⟨Gfun, hG_cont⟩, fun x ↦ ?_⟩
  change Circle.exp (L x 0) = g x
  rw [hLexp x 0]
  exact H.map_zero_left x

/-! ### Failure of weak local contractibility of the Warsaw circle -/

/-- The lower closing arc of the Warsaw circle from `(0, 0)` to `(1, sin 1)`. -/
private def warsawLowerSubarc : Set (ℝ × ℝ) :=
  ({0} ×ˢ Icc (-2 : ℝ) 0) ∪ (Icc (0 : ℝ) 1 ×ˢ {-2}) ∪ ({1} ×ˢ Icc (-2 : ℝ) (Real.sin 1))

/-- Any path-connected neighbourhood of `(0, 0)` in the Warsaw circle contains the entire
oscillating graph and the lower closing arc `warsawLowerSubarc`. -/
private theorem warsawCircle_nhds_contains_graph_and_arc {N : Set WarsawCircle}
    (hNnhds : N ∈ 𝓝 (⟨(0, 0), Or.inl (Or.inr SineCurves.zero_mem_limitSegment)⟩ : WarsawCircle))
    [PathConnectedSpace N] :
    (∀ p : WarsawCircle, p.val ∈ warsawLowerSubarc → p ∈ N) ∧
    (∀ p : WarsawCircle, p.val ∈ SineCurves.graph → p ∈ N) := by
  classical
  let p₀ : WarsawCircle := ⟨(0, 0), Or.inl (Or.inr SineCurves.zero_mem_limitSegment)⟩
  have hp₀N : p₀ ∈ N := mem_of_mem_nhds hNnhds
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hNnhds
  have hreach : ∀ r : ℝ, 0 < r →
      ∃ x₀ ∈ Ioc (0 : ℝ) r,
        ∀ p : WarsawCircle,
          (p.val ∈ SineCurves.warsawArc ∧ -2 ≤ arcParam p.val) ∨
          (p.val ∈ SineCurves.graph ∧ x₀ ≤ p.val.1) → p ∈ N := by
    intro r hr
    obtain ⟨x₀, hx₀, hsin₀⟩ := SineCurves.exists_mem_Ioc_sin_inv_eq (y := 0) (by norm_num)
      (lt_min (lt_min (half_pos hε) hr) one_pos)
    have hx₀_eps : x₀ < ε :=
      hx₀.2.trans_lt (((min_le_left _ _).trans (min_le_left _ _)).trans_lt (half_lt_self hε))
    have hx₀_r : x₀ ≤ r := hx₀.2.trans ((min_le_left _ _).trans (min_le_right _ _))
    have hx₀_1 : x₀ ≤ 1 := hx₀.2.trans (min_le_right _ _)
    let q₀ : WarsawCircle :=
      ⟨(x₀, Real.sin x₀⁻¹), Or.inl (Or.inl (SineCurves.mk_mem_graph ⟨hx₀.1, hx₀_1⟩))⟩
    have hq₀N : q₀ ∈ N := by
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq]
      change max (dist x₀ 0) (dist (Real.sin x₀⁻¹) 0) < ε
      rw [hsin₀, dist_self, Real.dist_eq, sub_zero, abs_of_pos hx₀.1, max_eq_left hx₀.1.le]
      exact hx₀_eps
    have hjoined : Joined (⟨p₀, hp₀N⟩ : N) ⟨q₀, hq₀N⟩ := PathConnectedSpace.joined _ _
    let γ := hjoined.somePath
    let proj1 : C(StdSimplex ℝ (Fin 2), unitInterval) :=
      ⟨fun s ↦ ⟨s.weights 1, s.weights_nonneg 1, s.weights_apply_le_one 1⟩,
        ((continuous_apply (1 : Fin 2)).comp
          (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin 2)).continuous).subtype_mk _⟩
    let sSimplex : C(StdSimplex ℝ (Fin 2), WarsawCircle) :=
      (⟨Subtype.val, continuous_subtypeVal⟩ : C(N, WarsawCircle)).comp
        (γ.toContinuousMap.comp proj1)
    obtain ⟨δ, hδ0, hδhalf, hmiss⟩ := warsawCircle_simplex_misses_tail sSimplex
    have hγ_miss : ∀ u : unitInterval, (γ u).val ∈ warsawTrunc δ := by
      intro u
      let s : StdSimplex ℝ (Fin 2) :=
        Convexity.convexCombPair (R := ℝ) (unitInterval.symm u) u
          (unitInterval.nonneg _) (unitInterval.nonneg _) (by simp)
          (StdSimplex.single 0) (StdSimplex.single 1)
      have hs1 : proj1 s = u := by
        apply Subtype.ext
        change s.weights 1 = (u : ℝ)
        simp [s, StdSimplex.weights_convexCombPair]
      have hEq : sSimplex s = (γ u).val := by simp [sSimplex, hs1]
      rw [← hEq]
      exact hmiss s
    have hδ_le_x₀ : δ ≤ x₀ := by
      have h1 := hγ_miss 1
      have hγ1 : (γ 1).val = q₀ := congrArg Subtype.val γ.target
      rw [hγ1] at h1
      by_contra hlt
      push Not at hlt
      exact h1 ⟨hx₀.1, hlt, by change -3 / 2 < Real.sin x₀⁻¹; rw [hsin₀]; norm_num⟩
    let γT : C(unitInterval, warsawTrunc δ) :=
      ⟨fun u ↦ ⟨(γ u).val, hγ_miss u⟩,
        (continuous_subtypeVal.comp γ.continuous).subtype_mk hγ_miss⟩
    let ψ : unitInterval → ℝ := fun u ↦ warsawTruncParam δ (γT u)
    have hψ_cont : Continuous ψ := (continuous_warsawTruncParam hδ0).comp γT.continuous
    have hψ0 : ψ 0 = -2 := by
      have hγ0 : (γT 0).val = p₀ := congrArg Subtype.val γ.source
      have hp₀arc : p₀.val ∈ SineCurves.warsawArc :=
        Or.inl (Or.inl ⟨rfl, by norm_num, by norm_num⟩)
      change warsawTruncParam δ (γT 0) = -2
      simp only [warsawTruncParam, hγ0, hp₀arc, ↓reduceIte, arcParam, p₀]
      norm_num
    have hψ1 : ψ 1 = 5 + Real.sin 1 - x₀ := by
      have hγ1 : (γT 1).val = q₀ := congrArg Subtype.val γ.target
      change warsawTruncParam δ (γT 1) = 5 + Real.sin 1 - x₀
      simp only [warsawTruncParam, hγ1]
      by_cases hqa : q₀.val ∈ SineCurves.warsawArc
      · rw [ite_eq_left hqa, arcParam_agree hqa (SineCurves.mk_mem_graph ⟨hx₀.1, hx₀_1⟩)]
      · rw [ite_eq_right hqa]
    refine ⟨x₀, ⟨hx₀.1, hx₀_r⟩, fun p hp ↦ ?_⟩
    have hp_trunc : p ∈ warsawTrunc δ := by
      rcases hp with ⟨harc, _⟩ | ⟨hgr, hle⟩
      · intro ⟨hx, _, hy⟩
        rcases harc with (⟨h0, _⟩ | ⟨_, hm2⟩) | ⟨h1, _⟩
        · exact hx.ne' h0
        · have : p.val.2 = -2 := hm2; linarith
        · have : p.val.1 = 1 := h1; linarith
      · intro ⟨_, hlt, _⟩
        linarith
    have hp_val : warsawTruncParam δ ⟨p, hp_trunc⟩ ∈ Icc (-2 : ℝ) (5 + Real.sin 1 - x₀) := by
      rcases hp with ⟨harc, hge⟩ | ⟨hgr, hle⟩
      · simp only [warsawTruncParam, harc, ↓reduceIte]
        exact ⟨hge, by linarith [(arcParam_bounds harc).2]⟩
      · have hEq : warsawTruncParam δ ⟨p, hp_trunc⟩ = 5 + Real.sin 1 - p.val.1 := by
          unfold warsawTruncParam
          split_ifs with ha
          · exact arcParam_agree ha hgr
          · rfl
        rw [hEq]
        exact ⟨by linarith [(SineCurves.of_mem_graph hgr).1.2, Real.neg_one_le_sin 1], by linarith⟩
    have hmem_Icc : warsawTruncParam δ ⟨p, hp_trunc⟩ ∈ Icc (ψ 0) (ψ 1) := by
      rw [hψ0, hψ1]; exact hp_val
    obtain ⟨u, -, hu⟩ :=
      intermediate_value_Icc (zero_le_one : (0 : unitInterval) ≤ 1) hψ_cont.continuousOn hmem_Icc
    have heq : γT u = ⟨p, hp_trunc⟩ := injective_warsawTruncParam hu
    have hval : (γ u).val = p := congrArg Subtype.val heq
    rw [← hval]
    exact (γ u).property
  refine ⟨?_, ?_⟩
  · obtain ⟨x₀, _, hsub⟩ := hreach 1 one_pos
    intro p hp
    apply hsub p
    refine Or.inl ⟨?_, ?_⟩
    · rcases hp with (⟨h0, hy1, hy2⟩ | hbot) | hright
      · exact Or.inl (Or.inl ⟨h0, hy1, by linarith⟩)
      · exact Or.inl (Or.inr hbot)
      · exact Or.inr hright
    · rcases hp with (⟨h0, hy1, hy2⟩ | ⟨⟨hx1, hx2⟩, hm2⟩) | ⟨h1, hy1, hy2⟩
      · have h0' : p.val.1 = 0 := h0
        simp only [arcParam, h0']; linarith
      · have hm2' : p.val.2 = -2 := hm2
        simp only [arcParam, hm2']; linarith
      · have h1' : p.val.1 = 1 := h1
        simp only [arcParam, h1']; linarith
  · intro p hgr
    obtain ⟨x₀, hx₀, hsub⟩ := hreach p.val.1 (SineCurves.of_mem_graph hgr).1.1
    exact hsub p (Or.inr ⟨hgr, hx₀.2⟩)

/-- A continuous real function whose image under `Circle.exp` is identically `1` on a preconnected
subset `S` is constant on `S`. -/
private theorem const_of_exp_eq_one {X : Type*} [TopologicalSpace X] {S : Set X}
    (hSc : _root_.IsPreconnected S) (h : X → ℝ) (hh : Continuous h)
    (hexp : ∀ p ∈ S, Circle.exp (h p) = 1) {a b : X} (ha : a ∈ S) (hb : b ∈ S) :
    h a = h b := by
  have hrange : h '' S ⊆ range fun k : ℤ ↦ (k : ℝ) * (2 * Real.pi) := by
    rintro _ ⟨p, hpS, rfl⟩
    have h1 : Complex.exp ((h p : ℂ) * Complex.I) = 1 := congrArg Subtype.val (hexp p hpS)
    rw [Complex.exp_eq_one_iff] at h1
    obtain ⟨k, hk⟩ := h1
    have hreal : h p = (k : ℝ) * (2 * Real.pi) := by
      have him := congrArg Complex.im hk
      simpa [Complex.mul_im, Complex.I_im, Complex.I_re] using him
    exact ⟨k, hreal.symm⟩
  have hconn : _root_.IsPreconnected (h '' S) := hSc.image h hh.continuousOn
  have hsub : (h '' S).Subsingleton := by
    intro u hu v hv
    by_contra huv
    rcases lt_or_gt_of_ne huv with hlt | hlt
    · have hcnt : (Icc u v).Countable :=
        (countable_range _).mono ((hconn.Icc_subset hu hv).trans hrange)
      have hle := hcnt.le_aleph0
      rw [Cardinal.mk_Icc_real hlt] at hle
      exact not_le_of_gt Cardinal.aleph0_lt_continuum hle
    · have hcnt : (Icc v u).Countable :=
        (countable_range _).mono ((hconn.Icc_subset hv hu).trans hrange)
      have hle := hcnt.le_aleph0
      rw [Cardinal.mk_Icc_real hlt] at hle
      exact not_le_of_gt Cardinal.aleph0_lt_continuum hle
  exact hsub ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩

/-- The Warsaw circle is not weakly locally contractible: no neighbourhood of `(0, 0)` is
contractible. Any path-connected neighbourhood of `(0, 0)` must contain the entire oscillating
graph and the lower closing arc from `(0, 0)` to `(1, sin 1)`, so a real lift of the degree-one
map `WarsawCircle → Circle` on that neighbourhood yields a contradiction. -/
theorem warsawCircle_not_weakLocalContractible :
    ¬LocalHomotopy.WeakLocalContractible WarsawCircle := by
  classical
  intro h
  let p₀ : WarsawCircle := ⟨(0, 0), Or.inl (Or.inr SineCurves.zero_mem_limitSegment)⟩
  obtain ⟨N, hNnhds, hNcontr⟩ := h p₀
  have _ : ContractibleSpace N := hNcontr
  have hp₀N : p₀ ∈ N := mem_of_mem_nhds hNnhds
  obtain ⟨hA₀_sub, hgraph_sub⟩ := warsawCircle_nhds_contains_graph_and_arc hNnhds
  have hsin_pos : 0 < Real.sin 1 + 2 := by linarith [Real.neg_one_le_sin 1]
  let θarc : ℝ × ℝ → ℝ := fun p ↦
    (Real.pi / 3) * ((1 - p.1) * min (p.2 + 1) 0 - 2 * p.1 - p.1 * (p.2 + 2) / (Real.sin 1 + 2))
  have hθarc_cont : Continuous θarc := by dsimp only [θarc]; fun_prop
  let Fcl : Set WarsawCircle := {p | p.val ∈ SineCurves.closedSineCurve}
  let Farc : Set WarsawCircle := {p | p.val ∈ SineCurves.warsawArc}
  have hFcl_cl : IsClosed Fcl := SineCurves.isClosed_closedSineCurve.preimage continuous_subtypeVal
  have hFarc_cl : IsClosed Farc := by
    have hwa : IsClosed SineCurves.warsawArc :=
      ((isClosed_singleton.prod isClosed_Icc).union
        (isClosed_Icc.prod isClosed_singleton)).union (isClosed_singleton.prod isClosed_Icc)
    exact hwa.preimage continuous_subtypeVal
  have hFcov : Fcl ∪ Farc = univ := eq_univ_of_forall fun p ↦ p.property
  let gCl : WarsawCircle → Circle := fun p ↦ Circle.exp (Real.pi * p.val.1)
  let gArc : WarsawCircle → Circle := fun p ↦ Circle.exp (θarc p.val)
  have hgCl_cont : Continuous gCl :=
    Circle.exp.continuous.comp (continuous_const.mul (continuous_fst.comp continuous_subtypeVal))
  have hgArc_cont : Continuous gArc :=
    Circle.exp.continuous.comp (hθarc_cont.comp continuous_subtypeVal)
  have hagree : ∀ p ∈ Fcl ∩ Farc, gCl p = gArc p := by
    rintro p ⟨hcl, harc⟩
    rcases hcl with hgr | ⟨hp1, hp2⟩
    · obtain ⟨⟨hx0, _⟩, hy⟩ := SineCurves.of_mem_graph hgr
      have hy_gt : -2 < p.val.2 := by linarith [Real.neg_one_le_sin p.val.1⁻¹]
      rcases harc with (⟨h0, _⟩ | ⟨_, hm2⟩) | ⟨h1, _⟩
      · exact (hx0.ne' h0).elim
      · have : p.val.2 = -2 := hm2; linarith
      · have hx : p.val.1 = 1 := h1
        have hy1 : p.val.2 = Real.sin 1 := by simpa [hx] using hy
        have hθ : θarc p.val = -Real.pi := by
          dsimp only [θarc]
          rw [hx, hy1, sub_self, zero_mul, zero_sub, one_mul, div_self hsin_pos.ne']
          ring
        change Circle.exp (Real.pi * p.val.1) = Circle.exp (θarc p.val)
        rw [hx, mul_one, hθ]
        apply Circle.ext
        simp [Circle.coe_exp, Complex.exp_pi_mul_I]
    · have hx : p.val.1 = 0 := hp1
      have hmin : min (p.val.2 + 1) 0 = 0 := min_eq_right (by linarith [hp2.1])
      have hθ : θarc p.val = 0 := by dsimp only [θarc]; rw [hx, hmin]; ring
      change Circle.exp (Real.pi * p.val.1) = Circle.exp (θarc p.val)
      rw [hx, mul_zero, hθ]
  let gFun : WarsawCircle → Circle := fun p ↦ if p ∈ Fcl then gCl p else gArc p
  have hg_cont : Continuous gFun := by
    rw [continuous_iff_isClosed]
    intro C hCc
    have hpre : gFun ⁻¹' C = (Fcl ∩ gCl ⁻¹' C) ∪ (Farc ∩ gArc ⁻¹' C) := by
      ext p
      simp only [mem_preimage, mem_union, mem_inter_iff, gFun]
      by_cases hC : p ∈ Fcl
      · simp only [hC, ↓reduceIte, true_and]
        exact ⟨Or.inl, fun h ↦ h.elim id fun ⟨hA, h⟩ ↦ by rwa [hagree p ⟨hC, hA⟩]⟩
      · have hA : p ∈ Farc := (show p ∈ Fcl ∪ Farc by rw [hFcov]; trivial).resolve_left hC
        simp only [hC, ↓reduceIte, false_and, false_or, hA, true_and]
    rw [hpre]
    exact (hFcl_cl.inter (hCc.preimage hgCl_cont)).union (hFarc_cl.inter (hCc.preimage hgArc_cont))
  let gN : C(N, Circle) := ⟨fun p ↦ gFun p.val, hg_cont.comp continuous_subtypeVal⟩
  obtain ⟨G, hGlift⟩ := exists_lift_circle_of_contractible gN
  let p₁ : WarsawCircle :=
    ⟨(1, Real.sin 1),
      Or.inl (Or.inl (by simpa using SineCurves.mk_mem_graph ⟨zero_lt_one, le_rfl⟩))⟩
  have hp₁N : p₁ ∈ N := hgraph_sub p₁ (by simpa using SineCurves.mk_mem_graph ⟨zero_lt_one, le_rfl⟩)
  let p₀N : N := ⟨p₀, hp₀N⟩
  let p₁N : N := ⟨p₁, hp₁N⟩
  let S₁ : Set N := {p | p.val.val ∈ SineCurves.sineCurve}
  have hS₁_conn : _root_.IsPreconnected S₁ := by
    let emb : N → ℝ × ℝ := fun p ↦ p.val.val
    have hemb : Topology.IsInducing emb :=
      Topology.IsInducing.subtypeVal.comp Topology.IsInducing.subtypeVal
    rw [← hemb.isPreconnected_image (s := S₁)]
    have himg : emb '' S₁ = SineCurves.sineCurve := by
      ext x
      simp only [S₁, emb, mem_image]
      constructor
      · rintro ⟨p, hp, rfl⟩; exact hp
      · intro hx
        rcases hx with rfl | hgr
        · exact ⟨p₀N, mem_insert _ _, rfl⟩
        · exact ⟨⟨⟨x, Or.inl (Or.inl hgr)⟩, hgraph_sub ⟨x, Or.inl (Or.inl hgr)⟩ hgr⟩,
            Or.inr hgr, rfl⟩
    rw [himg]
    exact TopologistsSineCurve.isConnected_sineCurve.isPreconnected
  let S₂ : Set N := {p | p.val.val ∈ warsawLowerSubarc}
  have hS₂_conn : _root_.IsPreconnected S₂ := by
    let emb : N → ℝ × ℝ := fun p ↦ p.val.val
    have hemb : Topology.IsInducing emb :=
      Topology.IsInducing.subtypeVal.comp Topology.IsInducing.subtypeVal
    rw [← hemb.isPreconnected_image (s := S₂)]
    have himg : emb '' S₂ = warsawLowerSubarc := by
      ext x
      simp only [S₂, emb, mem_image]
      constructor
      · rintro ⟨p, hp, rfl⟩; exact hp
      · intro hx
        have hxA : x ∈ SineCurves.warsawArc := by
          rcases hx with (⟨h0, hy1, hy2⟩ | hbot) | hright
          · exact Or.inl (Or.inl ⟨h0, hy1, by linarith⟩)
          · exact Or.inl (Or.inr hbot)
          · exact Or.inr hright
        exact ⟨⟨⟨x, Or.inr hxA⟩, hA₀_sub ⟨x, Or.inr hxA⟩ hx⟩, hx, rfl⟩
    rw [himg]
    have h1 : _root_.IsPreconnected (({0} : Set ℝ) ×ˢ Icc (-2 : ℝ) 0) :=
      isPreconnected_singleton.prod isPreconnected_Icc
    have h2 : _root_.IsPreconnected (Icc (0 : ℝ) 1 ×ˢ ({-2} : Set ℝ)) :=
      isPreconnected_Icc.prod isPreconnected_singleton
    have h3 : _root_.IsPreconnected (({1} : Set ℝ) ×ˢ Icc (-2 : ℝ) (Real.sin 1)) :=
      isPreconnected_singleton.prod isPreconnected_Icc
    have h12 : _root_.IsPreconnected (({0} : Set ℝ) ×ˢ Icc (-2 : ℝ) 0 ∪
        Icc (0 : ℝ) 1 ×ˢ ({-2} : Set ℝ)) :=
      h1.union ((0 : ℝ), (-2 : ℝ)) ⟨rfl, le_rfl, by norm_num⟩ ⟨⟨le_rfl, zero_le_one⟩, rfl⟩ h2
    exact h12.union ((1 : ℝ), (-2 : ℝ))
      (Or.inr ⟨⟨zero_le_one, le_rfl⟩, rfl⟩) ⟨rfl, le_rfl, by linarith [Real.neg_one_le_sin 1]⟩ h3
  have hp₀S₁ : p₀N ∈ S₁ := mem_insert _ _
  have hp₁S₁ : p₁N ∈ S₁ := Or.inr (by simpa using SineCurves.mk_mem_graph ⟨zero_lt_one, le_rfl⟩)
  have hp₀S₂ : p₀N ∈ S₂ := Or.inl (Or.inl ⟨rfl, by norm_num, le_rfl⟩)
  have hp₁S₂ : p₁N ∈ S₂ := Or.inr ⟨rfl, by linarith [Real.neg_one_le_sin 1], le_rfl⟩
  have heq_cl := const_of_exp_eq_one hS₁_conn (fun p ↦ G p - Real.pi * p.val.val.1)
    (G.continuous.sub (continuous_const.mul
      (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))))
    (fun p hp ↦ by
      rw [Circle.exp_sub, hGlift p]
      have hF : p.val ∈ Fcl := by
        rcases hp with h0 | hgr
        · exact Or.inr (h0 ▸ SineCurves.zero_mem_limitSegment)
        · exact Or.inl hgr
      change gFun p.val / gCl p.val = 1
      simp only [gFun, hF, ↓reduceIte, div_self']) hp₀S₁ hp₁S₁
  have heq_arc := const_of_exp_eq_one hS₂_conn (fun p ↦ G p - θarc p.val.val)
    (G.continuous.sub (hθarc_cont.comp (continuous_subtypeVal.comp continuous_subtypeVal)))
    (fun p hp ↦ by
      rw [Circle.exp_sub, hGlift p]
      have hA : p.val ∈ Farc := by
        rcases hp with (⟨h0, hy1, hy2⟩ | hbot) | hright
        · exact Or.inl (Or.inl ⟨h0, hy1, by linarith⟩)
        · exact Or.inl (Or.inr hbot)
        · exact Or.inr hright
      change gFun p.val / gArc p.val = 1
      by_cases hC : p.val ∈ Fcl
      · simp only [gFun, hC, ↓reduceIte, hagree p.val ⟨hC, hA⟩, div_self']
      · simp only [gFun, hC, ↓reduceIte, div_self']) hp₀S₂ hp₁S₂
  have hθ0 : θarc p₀.val = 0 := by
    change (Real.pi / 3) * ((1 - 0) * min (0 + 1) 0 - 2 * 0 - 0 * (0 + 2) / (Real.sin 1 + 2)) = 0
    simp
  have hθ1 : θarc p₁.val = -Real.pi := by
    change (Real.pi / 3) * ((1 - 1) * min (Real.sin 1 + 1) 0 - 2 * 1 -
      1 * (Real.sin 1 + 2) / (Real.sin 1 + 2)) = -Real.pi
    rw [sub_self, zero_mul, zero_sub, one_mul, div_self hsin_pos.ne']
    ring
  change G p₀N - Real.pi * 0 = G p₁N - Real.pi * 1 at heq_cl
  change G p₀N - θarc p₀.val = G p₁N - θarc p₁.val at heq_arc
  rw [hθ0, hθ1] at heq_arc
  linarith [Real.pi_pos]

end TopologyByExample.SatW1Warsaw

end

end _Consolidated_017
