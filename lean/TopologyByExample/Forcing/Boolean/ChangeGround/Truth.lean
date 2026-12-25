/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Evaluation

/-!
# Internal Boolean truth values of the original forcing language

The conditions forcing a given formula form an internal regular open.
Membership in the code is the original forcing predicate. Its image
under the homomorphism associated to a generic filter is the truth of
the formula on the evaluated names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

variable {M N L : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel L]
  {P Q R : ForcingPoset M} {p q s t : ZFSet.{u}}

variable (P) (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}

/-- The actual set of conditions forcing a formula with these parameters. -/
def truthCode (P : ForcingPoset M) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => Forces P φ p ρ) P.P

theorem mem_truthCode : p ∈ P.truthCode φ ρ ↔ Forces P φ p ρ :=
  mem_sep.trans ⟨And.right, fun he => ⟨he.mem_P, he⟩⟩

theorem truthCode_mem (hm : ∀ n, ρ n ∈ M) : P.truthCode φ ρ ∈ M :=
  TransitiveModel.sep_mem_of_definable (definable1_forces P φ hm) P.P_mem

/-- The forcing predicate is fixed by regularisation. -/
theorem hull_truthCode : P.hull (P.truthCode φ ρ) = P.truthCode φ ρ := by
  ext p
  rw [mem_hull, mem_truthCode]
  constructor
  · rintro ⟨hp, hd⟩
    apply Forces.of_dense hp
    intro q hq hqp
    obtain ⟨r, hr, t, ht, htq, htr⟩ := hd q hq hqp
    exact ⟨t, ht, htq, ((P.mem_truthCode φ).mp hr).mono htr⟩
  · intro hf
    exact ⟨hf.mem_P, fun q _ hqp =>
      ⟨p, (P.mem_truthCode φ).mpr hf, Compat.of_le hqp⟩⟩

/-- An internal Boolean truth value of a pure set-theory formula in the
given environment. The environment need not itself be coded as a sequence. -/
def truthValue (hm : ∀ n, ρ n ∈ M) : P.completion :=
  ⟨_, P.generatedValue_mem (P.truthCode_mem φ hm)⟩

variable (hm : ∀ n, ρ n ∈ M)

theorem openCode_truthValue : P.openCode (P.truthValue φ hm).val = P.truthCode φ ρ := by
  rw [truthValue, openCode_generatedValue, hull_truthCode]

theorem atCondition_le_truthValue (hp : p ∈ P.P) :
    P.atCondition hp ≤ P.truthValue φ hm ↔ Forces P φ p ρ := by
  change RO.principal (P.cond p hp) ≤ (P.truthValue φ hm).val ↔ _
  rw [RO.principal_le_iff, ← mem_openCode hp, openCode_truthValue, mem_truthCode]

theorem truthValue_eq_top_iff :
    P.truthValue φ hm = ⊤ ↔ Forces P φ P.one ρ := by
  rw [← P.atCondition_le_truthValue φ hm P.one_mem_P]
  refine ⟨fun he => he.symm ▸ le_top, fun h => ?_⟩
  apply top_unique
  change (⊤ : P.Values) ≤ (P.truthValue φ hm).val
  apply RO.le_iff.mpr
  intro p _
  exact RO.mem_of_le (show p ≤ P.cond _ P.one_mem_P from le_one' (OrderDual.ofDual p).property)
    (RO.principal_le_iff.mp h)

/-- The truth lemma expressed by the Boolean homomorphism of a generic filter. -/
theorem point_truthValue (hn : ∀ n, IsName P.P (ρ n)) {G : Set ZFSet.{u}}
    (hg : IsGeneric P G) :
    hg.point (P.truthValue φ hm) ↔ Realize (genericExtension M P.P G) φ (val G ∘ ρ) := by
  rw [IsGeneric.point_apply, hits, openCode_truthValue, truth_lemma hg φ hm hn]
  exact exists_congr fun _ => and_congr_right fun _ => P.mem_truthCode φ

end TopologyByExample.Forcing.ForcingPoset
