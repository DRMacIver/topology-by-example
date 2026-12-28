/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Forcing.Ambient.Cardinals
public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Sentences.Cardinals

/-!
# Faithfulness and Relative Consistency of GCH

Extracted from `TopologyByExample.Cardinals.GchConsistency` so that consumers of
`gchConsistentWithZFC` depend only on Gödel's constructible model `L`
(`Forcing.AxiomConsistency`) and not on the Bucket B / Bucket D forcing chains.

* `gchIn_univ_iff`: `GCHIn (Set.univ : Set ZFSet.{0}) ↔ GCH.{0}`.
* `satisfies_gchSentence_univ_iff`:
  `Satisfies (Set.univ : Set ZFSet.{0}) gchSentence ↔ GCH.{0}`.
* `gchConsistentWithZFC : ConsistentWithZFC GCH.{0}`.

This file was written by Gemini (Google's AI model) and refactored by Antigravity
(Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal
open TopologyByExample.Forcing

namespace TopologyByExample.Cardinals

/-- `ω.toZFSet = ZFSet.omega` at universe `0`. -/
private theorem omega0_toZFSet_eq : (ω : Ordinal.{0}).toZFSet = ZFSet.omega.{0} := by
  rw [← alephNatIn_zero (M := (Set.univ : Set ZFSet.{0})), alephNatIn_univ, Nat.cast_zero,
    Ordinal.omega_zero]

/-- In `Set.univ`, every initial ordinal `κ.ord.toZFSet` is an internal cardinal. -/
private theorem isCardinalIn_univ_ord_toZFSet (κ : Cardinal.{0}) :
    IsCardinalIn (Set.univ : Set ZFSet.{0}) κ.ord.toZFSet := by
  refine ⟨ZFSet.isOrdinal_toZFSet _, fun α hα hInj => ?_⟩
  obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hα
  rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Ordinal.card_toZFSet,
    Cardinal.card_ord] at hInj
  exact not_lt.mpr hInj (Cardinal.lt_ord.mp ho)

/-- The Generalized Continuum Hypothesis computed in the ambient universe `ZFSet.{0}` is
`TopologyByExample.Cardinals.GCH.{0}`. -/
theorem gchIn_univ_iff :
    GCHIn (Set.univ : Set ZFSet.{0}) ↔ GCH.{0} := by
  constructor
  · intro hGCH κ hκ
    have hOrdSub : ZFSet.omega.{0} ⊆ κ.ord.toZFSet := by
      rw [← omega0_toZFSet_eq, Ordinal.toZFSet_subset_toZFSet_iff, ← Cardinal.ord_aleph0]
      exact Cardinal.ord_le_ord.mpr hκ
    have hInj := hGCH κ.ord.toZFSet (Set.mem_univ _) (isCardinalIn_univ_ord_toZFSet κ) hOrdSub
    rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, cardSuccIn_univ,
      Ordinal.card_toZFSet, Ordinal.card_toZFSet, Cardinal.card_ord, Cardinal.card_ord] at hInj
    exact le_antisymm hInj (Order.succ_le_of_lt (Cardinal.cantor κ))
  · intro hGCH κ _ _ hWκ
    have hInf : (ℵ₀ : Cardinal.{0}) ≤ ZFSet.card κ := by
      have hInj : HasInjectionIn (Set.univ : Set ZFSet.{0}) ZFSet.omega.{0} κ :=
        hasInjectionIn_of_subset (Set.mem_univ _) hWκ
      rwa [hasInjectionIn_univ_iff, card_omega] at hInj
    rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, cardSuccIn_univ,
      Ordinal.card_toZFSet, Cardinal.card_ord]
    exact (hGCH (ZFSet.card κ) hInf).le

/-- The closed sentence `gchSentence`, read in `ZFSet.{0}`, says `GCH.{0}`. -/
theorem satisfies_gchSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) gchSentence ↔ GCH.{0} :=
  satisfies_gchSentence_iff.trans gchIn_univ_iff

/-- `GCH.{0}` is expressed in `ZFSet.{0}` by `gchSentence`, which holds in a countable transitive
model of ZFC (the constructible model `L`). -/
def gchConsistentWithZFC : ConsistentWithZFC GCH.{0} where
  sentence := gchSentence
  isSentence := isSentence_gchSentence
  faithful := satisfies_gchSentence_univ_iff
  model :=
    let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{0}
    ⟨M, satisfies_gchSentence_iff.mpr hGCH⟩

end TopologyByExample.Cardinals
