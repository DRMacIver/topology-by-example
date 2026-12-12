/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastFixedWedge
public import TopologyByExample.Wip.FiniteT0FastFence
public import TopologyByExample.Wip.FiniteT0FastSphereRows
public import TopologyByExample.Slices.FiniteT0.UpperBoundHomotopy
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed-point witnesses by marking a wedge

After forming the wedge, mark its points to break every symmetry.
This avoids any enumeration of self-maps or automorphisms of the wedge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.FixedWedge

open FiniteT0 UpperBound PerfectWedge CWComplexes

/-- The connected profile with the indicated symmetry coordinates. -/
@[expose] def markedProfile (v : HomotopyValues) (eu rig ab semi fp hf : Bool) :
    Slices.Row 32 :=
  ![false, false, false, false, false, false, rig, ab, false, false, semi, false,
    false, true, false, false, false, false, false, fp, hf, false,
    v.simplyConnected, v.aspherical, v.abelianFundamentalGroup, v.finiteFundamentalGroup,
    v.torsionFreeFundamentalGroup, v.acyclic, v.rationallyAcyclic, v.torsionFreeHomology,
    v.trivialFirstHomology, eu]

/-- Mark all points with distinct labels and make the result semiregular. -/
@[expose] def breakSymmetry (p : Model) : Model := Rigidify.semi p (Equiv.refl _)

open scoped Classical in
theorem raw_agrees (p : Model) [PathConnectedSpace p.carrier]
    (hd : ¬ DimAtMostOneSpace p.carrier)
    {fp : Bool} (hf : FixedPointProperty p.carrier ↔ fp = true)
    {v : HomotopyValues} (hh : v.Agrees p.carrier)
    (ns : v.simplyConnected = false) {eu : Bool}
    (he : EulerCharacteristicZeroSpace p.carrier ↔ eu = true)
    : ∀ i, (coordinate i).holds p.carrier ↔
      markedProfile v eu (decide (RigidSpace p.carrier))
        (decide (AbelianHomeomorphismGroup p.carrier))
        (decide (SemiregularSpace p.carrier)) fp
        (decide (HomeomorphismFixedPointProperty p.carrier)) i = true := by
  let P := p.carrier
  classical
  have := t0Space_of_isUpperSet (α := P)
  have nh : ¬ AdmitsHSpaceStructure P := by
    intro h
    have := contractibleSpace_of_admitsHSpaceStructure' h
    exact Bool.false_ne_true (ns.symm.trans (hh.simplyConnected.mp inferInstance))
  have n8 : ¬ NormalSpace P := fun _ ↦ nh admitsHSpaceStructure_of_normalSpace
  have n11 : ¬ ExtremallyDisconnected P := fun _ ↦
    nh admitsHSpaceStructure_of_extremallyDisconnected
  let rig := decide (RigidSpace P)
  let ab := decide (AbelianHomeomorphismGroup P)
  let semi := decide (SemiregularSpace P)
  let homeo := decide (HomeomorphismFixedPointProperty P)
  have hp : ∀ i, (coordinate i).holds P ↔ markedProfile v eu rig ab semi fp homeo i = true := by
    intro i
    obtain ⟨n0, n1, n2, n3, n4, n5, n9, n14, n15, n16, n17, n18⟩ := FastCap.negative n8 n11
    fin_cases i
    exacts [iff_of_false n0 Bool.false_ne_true, iff_of_false n1 Bool.false_ne_true,
      iff_of_false n2 Bool.false_ne_true, iff_of_false n3 Bool.false_ne_true,
      iff_of_false n4 Bool.false_ne_true, iff_of_false n5 Bool.false_ne_true,
      decide_eq_true_iff.symm, decide_eq_true_iff.symm, iff_of_false n8 Bool.false_ne_true,
      iff_of_false n9 Bool.false_ne_true, decide_eq_true_iff.symm,
      iff_of_false n11 Bool.false_ne_true,
      iff_of_false hd Bool.false_ne_true, iff_of_true (inferInstanceAs (PreconnectedSpace P)) rfl,
      iff_of_false n14 Bool.false_ne_true, iff_of_false n15 Bool.false_ne_true,
      iff_of_false n16 Bool.false_ne_true, iff_of_false n17 Bool.false_ne_true,
      iff_of_false n18 Bool.false_ne_true, hf,
      decide_eq_true_iff.symm, iff_of_false nh Bool.false_ne_true,
      hh.simplyConnected, hh.aspherical, hh.abelianFundamentalGroup, hh.finiteFundamentalGroup,
      hh.torsionFreeFundamentalGroup, hh.acyclic, hh.rationallyAcyclic, hh.torsionFreeHomology,
      hh.trivialFirstHomology, he]
  exact hp

/-- Place a path under the order before making it semiregular. -/
@[expose] def fenced (p : Model) {n : ℕ} (w : Fence.Walk p.carrier n) : Model :=
  let q := Fence.model p w
  q.decorate {x | ¬ IsMax x} (fun x ↦ @instDecidableNot _ (q.maxDec x))

