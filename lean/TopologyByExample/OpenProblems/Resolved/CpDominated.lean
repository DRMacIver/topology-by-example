/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpIdeal
import TopologyByExample.OpenProblems.Resolved.CpBernstein
import Mathlib.Analysis.Real.Cardinality

/-!
# A dominated interval function space on a Lindelöf domain

For Problems 93 and 94 of V. V. Tkachuk, *Cp-theory in 2022*, Questions and
Answers in General Topology 41 (2023), pp. 127–128.

The one-point Lindelöfization of the discrete reals has a non-Lindelöf
interval function space. Its compact pieces with countable supports can
be indexed monotonically by compact subsets of a Bernstein set.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.CpIdeal

private def countableIdeal : Sys ℝ where
  small A := A.Countable
  count _ h := h
  mono h hs := hs.mono h
  union ha hb := ha.union hb
  iunion _ h := countable_iUnion h
  proper := not_countable_univ

/-- TBE-OP-3164. Domination by a second-countable space does not force
the Lindelöf Σ-property, even over a Lindelöf domain. -/
public theorem op3164 : ¬ TkachukLindelofCpISecondCountableDominatedImpliesLindelofSigma := by
  intro h
  obtain ⟨D, hD, hm, hc⟩ := pieces countableIdeal
  exact CpBernstein.not_sigma (not_lindelof countableIdeal)
    (h (X countableIdeal) inferInstance (lindelof countableIdeal fun _ h ↦ h)
      (CpBernstein.dom D hD hm hc))

/-- TBE-OP-1085. The same counterexample refutes the unrestricted implication. -/
public theorem op1085 : ¬ TkachukCpISecondCountableDominatedImpliesLindelofSigma :=
  fun h ↦ op3164 fun X _ hx _ hd ↦ h X hx hd

end TopologyByExample.OpenProblems.Resolved.CpIdeal
