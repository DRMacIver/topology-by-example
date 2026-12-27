/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermAlgebraic
public import TopologyByExample.Theorems.Consolidated.GeneralLayer037

/-!
# Zariski and Markov topologies of permutation groups

The conjugated transposition tests suffice even in the restricted
Zariski topology of Banakh, Guran and Protasov. This also identifies
the Markov topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open GroupTopologies

namespace Data

variable (d : Data)

/-- The subbasic inequalities comparing two conjugates of an involution. -/
def shortTests : Set (Set d.Space) :=
  {U | ∃ a b : d.Space, b * b = 1 ∧ U = (d.fibre b (a * b * a⁻¹))ᶜ}

/-- Restricted Zariski topology Z″, testing only single conjugations. -/
abbrev short : TopologicalSpace d.Space :=
  generateFrom d.shortTests

/-- Restricted Zariski topology Z′, also testing double conjugations. -/
abbrev long : TopologicalSpace d.Space :=
  generateFrom (d.shortTests ∪ {U | ∃ s t : d.Space,
    s * s = 1 ∧ t * t = 1 ∧ U = d.test (s, t)})

theorem zariski_le_long : zariskiTopology d.Space ≤ d.long := by
  apply le_generateFrom
  rintro U (⟨a, b, -, rfl⟩ | ⟨s, t, -, -, rfl⟩)
  · exact isOpen_zariskiTopology_setOf_conj_ne b (a * b * a⁻¹)
  · change IsOpen[zariskiTopology d.Space]
      {g : d.Space | (g * s * g⁻¹) * t ≠ t * (g * s * g⁻¹)}
    simpa only [ne_eq, mul_inv_eq_iff_eq_mul] using
      isOpen_zariskiTopology_setOf_conj_conj_ne t t s

theorem long_eq : d.long = (inferInstance : TopologicalSpace d.Space) := by
  refine le_antisymm ?_ (le_zariskiTopology.trans d.zariski_le_long)
  let : TopologicalSpace d.Space := d.long
  apply continuous_id_iff_le.mp
  apply d.continuous_of_tests
  rintro ⟨s, t⟩ hs ht
  exact isOpen_generateFrom_of_mem (Or.inr ⟨s, t, hs, ht, rfl⟩)

theorem zariski_eq :
    zariskiTopology d.Space = (inferInstance : TopologicalSpace d.Space) :=
  (d.zariski_le_long.trans_eq d.long_eq).antisymm le_zariskiTopology

theorem markov_eq :
    markovTopology d.Space = (inferInstance : TopologicalSpace d.Space) :=
  (markovTopology_le_zariskiTopology.trans_eq d.zariski_eq).antisymm le_markovTopology

end Data

end TopologyByExample.PointwisePerm
