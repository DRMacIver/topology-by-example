/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Limit
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Preserving the new sets through the iteration

Follow the intermediate-stage induction of SouslinFree.Preserve. For Dow's
construction we apply it to the traces enlarged by the complement of the new set.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Book Hechler Tower

variable {M : CTM.{u}} {b : Book M} {δ A C : ZFSet.{u}}

/-- Every stage uses a growth family in the intermediate model. -/
@[expose] def Stages (b : Book M) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, b.Good β ∧
    ∀ K, ∀ hK : IsGeneric (b.poset (b.index_lt hβ)) K,
      ∃ B, Uses (M.extend _ hK).carrier (b.rel hβ K) (aleph1In M.carrier) B

/-- Preservation of any intermediate narrow sequence. -/
theorem preserve (hb : Stages b) (hδ : b.Index δ)
    {D : Set ZFSet.{u}} (hD : IsGeneric (b.poset hδ) D) (ha : A ∈ (M.extend _ hD).carrier)
    (hn : Narrow (M.extend _ hD).carrier A (aleph1In M.carrier)) (α : ZFSet.{u}) :
    δ ⊆ α → ∀ hα : b.Index α, ∀ G, ∀ hG : IsGeneric (b.poset hα) G, b.res G δ = D →
      Narrow (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hs hα G hG hd
  have o := b.index_ordinal hα
  by_cases he : δ = α
  · subst α
    obtain rfl : G = D := (res_self hα hG).symm.trans hd
    exact hn
  have hδα : δ ∈ α := by
    rcases (b.index_ordinal hδ).mem_trichotomous o with h | h | h
    exacts [h, (he h).elim, (ZFSet.mem_irrefl _ (hs h)).elim]
  have step (β) (hβ : β ∈ α) (hδβ : δ ⊆ β)
      (hK : IsGeneric (b.poset (b.index_of_mem hα hβ)) (b.res G β)) :
      Narrow (M.extend _ hK).carrier A (aleph1In M.carrier) ∧ A ∈ (M.extend _ hK).carrier := by
    have hi := b.index_of_mem hα hβ
    have hr := (res_res (G := G) hi hδ hδβ).trans hd
    exact ⟨ih β hβ hδβ hi _ hK hr, fsIter_extend_subset b.mem b.func hi hδ hδβ hD hK hr ha⟩
  rcases b.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hl⟩
  · exact (ZFSet.notMem_empty _ hδα).elim
  · have hδβ : δ ⊆ β := by
      rcases ZFSet.mem_insert_iff.mp hδα with rfl | h
      exacts [fun _ h ↦ h, (b.index_ordinal (b.index_lt hβ)).isTransitive _ h]
    have hK := res_generic hα (b.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    obtain ⟨hn', ha'⟩ := step β (ZFSet.mem_insert β β) hδβ hK
    obtain ⟨B, hc⟩ := (hb β hβ).2 _ hK
    exact (successor hβ (hb β hβ).1 hG hK hc ha').1 hn'
  by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
  · intro x hx ho
    have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
    obtain ⟨β, hβ, hK, hxK⟩ := no_new_limit hα h0 hl hw (fun _ h ↦ h) hno hG hw
      isCountableIn_omega (inter_mem hx (subset_genericExtension _ hG.one_mem hw))
      (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
    have hγ := union_mem_of_isOrdinal o hβ hδα
    have hi := b.index_of_mem hα hγ
    have hL := res_generic hα hi (b.subset_of_mem hα hγ) hG
    have hxL := stage_mono hi (b.index_of_mem hα hβ)
      (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hL hK hxK
    obtain ⟨ξ, hξ, ht⟩ := (step _ hγ (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hL).1 _ hxL
      (ho.mono fun _ hj h ↦ ZFSet.mem_inter.mpr ⟨h, hj⟩)
    exact ⟨ξ, hξ, fun η hη h ↦ (ht η hη h).mono fun _ _ h ↦ ⟨h.1, (ZFSet.mem_inter.mp h.2).1⟩⟩
  push Not at hno
  obtain ⟨K, hK, hc, hk, hcof⟩ := hno
  subst D
  exact narrow_limit hα hG h0 hl hδα hD ha hK hc hk hcof fun β hβ hδβ hL ↦
    (step β hβ hδβ hL).1

/-- Preservation restricted to infinite subsets of a given real. -/
theorem preserve_inside (hb : Stages b) (hδ : b.Index δ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (b.poset b.index_top) G)
    (hD : IsGeneric (b.poset hδ) (b.res G δ)) (ha : A ∈ (M.extend _ hD).carrier)
    (hc : C ∈ (M.extend _ hD).carrier)
    (hn : Inside (M.extend _ hD).carrier (aleph1In M.carrier) A C) :
    Inside (M.extend _ hG).carrier (aleph1In M.carrier) A C := by
  let O := aleph1In M.carrier
  let N := (M.extend _ hD).carrier
  have hO : O ∈ N := subset_genericExtension _ hD.one_mem aleph1In_mem
  let E := ZFSet.pairSep (fun i j ↦ ZFSet.pair i j ∈ A ∨ j ∉ C) O ZFSet.omega
  have hE : E ∈ N := pairSep_mem ((((PureDelta0.pair_mem 0 1 2).or
    (PureDelta0.mem 1 3).not).toDefinable2 (M := N) [A, C] (by simp [N, ha, hc])).of_iff
      fun _ _ ↦ Iff.rfl) hO omega_mem
  have hn' : Narrow N E O := by
    intro x hx ho
    rcases Avoid.often_or (P := fun j ↦ j ∈ x ∧ j ∈ C) (Q := fun j ↦ j ∈ x ∧ j ∉ C)
      (ho.mono fun j _ h ↦ (Classical.em (j ∈ C)).imp (And.intro h) (And.intro h)) with h | h
    · obtain ⟨ξ, hξ, ht⟩ := hn _ (inter_mem hx hc) (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
        (h.mono fun _ _ h ↦ ZFSet.mem_inter.mpr h)
      exact ⟨ξ, hξ, fun η hη hl ↦ (ht η hη hl).mono fun _ hj h ↦
        ⟨Filling.pair_mem_pairSep.mpr ⟨hη, hj, .inl h.1⟩, (ZFSet.mem_inter.mp h.2).1⟩⟩
    · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun η hη _ ↦ h.mono fun _ hj h ↦
        ⟨Filling.pair_mem_pairSep.mpr ⟨hη, hj, .inr h.2⟩, h.1⟩⟩
  intro x hx hs ho
  obtain ⟨ξ, hξ, ht⟩ := preserve hb hδ hD hE hn' _ (b.index_subset hδ) b.index_top _ hG rfl x hx ho
  exact ⟨ξ, hξ, fun η hη hl ↦ (ht η hη hl).mono fun _ _ h ↦
    ⟨(Filling.pair_mem_pairSep.mp h.1).2.2.resolve_right (fun h' ↦ h' (hs h.2)), h.2⟩⟩

end TopologyByExample.Forcing.Dow
