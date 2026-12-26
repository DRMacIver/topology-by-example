/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Expressions
public import TopologyByExample.Forcing.Internal.Selector

/-!
# Ground tables for named functions

The values of a named function on a ground domain can be represented by
a single internal family of names. Pair membership at the top condition
expresses the requirement on an entry in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset.Name

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {I T : ZFSet.{u}}
  (f : P.Name)

/-- A table of names for the entries of a function on an old domain. -/
structure Table (f : P.Name) (I T : ZFSet.{u}) : Prop where
  /-- The entire table is in the ground model. -/
  mem : T ∈ M.carrier
  /-- Each entry is a name. -/
  isName : ∀ i ∈ I, IsName P.P (apply T i)
  /-- The entries agree with the named function in every extension. -/
  eval : ∀ i ∈ I, ∀ G, ∀ hg : IsGeneric P G, val G (apply T i) = apply (f.eval hg) i

/-- Turn the name of a function into a ground function of names. -/
theorem table (hi : I ∈ M.carrier)
    (hf : ∀ G, ∀ hg : IsGeneric P G, ∃ Y, ZFSet.IsFunc I Y (f.eval hg)) :
    ∃ T, f.Table I T := by
  let R i t := IsName P.P t ∧ ∃ s ∈ M.carrier, s = check P.one i ∧
    ∃ b ∈ M.carrier, b = opairName P.one s t ∧ ForcesMem P P.one b f.code
  have hd : Definable2 M.carrier R := by
    have hm := f.mem
    have ho := P.one_mem
    unfold R
    zfdef [definable1_isName P.P_mem, definable2_check ho, definable3_opairName ho,
      definable3_forcesMem P]
  have exists_entry (i) (h : i ∈ I) : ∃ t ∈ M.carrier, R i t := by
    have h₀ := trans hi h
    let t := name% P [g := f, a := P.checkName h₀] in _V => apply g a
    let b := (P.checkName h₀).pair t
    refine ⟨t.code, t.mem, t.isName, _, (P.checkName h₀).mem, rfl, _, b.mem, rfl,
      (forcesMem_iff_forall_generic M P P.one_mem_P b.mem f.mem b.isName f.isName).mpr ?_⟩
    intro G hg _
    obtain ⟨Y, hy⟩ := hf G hg
    change b.eval hg ∈ f.eval hg
    simp only [b, t, eval_pair, forcing_simps]
    exact pair_apply_mem (isFunction_of_isFunc hy) ((dom_eq_of_isFunc hy).symm ▸ h)
  obtain ⟨B, hb, h⟩ := collection_of_definable hd hi exists_entry
  obtain ⟨T, ht, hT, hh⟩ := exists_selector_of_definable hi hb hd h
  refine ⟨T, ht, fun i h ↦ (hh i h).1, ?_⟩
  intro i h G hg
  obtain ⟨hn, s, hs, rfl, b, hb, rfl, he⟩ := hh i h
  have hbn := isName_opairName P.one_mem_P (isName_check P.one_mem_P i) hn
  have hv := (forcesMem_iff_forall_generic M P P.one_mem_P hb f.mem hbn f.isName).mp he
    G hg hg.one_mem
  rw [val_opairName hg.one_mem, val_check hg.one_mem] at hv
  obtain ⟨Y, hy⟩ := hf G hg
  exact (apply_eq_of_mem (isFunction_of_isFunc hy) hv).symm

end TopologyByExample.Forcing.ForcingPoset.Name
