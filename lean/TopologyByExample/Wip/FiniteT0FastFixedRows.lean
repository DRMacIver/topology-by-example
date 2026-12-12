/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastFixedWedge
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

theorem marked_mem {P : Type} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
    [Finite P] [PathConnectedSpace P] (hd : ¬ DimAtMostOneSpace P)
    {fp : Bool} (hf : FixedPointProperty P ↔ fp = true) {v : HomotopyValues} (hh : v.Agrees P)
    (ns : v.simplyConnected = false) {eu : Bool}
    (he : EulerCharacteristicZeroSpace P ↔ eu = true) :
    markedProfile v eu true true true fp true ∈ realisedRows := by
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
  have hr : markedProfile v eu rig ab semi fp homeo ∈ realisedRows :=
    ⟨P, inferInstance, inferInstance, inferInstance, hp⟩
  have eq : FastCap.decoratedRow (markedProfile v eu rig ab semi fp homeo) true true true true =
      markedProfile v eu true true true fp true := by
    funext i
    fin_cases i <;> rfl
  rw [← eq]
  exact Rigidify.rigid_semi_mem (r := markedProfile v eu rig ab semi fp homeo) hr rfl rfl rfl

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

private theorem connected {c : Code} {w : ℕ} (h : c.RealisesWord32 w)
    (hc : w.testBit 13 = true) (hf : w.testBit 19 = true) : PathConnectedSpace c.Space := by
  have : PreconnectedSpace c.Space := (h 13).mpr hc
  have : PathPreconnectedSpace c.Space :=
    FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
  obtain ⟨x, _⟩ := fixedPointProperty_iff.mp ((h 19).mpr hf) id monotone_id
  have : Nonempty c.Space := ⟨x⟩
  exact PathPreconnectedSpace.pathConnectedSpace

theorem wedge_word {a b : Code} {u v w : ℕ} (ha : a.RealisesWord32 u) (hb : b.RealisesWord32 v)
    (hc : u.testBit 13 = true ∧ v.testBit 13 = true ∧ u.testBit 19 = true ∧
      v.testBit 19 = true ∧ u.testBit 12 = false ∧ u.testBit 24 = false ∧
      u.testBit 25 = false ∧ v.testBit 23 = false ∧ v.testBit 29 = false ∧
      (v.testBit 22 = true ∨ v.testBit 26 = false))
    (hw : ∀ i : Fin 32, profile (combine ha.data.values hb.data.values)
      (decide (a.euler + b.euler - 1 = 0)) true true true i = wordRow32 w i) :
    wordRow32 w ∈ realisedRows := by
  rw [← funext hw]
  obtain ⟨ca, cb, fa, fb, hd, na, nf, ns, nt, grp⟩ := hc
  have := connected ha ca fa
  have := connected hb cb fb
  obtain ⟨x, -, mx⟩ := Finite.exists_le_maximal (p := fun _ : a.Space ↦ True)
    (a := Classical.arbitrary a.Space) trivial
  obtain ⟨y, -, my⟩ := Finite.exists_le_maximal (p := fun _ : b.Space ↦ True)
    (a := Classical.arbitrary b.Space) trivial
  have hx : IsMax x := fun _ h ↦ mx.2 trivial h
  have hy : IsMax y := fun _ h ↦ my.2 trivial h
  obtain ⟨ht, wide, U, V, p, h, ⟨f⟩, ⟨g⟩⟩ :=
    axes_data hx hy (fun d ↦ Bool.false_ne_true (hd.symm.trans ((ha 12).mp d)))
  have := t0Space_of_isUpperSet (α := axes x y)
  exact fixed_mem wide (fixed h f g ((ha 19).mpr fa) ((hb 19).mpr fb))
    (agrees h f g ha.data.agrees hb.data.agrees na nf ns nt grp) rfl (by
      rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, euler h f g,
        Code.eulerNumber_space, Code.eulerNumber_space, decide_eq_true_iff])

assert_standard_axioms wedge_word

end TopologyByExample.FinitePoset.FixedWedge
