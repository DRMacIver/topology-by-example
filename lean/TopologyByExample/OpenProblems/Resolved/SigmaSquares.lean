/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.BadRows
import TopologyByExample.OpenProblems.Resolved.MoscowRows
import TopologyByExample.OpenProblems.Resolved.SigmaMoscow
import TopologyByExample.OpenProblems.Resolved.SigmaNoExtension

/-!
# A countably tight group whose square fails real-valued extension

We use the definition of PT in RecentProgress2 for problems 3961, 4186
and 4187. These ask for extension to the Gδ-closure in a Raĭkov completion.
For 2800 the target is extension across arbitrary Gδ-dense group embeddings.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.Amplifier

/-- The underlying countably tight group and the two failures of extension. -/
public theorem counterexample :
    ∃ (H : Type) (_ : CommGroup H) (_ : TopologicalSpace H),
      IsTopologicalGroup H ∧ T2Space H ∧ CountablyTightSpace H ∧
        ¬ RecentProgress2.IsPTGroup (H × H) ∧ ¬ IsStrongPTGroup (H × H) := by
  obtain ⟨G, I, _, _, _, _, _, h⟩ := bad_example
  exact ⟨G × S I, inferInstance, inferInstance, inferInstance, inferInstance, tight,
    not_pt_extension h, h.not_strong⟩

/-- TBE-OP-3961. A countably tight group can have a non-PT square. -/
public theorem op3961 : ¬ RecentProgress2.ArhangelskiiCountablyTightGroupSquarePT := by
  obtain ⟨G, _, _, hg, ht, hc, hn, -⟩ := counterexample
  exact fun h ↦ hn (h G hg ht hc)

/-- TBE-OP-2800. The square also fails the strong PT property. -/
public theorem op2800 : ¬ CountablyTightGroupSquareStrongPT := by
  obtain ⟨G, _, _, hg, ht, hc, -, hn⟩ := counterexample
  exact fun h ↦ hn (h G hg ht hc)

/-- TBE-OP-1938. A Moscow square would satisfy real-valued extension. -/
public theorem op1938 : ¬ CountablyTightGroupSquareMoscow := by
  intro h
  obtain ⟨G, _, _, hg, ht, hc, hn, -⟩ := counterexample
  exact hn (pt_of_moscow (h G hg ht hc))

/-- TBE-OP-3239. Countable g-tightness of the square would imply Moscow. -/
public theorem op3239 : ¬ CountablyTightGroupSquareCountableGTightness := no_g op1938

/-- TBE-OP-3964. The two-factor case already fails. -/
public theorem op3964 : ¬ RecentProgress2.ArhangelskiiProductCountablyTightGroupsMoscow :=
  no_product op1938

/-- TBE-OP-4186. A Moscow group with a non-PT square in ZFC. -/
public theorem op4186 : ¬ RecentProgress2.ArhangelskiiMoscowGroupSquareIsPT := by
  obtain ⟨G, _, _, hg, ht, _, hn, -⟩ := counterexample
  exact fun h ↦ hn (h G hg ht moscow_of_tight)

/-- TBE-OP-4187. A PT group with a non-PT square in ZFC. -/
public theorem op4187 : ¬ RecentProgress2.ArhangelskiiPTGroupSquareIsPT := by
  obtain ⟨G, _, _, _, _, _, hn, -⟩ := counterexample
  exact fun h ↦ hn (h G (pt_of_moscow moscow_of_tight))

end TopologyByExample.OpenProblems.Resolved.Amplifier
