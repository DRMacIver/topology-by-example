/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.Theorems.Katowice
import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# Two formulations of Hart and van Mill's question on decreasing chains in ℕ*

TBE-OP-3425 permits any ordinal index of size at most the continuum and of
uncountable cofinality. TBE-OP-4072 uses initial ordinals with the same two
restrictions. Passing to a cofinal subchain gives a regular initial ordinal
of the required size and preserves the intersection. The two presentations
of βℕ are related by the homeomorphism in the Katowice development.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Cardinal
open TopologyByExample.OpenProblems.SpmAndArxivSurveys
open TopologyByExample.OpenProblems.Opit1SetTheoretic

namespace TopologyByExample.OpenProblems.Resolved.RemainderChains

private theorem cofinal_intersection {I X : Type} [LinearOrder I]
    (K : I → Set X) (h : ∀ i j, i < j → K j ⊂ K i)
    {s : Set I} (hs : IsCofinal s) :
    (⋂ i : s, K i.val) = ⋂ i, K i := by
  apply Subset.antisymm
  · apply subset_iInter
    intro i
    obtain ⟨j, hj, hij⟩ := hs i
    refine (iInter_subset (fun t : s ↦ K t.val) ⟨j, hj⟩).trans ?_
    have hanti : Antitone K := antitone_iff_forall_lt.mpr fun a b hab ↦ (h a b hab).1
    exact hanti hij
  · exact subset_iInter fun i ↦ iInter_subset K i.val

/-- Hart and van Mill's 1990 and 2025 formulations are equivalent. -/
public theorem op4072_iff_op3425 :
    HartVanMillDecreasingBetaNatChainWeakPPointInIntersection ↔
      HartVanMillDecreasingChainBetaNatPointOutsideCountableDiscrete := by
  let u := PaperOmegaStar.ultrafilterStoneCech ℕ
  constructor
  · intro h κ K hsize hcof hK hlt
    obtain ⟨s, hs, ht⟩ := Ordinal.exists_ord_cof_eq κ.ToType
    rw [Ordinal.cof_toType] at ht
    have hs' : #s = κ.cof := by
      simpa using congrArg Ordinal.card ht
    have hcard : #s ≤ 𝔠 := hs'.le.trans ((Ordinal.cof_le_card κ).trans hsize)
    have htype : Ordinal.type (α := s) (· < ·) = ord #s := ht.trans (congrArg ord hs'.symm)
    have hregular : ℵ₀ < (ord #s).cof := by
      rwa [hs', Ordinal.cof_ord_cof]
    have hcopy (i : s) : Nonempty (↥(K i.val) ≃ₜ Ultrafilter ℕ) := by
      obtain ⟨e⟩ := hK i.val
      exact ⟨e.trans u.symm⟩
    obtain ⟨p, hp, hd⟩ := h s (fun i ↦ K i.val) hcard htype hregular hcopy
      (fun i j hij ↦ hlt i.val j.val hij)
    rw [cofinal_intersection K hlt hs] at hp hd
    exact ⟨p, hp, fun D hD hc hi ha ↦ hd D hD hc hi ha.2 ha.1⟩
  · intro h I _ _ K hsize htype hcof hK hlt
    let κ := ord #I
    have hκ : κ.card ≤ 𝔠 := (card_ord _).le.trans hsize
    obtain ⟨e⟩ := Ordinal.type_eq.mp ((Ordinal.type_toType κ).trans htype.symm)
    let L : κ.ToType → Set BetaNatRemainder := fun j ↦ K (e j)
    have hcopy (j : κ.ToType) : Nonempty (↥(L j) ≃ₜ StoneCech ℕ) := by
      obtain ⟨v⟩ := hK (e j)
      exact ⟨v.trans u⟩
    have heq : (⋂ j, L j) = ⋂ i, K i := by
      apply Subset.antisymm
      · apply subset_iInter
        intro i
        obtain ⟨j, rfl⟩ := e.surjective i
        exact iInter_subset L j
      · exact subset_iInter fun j ↦ iInter_subset K (e j)
    obtain ⟨p, hp, hd⟩ := h κ L hκ hcof hcopy
      (fun i j hij ↦ hlt (e i) (e j) (e.map_rel_iff.mpr hij))
    rw [heq] at hp hd
    exact ⟨p, hp, fun D hD hc hi hnot hcl ↦ hd D hD hc hi ⟨hcl, hnot⟩⟩

end TopologyByExample.OpenProblems.Resolved.RemainderChains
