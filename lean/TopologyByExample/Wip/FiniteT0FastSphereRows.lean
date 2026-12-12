/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastSphereValues
public import TopologyByExample.Wip.FiniteT0FastCircleValues
public import TopologyByExample.Wip.FiniteT0FastTwins
public import TopologyByExample.Wip.FiniteT0FastRigidSemi
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertProduct
public import TopologyByExample.Slices.FiniteT0.UpperBoundHomotopy
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Free involutions from a product with a circle or a two-sphere

Exchanging the two points at each height induces a fixed-point-free
involution of the product. Each factor supplies two minimal points below
a common upper bound, and the second factor supplies two more choices
for the second coordinate. Label the orbits to obtain an abelian
automorphism group, or add twins to obtain a nonabelian one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.SphereProduct

open Pi1Cert.Examples FiniteT0 Set

private structure Frame (A : Type) [PartialOrder A] where
  a : A
  b : A
  c : A
  d : A
  ma : IsMin a
  mb : IsMin b
  mc : IsMax c
  md : IsMax d
  ac : a ≤ c
  ad : a ≤ d
  bc : b ≤ c
  ab : a ≠ b
  cd : c ≠ d
  swap : A → A
  twice : ∀ x, swap (swap x) = x
  free : ∀ x, swap x ≠ x
  order : ∀ x y, swap x ≤ swap y ↔ x ≤ y

private def sphereFrame : Frame sphereCode.Space := by
  let flip (x : sphereCode.Space) : sphereCode.Space :=
    ⟨x.val ^^^ 1, (show ∀ i : sphereCode.Space, i.val ^^^ 1 < sphereCode.n by decide +kernel) x⟩
  refine ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨4, by decide⟩, ⟨5, by decide⟩,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, flip, ?_, ?_, ?_⟩ <;>
    first | decide +kernel | unfold IsMin | unfold IsMax
  all_goals decide +kernel

private def circleFrame : Frame circle4Code.Space := by
  let flip (x : circle4Code.Space) : circle4Code.Space :=
    ⟨x.val ^^^ 1, (show ∀ i : circle4Code.Space, i.val ^^^ 1 < circle4Code.n by decide +kernel) x⟩
  refine ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨2, by decide⟩, ⟨3, by decide⟩,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, flip, ?_, ?_, ?_⟩ <;>
    first | decide +kernel | unfold IsMin | unfold IsMax
  all_goals decide +kernel

variable {Y : Type} [PartialOrder Y] [TopologicalSpace Y] [Topology.IsUpperSet Y] [Finite Y]
variable {A : Type} [PartialOrder A] [TopologicalSpace A] [Topology.IsUpperSet A] [Finite A]

private theorem constraints (F : Frame A) (hn : ¬ NormalSpace Y) :
    ¬ NormalSpace (A × Y) ∧ ¬ ExtremallyDisconnected (A × Y) ∧
      ¬ DimAtMostOneSpace (A × Y) := by
  rw [normalSpace_iff_unique_minimum_below] at hn
  push Not at hn
  obtain ⟨y, u, v, mu, mv, uy, vy, uv⟩ := hn
  obtain ⟨a, b, c, d, ma, mb, mc, md, ac, ad, bc, ab, cd, -⟩ := F
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · exact ab (congrArg Prod.fst (normalSpace_iff_unique_minimum_below.mp h (c, y) _ _
      (ma.prodMk mu) (mb.prodMk mu) ⟨ac, uy⟩ ⟨bc, uy⟩))
  · obtain ⟨m, _, hm⟩ := Finite.exists_le_maximal (p := fun _ : Y ↦ True) (a := y) trivial
    have mm : IsMax m := fun _ h ↦ hm.2 trivial h
    exact cd (congrArg Prod.fst (extremallyDisconnected_iff_unique_maximum_above.mp h (a, m)
      _ _ (mc.prodMk mm) (md.prodMk mm) ⟨ac, le_rfl⟩ ⟨ad, le_rfl⟩))
  · apply (FinitePoset.dimAtMostOneSpace_iff.mp h (c, y)).not_gt
    exact (two_lt_ncard_iff (Set.toFinite _)).mpr ⟨(a, u), (b, u), (a, v),
      ⟨ma.prodMk mu, ac, uy⟩, ⟨mb.prodMk mu, bc, uy⟩, ⟨ma.prodMk mv, ac, vy⟩,
      fun h ↦ ab (congrArg Prod.fst h), fun h ↦ uv (congrArg Prod.snd h),
      fun h ↦ uv (congrArg Prod.snd h)⟩

