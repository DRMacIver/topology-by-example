/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Study
public import TopologyByExample.Theorems.ScottGames.ScottGame.Split
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Operators.SumExtendedTransfers
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.Compactness

/-!
# How the remaining W-space profiles are decided

All twenty-four coordinates are conjunctions under binary sums.
For forty-eight of the candidates only one bit changes from an old
witness. Take the sum with the suitable complete lattice. Four more
profiles come directly from the nonsober example and one is T₁.
The fifteen other candidates all violate the compact-open theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open TopologyByExample.SetTheory TopologyByExample.Forcing
open scoped Cardinal

namespace TopologyByExample.ScottGame.Study

variable {r v : List Prop}

/-- Coordinatewise conjunction, including the T₀ ambient condition. -/
theorem Realized.sum (hr : Realized r) (hv : Realized v) :
    Realized (List.zipWith And r v) := by
  obtain ⟨X, _, _, rfl⟩ := hr
  obtain ⟨Y, _, _, rfl⟩ := hv
  refine ⟨X ⊕ Y, inferInstance, inferInstance, ?_⟩
  simp only [values, List.zipWith_cons_cons, List.zipWith_nil_left, tdSpace_sum_iff,
    t1Space_sum_iff, kcSpace_sum_iff, t2Space_sum_iff, dSpace_sum_iff, wellFilteredSpace_sum_iff,
    soberSpace_sum_iff, alexandrovDiscrete_sum_iff, scottTopologySpace_sum_iff, bSpace_sum_iff,
    cSpace_sum_iff, coreCompactSpace_sum_iff, compactSpace_sum_iff, locallyCompactSpace_sum_iff,
    prespectralSpace_sum_iff, coherentSpace_sum_iff, noetherianSpace_sum_iff,
    zeroDimensionalSpace_sum_iff, CompactHausdorff.sum_finite_iff, countable_sum_iff,
    firstCountableTopology_sum_iff, secondCountableTopology_sum_iff, baireSpace_sum_iff,
    SumExtendedTransfers.wSpace_sum_iff]

/-- The compact-open basis obstruction holds in ZFC. Coordinates are zero-based. -/
theorem compact_open_exclusion (hs : r.getD 8 False) (hp : r.getD 14 False)
    (hw : r.getD 23 False) (hf : ¬r.getD 20 False) : ¬Realized r := by
  rintro ⟨X, _, _, rfl⟩
  have : ScottTopologySpace X := hs
  have : PrespectralSpace X := hp
  have : WSpace X := hw
  exact hf (first_of_compact_open (X := X))

theorem ma_exclusion (ma : MartinsAxiomKappa ℵ₁)
    (hs : r.getD 8 False) (hc : r.getD 11 False) (hw : r.getD 23 False)
    (hf : ¬r.getD 20 False) : ¬Realized r := by
  rintro ⟨X, _, _, rfl⟩
  have : ScottTopologySpace X := hs
  have : CoreCompactSpace X := hc
  have : WSpace X := hw
  exact hf (first_countable_core (X := X) ma)

variable {d w s k l c b : Prop}

/-- In the non-core-compact profiles use the unrestricted system. -/
theorem noncore (h : Realized (scottRow d w s False k False c True b)) :
    Realized (scottRow d w s False k False c False b) := by
  simpa [latticeRow, scottRow] using h.sum plain

/-- With core-compactness, the masked system works assuming a Luzin set. -/
theorem core (hl : ExistsLuzinSet) (h : Realized (scottRow d w s True k l c True b)) :
    Realized (scottRow d w s True k l c False b) := by
  simpa [latticeRow, scottRow] using h.sum (lattice hl)

/-- The hypotheses have the same cardinal arithmetic on both sides. -/
def coreSplit (h : Realized (scottRow d w s True k l c True b)) :
    SplitByConsistentHypotheses (¬Realized (scottRow d w s True k l c False b)) :=
  split (fun ma ↦ ma_exclusion ma trivial trivial trivial id) fun hl hn ↦ hn (core hl h)

/-- The four rows with the genuinely nonsober locally compact Scott dcpos. -/
def nonsoberSplit (k b : Prop) :
    SplitByConsistentHypotheses (¬Realized (nonsoberRow k b)) :=
  split (fun ma ↦ ma_exclusion ma trivial trivial trivial id) fun hl hn ↦ hn (nonsober hl k b)

end TopologyByExample.ScottGame.Study
