/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Alephs
public import TopologyByExample.Forcing.Extension.Model
import TopologyByExample.Forcing.HigherSouslin.Cardinals
import TopologyByExample.Forcing.HigherSouslin.Chains
import TopologyByExample.Forcing.HigherSouslin.Distributive
import TopologyByExample.Forcing.HigherSouslin.GenericTree
import TopologyByExample.Forcing.HigherSouslin.LowerBounds
import TopologyByExample.Forcing.HigherSouslin.Model
import TopologyByExample.Forcing.HigherSouslin.Poset
import TopologyByExample.Forcing.HigherSouslin.PosetSize
import TopologyByExample.Forcing.HigherSouslin.Sealing
import TopologyByExample.Forcing.HigherSouslin.Sentence
import TopologyByExample.Forcing.HigherSouslin.Sequences
import TopologyByExample.Forcing.HigherSouslin.SmallForcing
import TopologyByExample.Forcing.HigherSouslin.Souslin

/-!
# The successor sequence after reducing a cardinal

When the successor of an old ordinal survives as a cardinal, it is the
successor of the new size of that ordinal. A forcing of size at most θ
preserves all the cardinals above θ, so this comparison can be iterated.
To identify the new size with ℵ₁, one needs a lower bound as well as an
upper bound. Preservation of ω₁ supplies it when θ was uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet

