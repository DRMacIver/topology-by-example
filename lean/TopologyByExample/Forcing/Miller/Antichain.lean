/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Select

/-!
# Countable compatibility for Miller forcing

Assign each compatible member of an antichain to a graft below it.
Two members assigned to the same graft are compatible and hence equal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {n T I F A B : ZFSet.{u}}

theorem miller_compat_mem (hT : T ∈ M) (hA : A ∈ M) :
    ZFSet.sep (fun a ↦ (millerPoset M).Compat T a) A ∈ M := by
  refine sep_mem_of_definable ?_ hA
  exact ((millerPoset M).delta0_compat 0 1).toDefinable.spec hT

theorem MillerGraft.countable (h : MillerGraft M n T I F) (hn : n ∈ ZFSet.omega)
    (hi : I ∈ M) (hA : A ∈ M) (ha : (millerPoset M).IsAntichain A)
    (hp : ∀ v ∈ I, MillerAccept M A B (apply F v)) :
    IsCountableIn M (ZFSet.sep (fun a ↦ (millerPoset M).Compat (ZFSet.sUnion (ran F)) a) A) := by
  let C := ZFSet.sep (fun a ↦ (millerPoset M).Compat (ZFSet.sUnion (ran F)) a) A
  have hc : C ∈ M := miller_compat_mem h.union_tree.1 hA
  have hci : IsCountableIn M I := isCountableIn_of_subset hi (finSeqs_mem_of_mem omega_mem)
    (fun _ hv ↦ h.tree.2.1 (h.sites.site _ hv).1) isCountableIn_finSeqs_omega
  let D (a v) := ∃ V ∈ millerP M, ZFSet.pair v V ∈ F ∧ (millerPoset M).Le V a
  have hd : Definable2 M D := DefinablePred.bex_const trans millerP_mem
    (((Delta0Pred.pair_mem_const trans nonempty h.internal 2 0).and
      ((millerPoset M).delta0_le 0 1)).toDefinable)
  have he : ∀ a ∈ C, ∃ v ∈ I, D a v := by
    intro a ha'
    obtain ⟨ha', hca⟩ := ZFSet.mem_sep.mp ha'
    obtain ⟨v, hv, hcv⟩ := h.compat_piece hn hca
    exact ⟨v, hv, _, apply_mem_codomain h.func hv, pair_apply_mem (isFunction_of_isFunc h.func)
      ((dom_eq_of_isFunc h.func).symm ▸ hv), (hp v hv a ha' hcv).1⟩
  obtain ⟨g, hg, hgf, hsel⟩ := exists_selector_of_definable hc hi hd he
  refine isCountableIn_of_hasInjectionIn hc hi ⟨g, hg, hgf, ?_⟩ hci
  intro a ha' b hb' v _ hva hvb
  have hg' := isFunction_of_isFunc hgf
  have heq := (apply_eq_of_mem hg' hva).trans (apply_eq_of_mem hg' hvb).symm
  obtain ⟨U, hu, hU, hUa⟩ := hsel a ha'
  obtain ⟨V, _, hV, hVb⟩ := hsel b hb'
  rw [heq] at hU
  obtain rfl := (isFunction_of_isFunc h.func).2 _ U V hU hV
  exact Classical.byContradiction fun hne ↦ ha.2 a (ZFSet.mem_sep.mp ha').1 b
    (ZFSet.mem_sep.mp hb').1 hne ⟨_, hu, hUa, hVb⟩

/-- If the sites can be refined into the desired part B of an antichain
whenever they meet the antichain, the grafted tree sees only a countable
subset of B. -/
theorem MillerSites.thin (h : MillerSites n T I) (hT : IsMillerTree M T)
    (hn : n ∈ ZFSet.omega) (hi : I ∈ M)
    (hA : A ∈ M) (ha : (millerPoset M).IsAntichain A)
    (hB : B ∈ M) (hs : B ⊆ A)
    (hw : ∀ v ∈ I, (∃ a ∈ A, (millerPoset M).Compat (millerSubtree T v) a) →
      ∃ b ∈ B, (millerPoset M).Compat (millerSubtree T v) b) :
    ∃ S, MillerLeAt M n S T ∧
      IsCountableIn M (ZFSet.sep (fun a ↦ (millerPoset M).Compat S a) A) ∧
      ∀ a ∈ A, (millerPoset M).Compat S a → a ∈ B := by
  obtain ⟨F, hg, hp⟩ := h.accept hT hi hA ha hB hs hw
  refine ⟨_, hg.leAt, hg.countable hn hi hA ha hp, fun a hm hc ↦ ?_⟩
  obtain ⟨v, hv, hcv⟩ := hg.compat_piece hn hc
  exact (hp v hv a hm hcv).2

/-- Miller forcing satisfies the countable compatibility clause of Axiom A. -/
theorem miller_axiomA_compat (hT : IsMillerTree M T) (hn : n ∈ ZFSet.omega)
    (hA : A ∈ M) (ha : (millerPoset M).IsAntichain A) :
    ∃ S ∈ millerP M, MillerLeAt M n S T ∧
      IsCountableIn M (ZFSet.sep (fun a ↦ (millerPoset M).Compat S a) A) := by
  have hi := millerSite_mem (trans omega_mem hn) hT.1
  obtain ⟨S, hl, hc, -⟩ := (millerSites_all T hn).thin hT hn hi hA ha hA
    (fun _ hx ↦ hx) (fun _ _ h ↦ h)
  exact ⟨S, hl.le.mem_left, hl, hc⟩

end TopologyByExample.Forcing