theorem fenced_agrees (p : Model) [PathConnectedSpace p.carrier]
    (hd : ¬ DimAtMostOneSpace p.carrier)
    {fp : Bool} (hf : FixedPointProperty p.carrier ↔ fp = true)
    {v : HomotopyValues} (hh : v.Agrees p.carrier)
    (ns : v.simplyConnected = false) {eu : Bool}
    (he : EulerCharacteristicZeroSpace p.carrier ↔ eu = true)
    {n : ℕ} (w : Fence.Walk p.carrier n) :
    ∀ i, (coordinate i).holds (fenced p w).carrier ↔
      markedProfile v eu true true true fp true i = true := by
  have h := raw_agrees p hd hf hh ns he
  have r := Fence.agrees w h rfl rfl rfl rfl
  intro i
  refine (r i).trans ?_
  fin_cases i <;> rfl

theorem prepared_agrees (p : Model) [PathConnectedSpace p.carrier]
    (hd : ¬ DimAtMostOneSpace p.carrier)
    {fp : Bool} (hf : FixedPointProperty p.carrier ↔ fp = true)
    {v : HomotopyValues} (hh : v.Agrees p.carrier)
    (ns : v.simplyConnected = false) {eu : Bool}
    (he : EulerCharacteristicZeroSpace p.carrier ↔ eu = true)
    (direct : Bool) (ok : direct = true → RigidSpace p.carrier ∧ SemiregularSpace p.carrier) :
    ∀ i, (coordinate i).holds (if direct then p else breakSymmetry p).carrier ↔
      markedProfile v eu true true true fp true i = true := by
  let P := p.carrier
  classical
  have := t0Space_of_isUpperSet (α := P)
  let rig := decide (RigidSpace P)
  let ab := decide (AbelianHomeomorphismGroup P)
  let semi := decide (SemiregularSpace P)
  let homeo := decide (HomeomorphismFixedPointProperty P)
  have hp : ∀ i, (coordinate i).holds P ↔ markedProfile v eu rig ab semi fp homeo i = true :=
    raw_agrees p hd hf hh ns he
  cases direct
  case true =>
    obtain ⟨hr, hs⟩ := ok rfl
    change RigidSpace P at hr
    change SemiregularSpace P at hs
    have ha : AbelianHomeomorphismGroup P := HomeoGroups.rigid_abelianHomeomorphismGroup
    have hfpp : HomeomorphismFixedPointProperty P := HomeoGroups.rigid_nonempty_hfpp
    change ∀ i, (coordinate i).holds P ↔ markedProfile v eu true true true fp true i = true
    simpa only [rig, ab, semi, homeo, decide_eq_true hr, decide_eq_true ha, decide_eq_true hs,
      decide_eq_true hfpp] using hp
  change ∀ i, (coordinate i).holds (breakSymmetry p).carrier ↔
    markedProfile v eu true true true fp true i = true
  have eq : FastCap.decoratedRow (markedProfile v eu rig ab semi fp homeo) true true true true =
      markedProfile v eu true true true fp true := by
    funext i
    fin_cases i <;> rfl
  rw [← eq]
  exact Rigidify.semi_agrees p hp rfl rfl rfl (Equiv.refl _)
    (fun _ _ ↦ Iff.rfl) (fun _ ↦ rfl) (fun _ ↦ iff_of_true rfl rfl)

theorem marked_agrees (p : Model) [PathConnectedSpace p.carrier]
    (hd : ¬ DimAtMostOneSpace p.carrier)
    {fp : Bool} (hf : FixedPointProperty p.carrier ↔ fp = true)
    {v : HomotopyValues} (hh : v.Agrees p.carrier)
    (ns : v.simplyConnected = false) {eu : Bool}
    (he : EulerCharacteristicZeroSpace p.carrier ↔ eu = true) :
    ∀ i, (coordinate i).holds (breakSymmetry p).carrier ↔
      markedProfile v eu true true true fp true i = true := by
  exact prepared_agrees p hd hf hh ns he false (by simp)

theorem marked_mem {P : Type} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
    [Finite P] [PathConnectedSpace P] (hd : ¬ DimAtMostOneSpace P)
    {fp : Bool} (hf : FixedPointProperty P ↔ fp = true) {v : HomotopyValues} (hh : v.Agrees P)
    (ns : v.simplyConnected = false) {eu : Bool}
    (he : EulerCharacteristicZeroSpace P ↔ eu = true) :
    markedProfile v eu true true true fp true ∈ realisedRows := by
  let p := SphereProduct.listed P
  have : PathConnectedSpace p.carrier := inferInstanceAs (PathConnectedSpace P)
  exact ⟨(breakSymmetry p).carrier, inferInstance, inferInstance, inferInstance,
    marked_agrees p hd hf hh ns he⟩

