/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitSum
import TopologyByExample.Slices.FiniteT0.FiniteT0FullAsphericalTorsionRules
import Mathlib.Tactic.TypeStar

/-!
# Nonzero Euler characteristic in a sum

The sum of two finite aspherical spaces with finite fundamental groups
has nonzero Euler characteristic when nonempty. Thus we can combine
rigid and nonrigid summands without recording their integer Euler numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open Set FastSum FastCap

/-- A connected nonrigid summand with a trivial point stabilizer and a
rigid summand retain that stabilizer. If both are finite aspherical spaces
with finite fundamental groups, the sum has nonzero Euler characteristic. -/
theorem asphericalSum {r t : Slices.Row 32} {c : Bool} (hr : Realises r c false)
    (ht : t ∈ realisedRows) (hd : r 0 = false) (hd' : t 0 = false) (hg : r 6 = false)
    (hg' : t 6 = true) (hc : r 13 = true) (ha : r 23 = true) (ha' : t 23 = true)
    (hf : r 25 = true) (hf' : t 25 = true) :
    Realises (pairRow r t false) false false := by
  classical
  obtain ⟨X, _, _, _, h, _, hs⟩ := hr
  obtain ⟨Y, _, _, _, k⟩ := ht
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let : PartialOrder Y := specializationOrder Y
  let : Topology.IsUpperSet Y := FiniteT0.isUpperSet_specializationOrder Y
  have : Nonempty X := by
    by_contra! hx
    exact Bool.false_ne_true (hd.symm.trans ((h 0).mp (inferInstanceAs (DiscreteTopology X))))
  have : Nonempty Y := by
    by_contra! hy
    exact Bool.false_ne_true (hd'.symm.trans ((k 0).mp (inferInstanceAs (DiscreteTopology Y))))
  have : PreconnectedSpace X := (h 13).mpr hc
  have hx : ¬ RigidSpace X := fun hh ↦ Bool.false_ne_true (hg.symm.trans ((h 6).mp hh))
  have hy : RigidSpace Y := (k 6).mpr hg'
  have hn := Separate.not_stabilizers hx hy (fun hh ↦ Bool.false_ne_true (hs.mp hh))
  let z := decide (FiniteT0.eulerNumber X + FiniteT0.eulerNumber Y = 0)
  have hu := pair_agrees (z := z) h k ⟨hd, hd'⟩ (.inl (Separate.invariant hx hy))
    decide_eq_true_iff.symm
  have : AsphericalSpace (X ⊕ Y) :=
    (hu 23).mpr (show (r 23 && t 23) = true by simp [ha, ha'])
  have : FiniteFundamentalGroupSpace (X ⊕ Y) :=
    (hu 25).mpr (show (r 25 && t 25) = true by simp [hf, hf'])
  have hz : z = false := Bool.eq_false_iff.mpr fun hh ↦
    not_eulerCharacteristicZeroSpace_of_aspherical_finite (X := X ⊕ Y) inferInstance
      ((hu 31).mpr hh)
  rw [hz] at hu
  exact ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, hu,
    iff_of_false (fun hh ↦ not_preconnectedSpace_sum hh.toPreconnectedSpace) Bool.false_ne_true,
    iff_of_false hn Bool.false_ne_true⟩

/-- Packed recipe using a rigid model and its nonrigid variant as the two
summands. The target determines whether the group is abelian and whether
the variant is semiregular. -/
theorem sumRigidSelfWord {w v : ℕ} (hr : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 13 = true ∧
      w.testBit 6 = true ∧ w.testBit 7 = true ∧ w.testBit 20 = true ∧
      w.testBit 0 = false ∧ w.testBit 23 = true ∧ w.testBit 25 = true ∧
      v.testBit 31 = false ∧
      Compact.pair (controlWord w false (v.testBit 7) (v.testBit 10) true) w v = v) :
    Realises (wordRow32 v) false false := by
  obtain ⟨hn, he, h13, hg, ha, hf, hd, h23, h25, hz, hv⟩ := hc
  have h := fromRigid (g := false) (a := v.testBit 7) hr hn he h13 hg ha hf
    (fun h ↦ (Bool.false_ne_true h).elim) (v.testBit 10) false
  have k := asphericalSum h hr rfl hd rfl hg h13 h23 h23 h25 h25
  have e := funext (Compact.pair_eq (controlWord w false (v.testBit 7) (v.testBit 10) true) w v)
  rw [hz, hv] at e
  rwa [controlWord_eq, e] at k

end TopologyByExample.FinitePoset.Extended
