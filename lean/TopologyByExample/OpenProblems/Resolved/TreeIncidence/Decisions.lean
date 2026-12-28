/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.Model.Functions
public import TopologyByExample.Forcing.Names.Valuation
public import TopologyByExample.Forcing.Poset.Generic
public import TopologyByExample.Forcing.Souslin.Poset
import TopologyByExample.Forcing.Names.Pools
import TopologyByExample.Forcing.SouslinExtension.QSet

/-!
# Reading functions by levels of a binary Souslin tree

For a name of a partial function on the first uncountable ordinal, a single
ground function gives levels where its ground values persist on every branch.
This uses the level argument from `SouslinExtension.QSet` and adapts the decision
relation from `SouslinExtension.Basic`, written by Claude (Anthropic's AI model)
under the direction of David R. MacIver.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The same ground decision relation reads membership in a name in every generic
extension. Its first coordinate is a condition. -/
theorem decisions_all_generics (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {σ Z : ZFSet.{u}} (hσ : σ ∈ M.carrier) (hn : IsName P.P σ) (hZ : Z ∈ M.carrier) :
    ∃ E ∈ M.carrier, (∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) ∧
      ∀ G, IsGeneric P G → ∀ z ∈ Z, z ∈ val G σ ↔ ∃ p ∈ G, ZFSet.pair p z ∈ E := by
  let R (p z : ZFSet.{u}) := z ∈ Z ∧ ForcesMem P p (check P.one z) σ
  have hR : Definable2 M.carrier R :=
    (((definable3_forcesMem_check M P hZ).reindex
      (fun | 0 => 1 | 1 => 0 | n => n)).spec hσ).of_iff fun _ _ ↦ Iff.rfl
  have he (p z) : ZFSet.pair p z ∈ ZFSet.pairSep R P.P Z ↔ p ∈ P.P ∧ R p z := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, _, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, h⟩, fun ⟨hp, h⟩ ↦ ⟨p, hp, z, h.1, rfl, h⟩⟩
  refine ⟨_, pairSep_mem hR P.P_mem hZ, fun p q z hqp h ↦ ?_, fun G hG z hz ↦ ?_⟩
  · obtain ⟨-, hz, hf⟩ := (he p z).mp h
    exact (he q z).mpr ⟨hqp.mem_left, hz, hf.mono hqp⟩
  have ht := truth_mem hG (check_mem P.one_mem (trans hZ hz)) hσ (isName_check P.one_mem_P z) hn
  rw [val_check hG.one_mem] at ht
  exact ht.trans ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp, (he p z).mpr ⟨hG.subset hp, hz, h⟩⟩,
    fun ⟨p, hp, h⟩ ↦ ⟨p, hp, ((he p z).mp h).2.2⟩⟩

namespace CoherentTree

variable (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier S)

/-- On all generics interpreting a name as a function, the value at an index, if
in the given ground set, persists on branches sharing a node at the indicated level. -/
theorem exists_reading_levels {σ C : ZFSet.{u}} (hσ : σ ∈ M.carrier)
    (hn : IsName S σ) (hC : C ∈ M.carrier) :
    ∃ f ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) f ∧
      ∀ ξ δ, ZFSet.pair ξ δ ∈ f → ξ ∈ δ ∧
        ∀ G H, IsGeneric (souslinTreePoset S hS hT) G →
          IsGeneric (souslinTreePoset S hS hT) H →
          IsFunction (val G σ) → ∀ t ∈ G, t ∈ H → δ ⊆ dom t →
          ∀ x ∈ C, ZFSet.pair ξ x ∈ val G σ → ZFSet.pair ξ x ∈ val H σ := by
  let P := souslinTreePoset S hS hT
  let Z := ZFSet.prod (aleph1In M.carrier) C
  have hZ : Z ∈ M.carrier := prod_mem aleph1In_mem hC
  obtain ⟨E, hE, hmono, hread⟩ := decisions_all_generics M P hσ hn hZ
  have hle := @souslinTreePoset_le_iff _ _ S hS hT
  obtain ⟨f, hf, hff, hs⟩ := exists_settling_level
    (fun p hp q hq hpq z ↦ hmono p q z (hle.mpr ⟨hq, hp, hpq⟩)) hS hT hC hZ hE
  refine ⟨f, hf, hff, fun ξ δ h ↦ ⟨(hs _ _ h).1, ?_⟩⟩
  intro G H hG hH hfun t ht ht' hd x hx hξx
  rcases (hs _ _ h).2 t (hG.subset ht) hd with ⟨y, -, z, hz, rfl, he⟩ | hno
  · have hy := (hread G hG _ hz).mpr ⟨t, ht, he⟩
    rw [hfun.2 ξ x y hξx hy]
    exact (hread H hH _ hz).mpr ⟨t, ht', he⟩
  have hz : ZFSet.pair ξ x ∈ Z :=
    ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (hff.1 h)).1, hx⟩
  obtain ⟨p, hp, he⟩ := (hread G hG _ hz).mp hξx
  obtain ⟨r, hr, hrt, hrp⟩ := hG.directed ht hp
  exact (hno r (hG.subset hr) (hle.mp hrt).2.2 x hx
    ⟨_, hz, rfl, hmono p r _ hrp he⟩).elim

end CoherentTree

end TopologyByExample.Forcing
