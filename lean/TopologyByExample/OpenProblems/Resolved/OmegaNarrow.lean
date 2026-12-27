/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.Theorems.OmegaNarrow.Obstruction

/-!
# Tkachenko's embedding question for ω-narrow P-groups

The counterexample uses finite-to-one coherent functions on the countable ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.OmegaNarrow

open TopologyByExample.OmegaNarrow

/-- An ω-narrow P-group need not embed in any ℝ-factorizable P-group (TBE-OP-3969). -/
theorem refuted :
    ¬ RecentProgress2.TkachenkoOmegaNarrowPGroupEmbedsInRFactorizablePGroup := by
  intro h
  obtain ⟨H, _, _, φ, _, _, hR, hP, he⟩ := h G inferInstance inferInstance
    ⟨inferInstance, fun U ho h1 ↦ countable_cover U (ho.mem_nhds h1)⟩
    (fun U ho ↦ PSpace.isOpen_iInter U ho)
  have : PSpace H := ⟨fun _ hs ↦ by
    obtain ⟨U, ho, rfl⟩ := hs.eq_iInter_nat
    exact hP U ho⟩
  exact not_embedding hR φ he

end TopologyByExample.OpenProblems.Solutions.OmegaNarrow
