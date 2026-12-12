/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastFixedRows
public import TopologyByExample.Wip.FiniteT0FastPairs
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Marking wedges with an acyclic left summand

An acyclic left summand of Euler characteristic one preserves the homology
and Euler characteristic of the right summand. A simply connected right
summand preserves the left fundamental group. If the left group has torsion
and the right is infinite, the wedge group retains both features.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.FixedWedge

open FiniteT0 UpperBound PerfectWedge CWComplexes

/-- Homotopy coordinates read from a word. -/
@[expose] def readValues (v : ℕ) : HomotopyValues :=
  ⟨v.testBit 22, v.testBit 23, v.testBit 24, v.testBit 25, v.testBit 26,
    v.testBit 27, v.testBit 28, v.testBit 29, v.testBit 30⟩

/-- The only potentially positive group coordinates are finiteness and torsion freedom. -/
@[expose] def acyclicValues (u v : ℕ) : HomotopyValues :=
  { readValues v with
    simplyConnected := false
    aspherical := false
    abelianFundamentalGroup := false
    finiteFundamentalGroup := u.testBit 25 && v.testBit 22
    torsionFreeFundamentalGroup := u.testBit 26 && v.testBit 22 }

/-- A condition on the left summand that can be checked once for many wedges. -/
abbrev unitEuler {a : Code} {u : ℕ} (_ : a.RealisesWord32 u) : Prop :=
  a.euler = 1

-- Use the same Euler certificate for disjoint sums with this left summand.
theorem sum_euler {a b : Code} {u v : ℕ} {ha : a.RealisesWord32 u}
    (eu : unitEuler ha) {z : Bool}
    (h : (if u.testBit 31 || v.testBit 31 then u.testBit 31 && v.testBit 31
      else decide (1 + b.euler = 0)) = z) : FastSum.eulerCheck a b u v = z := by
  change a.euler = 1 at eu
  rw [FastSum.eulerCheck, eu]
  exact h

theorem marked_wedge {a : Code} {u v w : ℕ} (ha : a.RealisesWord32 u)
    (eu : unitEuler ha) (hb : wordRow32 v ∈ realisedRows)
    (hc : u.testBit 12 = false ∧ u.testBit 19 = true ∧ u.testBit 22 = false ∧
      u.testBit 24 = false ∧ u.testBit 27 = true ∧
      v.testBit 13 = true ∧ v.testBit 20 = true ∧
      ((v.testBit 22 = true ∧ v.testBit 23 = false) ∨
        (v.testBit 22 = false ∧ v.testBit 25 = false ∧ u.testBit 23 = false ∧
          u.testBit 26 = false)))
    (hw : ∀ i : Fin 32, markedProfile (acyclicValues u v) (v.testBit 31)
      true true true (v.testBit 19) true i = wordRow32 w i) :
    wordRow32 w ∈ realisedRows := by
  change a.euler = 1 at eu
  rw [← funext hw]
  obtain ⟨hd, fa, ns, na, ac, cb, hf, cases⟩ := hc
  obtain ⟨Y, _, _, _, hy⟩ := hb
  let : PartialOrder Y := specializationOrder Y
  let : Topology.IsUpperSet Y := FiniteT0.isUpperSet_specializationOrder Y
  have := (ha.data.agrees.acyclic.mpr ac).pathConnected
  have : PreconnectedSpace Y := (hy 13).mpr cb
  have : PathPreconnectedSpace Y :=
    FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
  have hfpp : HomeomorphismFixedPointProperty Y := (hy 20).mpr hf
  obtain ⟨y₀, _⟩ := hfpp.out (Homeomorph.refl Y)
  have : Nonempty Y := ⟨y₀⟩
  have : PathConnectedSpace Y := PathPreconnectedSpace.pathConnectedSpace
  obtain ⟨x, -, mx⟩ := Finite.exists_le_maximal (p := fun _ : a.Space ↦ True)
    (a := Classical.arbitrary a.Space) trivial
  obtain ⟨y, -, my⟩ := Finite.exists_le_maximal (p := fun _ : Y ↦ True) (a := y₀) trivial
  have hx : IsMax x := fun _ h ↦ mx.2 trivial h
  have hym : IsMax y := fun _ h ↦ my.2 trivial h
  obtain ⟨ht, wide, U, V, p, h, ⟨f⟩, ⟨g⟩⟩ :=
    axes_data hx hym (fun d ↦ Bool.false_ne_true (hd.symm.trans ((ha 12).mp d)))
  have := t0Space_of_isUpperSet (α := axes x y)
  refine marked_mem wide ?_ ?_ rfl ?_
  · rw [fixed_iff h f g,
      and_iff_right (show FixedPointProperty a.Space from (ha 19).mpr fa)]
    exact hy 19
  · have right : (readValues v).Agrees Y :=
      ⟨hy 22, hy 23, hy 24, hy 25, hy 26, hy 27, hy 28, hy 29, hy 30⟩
    have left : (readValues u).Agrees a.Space := ha.data.agrees
    have := g.symm.surjective.pathConnectedSpace g.symm.continuous
    rcases cases with ⟨sc, asp⟩ | ⟨sc, inf, asp, tf⟩
    · have eq := h.agrees (left.of_homeomorph f) (right.of_homeomorph g) ac sc asp
      simp only [acyclicValues, readValues, ns, na, sc, Bool.and_true] at eq ⊢
      exact eq
    · have eq := h.agrees_torsion (left.of_homeomorph f) (right.of_homeomorph g) ac asp na tf inf
      simp only [acyclicValues, sc, Bool.and_false]
      exact eq
  · rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, euler h f g,
      Code.eulerNumber_space, eu, add_comm, add_sub_cancel_right,
      ← eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero]
    exact hy 31

assert_standard_axioms marked_wedge

end TopologyByExample.FinitePoset.FixedWedge
