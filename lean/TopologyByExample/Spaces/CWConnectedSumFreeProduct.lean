/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellFundamentalGroup
public import TopologyByExample.Spaces.CWConnectedSumCover
import TopologyByExample.Spaces.CWManifoldBase

/-!
# The fundamental group of a connected sum

In dimension at least three the intersection of the two punctured
summands has the homotopy type of a simply connected sphere. The
fundamental group of the sum is the free product of those of the
original spaces. This argument needs no homogeneity hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set
open scoped Monoid.Coprod

namespace TopologyByExample.CWConnectedSum

open CWComplexes CWManifolds

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] [T2Space Y] [CompactSpace X] [CompactSpace Y] {A : Set X} {B : Set Y}
    [PathConnectedSpace A] [PathConnectedSpace B] {d : ℕ}

omit [CompactSpace X] in
private theorem piece {Z : Type} [TopologicalSpace Z] (a : CellAttach X A (d + 3))
    (e : Z ≃ₜ ({a.center}ᶜ : Set X)) (z : Z) (x : X) :
    Nonempty (FundamentalGroup Z z ≃* FundamentalGroup X x) := by
  have := a.pathConnected_of_three
  let g : FundamentalGroup Z z ≃* FundamentalGroup ({a.center}ᶜ : Set X) (e z) :=
    MulEquiv.ofBijective _
      (bijective_fundamentalGroup_map_of_homotopyEquiv e.toHomotopyEquiv z)
  exact ⟨(g.trans (MulEquiv.ofBijective _ (a.punctured_inclusion_bijective (e z)))).trans
    (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected _ x)⟩

/-- Connected sums along top cells of dimension at least three have
the free product of the fundamental groups of their summands. -/
theorem fundamentalGroup (a : CellAttach X A d) (b : CellAttach Y B d) (hd : 3 ≤ d)
    (z : Space a b) (x : X) (y : Y) :
    Nonempty (FundamentalGroup (Space a b) z ≃*
      (FundamentalGroup X x ∗ FundamentalGroup Y y)) := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' hd
  have := euclSphere_simplyConnected n
  have := pathConnected a b
  have := pathConnectedSpace_of_homotopyEquiv (leftEquiv a b)
  have := pathConnectedSpace_of_homotopyEquiv (rightEquiv a b)
  have hi : IsSimplyConnected (left a b ∩ right a b) := (interEquiv a b).simplyConnectedSpace
  let u := Classical.arbitrary (left a b)
  let v := Classical.arbitrary (right a b)
  obtain ⟨e⟩ := VanKampen.fundamentalGroup (open_left a b) (open_right a b) (cover a b) hi z u v
  obtain ⟨f⟩ := piece a (leftHomeomorph a b) u x
  obtain ⟨g⟩ := piece b (rightHomeomorph a b) v y
  exact ⟨e.trans (f.coprodCongr g)⟩

end TopologyByExample.CWConnectedSum
