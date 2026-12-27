/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Diagonal
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Tall
import TopologyByExample.Forcing.Internal.HTheta

/-!
# Preparing a tall orthogonal ideal at a high limit

The initial slot of the two-step block sees the original columns, CH,
tallness of their orthogonal ideal and the countable diagonal bound.
The dominating function for a given list is added strictly before this
slot, after the list and the columns have appeared.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Columns

open TransitiveModel StageReflection ProperIteration

variable {M : CTM.{u}} {I X : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {T δ L : ZFSet.{u}}

/-- At a high limit every table from an earlier stage admits the diagonal construction. -/
theorem diagonal_at (hG : FinalGeneric (schedule I X) G)
    (hp : CSIterAllProper M (schedule I X))
    (hd : δ ∈ aleph2In M.carrier) (hl : HighLimit M.carrier δ)
    (ht : ∃ α ∈ δ, ∃ ha : α ∈ aleph2In M.carrier, T ∈ (stage hG ha).carrier) :
    Diagonal (stage hG hd).carrier (aleph1In M.carrier) T := by
  intro γ hγ R hr hsub hs
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hm := trans h1 hγ
  obtain ⟨c, hc, hi⟩ := isCountableIn_of_mem_aleph1In hγ
  obtain ⟨α, ha, ha', ht⟩ := ht
  obtain ⟨β, hb, hb', hr⟩ := earlier_subset hG hp hd hl (prod_mem omega_mem hm)
    (isCountableIn_prod omega_mem hm isCountableIn_omega ⟨_, hc, hi⟩) hr hsub
  have hu : ∃ ξ ∈ δ, α ⊆ ξ ∧ β ⊆ ξ := by
    rcases (hl.1.1.mem ha).subset_total (hl.1.1.mem hb) with h | h
    · exact ⟨_, hb, h, fun _ hz ↦ hz⟩
    exact ⟨_, ha, fun _ hz ↦ hz, h⟩
  obtain ⟨ξ, hξ, hax, hbx⟩ := hu
  have hξ' := isOrdinal_aleph2In.isTransitive _ hd hξ
  have hMV := ground_subset hG hξ'
  obtain ⟨g, hg, hdom⟩ := dominates_below hG hd hl.1 hξ' hξ
  exact diagonal_bound (stage_mono hG hξ' hd (hl.1.1.isTransitive _ hξ))
    (stage_mono hG ha' hξ' hax ht) (stage_mono hG hb' hξ' hbx hr)
    (hMV hm) (hMV hc) hi (hMV h1) hs hg hdom

/-- Reflect the table, tallness and the diagonal bound together to a CH stage. -/
theorem prepare (hG : FinalGeneric (schedule I X) G)
    (hc : CHIn M.carrier) (hp : AllPicOn (schedule I X) L)
    (hT : T ∈ (M.extend _ hG).carrier)
    (hsub : T ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (ht : Tall (M.extend _ hG).carrier (aleph1In M.carrier) T) :
    ∃ δ, ∃ hd : δ ∈ aleph2In M.carrier, IsLimitOrdinal δ ∧ CHIn (stage hG hd).carrier ∧
      T ∈ (stage hG hd).carrier ∧ Tall (stage hG hd).carrier (aleph1In M.carrier) T ∧
      Diagonal (stage hG hd).carrier (aleph1In M.carrier) T := by
  obtain ⟨δ, hd, -, hl, he, hm, ht'⟩ := reflect_tall hG hc hp hT hsub ht
  exact ⟨_, hd, hl.1, csIter_ch_on _ hc hp hd (generic_upTo hG hd), hm, ht',
    diagonal_at hG hp.proper hd (hl.down (subset_genericExtension _ hG.one_mem)) he⟩

end TopologyByExample.Forcing.Columns