/-- Specialisation to spaces with the fixed-point property. -/
@[expose] def profile (v : HomotopyValues) (eu rig ab semi : Bool) : Slices.Row 32 :=
  markedProfile v eu rig ab semi true true

theorem fixed_mem {P : Type} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
    [Finite P] [PathConnectedSpace P] (hd : ¬ DimAtMostOneSpace P)
    (hf : FixedPointProperty P) {v : HomotopyValues} (hh : v.Agrees P)
    (ns : v.simplyConnected = false) {eu : Bool}
    (he : EulerCharacteristicZeroSpace P ↔ eu = true) :
    profile v eu true true true ∈ realisedRows := by
  exact marked_mem hd (iff_of_true hf rfl) hh ns he

theorem connected {c : Code} {w : ℕ} (h : c.RealisesWord32 w)
    (hc : w.testBit 13 = true) (hf : w.testBit 19 = true) : PathConnectedSpace c.Space := by
  have : PreconnectedSpace c.Space := (h 13).mpr hc
  have : PathPreconnectedSpace c.Space :=
    FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
  obtain ⟨x, _⟩ := fixedPointProperty_iff.mp ((h 19).mpr hf) id monotone_id
  have : Nonempty c.Space := ⟨x⟩
  exact PathPreconnectedSpace.pathConnectedSpace

/-- Join two spaces at the first maximum of each, then mark the result. -/
@[expose] def build (a b : Model) [Nonempty a.carrier] [Nonempty b.carrier] : Model :=
  breakSymmetry (joined a b (firstMax a).val (firstMax b).val)

/-- Explicit fixed-point wedge of two codes. -/
@[expose] def certified {a b : Code} {u v w : ℕ} (ha : a.RealisesWord32 u) (hb : b.RealisesWord32 v)
    (hc : u.testBit 13 = true ∧ v.testBit 13 = true ∧ u.testBit 19 = true ∧
      v.testBit 19 = true ∧ u.testBit 12 = false ∧ u.testBit 24 = false ∧
      u.testBit 25 = false ∧ v.testBit 23 = false ∧ v.testBit 29 = false ∧
      (v.testBit 22 = true ∨ v.testBit 26 = false))
    (hw : ∀ i : Fin 32, profile (combine ha.data.values hb.data.values)
      (decide (a.euler + b.euler - 1 = 0)) true true true i = wordRow32 w i) :
    Certified w := by
  obtain ⟨ca, cb, fa, fb, hd, na, nf, ns, nt, grp⟩ := hc
  have := connected ha ca fa
  have := connected hb cb fb
  let l := Model.ofCode a
  let r := Model.ofCode b
  have : Nonempty l.carrier := inferInstanceAs (Nonempty a.Space)
  have : Nonempty r.carrier := inferInstanceAs (Nonempty b.Space)
  refine ⟨build l r, ?_⟩
  unfold Model.Realises
  rw [← funext hw]
  let x : a.Space := (firstMax l).val
  let y : b.Space := (firstMax r).val
  have hx : IsMax x := (firstMax l).property
  have hy : IsMax y := (firstMax r).property
  obtain ⟨ht, wide, U, V, p, h, ⟨f⟩, ⟨g⟩⟩ :=
    axes_data hx hy (fun d ↦ Bool.false_ne_true (hd.symm.trans ((ha 12).mp d)))
  have := t0Space_of_isUpperSet (α := axes x y)
  have : PathConnectedSpace (joined l r x y).carrier := ht
  exact marked_agrees (joined l r x y) wide
    (iff_of_true (fixed h f g ((ha 19).mpr fa) ((hb 19).mpr fb)) rfl)
    (agrees h f g ha.data.agrees hb.data.agrees na nf ns nt grp) rfl (by
      change EulerCharacteristicZeroSpace (axes x y) ↔ _
      rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, euler h f g,
        Code.eulerNumber_space, Code.eulerNumber_space, decide_eq_true_iff])

theorem wedge_word {a b : Code} {u v w : ℕ} (ha : a.RealisesWord32 u) (hb : b.RealisesWord32 v)
    (hc : u.testBit 13 = true ∧ v.testBit 13 = true ∧ u.testBit 19 = true ∧
      v.testBit 19 = true ∧ u.testBit 12 = false ∧ u.testBit 24 = false ∧
      u.testBit 25 = false ∧ v.testBit 23 = false ∧ v.testBit 29 = false ∧
      (v.testBit 22 = true ∨ v.testBit 26 = false))
    (hw : ∀ i : Fin 32, profile (combine ha.data.values hb.data.values)
      (decide (a.euler + b.euler - 1 = 0)) true true true i = wordRow32 w i) :
    wordRow32 w ∈ realisedRows := by
  exact (certified ha hb hc hw).mem

assert_standard_axioms wedge_word

end TopologyByExample.FinitePoset.FixedWedge
