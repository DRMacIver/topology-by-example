/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.CoidealDecide
public import TopologyByExample.Forcing.Mathias.Fusion

/-!
# Pure decisions in Mathias forcing

A hereditary property of conditions which passes from all one-step extensions to the condition
itself is decided by shrinking the infinite part of a condition. By shrinking the infinite part one
can also leave only countably many members of a given antichain compatible with the condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s A D W : ZFSet.{u}}

/-- A property which holds for a condition if it holds for all its one-step extensions. -/
def Joinable (N : Set ZFSet.{u}) (s A : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ t X, Node s A t → Cond N t X → X ⊆ A → (∀ k ∈ X, R (snoc t k) (tail (snoc t k) X)) → R t X

/-- A hereditary joinable property is decided by shrinking the infinite part. -/
theorem pure_decision (h : Cond N s A) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (hs : Hereditary N s A R) (hj : Joinable N s A R) :
    ∃ B, Cond N s B ∧ B ⊆ A ∧ (R s B ∨ ∀ t X, Node s B t → Cond N t X → X ⊆ B → ¬ R t X) :=
  let ⟨B, hB, hBA, h⟩ := hPure_decision coideal_parts h.toHCond hR hs.toHHereditary
    fun t X ht hX ↦ hj t X ht hX.toCond
  ⟨B, hB.toCond, hBA, h.imp_right fun h t X ht hX ↦ h t X ht hX.toHCond⟩

/-- A set is predense below a condition if it is predense below all one-step extensions. -/
theorem predense_join (h : Cond N s A)
    (hk : ∀ k ∈ A, IsPredenseBelow (mathiasPoset N) D (code (snoc s k) (tail (snoc s k) A))) :
    IsPredenseBelow (mathiasPoset N) D (code s A) := by
  rw [← coidealPoset_parts] at hk ⊢
  exact hPredense_join coideal_parts h.toHCond hk

/-- Being predense is decided by shrinking the infinite part. -/
theorem decide_predense (h : Cond N s A) (hD : D ∈ N) :
    ∃ B, Cond N s B ∧ B ⊆ A ∧ (IsPredenseBelow (mathiasPoset N) D (code s B) ∨
      ∀ q, (mathiasPoset N).Le q (code s B) → ¬ IsPredenseBelow (mathiasPoset N) D q) := by
  rw [← coidealPoset_parts]
  obtain ⟨B, hB, h⟩ := hDecide_predense coideal_parts h.toHCond hD
  exact ⟨B, hB.toCond, h⟩

/-- Shrinking the infinite part leaves only countably many members of an antichain compatible with
the condition. -/
theorem exists_countable (h : Cond N s A) (hW : W ∈ N) (ha : (mathiasPoset N).IsAntichain W) :
    ∃ B, Cond N s B ∧ B ⊆ A ∧
      IsCountableIn N (ZFSet.sep (fun a ↦ (mathiasPoset N).Compat (code s B) a) W) := by
  let P := mathiasPoset N
  have hP := P.P_mem
  have hc : Definable2 N P.Compat := (P.delta0_compat 0 1).toDefinable
  have hl := definable_le P
  have huniq {a b w} (haW : a ∈ W) (hbW : b ∈ W) (h1 : P.Le w a) (h2 : P.Le w b) : a = b := by
    by_contra hne
    exact ha.2 a haW b hbW hne ⟨w, h1.mem_left, h1, h2⟩
  -- the conditions which lie below a member of `W` or are incompatible with all members
  let D := ZFSet.sep (fun d ↦ ∀ a ∈ W, P.Compat d a → P.Le d a) P.P
  have hD : D ∈ N := sep_mem_of_definable (by zfdef [hc, hl]) hP
  obtain ⟨B, hB, hBA, C, hC, hCD, hCc, hCp⟩ := hExists_countable coideal_parts h.toHCond hD <| by
    rw [coidealPoset_parts]
    intro r hr
    by_cases he : ∃ a ∈ W, P.Compat r a
    · obtain ⟨a, haW, d, hd, hdr, hda⟩ := he
      exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, fun b hb ⟨w, _, hwd, hwb⟩ ↦
        huniq haW hb (hwd.trans hda) hwb ▸ hda⟩, hdr⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr.mem_left, fun a haW hc ↦ (he ⟨a, haW, hc⟩).elim⟩,
        .refl hr.mem_left⟩
  rw [coidealPoset_parts] at hCp
  refine ⟨B, hB.toCond, hBA, ?_⟩
  have hBN := code_mem (trans (finSeqs_mem_of_mem omega_mem) hB.seq) hB.mem
  have hS : ZFSet.sep (P.Compat (code s B)) W ∈ N :=
    sep_mem_of_definable (hc.app (.const hBN) (.var 0)) hW
  obtain ⟨f, hf, hff, hfR⟩ := Singular.select_rel hS hC (R := fun a c ↦ P.Le c a)
    (hl.app (.var 1) (.var 0)) fun a ha ↦ by
      obtain ⟨haW, r, -, hrB, hra⟩ := ZFSet.mem_sep.mp ha
      obtain ⟨c, hcC, w, -, hwr, hwc⟩ := hCp r hrB
      exact ⟨c, hcC, (ZFSet.mem_sep.mp (hCD hcC)).2 a haW ⟨w, hwr.mem_left, hwc, hwr.trans hra⟩⟩
  refine isCountableIn_of_hasInjectionIn hS hC ⟨f, hf, hff, fun a ha b hb c _ h1 h2 ↦ ?_⟩ hCc
  exact huniq (ZFSet.sep_subset ha) (ZFSet.sep_subset hb) (hfR _ _ h1) (hfR _ _ h2)

end TopologyByExample.Forcing.Mathias
