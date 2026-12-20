/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementSlalomRequirement
public import TopologyByExample.Forcing.Laver.AgreementNodeGeneric

/-!
# Reading the actual slalom in a Laver extension

Actual bounds in the generic extension supply ordinary refinements
for every member of the generic filter. The same atomic truth lemma
identifies each list forced by a condition in the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.AgreementSlalom

open TransitiveModel

variable (M : CTM.{u}) {G : Set ZFSet.{u}}

variable {τ A w : ZFSet.{u}}

/-- The decision relation reads the actual slalom. -/
theorem reads (hG : IsGeneric (laverPoset M.carrier) G)
    (hτ : τ ∈ M.carrier) (hname : IsName (laverP M.carrier) τ)
    (hval : val G τ = A) (ha : IsFunction A) :
    AgreementNode.Reads M G (powersetIn M.carrier ZFSet.omega) (decisions M.carrier τ) A := by
  intro n hn k _ _ V hv a hmem he
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have haM := trans (powersetIn_mem hω) hmem
  have hm : ZFSet.pair n a ∈ val G τ :=
    (entry_iff hG hτ hname (trans hω hn) haM).mpr
      ⟨V, hv, (mem_decisions.mp he).2.2.2.2⟩
  exact apply_eq_of_mem ha (hval ▸ hm)

/-- At coordinates in the stem of a generic condition, the slalom
value descends to the ground model and can be decided by refinement. -/
theorem refinable_of_generic (hG : IsGeneric (laverPoset M.carrier) G)
    (hτ : τ ∈ M.carrier) (hname : IsName (laverP M.carrier) τ)
    (hval : val G τ = A) (ha : IsFunction A) (hdom : dom A = ZFSet.omega)
    (hw : w ∈ omegaFunsIn M.carrier)
    (hsl : ∀ n ∈ ZFSet.omega,
      let k := apply (val G (laverRealName M.carrier)) n
      apply A n ⊆ insert k k ∧
        HasInjectionIn (M.extend (laverPoset M.carrier) hG).carrier (apply A n) (apply w n)) :
    ∀ U ∈ G, Refinable M.carrier τ w U := by
  let MG := (M.extend (laverPoset M.carrier) hG).carrier
  have : TransitiveModel MG := (M.extend (laverPoset M.carrier) hG).model
  have hf := (mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn M hG)).2
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  intro U hU u hu hs n hn b hb hnb k hk hnk
  have hfval : apply (val G (laverRealName M.carrier)) n = k :=
    apply_eq_of_mem (isFunction_of_isFunc hf)
      ((mem_val_laverRealName hG).mpr ⟨n, hn, k, hk, rfl, U, hU, u, hu, hs.2, hnk⟩)
  have hwval := apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hw).2) hnb
  obtain ⟨hsub, hwidth⟩ := hsl n hn
  rw [hfval] at hsub
  rw [hwval] at hwidth
  have hlist : apply A n ∈ lists M.carrier k b := mem_lists hk hb hsub hwidth
  have hm := trans (powersetIn_mem hω) hlist.1
  have hp : ZFSet.pair n (apply A n) ∈ val G τ := by
    rw [hval]
    exact pair_apply_mem ha (hdom.symm ▸ hn)
  obtain ⟨W, hW, hw⟩ := (entry_iff hG hτ hname (trans hω hn) hm).mp hp
  obtain ⟨V, hV, hvu, hvw⟩ := hG.directed hU hW
  exact ⟨V, hG.subset hV, hvu, _, hlist.1, hlist.2.1, hlist.2.2, ForcesMem.mono hw hvw⟩

end TopologyByExample.Forcing.AgreementSlalom
