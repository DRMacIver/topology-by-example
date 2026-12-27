/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.CoidealAvoid
public import TopologyByExample.Forcing.Mathias.Real

/-!
# Avoidance of slaloms after one Mathias step

Consider a slalom bounded by the Mathias real and of ground-model width, and a family of bounded
functions with separated coordinate classes. After reindexing by the Mathias real, the slalom is
eventually avoided by all members of the family outside a countable set of the ground model. This
is the result for selective coideals, applied to the coideal of all infinite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasPoset M.carrier) G)
  {S w 𝒳 : ZFSet.{u}}

include hG in
/-- In one Mathias extension, a slalom whose finite widths are bounded by a ground-model function
is eventually avoided by each reindexed family member outside a countable ground-model set. -/
theorem avoid (hX : 𝒳 ∈ M.carrier) (hsub : 𝒳 ⊆ omegaFunsIn M.carrier)
    (hbd : ∀ x ∈ 𝒳, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ 𝒳, ∀ y ∈ 𝒳, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ 𝒳, ∀ u ∈ 𝒳,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hS : S ∈ (M.extend _ hG).carrier) (ha : IsFunction S) (hdom : dom S = ZFSet.omega)
    (hw : w ∈ omegaFunsIn M.carrier)
    (hsl : ∀ n ∈ ZFSet.omega, apply S n ⊆ insert (apply (real M.carrier G) n)
        (apply (real M.carrier G) n) ∧
      HasInjectionIn (M.extend _ hG).carrier (apply S n) (apply w n)) :
    ∃ C ∈ M.carrier, C ⊆ 𝒳 ∧ HasInjectionIn M.carrier C ZFSet.omega ∧
      ∀ x ∈ 𝒳, x ∉ C → ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
        apply x (apply (real M.carrier G) n) ∉ apply S n := by
  have hG' := isGeneric_parts hG
  have he : (M.extend _ hG').carrier = (M.extend _ hG).carrier :=
    congrArg (genericExtension M.carrier · G)
      (congrArg ForcingPoset.P (coidealPoset_parts (N := M.carrier)))
  obtain ⟨hwM, hwf⟩ := mem_omegaFunsIn.mp hw
  -- the bound for the sequences of length `n` is the bound at `n`
  have hF : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  obtain ⟨W, hW, hWf, hWa⟩ := Singular.select_rel hF omega_mem
    (R := fun t b ↦ ZFSet.pair (dom t) b ∈ w) (by zfdef) fun t ht ↦ by
      have hd := finSeqs_dom_mem_omega ht
      exact ⟨_, apply_mem_codomain hwf hd, pair_apply_mem (isFunction_of_isFunc hwf)
        ((dom_eq_of_isFunc hwf).symm ▸ hd)⟩
  refine Coideal.avoid M hG' hX hsub hbd hsep (he ▸ hS) ha hdom hW hWf fun n hn ↦
    ⟨(hsl n hn).1, fun t ht hd _ ↦ ?_⟩
  have h := hWa _ _ (pair_apply_mem (isFunction_of_isFunc hWf) ((dom_eq_of_isFunc hWf).symm ▸ ht))
  rw [← apply_eq_of_mem (isFunction_of_isFunc hwf) h, hd, he]
  exact (hsl n hn).2

end TopologyByExample.Forcing.Mathias
