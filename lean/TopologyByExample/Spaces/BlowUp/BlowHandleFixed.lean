/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowHandleInvariants
public import TopologyByExample.Theorems.LefschetzCompression
import TopologyByExample.Theorems.CWHopf

/-!
# Odd sphere dimensions and the homeomorphism fixed-point property

Suppose the original blow-up has the rational homology of projective
space. Two distinct odd-dimensional spheres supply generators in degrees
absent from that space, keeping all Betti numbers at most one. The Euler
characteristic drops by two, so if the original complex dimension was
even, every self-map with a homotopy left inverse fixes a point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BlowUp.Handle

open CWComplexes

variable {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
  {m k l : ℕ} {b : Ball X (m + 1)} (h : Handle b k l)
  (hk : Odd k) (hl : Odd l) (hne : k ≠ l)

private theorem not_mem {i : ℕ} (hi : Odd i) : i ∉ degrees (m + 1) := by
  intro a
  obtain ⟨j, _, _, he⟩ := ProjectiveHomology.mem.mp a
  obtain ⟨s, hs⟩ := hi
  omega

include hk hl hne

/-- The two new generators are in distinct, previously empty degrees. -/
theorem rank_one {R : Type} [CommRing R] (hp : ProjectiveHomology R (Space b) (m + 1)) :
    RankOneHomology R h.T ({l, k} ∪ degrees (m + 1)) := by
  apply (CWConnectedSum.axes_homology R h.first h.second hne).of_sum hp _ (h.homology R)
  simp only [Finset.disjoint_insert_left, Finset.disjoint_singleton_left]
  exact ⟨not_mem hl, not_mem hk⟩

/-- The two odd generators each contribute minus one. -/
theorem characteristic [PathConnectedSpace h.T] {K : Type} [Field K]
    (hp : ProjectiveHomology K (Space b) (m + 1)) : HasEulerOver K h.T (m : ℤ) := by
  have g := h.rank_one hk hl hne hp
  have e := g.euler
  have hn : l ∉ insert k (degrees (m + 1)) := by
    simp [hne.symm, not_mem hl]
  have hi : Function.Injective (fun i : ℕ ↦ 2 * (i + 1)) := by
    intro i j he
    dsimp at he
    omega
  rw [Finset.sum_insert g.positive, Finset.insert_union, Finset.singleton_union,
    Finset.sum_insert hn, Finset.sum_insert (not_mem hk), hk.neg_one_pow, hl.neg_one_pow,
    degrees, Finset.sum_image hi.injOn] at e
  convert e using 1
  simp [pow_mul]

variable (hp : ProjectiveHomology ℚ (Space b) (m + 1))

include hp in
theorem not_rationallyAcyclic : ¬RationallyAcyclicSpace h.T := by
  intro ha
  have := ha.vanish k h.first
  obtain ⟨e⟩ := (h.rank_one hk hl hne hp).generator k (by simp)
  exact (one_ne_zero : (1 : ℚ) ≠ 0) (e.symm.injective (Subsingleton.elim _ _))

variable [PathConnectedSpace h.T] (hm : Odd m)

include hp hm

theorem nonzero : ¬EulerCharacteristicZeroSpace h.T := by
  intro he
  have := (HasEulerOver.zero_iff (h.characteristic hk hl hne hp)).mp he
  have := hm.pos
  omega

theorem not_hSpace : ¬AdmitsHSpaceStructure h.T := by
  intro h'
  have := h.cw
  have := h.compact
  exact h.nonzero hk hl hne hp hm
    (cw_compact_connected_hSpace_not_rationallyAcyclic_eulerZero
      (h.not_rationallyAcyclic hk hl hne hp))

/-- The parity argument applies to all self-maps with a homotopy left inverse. -/
theorem fixed_of_left_inverse (f g : C(h.T, h.T)) (hg : (g.comp f).Homotopic (ContinuousMap.id _)) :
    ∃ x, f x = x := by
  have := h.cw
  have := h.compact
  exact fixedPoint_of_odd_euler (h.characteristic hk hl hne hp) (by exact_mod_cast hm)
    (h.rank_one hk hl hne hp).rank_le f g hg

theorem fixed_homeomorphism : HomeomorphismFixedPointProperty h.T :=
  ⟨fun e ↦ h.fixed_of_left_inverse hk hl hne hp hm e.toContinuousMap e.symm.toContinuousMap
    e.toHomotopyEquiv.left_inv⟩

/-- A rationally acyclic compact CW factor preserves the conclusion. -/
theorem fixed_prod (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y]
    [RationallyAcyclicSpace Y] : HomeomorphismFixedPointProperty (h.T × Y) := by
  have := h.cw
  have := h.compact
  exact homeomorphismFixedPoint_prod_of_odd_euler (h.characteristic hk hl hne hp)
    (by exact_mod_cast hm) (h.rank_one hk hl hne hp).rank_le

end TopologyByExample.BlowUp.Handle
