/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastSphereValues
public import TopologyByExample.Wip.FiniteT0FastTwins
public import TopologyByExample.Wip.FiniteT0FastRigidSemi
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertProduct
public import TopologyByExample.Slices.FiniteT0.UpperBoundHomotopy
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Free involutions from a product with the six-point sphere

Exchanging the two points at each height induces a fixed-point-free
involution of the product. The sphere supplies two minimal points below
a common upper bound, and the second factor supplies two more choices
for the second coordinate. Label the orbits to obtain an abelian
automorphism group, or add twins to obtain a nonabelian one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.SphereProduct

open Pi1Cert.Examples FiniteT0 Set

private def swap (x : sphereCode.Space) : sphereCode.Space :=
  ⟨x.val ^^^ 1, (show ∀ i : sphereCode.Space, i.val ^^^ 1 < sphereCode.n by decide +kernel) x⟩

private theorem swap_twice : ∀ x, swap (swap x) = x := by decide +kernel
private theorem swap_free : ∀ x, swap x ≠ x := by decide +kernel
private theorem swap_le : ∀ x y, swap x ≤ swap y ↔ x ≤ y := by decide +kernel

variable {Y : Type} [PartialOrder Y] [TopologicalSpace Y] [Topology.IsUpperSet Y] [Finite Y]

/-- The free involution acts on the sphere coordinate alone. -/
def turn (Y : Type) : Equiv.Perm (sphereCode.Space × Y) :=
  Equiv.prodCongr (⟨swap, swap, swap_twice, swap_twice⟩ : Equiv.Perm sphereCode.Space)
    (Equiv.refl Y)

omit [TopologicalSpace Y] [Topology.IsUpperSet Y] [Finite Y] in
theorem turn_order : PreservesOrder (turn Y) := fun a b ↦
  and_congr (swap_le a.1 b.1) Iff.rfl

omit [PartialOrder Y] [TopologicalSpace Y] [Topology.IsUpperSet Y] [Finite Y] in
theorem turn_free (x : sphereCode.Space × Y) : turn Y x ≠ x :=
  fun h ↦ swap_free x.1 (congrArg Prod.fst h)

omit [PartialOrder Y] [TopologicalSpace Y] [Topology.IsUpperSet Y] [Finite Y] in
theorem turn_twice (x : sphereCode.Space × Y) : turn Y (turn Y x) = x :=
  Prod.ext (swap_twice _) rfl

private theorem constraints (hn : ¬ NormalSpace Y) :
    ¬ NormalSpace (sphereCode.Space × Y) ∧ ¬ ExtremallyDisconnected (sphereCode.Space × Y) ∧
      ¬ DimAtMostOneSpace (sphereCode.Space × Y) := by
  rw [normalSpace_iff_unique_minimum_below] at hn
  push Not at hn
  obtain ⟨y, u, v, mu, mv, uy, vy, uv⟩ := hn
  let a : sphereCode.Space := ⟨0, by decide⟩
  let b : sphereCode.Space := ⟨1, by decide⟩
  let c : sphereCode.Space := ⟨4, by decide⟩
  let d : sphereCode.Space := ⟨5, by decide⟩
  have ma : IsMin a := by unfold IsMin; decide +kernel
  have mb : IsMin b := by unfold IsMin; decide +kernel
  have mc : IsMax c := by unfold IsMax; decide +kernel
  have md : IsMax d := by unfold IsMax; decide +kernel
  have ac : a ≤ c := by decide +kernel
  have ad : a ≤ d := by decide +kernel
  have bc : b ≤ c := by decide +kernel
  have ab : a ≠ b := by decide +kernel
  have cd : c ≠ d := by decide +kernel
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

/-- All coordinates except commutativity and semiregularity are already determined. -/
@[expose] def row (r : Slices.Row 32) (ab semi : Bool) : Slices.Row 32 :=
  ![false, false, false, false, false, false, false, ab, false, false, semi, false,
    false, true, false, false, false, false, false, false, false, false,
    r 22, false, r 24, r 25, r 26, false, false, r 29, r 30, r 31]

