/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Preserved
public import TopologyByExample.OpenProblems.Resolved.Malykhin.Pairs
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Narrow

/-!
# Two ways to preserve a sequence on the tail of an iteration

For ordinary infinite sets require robustness of the iterands. For
subsets meeting a fixed family of pairs, σ-centredness suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FSFrame

open TransitiveModel

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book α β κ : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
  {X E T O : ZFSet.{u}}

open Tower

/-- Narrow sequences added by one stage persist through robust iterands. -/
theorem narrow_tail (hα : α ∈ insert I.L I.L)
    (hccc : ∀ γ (hγ : γ ∈ insert I.L I.L), HasCCC M.carrier (I.poset book hb hbf γ hγ))
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (hκ : κ ∈ α) (hs : insert κ κ ∈ insert I.L I.L)
    (hK : IsGeneric (I.poset book hb hbf (insert κ κ) hs) (I.res G (insert κ κ)))
    (hgood : ∀ β ∈ I.L, I.Good β (I.le book β) (apply book β))
    {A : ZFSet.{u}} (hA : A ∈ (M.extend _ hK).carrier)
    (h0 : Narrow (M.extend _ hK).carrier A (aleph1In M.carrier))
    (hstep : ∀ β, ∀ hβ : β ∈ I.L, ∀ K, ∀ hJ : IsGeneric (I.before hb hbf hβ) K,
      A ∈ (M.extend _ hJ).carrier → Narrow (M.extend _ hJ).carrier A (aleph1In M.carrier) →
      Robust (M.extend _ hJ).carrier A (aleph1In M.carrier)
        (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K))) :
    Narrow (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  obtain ⟨E, hE, T, hT, h⟩ := exists_segments hA (subset_genericExtension _ hK.one_mem h1)
  refine h.narrow_iff.mpr (I.hits_tail hα hccc hG hκ hs hK omega_mem isCountableIn_omega
    hE hT h1 isOrdinal_aleph1In ?_ (h.narrow_iff.mp h0) hgood ?_)
  · rw [← ccc_aleph1In_eq M _ (hccc α hα) hG]
    exact fun K hK ↦ exists_subset_aleph1 hK
  intro β hβ hκβ _ hJ hh
  have hβ' := ZFSet.mem_insert_of_mem I.L hβ
  have ha := I.substage_incl hβ' hs (I.succ_stage hβ' hκβ).2 hJ hK hA
  let Q := I.stagePoset hb hbf hβ' (apply_mem_codomain hbf hβ) (hgood β hβ) hJ
  exact h.hitsBelow (subset_genericExtension _ hJ.one_mem I.W_mem) Q.le_mem nameValue_subset
    Q.le_refl (fun _ _ _ hr hr' ↦ Q.le_trans hr hr') Q.le_one
    (hstep β hβ _ hJ ha (h.narrow_iff.mpr hh))

/-- For pairs, σ-centredness of the iterands is enough. It is assumed here at every coordinate. -/
theorem pairs_tail (hα : α ∈ insert I.L I.L)
    (hccc : ∀ γ (hγ : γ ∈ insert I.L I.L), HasCCC M.carrier (I.poset book hb hbf γ hγ))
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (hκ : κ ∈ α) (hs : insert κ κ ∈ insert I.L I.L)
    (hK : IsGeneric (I.poset book hb hbf (insert κ κ) hs) (I.res G (insert κ κ)))
    (hgood : ∀ β ∈ I.L, I.Good β (I.le book β) (apply book β))
    (hX : X ∈ M.carrier) (hXc : IsCountableIn M.carrier X)
    (hE : E ∈ (M.extend _ hK).carrier) (hT : T ∈ (M.extend _ hK).carrier)
    (he : ∀ e ∈ E, ∃ x ∈ X, ∃ y ∈ X, e = ({x, y} : ZFSet.{u}))
    (h0 : EventuallyHits (M.extend _ hK).carrier X E T (aleph1In M.carrier))
    (hstep : ∀ β, ∀ hβ : β ∈ I.L, ∀ K, ∀ hJ : IsGeneric (I.before hb hbf hβ) K,
      IsSigmaCentredIn (M.extend _ hJ).carrier (I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ)
        (apply_mem_codomain hbf hβ) (hgood β hβ) hJ)) :
    EventuallyHits (M.extend _ hG).carrier X E T (aleph1In M.carrier) := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  refine I.hits_tail hα hccc hG hκ hs hK hX hXc hE hT h1 isOrdinal_aleph1In ?_ h0 hgood ?_
  · rw [← ccc_aleph1In_eq M _ (hccc α hα) hG]
    exact fun K hK ↦ exists_subset_aleph1 hK
  intro β hβ hκβ _ hJ hh
  have hβ' := ZFSet.mem_insert_of_mem I.L hβ
  have ht := I.substage_incl hβ' hs (I.succ_stage hβ' hκβ).2 hJ hK hT
  have hsub : M.carrier ⊆ (M.extend _ hJ).carrier := subset_genericExtension _ hJ.one_mem
  refine Malykhin.hitsBelow_pairs _ (hstep β hβ _ hJ) (hsub hX) ht (hsub h1)
    isOrdinal_aleph1In ?_ he hh
  rw [← ccc_aleph1In_eq M _ (hccc β hβ') hJ]
  exact fun K hK ↦ exists_subset_aleph1 hK

end TopologyByExample.Forcing.FSFrame
