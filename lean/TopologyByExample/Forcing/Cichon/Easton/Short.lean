/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Easton.Chain
public import TopologyByExample.Forcing.Cichon.Reflection.ClosedSequences
import TopologyByExample.Forcing.Layer028

/-!
# Short enumerations in the ground model

Below the first uncountable ordinal, closure and countable closure
agree. An extension without new short sequences also has no new
functions on any small ground set into any ground set. Precompose by
an old enumeration, then recover the original graph by composition
with the converse relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFSet Reflection

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {P : ForcingPoset M}
  {κ δ D Y f : ZFSet.{u}}

/-- Countable closure gives closure below the internal first uncountable ordinal. -/
theorem IsSigmaClosed.closedBelow (hc : IsSigmaClosed M P) : ClosedBelow P (aleph1In M) := by
  intro α hα f hf hu hd
  have ha := trans aleph1In_mem hα
  have hn := isCountableIn_of_hasInjectionIn (ran_mem hf) ha
    (hasInjectionIn_ran_of_func ha hf hu) (isCountableIn_of_mem_aleph1In hα)
  have he {q : ZFSet.{u}} (hq : q ∈ ran f) : ∃ i ∈ α, apply f i = q := by
    obtain ⟨i, hi⟩ := mem_ran.mp hq
    exact ⟨i, (pair_mem_prod.mp (hu.1 hi)).1, apply_eq_of_mem (isFunction_of_isFunc hu) hi⟩
  have hs : ∀ q ∈ ran f, P.Le q P.one := by
    intro q hq
    obtain ⟨i, hi, rfl⟩ := he hq
    exact P.le_one _ (apply_mem_codomain hu hi)
  have ht : ∀ q ∈ ran f, ∀ r ∈ ran f, P.Le q r ∨ P.Le r q := by
    intro q hq r hr
    obtain ⟨i, hi, rfl⟩ := he hq
    obtain ⟨j, hj, rfl⟩ := he hr
    have ho := isOrdinal_aleph1In.mem hα
    rcases (ho.mem hi).mem_trichotomous (ho.mem hj) with h | rfl | h
    · exact .inr (hd j hj i h)
    · exact .inl (.refl (apply_mem_codomain hu hi))
    · exact .inl (hd i hi j h)
  obtain ⟨q, hq, -, hl⟩ := hc.chain_bound P.one_mem_P (ran_mem hf) hn hs ht
  exact ⟨q, hq, fun i hi ↦ hl _ (mem_ran.mpr ⟨i, pair_apply_mem
    (isFunction_of_isFunc hu) ((dom_eq_of_isFunc hu).symm ▸ hi)⟩)⟩

namespace Reflection.ShortSequences

/-- Functions on small ground domains into old sets were present in the ground. -/
theorem function (h : ShortSequences M N κ) (hd : δ ∈ κ) (hD : D ∈ M)
    (hi : HasInjectionIn M D δ) (hY : Y ∈ M) (hf : f ∈ N) (hu : IsFunc D Y f) :
    f ∈ M := by
  rcases eq_empty_or_nonempty D with rfl | ⟨x, hx⟩
  · have he : f = ∅ := by
      ext z
      refine ⟨fun hz ↦ ?_, fun hz ↦ (notMem_empty _ hz).elim⟩
      obtain ⟨i, hi, -⟩ := mem_prod.mp (hu.1 hz)
      exact (notMem_empty i hi).elim
    exact he.symm ▸ empty_mem _
  have hδ := TransitiveModel.trans h.bound hd
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hD hδ hx hi
  let t := compFunc δ D Y g f
  have ht : t ∈ M := h.mem hd hY
    (compFunc_mem (h.subset hδ) (h.subset hD) (h.subset hY) (h.subset hg) hf)
    (isFunc_compFunc hgf hu)
  have he : f = compFunc D δ Y (invFunc δ D g) t := by
    ext z
    constructor
    · intro hz
      obtain ⟨a, ha, b, hb, rfl⟩ := mem_prod.mp (hu.1 hz)
      obtain ⟨i, hi, hia⟩ := hgs a ha
      exact pair_mem_compFunc.mpr ⟨ha, hb, i, hi, pair_mem_invFunc.mpr ⟨hi, ha, hia⟩,
        pair_mem_compFunc.mpr ⟨hi, hb, a, ha, hia, hz⟩⟩
    · intro hz
      obtain ⟨-, a, ha, i, hi, b, hb, rfl, hia, hib⟩ := mem_sep.mp hz
      obtain ⟨-, -, c, -, hic, hcb⟩ := pair_mem_compFunc.mp hib
      obtain rfl := (hgf.2 i hi).unique hic (pair_mem_invFunc.mp hia).2.2
      exact hcb
  exact he.symm ▸ compFunc_mem hD hδ hY (invFunc_mem hδ hD hg) ht

end Reflection.ShortSequences

end TopologyByExample.Forcing