/-- The free involution determines the fixed point and rigidity coordinates. -/
@[expose] def symmetryRow (conn hs : Bool) (v : HomotopyValues) (eu ab semi : Bool) :
    Slices.Row 32 :=
  ![false, false, false, false, false, false, false, ab, false, false, semi, false,
    false, conn, false, false, false, false, false, false, false, hs,
    v.simplyConnected, v.aspherical, v.abelianFundamentalGroup, v.finiteFundamentalGroup,
    v.torsionFreeFundamentalGroup, v.acyclic, v.rationallyAcyclic, v.torsionFreeHomology,
    v.trivialFirstHomology, eu]

theorem symmetry_mem {P : Type} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
    [Finite P] [Nonempty P] (n8 : ¬ NormalSpace P) (n11 : ¬ ExtremallyDisconnected P)
    (n12 : ¬ DimAtMostOneSpace P) {v : HomotopyValues} (hh : v.Agrees P)
    {eu : Bool} (he : EulerCharacteristicZeroSpace P ↔ eu = true)
    {conn hs : Bool} (hc : PreconnectedSpace P ↔ conn = true)
    (hx : AdmitsHSpaceStructure P ↔ hs = true)
    (turn : Equiv.Perm P) (turn_order : PreservesOrder turn)
    (turn_free : ∀ x, turn x ≠ x) (turn_twice : ∀ x, turn (turn x) = x) (abelian : Bool) :
    symmetryRow conn hs v eu abelian true ∈ realisedRows := by
  classical
  have := t0Space_of_isUpperSet (α := P)
  have nh : ¬ HomeomorphismFixedPointProperty P := by
    intro hp
    obtain ⟨x, hx⟩ := homeomorphismFixedPointProperty_iff.mp hp turn turn_order
    exact turn_free x hx
  have nf : ¬ FixedPointProperty P := by
    intro hp
    obtain ⟨x, hx⟩ := fixedPointProperty_iff.mp hp turn (fun a b ↦ (turn_order a b).mpr)
    exact turn_free x hx
  have nr : ¬ RigidSpace P := fun hp ↦ turn_free (Classical.arbitrary P)
    (rigidSpace_iff.mp hp turn turn_order _)
  let ab := decide (AbelianHomeomorphismGroup P)
  let semi := decide (SemiregularSpace P)
  have hp : ∀ i, (coordinate i).holds P ↔ symmetryRow conn hs v eu ab semi i = true := by
    intro i
    obtain ⟨n0, n1, n2, n3, n4, n5, n9, n14, n15, n16, n17, n18⟩ := FastCap.negative n8 n11
    fin_cases i
    exacts [iff_of_false n0 Bool.false_ne_true, iff_of_false n1 Bool.false_ne_true,
      iff_of_false n2 Bool.false_ne_true,
      iff_of_false n3 Bool.false_ne_true, iff_of_false n4 Bool.false_ne_true,
      iff_of_false n5 Bool.false_ne_true, iff_of_false nr Bool.false_ne_true,
      decide_eq_true_iff.symm, iff_of_false n8 Bool.false_ne_true,
      iff_of_false n9 Bool.false_ne_true,
      decide_eq_true_iff.symm, iff_of_false n11 Bool.false_ne_true,
      iff_of_false n12 Bool.false_ne_true,
      hc, iff_of_false n14 Bool.false_ne_true,
      iff_of_false n15 Bool.false_ne_true, iff_of_false n16 Bool.false_ne_true,
      iff_of_false n17 Bool.false_ne_true, iff_of_false n18 Bool.false_ne_true,
      iff_of_false nf Bool.false_ne_true, iff_of_false nh Bool.false_ne_true,
      hx, hh.simplyConnected, hh.aspherical,
      hh.abelianFundamentalGroup, hh.finiteFundamentalGroup, hh.torsionFreeFundamentalGroup,
      hh.acyclic, hh.rationallyAcyclic, hh.torsionFreeHomology, hh.trivialFirstHomology, he]
  have eq : FastCap.decoratedRow (symmetryRow conn hs v eu ab semi) false abelian true false =
      symmetryRow conn hs v eu abelian true := by
    funext i
    fin_cases i <;> rfl
  rw [← eq]
  cases abelian with
  | false =>
    have hr : symmetryRow conn hs v eu ab semi ∈ realisedRows :=
      ⟨P, inferInstance, inferInstance, inferInstance, hp⟩
    exact Twins.twin_mem (r := symmetryRow conn hs v eu ab semi) hr rfl rfl
  | true =>
    exact Rigidify.marked_semi_mem (r := symmetryRow conn hs v eu ab semi) (b := false)
      hp rfl rfl rfl turn turn_order turn_twice
      (fun x ↦ iff_of_false (turn_free x) Bool.false_ne_true)

