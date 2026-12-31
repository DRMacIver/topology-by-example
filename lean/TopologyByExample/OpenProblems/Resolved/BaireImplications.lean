/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.Forcing.Constructible.Condensation
import TopologyByExample.OpenProblems.Resolved.IrresolvableBaire
import TopologyByExample.Theorems.PseudocompactBaire

/-!
# Three applications of resolvability under constructibility

If every set is constructible, every crowded Baire space is resolvable. This rules out both
premises in the questions of Kalapodi and Tzannes, and rules out a crowded irresolvable
pseudocompact Tychonoff space. We use the consequence of Kunen, Szymański and Tall formalized
by Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.BaireImplications

open Forcing IrresolvableBaire

/-- Under constructibility there is no crowded regular irresolvable Baire space, so the
implication asking for a normal example holds vacuously. -/
public theorem op1718 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    QagtPartQ2.KalapodiTzannesRegularToNormalIrresolvableBaire := by
  rintro ⟨X, _, _, _, _, hc, hr, _⟩
  exact (hr (isResolvableSpace_of_axL hL hc)).elim

/-- The analogous implication from Hausdorff to regular also holds vacuously in L. -/
public theorem op2137 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    QagtPartQ2.KalapodiTzannesHausdorffToRegularIrresolvableBaire := by
  rintro ⟨X, _, _, _, hc, hr, _⟩
  exact (hr (isResolvableSpace_of_axL hL hc)).elim

/-- Under constructibility every crowded pseudocompact Tychonoff space is resolvable. -/
public theorem op2537 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ¬ CardinalInvariantsAndPartitions.ComfortTychonoffPseudocompactIrresolvable := by
  rintro ⟨X, _, _, _, _, hc, hr⟩
  have := PseudocompactSpace.baireSpace_of_completelyRegularSpace (X := X)
  exact hr (isResolvableSpace_of_axL hL hc)

end TopologyByExample.OpenProblems.Resolved.BaireImplications
