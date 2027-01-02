/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ExactBound
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductSentence
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Sentence
import TopologyByExample.Crosswalk.AssertDecl
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# A certificate for countable cofinality of the open splitting number

The sentence used in the certificate expresses the two bounds in
Cantor space and asks for countable cofinality. It is equivalent in
the ambient universe to the assertion about the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Exact

open Forcing Forcing.TransitiveModel

open Forcing.UniverseCode Forcing.FormulaMeta Forcing.ProductModel Set
open Forcing.TreePoset (Uniform)
open Cardinal hiding univ

theorem cofinal {κ : Cardinal.{0}} (h : κ.ord.cof = ℵ₀) :
    ∃ f, CountableCofinalityIn univ κ.ord.toZFSet f := by
  have hc : IsCardinalIn univ κ.ord.toZFSet := by
    refine ⟨ZFSet.isOrdinal_toZFSet _, fun a ha hi ↦ ?_⟩
    obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.1 ha
    rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Ordinal.card_toZFSet, card_ord] at hi
    exact (Cardinal.lt_ord.1 ho).not_ge hi
  rw [← Ordinal.cof_toType] at h
  obtain ⟨S, hS, he⟩ := Order.exists_cof_eq κ.ord.ToType
  obtain ⟨e⟩ := Cardinal.eq.1 (mk_nat.trans (he.trans h).symm)
  let g (n : ℕ) := (e n).val
  have : Nonempty κ.ord.ToType := ⟨g 0⟩
  have : NoMaxOrder κ.ord.ToType := (noTopOrder_iff_noMaxOrder _).1
    (Order.one_lt_cof_iff.1 (h.symm ▸ one_lt_aleph0))
  let c := UniverseCode.ord (rfl : κ.ord.toZFSet = _)
  refine ⟨_, hc, nat.isFunc_graph c g, fun i hi ↦ ?_⟩
  obtain ⟨a, rfl⟩ := (c.mem_iff i).1 hi
  obtain ⟨b, hb⟩ := exists_gt a
  obtain ⟨d, hd, hbd⟩ := hS b
  obtain ⟨n, hn⟩ := e.surjective ⟨d, hd⟩
  refine ⟨_, nat.mem n, ?_⟩
  rw [nat.apply_graph, show g n = d from congrArg Subtype.val hn]
  exact UniverseCode.ord_mem_ord.2 (hb.trans_le hbd)

/-- A splitting family of minimum size gives the witnesses in the full set universe. -/
theorem write (h : OpenSplittingCountableCofinality) :
    Statement (univ : Set ZFSet.{0}) := by
  have hn : {μ | ∃ B : Set (Set ℝ), IsOpenSplittingFamily B ∧ #B = μ}.Nonempty := by
    by_contra he
    unfold OpenSplittingCountableCofinality openSplittingNumber at h
    rw [Set.not_nonempty_iff_eq_empty.1 he, Cardinal.sInf_empty] at h
    simp at h
    exact aleph0_ne_zero h.symm
  obtain ⟨B, hb, he⟩ := csInf_mem hn
  let κ := openSplittingNumber.ord.toZFSet
  have hk : ZFSet.card κ = openSplittingNumber := by
    rw [Ordinal.card_toZFSet, card_ord]
  obtain ⟨f, hf⟩ := cofinal (κ := openSplittingNumber) h
  obtain ⟨U, hU⟩ := upper_line hb (hk.trans he.symm)
  exact ⟨κ, mem_univ _, f, mem_univ _, U, mem_univ _, hf, hU, lower_code hk⟩

private theorem uniform_settles : Uniform.{u} fun _ _ ρ ↦ Settles (ρ 0) (ρ 1) := by
  unfold Settles
  uform_auto [uniform_avoids]

private theorem uniform_lower : Uniform.{u} fun V _ ρ ↦ Lower V (ρ 0) := by
  unfold Lower
  uform_auto [uniform_settles, term_cantor]

theorem sentence : HasSentence.{u} fun V _ ↦ Statement V := by
  refine HasSentence.of_uniform ?_
  unfold Statement
  uform_auto [uniform_cofinal, uniform_split, uniform_lower]

/-- Direct certificate for the original question from a countable transitive model
with the splitting family and quiet points. -/
def certificate (h : ∃ M : CTM.{0}, HasSplitModel M.carrier) :
    ConsistentWithZFC OpenSplittingCountableCofinality where
  sentence := sentence.{0}.choose
  isSentence := sentence.{0}.choose_spec.1
  faithful := (sentence.{0}.choose_spec.2 Set.univ).trans ⟨read, write⟩
  model := by
    obtain ⟨M, hM⟩ := h
    exact ⟨M, (sentence.{0}.choose_spec.2 M.carrier).2 (statement hM)⟩

assert_standard_axioms certificate

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Exact
