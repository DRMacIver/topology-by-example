/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Limit
public import TopologyByExample.Forcing.QSetIteration.NoNew

/-!
# Preservation of an escaping sequence by the iteration

If the relation used at every stage is linked, or settles all relations between `ω₁` and the
countable set of codes, then the iteration keeps an escaping sequence of the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Book

variable {M : CTM.{u}} (B : Book M)

/-- Every ordinal index is zero, a successor or a limit. -/
theorem index_cases {α : ZFSet.{u}} (hα : B.Index α) :
    α = ∅ ∨ (∃ β ∈ aleph2In M.carrier, α = insert β β) ∨
      (α ≠ ∅ ∧ ∀ β ∈ α, insert β β ∈ α) := by
  have hαo := B.index_ordinal hα
  by_cases h0 : α = ∅
  · exact .inl h0
  by_cases hlim : ∀ β ∈ α, insert β β ∈ α
  · exact .inr (.inr ⟨h0, hlim⟩)
  push Not at hlim
  obtain ⟨β, hβ, hn⟩ := hlim
  have hβ2 := B.index_subset hα hβ
  refine .inr (.inl ⟨β, hβ2, ?_⟩)
  have ho := B.index_ordinal (B.index_succ hβ2)
  rcases ZFSet.IsOrdinal.mem_trichotomous ho hαo with h | h | h
  · exact (hn h).elim
  · exact h.symm
  · rcases ZFSet.mem_insert_iff.mp h with rfl | h
    · exact (ZFSet.mem_irrefl _ hβ).elim
    · exact (ZFSet.mem_irrefl _ (hαo.isTransitive _ hβ h)).elim

/-- The relation used at every stage is linked or settles relations with values in `I`. -/
@[expose] def Tame (d : EscapeData.{u}) (I : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      (∃ c ∈ (M.extend _ hK).carrier, ∃ e ∈ (M.extend _ hK).carrier,
        Linked d (B.rel hβ K) c e) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier) I (B.rel hβ K)

variable {B}

/-- An escaping sequence of the ground model escapes in the extension by each stage. -/
theorem escapes_extend {d : EscapeData.{u}} (hd : d.In M.carrier) (hW : d.W = aleph1In M.carrier)
    {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j)
    (hF : IsCountableIn M.carrier (ZFSet.prod rndBinSeqs d.F))
    (hB : B.Tame d (ZFSet.prod rndBinSeqs d.F)) (hE : d.Escapes M.carrier) (α : ZFSet.{u}) :
    ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      d.Escapes (M.extend _ hG).carrier := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG
  have hI := prod_mem (rndBinSeqs_mem (M := M.carrier)) hd.F
  have hdN := hd.mono (subset_genericExtension (B.poset hα) hG.one_mem)
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact hE.of_no_new hdN fun C hC hCI ↦ no_new_zero hG hI hC hCI
  · have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hEβ := ih β (ZFSet.mem_insert _ _) (B.index_lt hβ) _ hK
    by_cases hgood : B.Good β
    · rcases hB β hβ hgood _ hK with ⟨c, hc, e, he, hL⟩ | hS
      · exact escapes_succ hd hW hj hJ hβ hG hK hgood hc he hL hEβ
      · exact hEβ.of_no_new hdN fun C hC hCI ↦ no_new_settles hβ hgood hG hK hI hS hC hCI
    · exact hEβ.of_no_new hdN fun C hC hCI ↦ no_new_bad hβ hgood hG hK hI hC hCI
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro C hC
      have hCI : ZFSet.sep (· ∈ C) (ZFSet.prod rndBinSeqs d.F) ∈ (M.extend _ hG).carrier :=
        sep_mem_of_definable (DefinablePred.mem_const hC 0)
          (subset_genericExtension _ hG.one_mem hI)
      obtain ⟨β, hβ, hK, hCK⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hI hF
        hCI ZFSet.sep_subset
      obtain ⟨b, hb, h⟩ := ih β hβ _ _ hK _ hCK
      refine ⟨b, hb, fun ξ y ⟨hξ, hy, hw, x, hxL, hx, hmi⟩ ↦ h ξ y ⟨hξ, hy, fun s hs ↦ ?_, x, hxL,
        hx, fun t ht O hO hto ↦ hmi t ht O hO (ZFSet.mem_sep.mp hto).2⟩⟩
      obtain ⟨t, ht, hst, O, hO, ha, hto⟩ := hw s hs
      exact ⟨t, ht, hst, O, hO, ha, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hO⟩, hto⟩⟩
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact escapes_limit hd hW hα h0 hlim hK hKc hKα hcof hG fun β hβ hK ↦ ih β hβ _ _ hK

end Book

end TopologyByExample.Forcing
