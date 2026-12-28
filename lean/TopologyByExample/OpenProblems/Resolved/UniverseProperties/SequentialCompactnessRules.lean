/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.OpenProblems.Resolved.FrontierConsequences
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer045
import TopologyByExample.OpenProblems.Resolved.UniverseRules
import TopologyByExample.Theorems.UniverseProperties.TowerTreeFamily

/-!
# Topological properties of universes: sequential compactness and cardinality of compacta

Rules with conclusion `T`, `V` or `I` or the negation of one of them: compacta with at most `𝔠`
points are sequentially compact (`T`), separable sequentially compact compacta have at most `𝔠`
points (`V`), and every infinite compactum contains `βℕ`, a point of countable `π`-character or a
nontrivial convergent sequence (`I`). A theorem is named after its rule.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniverseProperty

open CardinalCharacteristics OpenProblems.Solutions UniversePrinciple

/-! ### The property `T` -/

/-- Rule `tower-number-continuum => T`. -/
theorem TC_imp_T (h : TC) : T := fun _ _ _ _ hX ↦
  CompactHausdorff.towerNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact h hX

/-- Rule `splitting-number-aleph-one, continuum-power-aleph-one => ~T`. -/
theorem splittingNumber_eq_and_two_pow_aleph_one_eq_imp_not_T (hs : splittingNumber = ℵ₁)
    (hc : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) : ¬T := fun h ↦ by
  have := (T_iff_library.mp h).lt_two_pow_splittingNumber
  rw [hs, hc] at this
  exact this.false

/-- Rule `X => T`. -/
theorem X_imp_T (h : X) : T := T_iff_library.mpr
  (TopologicalAlternatives.of_continuum_lt_two_pow_aleph_one (X_iff.mp h)).2

/-! ### The property `V` -/

/-- Rule `cohen-two-columns => V`. -/
theorem CT_imp_V (h : CT) : V :=
  OpenProblems.UniverseRules.not_op4999_iff.mp (FrontierConsequences.not_op4999 h)

/-- Rule `tower-number-continuum => ~V`. -/
theorem TC_imp_not_V (h : TC) : ¬V := not_separableSeqCompactCardinality_of_towerNumber_eq h

/-- Rule `X => ~V`. -/
theorem X_imp_not_V (h : X) : ¬V := not_separableSeqCompactCardinality_of_lt_two_pow (X_iff.mp h)

/-- Rule `diamond => ~V`. -/
theorem Dia_imp_not_V (h : Dia) : ¬V :=
  not_separableSeqCompactCardinality_of_ch (OrdinalCombinatorics.Diamond.continuum_hypothesis h)

/-! ### The property `I` -/

/-- Rule `BN => I`. -/
theorem BN_imp_I (h : BN) : I := TbeOp0562.of_ch (BN_iff.mp h)

/-- Rule `splitting-number-aleph-one, ~ch => ~I`. -/
theorem splittingNumber_eq_and_not_ch_imp_not_I (hs : splittingNumber = ℵ₁)
    (hn : ¬(𝔠 : Cardinal.{0}) = ℵ₁) : ¬I := TbeOp0562.not_of_small_splitting hs hn

/-- Rule `D, ~BN => ~I`. -/
theorem D_and_not_BN_imp_not_I (hd : D) (hb : ¬BN) : ¬I :=
  splittingNumber_eq_and_not_ch_imp_not_I (D_iff.mp hd) fun h ↦ hb (BN_iff.mpr h)

end TopologyByExample.UniverseProperty

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-! ### Splitting columns and tower families -/

/-- Rule `SC => V`. -/
theorem SC_imp_V (h : SC) : V := V_iff_library.mpr h.separableSeqCompactCardinality

/-- Rule `TF => ~V`: a large tower family gives a separable sequentially compact compactum of
cardinality above the continuum. -/
theorem TF_imp_not_V (h : TF) : ¬V :=
  fun hV ↦ h.not_separableSeqCompactCardinality (V_iff_library.mp hV)

/-- Rule `TT => ~V`. -/
theorem TT_imp_not_V (h : TT) : ¬V := TF_imp_not_V (ExistsTowerTree.largeTowerFamily h)

end TopologyByExample.UniversePrinciple
