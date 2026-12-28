/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsCrossing
import TopologyByExample.Theorems.SpreadLindelofPFA
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer067
import TopologyByExample.Theorems.EngelkingIntegration

/-!
# Compact subspaces over domains of countable spread under PFA

By Todorčević's exclusion of S-spaces, a regular domain of countable
spread is hereditarily Lindelöf. The finite block argument gives the
metrizable compacta conclusion of Okunev and Reznichenko, Topology
Proceedings 31 (2007), Theorem 1.8, here without a separability assumption
on the compactum and with the stronger condition on the domain.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SelectCp

open TkachukCpOpenProblems

variable {X : Type} [TopologicalSpace X] [T35Space X]

private theorem countable (h : SetTheory.PFA) (hs : topSpread X ≤ ℵ₀) :
    HereditarilyLindelofSpace X := by
  have : CountableSpread X := ⟨fun _ hd ↦ Solutions.TbeOp0179.countable_of_isDiscrete hs hd⟩
  exact NoS.pfa_regular h

omit [T35Space X] in
private theorem spread [SecondCountableTopology X] : topSpread X ≤ ℵ₀ := by
  have : HereditarilySeparableSpace X := ⟨fun _ ↦ inferInstance⟩
  unfold topSpread
  apply csSup_le'
  rintro _ ⟨D, hd, rfl⟩
  exact Cardinal.le_aleph0_iff_set_countable.mpr
    (countableSpread_of_hereditarilySeparable.out D hd)

/-- Under PFA compact subspaces over hereditarily Lindelöf domains
are hereditarily separable even without initial separability. -/
theorem op2314 : SetTheory.PFA →
    HereditarilyLindelofCpSeparableCompactaHereditarilySeparable := by
  intro h X _ _ _ K hk _
  have := second h hk
  exact ⟨fun _ ↦ inferInstance⟩

/-- Separability over hereditarily Lindelöf domains. -/
theorem op1103 : SetTheory.PFA → HereditarilyLindelofCpCompactaSeparable := by
  intro h X _ _ _ K hk
  have := second h hk
  infer_instance

/-- Countable spread over hereditarily Lindelöf domains. -/
theorem op1464 : SetTheory.PFA → HereditarilyLindelofCpCompactaCountableSpread := by
  intro h X _ _ _ K hk
  have := second h hk
  exact spread

/-- Countable spread over domains of countable spread. -/
theorem op1884 : SetTheory.PFA → CountableSpreadCpCompactaCountableSpread := by
  intro h X _ ht hs
  exact op1464 h X ht (countable h hs)

/-- Separability over domains of countable spread. -/
theorem op1885 : SetTheory.PFA → CountableSpreadCpCompactaSeparable := by
  intro h X _ ht hs
  exact op1103 h X ht (countable h hs)

end TopologyByExample.OpenProblems.Resolved.SelectCp
