/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Diagram.Null
public import TopologyByExample.Forcing.Cichon.Diagram.IdealValue
public import TopologyByExample.Forcing.Cichon.Category.Category
public import TopologyByExample.Forcing.Cichon.Preparation.Varying
public import TopologyByExample.Forcing.Cichon.Diagram.Diagram

/-!
# Cichoń’s maximum without large cardinals

The nine equalities are stated using the full null and meagre ideals,
eventual domination, and equality of reals. Their quantifiers range over
names for sets and partial enumerations. The final theorem uses a ccc
forcing poset from the existing forcing library and computes the truth
value in its regular open completion.

The parameter hypotheses are those of Goldstern, Kellner, Mejía and
Shelah, *Cichoń's maximum without large cardinals*, Theorem 3.1.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Cardinal Preparation Thinning

namespace Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

open BooleanRelation BooleanCategory

/-- The conjunction, in order, of additivity and covering for null sets,
the bounding number, uniformity and covering for meagre sets, the dominating
number, uniformity and cofinality for null sets, and the continuum. -/
def statement (B : Type u) [CompleteBooleanAlgebra B] (p : Targets.{u} 4) : B :=
  minimumValue setEq (dual (@nullSubset B _)) (p.b 0) ⊓
  minimumValue setEq (@inNull B _) (p.b 1) ⊓
  minimumValue realEq (dual (@rel B _ 2)) (p.b 2) ⊓
  minimumValue realEq (dual (@membership B _)) (p.b 3) ⊓
  minimumValue setEq (@membership B _) (p.d 3) ⊓
  minimumValue realEq (@rel B _ 2) (p.d 2) ⊓
  minimumValue bitsEq (dual (@inNull B _)) (p.d 1) ⊓
  minimumValue setEq (@nullSubset B _) (p.d 0) ⊓
  minimumValue realEq (@realEq B _) p.c

variable {p : Targets.{u} 4}

/-- A calculation on the four relations gives the full ideal statement. -/
theorem Forces.statement_eq_top (h : Forces B p) (hc : BooleanCCC B) : statement B p = ⊤ := by
  let _ : Nonempty (NullSet B) := ⟨nullBasis.point default⟩
  let _ : Nonempty (MeagreSet B) := ⟨meagreBasis.point default⟩
  have hv := (h.value_eq_top hc).ge
  have hd i := (p.uncountable i).trans_le (p.le i)
  have hb : (⊤ : B) ≤ minimumValue realEq (dual (rel 2)) (p.b 2) :=
    hv.trans ((inf_le_left.trans inf_le_left).trans (iInf_le _ 2))
  have hdom : (⊤ : B) ≤ minimumValue realEq (rel 2) (p.d 2) :=
    hv.trans ((inf_le_left.trans inf_le_right).trans (iInf_le _ 2))
  have hcont : (⊤ : B) ≤ minimumValue realEq realEq p.c := hv.trans inf_le_right
  simp only [statement, inf_eq_top_iff]
  repeat' apply And.intro
  · exact dual_inclusion_minimum hc (p.uncountable 0) h.add_null
  · exact member_minimum hc (p.uncountable 1) h.cov_null
  · exact top_unique hb
  · exact meagreBasis.dual_member_minimum hc (p.uncountable 3) h.nonMeagre
  · exact member_minimum hc (hd 3) h.covMeagre
  · exact top_unique hdom
  · exact nullBasis.dual_member_minimum hc (hd 1) h.non_null
  · exact inclusion_minimum hc (hd 0) h.cof_null
  · exact top_unique hcont

/-- Theorem 3.1 in Boolean-valued semantics, using just the arithmetic
of the targets. The auxiliary sizes are chosen as in Remark 3.5. -/
theorem maximum_poset (p : Targets.{u} 4) :
    ∃ P : ForcingPoset (Set.univ : Set ZFSet.{u}), HasCCC Set.univ P ∧
      BooleanCCC P.SmallValues ∧ Nontrivial P.SmallValues ∧ statement P.SmallValues p = ⊤ := by
  obtain ⟨B, _, hB, hc, h⟩ := maximum p
  obtain ⟨hp, hv⟩ := h.poset hc
  let e := BooleanForcing.smallIso B
  let f : CompleteLatticeHom (BooleanForcing.poset B).SmallValues B := e
  have h' := hc.of_embedding f e.injective
  exact ⟨_, hp, h', e.toEquiv.nontrivial, hv.statement_eq_top h'⟩

/-- The same monotone family of 512 subalgebras works for the
formulation using arbitrary names for ideal members and families. -/
theorem patterns (ch : (𝔠 : Cardinal.{u}) = ℵ₁) :
    ∃ (B : Type u) (_ : CompleteBooleanAlgebra B),
      Nontrivial B ∧ BooleanCCC B ∧ ∃ F : Pattern 4 ↪ CompleteSubalgebra B,
        StrictMono F ∧ ∀ e, ∃ p : Targets.{u} 4, p.Matches e ∧ statement (F e) p = ⊤ := by
  obtain ⟨B, _, hB, hc, F, hm, hf⟩ := pattern_diagram ch
  exact ⟨B, inferInstance, hB, hc, F, hm, fun e =>
    ⟨_, Pattern.matches_targets e (Or.inr ch), (hf e).values.statement_eq_top ((F e).ccc hc)⟩⟩

end Cichon

end TopologyByExample.Forcing
