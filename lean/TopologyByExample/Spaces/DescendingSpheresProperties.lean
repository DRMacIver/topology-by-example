/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DescendingSpheresModel
public import TopologyByExample.Theorems.RightOrderTopologies
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.EmbeddingHeredity
import TopologyByExample.Theorems.NeighbourhoodRetracts
import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Tactic.TypeStar

/-!
# Simply connected bases without contractible neighbourhoods

The descending two-spheres admit arbitrarily small simply connected open
neighbourhoods at each point. At the limit point no neighbourhood contracts
in itself. The obstruction survives multiplication by the right order
interval, which supplies injective paths.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DescendingSpheres

open Point

private theorem tail_simple (n : ℕ) : SimplyConnectedSpace (tail n) := by
  obtain ⟨e⟩ := tail_equiv n
  exact e.simplyConnectedSpace_iff.mpr McCordSixPointTwoSphere.simplyConnectedSpace

/-- The whole space is simply connected. -/
theorem simplyConnected : SimplyConnectedSpace Point := by
  have h : tail 0 = univ := eq_univ_of_forall fun _ _ _ ↦ Nat.zero_le _
  exact (Homeomorph.Set.univ Point).toHomotopyEquiv.simplyConnectedSpace_iff.mp
    (h ▸ tail_simple 0)

/-- The basic tails and all the other principal open neighbourhoods are simply connected. -/
theorem localSimple : LocalHomotopy.LocalSimple Point := by
  intro x U hu
  by_cases he : x = p
  · subst x
    obtain ⟨n, hn⟩ := tail_sub hu
    exact ⟨_, (tail_open n).mem_nhds (p_mem n), tail_open n, hn, tail_simple n⟩
  have := cone_contractible x
  exact ⟨_, (cone_open he).mem_nhds (below_refl _), cone_open he, cone_sub hu,
    inferInstanceAs (SimplyConnectedSpace (cone x))⟩

private theorem obstruction {X : Type*} [TopologicalSpace X] [ContractibleSpace X]
    (i : C(McCordSixPointTwoSphere.Space, X)) (q : C(X, McCordSixPointTwoSphere.Space))
    (h : Function.LeftInverse q i) : False := by
  have := contractibleSpace_of_retract i q h
  exact McCordSixPointTwoSphere.not_acyclicSpace CWComplexes.contractible_acyclic

/-- Even a single contractible neighbourhood at the limit point is impossible. -/
theorem not_weak : ¬LocalHomotopy.WeakLocalContractible Point := by
  intro h
  obtain ⟨U, hu, hc⟩ := h p
  obtain ⟨i, q, hqi, _⟩ := sphere_retract U hu
  exact obstruction i q hqi

/-- Multiplication by the right order interval retains the six-point retract
in every neighbourhood at height zero. -/
theorem not_weak_prod_rightInterval :
    ¬LocalHomotopy.WeakLocalContractible (Point × WithUpper (Icc (0 : ℝ) 1)) := by
  let b := WithUpper.toUpper (⊥ : Icc (0 : ℝ) 1)
  have hb (y) : y ⤳ b := IsUpper.specializes_iff.mpr
    (show (⊥ : Icc (0 : ℝ) 1) ≤ WithUpper.ofUpper y from bot_le)
  intro h
  obtain ⟨W, hw, hc⟩ := h (p, b)
  obtain ⟨i, q, hqi⟩ := retract_nhds_prod hw hb sphere_retract
  exact obstruction i q hqi

end TopologyByExample.DescendingSpheres