/-- The connected case automatically excludes an H-space structure. -/
@[expose] def profile := symmetryRow true false

theorem free_mem {P : Type} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
    [Finite P] [PathConnectedSpace P] (n8 : ¬ NormalSpace P) (n11 : ¬ ExtremallyDisconnected P)
    (n12 : ¬ DimAtMostOneSpace P) {v : HomotopyValues} (hh : v.Agrees P)
    {eu : Bool} (he : EulerCharacteristicZeroSpace P ↔ eu = true)
    (turn : Equiv.Perm P) (turn_order : PreservesOrder turn)
    (turn_free : ∀ x, turn x ≠ x) (turn_twice : ∀ x, turn (turn x) = x) (abelian : Bool) :
    profile v eu abelian true ∈ realisedRows := by
  have := t0Space_of_isUpperSet (α := P)
  have nx : ¬ AdmitsHSpaceStructure P := by
    intro hp
    have := FiniteT0.contractibleSpace_of_admitsHSpaceStructure hp
    obtain ⟨x, hx⟩ := fixedPointProperty_iff.mp UpperBound.fixedPointProperty_of_contractibleSpace
      turn (fun a b ↦ (turn_order a b).mpr)
    exact turn_free x hx
  exact symmetry_mem n8 n11 n12 hh he (iff_of_true inferInstance rfl)
    (iff_of_false nx Bool.false_ne_true) turn turn_order turn_free turn_twice abelian

private theorem combine [PathConnectedSpace A] [PathConnectedSpace Y]
    (F : Frame A) (nn : ¬ NormalSpace Y) {v : HomotopyValues} (hh : v.Agrees (A × Y))
    {eu : Bool} (he : EulerCharacteristicZeroSpace (A × Y) ↔ eu = true) (abelian : Bool) :
    profile v eu abelian true ∈ realisedRows := by
  classical
  let P := A × Y
  let turn : Equiv.Perm P := Equiv.prodCongr
    (⟨F.swap, F.swap, F.twice, F.twice⟩ : Equiv.Perm A) (Equiv.refl Y)
  have turn_order : PreservesOrder turn := fun x y ↦ and_congr (F.order x.1 y.1) Iff.rfl
  have turn_free (x : P) : turn x ≠ x := fun h ↦ F.free x.1 (congrArg Prod.fst h)
  have turn_twice (x : P) : turn (turn x) = x := Prod.ext (F.twice _) rfl
  obtain ⟨n8, n11, n12⟩ := constraints F nn
  exact free_mem n8 n11 n12 hh he turn turn_order turn_free turn_twice abelian

