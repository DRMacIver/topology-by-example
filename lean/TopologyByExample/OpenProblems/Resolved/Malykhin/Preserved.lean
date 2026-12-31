/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Tail

/-!
# Preservation from a successor stage onward

Start the induction at the stage adding the hitting sequence. At later
successors the tests already belong to the preceding model, which suffices
for the argument by tables.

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

/-- Earlier restricted extensions are included in the later ones. -/
theorem substage_incl (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L)
    (hs : β ⊆ α) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) (I.res G α))
    (hK : IsGeneric (I.poset book hb hbf β hβ) (I.res G β)) :
    (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier := by
  have e := I.res_res hβ hα hs G
  have hL : IsGeneric (I.poset book hb hbf β hβ) (I.res (I.res G α) β) := e.symm ▸ hK
  have h := I.extension_res_subset hb hbf hα hβ hG hL
  revert hL
  rw [e]
  exact fun _ h ↦ h

/-- The tests at a successor need only belong to the preceding extension. -/
theorem hits_next {hβ : β ∈ I.L} {hα : insert β β ∈ insert I.L I.L} {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β))
    (hX : X ∈ M.carrier) (hE : E ∈ (M.extend _ hK).carrier) (hT : T ∈ (M.extend _ hK).carrier)
    (hgood : I.Good β (I.le book β) (apply book β))
    (hstep : HitsBelow (M.extend _ hK).carrier I.W
      (I.eval (apply book β) (genericSet (I.before hb hbf hβ) (I.res G β))) X E T O) :
    EventuallyHits (M.extend _ hG).carrier X E T O := by
  intro D hD hDX hl
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hF := apply_mem_codomain hbf hβ
  let Q := I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ) hF hgood hK
  obtain ⟨Y, hY, hYd, hYD⟩ := I.exists_succ_table hgood hG hK hX hD
  obtain ⟨-, hdir, hgen⟩ := I.coord_succ (hβ := hβ) hgood hG hK
  exact hstep.eventuallyHits (hMN I.W_mem) Q.le_mem nameValue_subset (hMN hX) hE hT
    Q.le_refl (fun _ _ _ h h' ↦ Q.le_trans h h') ZFSet.sep_subset hdir hgen hY hYd hDX
      hYD hl

/-- A sequence added at `κ + 1` is kept if every later iterand satisfies
the condition on monotone tables. -/
theorem hits_tail (hα : α ∈ insert I.L I.L)
    (hccc : ∀ γ (hγ : γ ∈ insert I.L I.L), HasCCC M.carrier (I.poset book hb hbf γ hγ))
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (hκ : κ ∈ α) (hs : insert κ κ ∈ insert I.L I.L)
    (hK : IsGeneric (I.poset book hb hbf (insert κ κ) hs) (I.res G (insert κ κ)))
    (hX : X ∈ M.carrier) (hXc : IsCountableIn M.carrier X)
    (hE : E ∈ (M.extend _ hK).carrier) (hT : T ∈ (M.extend _ hK).carrier)
    (hO : O ∈ M.carrier) (hOo : ZFSet.IsOrdinal O) (hOb : ∀ K ∈ (M.extend _ hG).carrier,
      IsCountableIn (M.extend _ hG).carrier K → K ⊆ O → ∃ ξ ∈ O, K ⊆ ξ)
    (h0 : EventuallyHits (M.extend _ hK).carrier X E T O)
    (hgood : ∀ β ∈ I.L, I.Good β (I.le book β) (apply book β))
    (hstep : ∀ β, ∀ hβ : β ∈ I.L, κ ∈ β → β ∈ α →
      ∀ hJ : IsGeneric (I.before hb hbf hβ) (I.res G β),
        EventuallyHits (M.extend _ hJ).carrier X E T O →
        HitsBelow (M.extend _ hJ).carrier I.W (I.eval (apply book β)
          (genericSet (I.before hb hbf hβ) (I.res G β))) X E T O) :
    EventuallyHits (M.extend _ hG).carrier X E T O := by
  have key (γ : ZFSet.{u}) : ∀ (hγ : γ ∈ insert I.L I.L), γ ⊆ α → κ ∈ γ →
      ∀ hL : IsGeneric (I.poset book hb hbf γ hγ) (I.res G γ),
        EventuallyHits (M.extend _ hL).carrier X E T O := by
    induction γ using ZFSet.inductionOn with
    | h γ ih =>
    intro hγ hγα hκγ hL
    have hsub := I.extension_res_subset hb hbf hα hγ hG hL
    have e := I.res_res hs hγ (I.succ_stage hγ hκγ).2 G
    have hL₀ : IsGeneric (I.poset book hb hbf _ hs) (I.res (I.res G γ) (insert κ κ)) := by
      rw [e]
      exact hK
    have ht : T ∈ (M.extend _ hL₀).carrier := by
      revert hL₀
      rw [e]
      exact fun _ ↦ hT
    refine I.eventuallyHits_from_successors hγ (hccc γ hγ) hL hκγ hs hL₀
      (hccc _ hs) hX hXc ht hO hOo
      (fun K hKM ⟨f, hf, hi⟩ ↦ hOb K (hsub hKM) ⟨f, hsub hf, hi⟩) ?_
    intro β hβγ hκβ hδ
    rw [I.res_res hδ hγ (I.succ_stage hγ hβγ).2]
    intro hJ
    rcases ZFSet.mem_insert_iff.mp hκβ with rfl | hκβ
    · exact h0
    have hβ := I.stage_subset hγ hβγ
    have hβ' := ZFSet.mem_insert_of_mem I.L hβ
    have hβδ : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
    have hβa := hβδ.trans ((I.succ_stage hγ hβγ).2.trans hγα)
    have hJ' := I.iter_generic_restrict hb hbf hδ hβ' hβδ hJ
    change IsGeneric _ (I.res (I.res G (insert β β)) β) at hJ'
    refine I.hits_next (hβ := hβ) hJ hJ' hX ?_ ?_ (hgood β hβ) ?_
    all_goals revert hJ'; rw [I.res_res hβ' hδ hβδ]; intro hJ'
    · exact I.substage_incl hβ' hs (I.succ_stage hβ' hκβ).2 hJ' hK hE
    · exact I.substage_incl hβ' hs (I.succ_stage hβ' hκβ).2 hJ' hK hT
    · exact hstep β hβ hκβ (hγα hβγ) hJ' (ih β hβγ hβ' hβa hκβ hJ')
  have hr : I.res G α = G := Set.ext fun p ↦ ⟨fun h ↦ h.1, fun h ↦ ⟨h, hG.subset h⟩⟩
  have hh := key α hα subset_rfl hκ
  rw [hr] at hh
  exact hh hG

end TopologyByExample.Forcing.FSFrame
