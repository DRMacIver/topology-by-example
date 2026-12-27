/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.NetworkConstructions
public import TopologyByExample.Cardinals.NetworkPowers
public import TopologyByExample.Cardinals.KNetworkMaps
import Mathlib.Tactic.TypeStar

/-!
# Products and powers of spaces with countable networks

The product of two countable networks gives a countable network.
The analogous statement for k-networks uses regularity only on compact
subspaces. The same bounds hold for countable powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open Cardinals CompactTests

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Rectangles from countable networks form a countable network. -/
theorem CountableNetwork.prod [CountableNetwork X] [CountableNetwork Y] :
    CountableNetwork (X × Y) := by
  apply networkWeight_eq_aleph0_iff.mp
  refine le_antisymm ((networkWeight_prod_le X Y).trans (max_le ?_ ?_))
    (aleph0_le_networkWeight _)
  · exact (networkWeight_eq_aleph0_iff.mpr inferInstance).le
  · exact (networkWeight_eq_aleph0_iff.mpr inferInstance).le

/-- Countable networks reflect along either section. -/
theorem CountableNetwork.prod_iff [Nonempty X] [Nonempty Y] :
    CountableNetwork (X × Y) ↔ CountableNetwork X ∧ CountableNetwork Y := by
  constructor
  · intro h
    exact ⟨of_isInducing (isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing,
      of_isInducing (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing⟩
  rintro ⟨h, k⟩
  exact prod

/-- A countable power has a countable network exactly when the factor does. -/
theorem CountableNetwork.power_iff : CountableNetwork (ℕ → X) ↔ CountableNetwork X := by
  rw [← networkWeight_eq_aleph0_iff, ← networkWeight_eq_aleph0_iff,
    networkWeight_countablePower]

/-- Countable k-networks also give a countable k-network on the product
when the compact subspaces of the product are regular. -/
theorem CountableKNetwork.prod_of_compact_regular [CountableKNetwork X] [CountableKNetwork Y]
    (hr : ∀ K : Set (X × Y), IsCompact K → RegularSpace K) : CountableKNetwork (X × Y) := by
  apply kNetworkWeight_eq_aleph0_iff.mp
  refine le_antisymm ((kNetworkWeight_prod_le_of_compact_regular X Y hr).trans (max_le ?_ ?_))
    (aleph0_le_kNetworkWeight _)
  · exact (kNetworkWeight_eq_aleph0_iff.mpr inferInstance).le
  · exact (kNetworkWeight_eq_aleph0_iff.mpr inferInstance).le

/-- Regular products preserve countable k-networks. -/
theorem CountableKNetwork.prod [RegularSpace X] [RegularSpace Y]
    [CountableKNetwork X] [CountableKNetwork Y] : CountableKNetwork (X × Y) :=
  prod_of_compact_regular fun _ _ ↦ inferInstance

/-- A product of k₁-Hausdorff spaces preserves countable k-networks. -/
theorem CountableKNetwork.prod_of_k1 [KOneHausdorff X] [KOneHausdorff Y]
    [CountableKNetwork X] [CountableKNetwork Y] : CountableKNetwork (X × Y) := by
  have := KOneHausdorff.prod (X := X) (Y := Y)
  exact prod_of_compact_regular KOneHausdorff.regular

/-- Coordinate sections give reflection in nonempty products without separation. -/
theorem CountableKNetwork.of_prod_left [Nonempty Y] [CountableKNetwork (X × Y)] :
    CountableKNetwork X :=
  of_isInducing (isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing

/-- A countable k-network on the power restricts to the diagonal. -/
theorem CountableKNetwork.of_power [CountableKNetwork (ℕ → X)] : CountableKNetwork X :=
  kNetworkWeight_eq_aleph0_iff.mp (le_antisymm ((kNetworkWeight_le_power X ℕ).trans_eq
    (kNetworkWeight_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_kNetworkWeight X))

/-- Countable powers preserve countable k-networks on regular spaces. -/
theorem CountableKNetwork.power [RegularSpace X] [CountableKNetwork X] :
    CountableKNetwork (ℕ → X) :=
  kNetworkWeight_eq_aleph0_iff.mp ((kNetworkWeight_countablePower X).trans
    (kNetworkWeight_eq_aleph0_iff.mpr inferInstance))

/-- Countable powers preserve countable k-networks on k₁-Hausdorff spaces. -/
theorem CountableKNetwork.power_of_k1 [KOneHausdorff X] [CountableKNetwork X] :
    CountableKNetwork (ℕ → X) :=
  kNetworkWeight_eq_aleph0_iff.mp ((kNetworkWeight_countablePower_of_k1 X).trans
    (kNetworkWeight_eq_aleph0_iff.mpr inferInstance))

end TopologyByExample