/-- The sphere retains the Euler bit. The circle makes the Euler characteristic zero. -/
@[expose] def word (circle abelian : Bool) (w : ℕ) :=
  (if abelian then 9344 else 9216) |||
    (if circle then 2147483648 ||| (629145600 &&& w) else 3879731200 &&& w)

private theorem transfer {t u : Slices.Row 32} (ht : t ∈ realisedRows) (h : t = u) :
    u ∈ realisedRows := h ▸ ht

private theorem product_mem (circle abelian : Bool) {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 13 = true ∧ (circle = true ∨ w.testBit 23 = false) ∧
      word circle abelian w = v) :
    wordRow32 v ∈ realisedRows := by
  obtain ⟨Y, _, _, _, h⟩ := hw
  let : PartialOrder Y := specializationOrder Y
  let : Topology.IsUpperSet Y := FiniteT0.isUpperSet_specializationOrder Y
  let r := wordRow32 w
  have nn : ¬ NormalSpace Y := fun hp ↦ Bool.false_ne_true (hc.1.symm.trans ((h 8).mp hp))
  have : Nonempty Y := by
    by_contra! hem
    exact nn inferInstance
  have : PreconnectedSpace Y := (h 13).mpr hc.2.1
  have : PathPreconnectedSpace Y := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr this
  have : PathConnectedSpace Y := PathPreconnectedSpace.pathConnectedSpace
  have hv : (⟨r 22, r 23, r 24, r 25, r 26, r 27, r 28, r 29, r 30⟩ :
      HomotopyValues).Agrees Y := ⟨h 22, h 23, h 24, h 25, h 26, h 27, h 28, h 29, h 30⟩
  rw [← hc.2.2.2]
  cases circle with
  | true =>
    have := circle4_pathConnectedSpace
    have he : EulerCharacteristicZeroSpace (circle4Code.Space × Y) ↔ true = true :=
      iff_of_true ((eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero _).mpr
        CircleProduct.euler) rfl
    have hr := combine circleFrame nn (CircleProduct.values hv) he abelian
    apply transfer hr
    funext i
    unfold word wordRow32
    simp only [ite_true, Nat.testBit_or, Nat.testBit_and]
    cases abelian <;> fin_cases i <;> rfl
  | false =>
    have := sphere_pathConnectedSpace
    have ha : r 23 = false := hc.2.2.1.resolve_left Bool.false_ne_true
    have he : EulerCharacteristicZeroSpace (sphereCode.Space × Y) ↔ r 31 = true := by
      apply Iff.trans _ (show EulerCharacteristicZeroSpace Y ↔ _ from h 31)
      rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero,
        eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, euler]
      omega
    have hr := combine sphereFrame nn (values hv ha) he abelian
    apply transfer hr
    funext i
    unfold word wordRow32
    simp only [Bool.false_eq_true, ite_false, Nat.testBit_or, Nat.testBit_and]
    cases abelian <;> fin_cases i <;> first | rfl | exact ha

theorem twice (abelian : Bool) {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 13 = true ∧ w.testBit 23 = false ∧
      word false abelian w = v) : wordRow32 v ∈ realisedRows :=
  product_mem false abelian hw ⟨hc.1, hc.2.1, Or.inr hc.2.2.1, hc.2.2.2⟩

theorem circle (abelian : Bool) {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 13 = true ∧ word true abelian w = v) :
    wordRow32 v ∈ realisedRows :=
  product_mem true abelian hw ⟨hc.1, hc.2.1, Or.inl rfl, hc.2.2⟩

assert_standard_axioms twice
assert_standard_axioms circle

end TopologyByExample.FinitePoset.SphereProduct
