/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CohenEscape
public import TopologyByExample.OpenProblems.Resolved.EscapeCones.Order
import TopologyByExample.Axioms.CichonDiagram

/-!
# A compact sequential space of order ω₁ in the Cohen extension

Use both consequences of the same hypothesis. Stationary escape gives
the compactum, and the covering number of the meagre ideal ensures that
the continuum exceeds ℵ₁.

The consistency of this conjunction is due to M. Á. Gaspar-Arreola, F. Hernández-Hernández and
M. Hrušák, *Scattered spaces from weak diamonds*, Israel J. Math. 225 (2018), 427–449. The
construction here extends Deklan Webster's cone systems instead.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.Forcing TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.EscapeCones

/-- TBE-OP-2183. Realise sequential order ω₁ while CH fails. -/
public theorem op2183 (h : CohenEscape.Hypothesis) :
    CompactaAndHomogeneity.DowCompactSequentialOrderOmega1NotCh := by
  obtain ⟨X, t, hc, ht, -, hs, hr⟩ :=
    realizes (CohenEscape.consequences h).1 le_rfl
  exact ⟨(h.2.trans_le meagreCoveringNumber_le_continuum).ne',
    X, t, hc, ht, hs, uncountable hr⟩

end TopologyByExample.OpenProblems.Resolved.EscapeCones
