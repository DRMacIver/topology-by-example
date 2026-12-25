/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Truth
public import TopologyByExample.Forcing.Boolean.ChangeGround.Joins

/-!
# Boolean semantics of connectives and quantifiers

Conjunction and negation are Boolean operations. The existential
truth value is the join over all names in the ground, even when the
whole collection of witnesses is too large to be a ground set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

variable {M N L : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel L]
  {P Q R : ForcingPoset M} {p q s t : ZFSet.{u}}

variable (P) (φ ψ : ZFFormula) {ρ : ℕ → ZFSet.{u}} (hm : ∀ n, ρ n ∈ M)

theorem truthValue_and :
    P.truthValue (.and φ ψ) hm = P.truthValue φ hm ⊓ P.truthValue ψ hm := by
  apply Subtype.ext
  apply P.openCode_injective
  change P.openCode _ = P.openCode ((P.truthValue φ hm).val ⊓ (P.truthValue ψ hm).val)
  rw [openCode_inf, openCode_truthValue, openCode_truthValue, openCode_truthValue]
  ext p
  rw [mem_inter, mem_truthCode, mem_truthCode, mem_truthCode]
  rfl

theorem truthValue_not :
    P.truthValue (.not φ) hm = (P.truthValue φ hm)ᶜ := by
  apply Subtype.ext
  apply P.openCode_injective
  change P.openCode _ = P.openCode (P.truthValue φ hm).valᶜ
  rw [openCode_compl, openCode_truthValue, openCode_truthValue]
  ext p
  rw [mem_sep, mem_truthCode, Forces]
  refine and_congr_right fun _ =>
    ⟨fun h q hq he => h q he.mem_left he ((P.mem_truthCode φ).mp hq), ?_⟩
  exact fun h q _ he hf => h q ((P.mem_truthCode φ).mpr hf) he

omit [TransitiveModel M] in
theorem envCons_in {x : ZFSet.{u}} (hx : x ∈ M) (hm : ∀ n, ρ n ∈ M) :
    ∀ n, envCons x ρ n ∈ M
  | 0 => hx
  | n + 1 => hm n

/-- Evaluate the body with an arbitrary ground name as the new parameter. -/
def witnessValue (x : {τ : ZFSet.{u} // τ ∈ M ∧ IsName P.P τ}) : P.completion :=
  P.truthValue φ (envCons_in x.property.1 hm)

/-- The existential truth value is the actual supremum in the ambient
complete algebra. Only names of the current ground occur in the join. -/
theorem truthValue_ex :
    (P.truthValue (.ex φ) hm).val = ⨆ x, (P.witnessValue φ hm x).val := by
  apply le_antisymm
  · apply RO.le_iff.mpr
    intro p hp
    have hf := (P.mem_truthCode (.ex φ)).mp
      ((P.openCode_truthValue (.ex φ) hm) ▸ (mem_openCode (OrderDual.ofDual p).property).mpr hp)
    rw [Forces] at hf
    apply RO.mem_of_dense
    intro q hq
    obtain ⟨r, hr, hrq, τ, ht, hn, he⟩ :=
      hf.2 _ (OrderDual.ofDual q).property hq
    refine ⟨P.cond r hr, hrq, ?_⟩
    apply RO.le_iff.mp (le_iSup (fun x => (P.witnessValue φ hm x).val) ⟨τ, ht, hn⟩)
    rw [← mem_openCode hr, witnessValue, openCode_truthValue, mem_truthCode]
    exact he
  · refine iSup_le fun x => openCode_subset_iff.mp ?_
    intro p hp
    rw [witnessValue, openCode_truthValue, mem_truthCode] at hp
    rw [openCode_truthValue, mem_truthCode, Forces]
    exact ⟨hp.mem_P, fun q hq he => ⟨q, hq, .refl hq,
      x.val, x.property.1, x.property.2, hp.mono he⟩⟩

theorem truthValue_ex_isLUB :
    IsLUB (Set.range (P.witnessValue φ hm)) (P.truthValue (.ex φ) hm) := by
  rw [internal_isLUB_iff, ← Set.range_comp, truthValue_ex]
  exact isLUB_iSup

end TopologyByExample.Forcing.ForcingPoset
