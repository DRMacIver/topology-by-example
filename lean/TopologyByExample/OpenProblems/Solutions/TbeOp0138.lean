/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Solutions.TbeOp2647

/-!
# Countable π-character or a copy of the Stone–Čech remainder

Nyikos's Related Problem (2) for Classic Problem I in Pearl, ed., *Problems from Topology
Proceedings* (2003), p. 70, agrees with the compact-space dichotomy in TBE-OP-2647.
The only additional spaces to check are finite nonempty Hausdorff spaces, where each
singleton is open. The equivalence with CH in TBE-OP-2647 uses Šapirovskiĭ's mapping theorem
and the weight obstruction to embedding the remainder in the Cantor cube of weight ℵ₁.

The independence certificate uses the set-theoretic sentence for CH. Its link to the
topological assertion is the equivalence in Lean's type theory in the ambient universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0138

open Set TopologyByExample.Forcing PearlTopologyProceedings1 PearlTopologyProceedings2

/-- The dichotomy for infinite compacta is equivalent to the one for nonempty compacta. -/
theorem iff_rudinB3 :
    PearlClassic1CompactCountablePiBaseOrBetaNat ↔
      RudinB3CompactContainsBetaNatRemainderOrCountablePiChar := by
  constructor
  · intro h X _ hX hc ht
    rcases finite_or_infinite X with hfin | hinf
    · obtain ⟨x⟩ := hX
      refine Or.inr ⟨x, Sapirovskii.topPiCharacterAt_le_aleph0_iff.mpr
        ⟨{({x} : Set X)}, ⟨?_, ?_⟩, countable_singleton _⟩⟩
      · rintro U (rfl : U = {x})
        exact ⟨isOpen_discrete _, singleton_nonempty _⟩
      · exact fun _ _ hx ↦ ⟨{x}, mem_singleton _, singleton_subset_iff.mpr hx⟩
    · exact (h X hinf hc ht).symm
  · exact fun h X _ _ hc ht ↦ (h X inferInstance hc ht).symm

/-- The infinite compact-space dichotomy holds exactly under the continuum hypothesis. -/
theorem iff_ch :
    PearlClassic1CompactCountablePiBaseOrBetaNat ↔ Cardinal.continuum.{0} = Cardinal.aleph 1 :=
  iff_rudinB3.trans TbeOp2647.iff_ch

/-- The sentence for CH represents the dichotomy in the ambient universe and is true
in one countable transitive model of ZFC and false in another. -/
def independentOfZFC : IndependentOfZFC PearlClassic1CompactCountablePiBaseOrBetaNat :=
  TbeOp2647.independentOfZFC.congr iff_rudinB3.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0138
