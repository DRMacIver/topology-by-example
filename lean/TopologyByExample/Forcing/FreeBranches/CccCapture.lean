/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Capture
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Definability.Choice

/-!
# The prepared branches exhaust cofinal chains after ccc forcing

If no index carries the new chain, select one missing label for
each index. By the countable chain condition there is an old list
of countably many possibilities per index. A mark beyond all the
possibilities suffices as the cut in the capture argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {M : CTM.{u}} {I Y : ZFSet.{u}} {hI : I ∈ M.carrier} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "R" => trace hI G

/-- Even in a further ccc extension each cofinal chain of labels is
carried by a single index. -/
theorem capture_ccc (hg : IsGeneric (prep hI) G) (hr : Ranked I W)
    {P : ForcingPoset (M.extend _ hg).carrier} {K : Set ZFSet.{u}}
    (hp : HasCCC (M.extend _ hg).carrier P) (hk : IsGeneric P K)
    (hY : Y ∈ ((M.extend _ hg).extend _ hk).carrier)
    (hu : ∀ γ ∈ W, ∃ a ∈ R, snd (snd a) ∈ Y ∧ γ ∈ snd (snd a))
    (hc : ∀ a ∈ R, snd (snd a) ∈ Y → ∀ b ∈ R, snd (snd b) ∈ Y →
      snd (snd a) ∈ snd (snd b) → ZFSet.pair (fst b) (snd a) ∈ R) :
    ∃ i ∈ I, ∀ a ∈ R, snd (snd a) ∈ Y → ZFSet.pair i (snd a) ∈ R := by
  let N := M.extend _ hg
  let L := N.extend _ hk
  have h1 : aleph1In N.carrier = W := countablyClosed_aleph1In_eq M _ (closed hI) hg
  have inc : M.carrier ⊆ N.carrier := subset_genericExtension _ hg.one_mem
  have sub : N.carrier ⊆ L.carrier := subset_genericExtension _ hk.one_mem
  have hw := inc aleph1In_mem
  have hi := inc hI
  have ht := sub (trace_mem hg)
  let B (i ξ : ZFSet.{u}) := ∃ a ∈ R, snd (snd a) = ξ ∧ ξ ∈ Y ∧ ZFSet.pair i (snd a) ∉ R
  have hf : Definable2 L.carrier B := by
    unfold B
    zfdef [definable_snd (V := L.carrier)] <;> exact fun _ h ↦ snd_mem h
  by_contra hn
  have bad (i) (hi : i ∈ I) : ∃ ξ ∈ W, B i ξ := by
    have h : ¬ ∀ c ∈ R, snd (snd c) ∈ Y → ZFSet.pair i (snd c) ∈ R :=
      fun h ↦ hn ⟨_, hi, h⟩
    push Not at h
    obtain ⟨a, ha, hy, hm⟩ := h
    exact ⟨_, (mark_parts (parts ((systems_generic hg).records_sub ha)).2.1).2.1,
      a, ha, rfl, hy, hm⟩
  obtain ⟨f, hm, hff, hmiss⟩ := exists_selector_of_definable (sub hi) (sub hw) hf bad
  obtain ⟨F, hF, hfun, hdom, hsc, hcover⟩ := ccc_countable_approx N P hp hk hi hw hm hff
  let D := ZFSet.pairSep (fun i δ ↦ ∀ e ∈ ran F, ZFSet.pair i e ∈ F → ∀ x ∈ e, x ∈ δ) I W
  have hfr := ran_mem hF
  have hd : D ∈ N.carrier := pairSep_mem (by zfdef) hi hw
  have cuts (i) (hi : i ∈ I) : ∃ γ ∈ W, ∀ δ ∈ W, γ ∈ δ → ZFSet.pair i δ ∈ D := by
    obtain ⟨hs, hct⟩ := hsc _ hi
    have hei := apply_mem hF (trans (inc hI) hi)
    obtain ⟨γ, hγ, hb⟩ :=
      exists_bound_of_isCountableIn_aleph1 hei (h1.symm ▸ hs) hct
    rw [h1] at hγ
    refine ⟨γ, hγ, fun δ hδ hl ↦ pair_mem_pairSep.mpr ⟨hi, hδ, fun e _ he x hx ↦ ?_⟩⟩
    rw [← apply_eq_of_mem hfun he] at hx
    exact mem_aleph1In_trans hδ (hb x hx) hl
  obtain ⟨i, hii, δ, -, hd', hall⟩ := capture_below hg hr hd cuts hu hc
  obtain ⟨a, ha, hξ, hy, hn⟩ := hmiss i hii
  obtain ⟨-, -, hb⟩ := pair_mem_pairSep.mp hd'
  have he := pair_apply_mem hfun (hdom.symm ▸ hii)
  have hl := hb _ (mem_ran.mpr ⟨_, he⟩) he _ (hcover _ hii)
  exact hn (hall a ha (hξ.symm ▸ hy) (hξ.symm ▸ hl))

end TopologyByExample.Forcing.FreeBranches