/-- Identify the next surviving cardinal using both directions of comparison.
The size on the right may differ from the ordinal on the left. -/
theorem successor_of_size {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (h : M ⊆ N) {θ β : ZFSet.{u}} (ht : θ ∈ M) (ho : θ.IsOrdinal)
    (hb : β ∈ N) (hi : HasInjectionIn N θ β) (hj : HasInjectionIn N β θ)
    (hc : IsCardinalIn N (cardSuccIn M θ)) : cardSuccIn M θ = cardSuccIn N β := by
  refine eq_cardSuccIn_of_char hb (isOrdinal_cardSuccIn ht) (fun hs => ?_) (fun α ha => ?_)
  · exact hc.2 _ (mem_cardSuccIn_of_isOrdinal ht ho)
      (hasInjectionIn_trans (h (cardSuccIn_mem ht)) hb (h ht) hs hj)
  · obtain ⟨f, hf, hu⟩ := hasInjectionIn_of_mem_cardSuccIn ht ha
    exact hasInjectionIn_trans (h (TransitiveModel.trans (cardSuccIn_mem ht) ha)) (h ht)
      hb ⟨f, h hf, hu⟩ hi

/-- The full sequence of successors of a collapsed cardinal, assuming
preservation of all the larger ground cardinals. -/
theorem successor_tower {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (h : M ⊆ N) {θ β : ZFSet.{u}} (ht : θ ∈ M) (ho : θ.IsOrdinal)
    (hb : β ∈ N) (hi : HasInjectionIn N θ β) (hj : HasInjectionIn N β θ)
    (hp : ∀ γ ∈ M, IsCardinalIn M γ → θ ∈ γ → IsCardinalIn N γ) (n : ℕ) :
    (cardSuccIn M)^[n + 1] θ = (cardSuccIn N)^[n + 1] β := by
  have hs (n : ℕ) : (cardSuccIn M)^[n] θ ∈ M ∧
      ((cardSuccIn M)^[n] θ).IsOrdinal ∧ θ ⊆ (cardSuccIn M)^[n] θ := by
    induction n with
    | zero => exact ⟨ht, ho, fun _ h => h⟩
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact ⟨cardSuccIn_mem ih.1, isOrdinal_cardSuccIn ih.1, fun a ha =>
        (isOrdinal_cardSuccIn ih.1).isTransitive.mem_trans (ih.2.2 ha)
          (mem_cardSuccIn_of_isOrdinal ih.1 ih.2.1)⟩
  induction n with
  | zero =>
    exact successor_of_size h ht ho hb hi hj (hp _ (cardSuccIn_mem ht)
      (isCardinalIn_cardSuccIn ht) (mem_cardSuccIn_of_isOrdinal ht ho))
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply' (cardSuccIn N), ← ih]
    obtain ⟨ha, ha', he⟩ := hs (n + 1)
    have hid := hasInjectionIn_refl (h ha)
    exact successor_of_size h ha ha' (h ha) hid hid
      (hp _ (cardSuccIn_mem ha) (isCardinalIn_cardSuccIn ha)
        (ho.mem_of_subset_of_mem (isOrdinal_cardSuccIn ha) he (mem_cardSuccIn_of_isOrdinal ha ha')))

/-- The size used for renumbering can be any finite-index aleph of the extension. -/
theorem renumber_of_injections (M : CTM.{u}) (Q : ForcingPoset M.carrier)
    {θ : ZFSet.{u}} (ht : θ ∈ M.carrier) (hc : IsCardinalIn M.carrier θ) (hw : omega ⊆ θ)
    (hs : HasInjectionIn M.carrier Q.P θ) {G : Set ZFSet.{u}} (hg : IsGeneric Q G) (k : ℕ)
    (hi : HasInjectionIn (M.extend Q hg).carrier θ (alephNatIn (M.extend Q hg).carrier k))
    (hj : HasInjectionIn (M.extend Q hg).carrier (alephNatIn (M.extend Q hg).carrier k) θ)
    (n : ℕ) :
    (cardSuccIn M.carrier)^[n + 1] θ = alephNatIn (M.extend Q hg).carrier (k + n + 1) := by
  let N := (M.extend Q hg).carrier
  have he (m : ℕ) : (cardSuccIn N)^[m] (alephNatIn N k) = alephNatIn N (k + m) := by
    induction m with
    | zero => rfl
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih, Nat.add_succ, alephNatIn]
  have h := successor_tower (N := N) (subset_genericExtension Q hg.one_mem) ht hc.1
    (alephNatIn_mem k) hi hj (fun _ ha hca hta =>
      small_poset_preserves_cardinals_gt M Q ht hc hw hs hg ha hca hta) n
  exact h.trans (he (n + 1))

/-- If ω₁ is preserved and θ is reduced to ℵ₁, the old θ⁺ becomes the new
ℵ₂ and all further successors follow. -/
theorem renumber (M : CTM.{u}) (Q : ForcingPoset M.carrier)
    {θ : ZFSet.{u}} (ht : θ ∈ M.carrier) (hc : IsCardinalIn M.carrier θ) (hw : omega ∈ θ)
    (hs : HasInjectionIn M.carrier Q.P θ) {G : Set ZFSet.{u}} (hg : IsGeneric Q G)
    (h₁ : aleph1In (M.extend Q hg).carrier = aleph1In M.carrier)
    (hi : HasInjectionIn (M.extend Q hg).carrier θ (aleph1In (M.extend Q hg).carrier))
    (n : ℕ) :
    (cardSuccIn M.carrier)^[n + 1] θ = alephNatIn (M.extend Q hg).carrier (n + 2) := by
  have hle : aleph1In M.carrier ⊆ θ := by
    rcases (isOrdinal_aleph1In (M := M.carrier)).mem_trichotomous hc.1 with h | h | h
    · exact hc.1.isTransitive _ h
    · rw [h]
    · exact (hc.2 _ hw (isCountableIn_of_mem_aleph1In h)).elim
  have hj := hasInjectionIn_of_subset (aleph1In_mem (M := (M.extend Q hg).carrier))
    (show aleph1In (M.extend Q hg).carrier ⊆ θ by rwa [h₁])
  have h := renumber_of_injections M Q ht hc (hc.1.isTransitive _ hw) hs hg 1 hi hj n
  rwa [show 1 + n + 1 = n + 2 by omega] at h

/-- The same comparison when θ is instead made countable. -/
theorem renumber_countable (M : CTM.{u}) (Q : ForcingPoset M.carrier)
    {θ : ZFSet.{u}} (ht : θ ∈ M.carrier) (hc : IsCardinalIn M.carrier θ) (hw : omega ⊆ θ)
    (hs : HasInjectionIn M.carrier Q.P θ) {G : Set ZFSet.{u}} (hg : IsGeneric Q G)
    (hi : IsCountableIn (M.extend Q hg).carrier θ) (n : ℕ) :
    (cardSuccIn M.carrier)^[n + 1] θ = alephNatIn (M.extend Q hg).carrier (n + 1) := by
  have h := renumber_of_injections M Q ht hc hw hs hg 0 hi
    (hasInjectionIn_of_subset TransitiveModel.omega_mem hw) n
  rwa [zero_add] at h

end TopologyByExample.Forcing.Reflection