theorem product_row {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds Y ↔ r i = true)
    (hn : r 8 = false) (hc : r 13 = true) (ha : r 23 = false) :
    ∃ ab semi, ∀ i, (coordinate i).holds (sphereCode.Space × Y) ↔ row r ab semi i = true := by
  classical
  have := t0Space_of_isUpperSet (α := Y)
  have nn : ¬ NormalSpace Y := fun hp ↦ Bool.false_ne_true (hn.symm.trans ((h 8).mp hp))
  have : Nonempty Y := by
    by_contra! hem
    exact nn inferInstance
  have : PreconnectedSpace Y := (h 13).mpr hc
  have : PathPreconnectedSpace Y := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr this
  have : PathConnectedSpace Y := PathPreconnectedSpace.pathConnectedSpace
  have := sphere_pathConnectedSpace
  let P := sphereCode.Space × Y
  have nh : ¬ HomeomorphismFixedPointProperty P := by
    intro hp
    obtain ⟨x, hx⟩ := homeomorphismFixedPointProperty_iff.mp hp (turn Y) turn_order
    exact turn_free x hx
  have nf : ¬ FixedPointProperty P := by
    intro hp
    obtain ⟨x, hx⟩ := fixedPointProperty_iff.mp hp (turn Y) (fun a b ↦ (turn_order a b).mpr)
    exact turn_free x hx
  have nr : ¬ RigidSpace P := fun hp ↦ turn_free (Classical.arbitrary P)
    (rigidSpace_iff.mp hp (turn Y) turn_order _)
  have nx : ¬ AdmitsHSpaceStructure P := by
    intro hp
    have := FiniteT0.contractibleSpace_of_admitsHSpaceStructure hp
    exact nf UpperBound.fixedPointProperty_of_contractibleSpace
  obtain ⟨n8, n11, n12⟩ := constraints nn
  have hv : (⟨r 22, r 23, r 24, r 25, r 26, r 27, r 28, r 29, r 30⟩ :
      HomotopyValues).Agrees Y := ⟨h 22, h 23, h 24, h 25, h 26, h 27, h 28, h 29, h 30⟩
  have hh := values hv ha
  have he : EulerCharacteristicZeroSpace P ↔ r 31 = true := by
    apply Iff.trans _ (show EulerCharacteristicZeroSpace Y ↔ _ from h 31)
    unfold P
    rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero,
      eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, euler]
    omega
  refine ⟨decide (AbelianHomeomorphismGroup P), decide (SemiregularSpace P), fun i ↦ ?_⟩
  obtain ⟨n0, n1, n2, n3, n4, n5, n9, n14, n15, n16, n17, n18⟩ := FastCap.negative n8 n11
  fin_cases i
  exacts [iff_of_false n0 Bool.false_ne_true, iff_of_false n1 Bool.false_ne_true,
    iff_of_false n2 Bool.false_ne_true,
    iff_of_false n3 Bool.false_ne_true, iff_of_false n4 Bool.false_ne_true,
    iff_of_false n5 Bool.false_ne_true, iff_of_false nr Bool.false_ne_true,
    decide_eq_true_iff.symm, iff_of_false n8 Bool.false_ne_true, iff_of_false n9 Bool.false_ne_true,
    decide_eq_true_iff.symm, iff_of_false n11 Bool.false_ne_true,
    iff_of_false n12 Bool.false_ne_true,
    iff_of_true (inferInstanceAs (PreconnectedSpace P)) rfl, iff_of_false n14 Bool.false_ne_true,
    iff_of_false n15 Bool.false_ne_true, iff_of_false n16 Bool.false_ne_true,
    iff_of_false n17 Bool.false_ne_true, iff_of_false n18 Bool.false_ne_true,
    iff_of_false nf Bool.false_ne_true, iff_of_false nh Bool.false_ne_true,
    iff_of_false nx Bool.false_ne_true, hh.simplyConnected, hh.aspherical.trans (by simp [ha]; rfl),
    hh.abelianFundamentalGroup, hh.finiteFundamentalGroup, hh.torsionFreeFundamentalGroup,
    hh.acyclic, hh.rationallyAcyclic, hh.torsionFreeHomology, hh.trivialFirstHomology, he]

/-- Coordinates inherited from the second factor, together with connectedness and
semiregularity. -/
@[expose] def word (abelian : Bool) (w : ℕ) :=
  (if abelian then 9344 else 9216) ||| (3879731200 &&& w)

theorem twice (abelian : Bool) {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 13 = true ∧ w.testBit 23 = false ∧
      word abelian w = v) :
    wordRow32 v ∈ realisedRows := by
  obtain ⟨Y, _, _, _, h⟩ := hw
  let : PartialOrder Y := specializationOrder Y
  let : Topology.IsUpperSet Y := FiniteT0.isUpperSet_specializationOrder Y
  obtain ⟨ab, semi, hp⟩ := product_row h hc.1 hc.2.1 hc.2.2.1
  have eq : FastCap.decoratedRow (row (wordRow32 w) ab semi) false abelian true false =
      wordRow32 (word abelian w) := by
    funext i
    unfold word wordRow32
    rw [Nat.testBit_or, Nat.testBit_and]
    cases abelian <;> fin_cases i <;> rfl
  rw [← hc.2.2.2, ← eq]
  cases abelian with
  | false =>
    have hr : row (wordRow32 w) ab semi ∈ realisedRows :=
      ⟨sphereCode.Space × Y, inferInstance, inferInstance, inferInstance, hp⟩
    exact Twins.twin_mem (r := row (wordRow32 w) ab semi) hr rfl rfl
  | true =>
    exact Rigidify.marked_semi_mem (r := row (wordRow32 w) ab semi) (b := false)
      hp rfl rfl rfl (turn Y) turn_order
      turn_twice (fun x ↦ iff_of_false (turn_free x) Bool.false_ne_true)

assert_standard_axioms twice

end TopologyByExample.FinitePoset.SphereProduct
