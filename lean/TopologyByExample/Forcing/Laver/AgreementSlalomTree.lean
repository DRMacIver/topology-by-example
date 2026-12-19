/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementSlalomRequirement
public import TopologyByExample.Forcing.Laver.AgreementNodeDensity

/-!
# Bounded pure decisions from ordinary refinements

At each child there are only finitely many possibilities for the
decided list. Use the pure decision alternative on these possibilities
once ordinary refinements are available at every stronger condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.AgreementSlalom

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {T τ w : ZFSet.{u}}

/-- A cone of conditions admitting refinements at their stem entries
gives pure decisions at every successor throughout the cone. -/
theorem bounded_decisions (hτ : τ ∈ M) (hw : w ∈ omegaFunsIn M)
    (h : ∀ U, (laverPoset M).Le U T → Refinable M τ w U) :
    AgreementNode.BoundedDecisions M T (powersetIn M ZFSet.omega) (decisions M τ) := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hwf := (mem_omegaFunsIn.mp hw).2
  intro n hn
  let b := apply w n
  have hwb : ZFSet.pair n b ∈ w :=
    pair_apply_mem (isFunction_of_isFunc hwf) ((dom_eq_of_isFunc hwf).symm ▸ hn)
  have hb : b ∈ ZFSet.omega := apply_mem_codomain hwf hn
  refine ⟨b, hb, fun U hu t ht he k hk hkt ↦ ?_⟩
  have hU := (laverPoset_le_iff.mp hu).1
  obtain ⟨hS, hs⟩ := isLaverTree_laverSubtree hU ht hkt (subset_snoc t k)
  have hsu := laverPoset_le_iff.mpr ⟨hS, hU, laverSubtree_subset _ _⟩
  let I := ↥(lists M k b)
  have : Finite I := (finite_lists (M := M) (b := b) hk).to_subtype
  let P (a : I) := Entry M τ n a.val
  have hp (a : I) : Definable1 M (P a) :=
    ((definable_entry hτ 0 1 2).spec (trans hω hn)).spec
      (trans (powersetIn_mem hω) a.property.1)
  have hd (Q) (hq : (laverPoset M).Le Q (laverSubtree U (snoc t k))) :
      ∃ R, (laverPoset M).Le R Q ∧ ∃ a, P a R := by
    have hQ := (laverPoset_le_iff.mp hq).1
    obtain ⟨q, hsq⟩ := hQ.2.2.2
    have hsub := hsq.subset_of_tree_subset hS.2.1 (laverPoset_le_iff.mp hq).2.2 hs
    have hnk : ZFSet.pair n k ∈ q := hsub (mem_snoc.mpr (.inl (by rw [he])))
    obtain ⟨R, -, hr, a, ha, hak, haw, hf⟩ := h Q ((hq.trans hsu).trans hu)
      q hsq.1 ⟨ForcingPoset.le_one' hq.mem_left, hsq⟩ n hn b hb hwb k hk hnk
    exact ⟨R, hr, ⟨a, ha, hak, haw⟩, hf⟩
  obtain ⟨V, hv, hvs, a, hf⟩ := laver_pure_alternative hS hs P hp
    (fun _ _ _ hqp hf ↦ ForcesMem.mono hf hqp)
    (fun _ _ hp h' ↦ ForcesMem.of_dense hp fun q _ hq ↦ by
      obtain ⟨r, hr, hf⟩ := h' q hq
      exact ⟨r, hr.mem_left, hr, hf⟩) hd
  exact ⟨V, hv.trans hsu, hvs, a.val, a.property.1, a.property.2.2,
    mem_decisions.mpr ⟨hn, hv.mem_left, hk, a.property.1, hf⟩⟩

end TopologyByExample.Forcing.AgreementSlalom
