/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowHandleSpace

/-!
# Invariants of the blown-up connected sum

The two sphere dimensions give two extra free positive homology
generators compared with blowing up the original space. When both
dimensions are at least two, the projection to the original manifold
preserves fundamental groups at every point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.BlowUp.Handle

open CWConnectedSum CWComplexes CWManifolds

variable {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
  {m k l : ℕ} {b : Ball X (m + 1)} (h : Handle b k l)

/-- The two positive homology generators of the sphere product are
added to the positive homology of the original blow-up. -/
theorem homology (R : Type) [CommRing R] (j : ℕ) (hj : 1 ≤ j) :
    Nonempty ((SingularHomology R (axes k l) j × SingularHomology R (BlowUp.Space b) j) ≃ₗ[R]
      SingularHomology R h.T j) := by
  have := h.compact_sum
  obtain ⟨e⟩ := BlowUp.positive_homology b R j hj
  obtain ⟨g⟩ := BlowUp.positive_homology h.c R j hj
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' h.second
  obtain ⟨f⟩ := sphere_product_homology R (m := k) (n := i) h.a h.first j hj
  exact ⟨((LinearEquiv.refl _ _).prodCongr e.symm).trans
    ((LinearEquiv.prodAssoc R _ _ _).symm.trans
      (((LinearEquiv.prodComm R _ _).prodCongr (LinearEquiv.refl _ _)).trans
        ((LinearEquiv.prodAssoc R _ _ _).trans
          (((LinearEquiv.refl _ _).prodCongr f).trans g))))⟩

/-- The integral torsion in a blown-up connected sum with spheres of
different dimensions vanishes exactly when it did before the sum. -/
theorem torsion_iff [PathConnectedSpace h.T] [PathConnectedSpace (BlowUp.Space b)]
    (hne : k ≠ l) : TorsionFreeHomologySpace h.T ↔ TorsionFreeHomologySpace (BlowUp.Space b) := by
  have : PathConnectedSpace (axes k l) := by
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' h.first
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' h.second
    exact axes_path i j
  have ha := (axes_homology ℤ h.first h.second hne).torsionFree
  constructor
  · intro ht
    refine ⟨fun j ↦ ?_⟩
    cases j with
    | zero => exact torsionFree_of_linearEquiv_int (pathConnectedSingularHomologyZeroEquiv ℤ)
    | succ j =>
      intro x n hn hx
      obtain ⟨e⟩ := h.homology ℤ (j + 1) j.succ_pos
      have hz := ht.out _ (e (0, x)) n hn (by
        rw [← map_nsmul, Prod.smul_mk, smul_zero, hx]
        exact map_zero e)
      exact congrArg Prod.snd ((map_eq_zero_iff _ e.injective).mp hz)
  · intro ht
    refine ⟨fun j ↦ ?_⟩
    cases j with
    | zero => exact torsionFree_of_linearEquiv_int (pathConnectedSingularHomologyZeroEquiv ℤ)
    | succ j =>
      intro z n hn hz
      obtain ⟨e⟩ := h.homology ℤ (j + 1) j.succ_pos
      obtain ⟨⟨x, y⟩, rfl⟩ := e.surjective z
      rw [← map_nsmul, map_eq_zero_iff _ e.injective] at hz
      have hx := ha.out _ x n hn (congrArg Prod.fst hz)
      have hy := ht.out _ y n hn (congrArg Prod.snd hz)
      rw [hx, hy]
      exact map_zero e

variable [HomogeneousSpace X] [PreconnectedSpace X]

/-- If both spheres are simply connected, the projection to the original
space preserves fundamental groups. -/
def pi (hk : 2 ≤ k) (hl : 2 ≤ l) (x : h.T) :
    FundamentalGroup h.T x ≃*
      FundamentalGroup X (fst h.a (productAttach k l) (down h.c x)) := by
  have := h.compact_sum
  have := h.path_sum
  have := h.path
  have := h.exterior_path
  have hm : 1 ≤ m := by have := h.dim; omega
  have := sphere_product_homogeneous (k := k) (l := l)
  have : SimplyConnectedSpace (axes k l) := by
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hk
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hl
    exact axes_simple i j
  refine (fundamentalGroup h.c h.chart_sum hm x).trans (MulEquiv.ofBijective
    (FundamentalGroup.map (fst h.a (productAttach k l)) (down h.c x)) ?_)
  have aux {d : ℕ} (a : CellAttach X (exterior b) d)
      (c : CellAttach _ (axes k l) d) (hd : 3 ≤ d) (x : CWConnectedSum.Space a c) :
      Function.Bijective (FundamentalGroup.map (fst a c) x) := by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hd
    exact fst_fundamentalGroup a c x
  exact aux _ _ (by omega) _

end TopologyByExample.BlowUp.Handle
