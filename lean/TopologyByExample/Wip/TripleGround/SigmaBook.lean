/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.TripleGround.Centred
import TopologyByExample.Forcing.LongMixedTower.WideParam
import TopologyByExample.Forcing.CoherentTree.ProductChain

/-!
# Iterating σ-centred orders

Test the names as they are read. The product with every ccc poset from the ground
model remains ccc throughout the iteration. A colouring witnessing centredness is itself
coded by a relation on the width, so sufficiently late tests see it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel Frame

/-- The proposed order is used if it passes the test, and otherwise all conditions
are equivalent. -/
def Chooses (N : Set ZFSet.{u}) (w W R S : ZFSet.{u}) : Prop :=
  (Centred N w W S ∧ R = S) ∨ (¬ Centred N w W S ∧ ∀ x ∈ W, ∀ y ∈ W, ZFSet.pair x y ∈ R)

private theorem formula : PureFormula.{u}
    (fun N ρ ↦ Chooses N (ρ 3) (ρ 2) (ρ 0) (ρ 1)) := by
  have h := centred_formula.{u}
  exact (h.and (PureDelta0.eq 0 1).toPureFormula).or (h.not.and
    (PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 2))).toPureFormula)

private theorem Chooses.sigma {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset N}
    {S : ZFSet.{u}} (h : Chooses N ZFSet.omega Q.P Q.le S) : IsSigmaCentredIn N Q := by
  rcases h with ⟨ht, rfl⟩ | ⟨-, ht⟩
  · exact ht.sigma
  refine ⟨{Q.P}, singleton_mem Q.P_mem, isCountableIn_singleton Q.P_mem,
    fun C hC ↦ ?_, fun x hx ↦ ⟨Q.P, ZFSet.mem_singleton.mpr rfl, hx⟩⟩
  rw [ZFSet.mem_singleton.mp hC]
  exact ⟨subset_rfl, fun F _ hs _ ↦ ⟨Q.one, Q.one_mem_P,
    fun x hx ↦ ht _ Q.one_mem_P x (hs hx)⟩⟩

variable {M : CTM.{u}} {I : Frame M.carrier} {book raw : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}

private theorem centred_stage (T : ForcingPoset M.carrier) {α : ZFSet.{u}} (hα : α ∈ I.L)
    (h : ∀ K, ∀ hK : IsGeneric (I.before hb hbf hα) K, Chooses (M.extend _ hK).carrier
      ZFSet.omega I.W (I.eval (apply book α) (genericSet (I.before hb hbf hα) K))
        (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K))) :
    I.StageCCC hb hbf T hα :=
  I.stageCCC_of_sigmaCentred hb hbf T hα fun _ K hK ↦ Chooses.sigma (h K hK)

/-- A σ-centred iteration realising all the acceptable proposals. -/
structure SigmaBook (I : Frame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) (raw : ZFSet.{u}) : Prop extends
    Policy I hb hbf raw (fun N ↦ Centred N ZFSet.omega I.W) where
  stages : ∀ (T : ForcingPoset M.carrier) (α : ZFSet.{u}) (hα : α ∈ I.L), I.StageCCC hb hbf T hα

/-- The iteration can be built for any list of proposals. -/
theorem exists_sigmaBook (I : Frame M.carrier) (hr : raw ∈ M.carrier)
    (hrf : ZFSet.IsFunc I.L I.names raw) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      SigmaBook I hb hbf raw := by
  obtain ⟨book, hb, hbf, h⟩ := I.exists_param_book formula omega_mem hr hrf
    (fun book hb hbf α hα _ h ↦ centred_stage (raw := raw) _ hα h)
    (fun book hb hbf α hα _ K hK ↦ by
      have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      let S := I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)
      have hS : S ∈ (M.extend _ hK).carrier := I.eval_mem_ext hs (apply_mem_codomain hrf hα)
        (genericSet_mem_genericExtension _ hK.toIsFilter)
      by_cases h : Centred (M.extend _ hK).carrier ZFSet.omega I.W S
      · exact ⟨S, hS, ZFSet.sep_subset, Or.inl ⟨h, rfl⟩⟩
      exact ⟨_, prod_mem (hs I.W_mem) (hs I.W_mem), subset_rfl,
        Or.inr ⟨h, fun x hx y hy ↦ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩⟩)
  have hs (T : ForcingPoset M.carrier) (α) (hα : α ∈ I.L) : I.StageCCC hb hbf T hα :=
    centred_stage (raw := raw) T hα (h α hα).2
  refine ⟨book, hb, hbf, ⟨I.ccc hb hbf _ _ (fun α hα _ ↦ hs _ α hα),
    fun α hα ↦ (h α hα).1, fun α hα ↦ ?_, fun α hα K hK ha ↦
      (((h α hα).2 K hK).resolve_right fun hn ↦ hn.1 ha).2⟩, hs⟩
  refine (I.iter_isPreorder_iff hb hbf (ZFSet.mem_insert_of_mem _ hα)
    (apply_mem_codomain hbf hα)).mpr fun K hK ↦ ?_
  let R := I.eval (apply book α) (genericSet (I.before hb hbf hα) K)
  have hits {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ R) := (I.mem_eval.mp h)
  rcases (h α hα).2 K hK with ⟨ht, he⟩ | ⟨-, ht⟩
  · rw [← he] at ht
    exact ⟨ht.1, fun x hx ↦ ht.2.1 x hx _ I.zero rfl, fun x y z a b ↦
      ht.2.2.1 x (hits a).1 y (hits a).2.1 z (hits b).2.1 a b⟩
  exact ⟨fun x hx ↦ ht x hx x hx, fun x hx ↦ ht x hx _ I.zero, fun x y z a b ↦
    ht x (hits a).1 z (hits b).2.1⟩

/-- A final colouring is a relation on the width, hence present at some stage. -/
theorem SigmaBook.reflects (h : SigmaBook I hb hbf raw) (hl : Long I)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    Reflects I hb hbf hG (fun N ↦ Centred N ZFSet.omega I.W) := by
  rintro R - - ⟨hr, ht, hl', f, hf, hff, hc⟩
  have hs : f ⊆ ZFSet.prod I.W I.W := by
    intro z hz
    obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hl.omega hn⟩
  obtain ⟨β, hβ, hfc⟩ := h.early hl hG hf hs
  refine ⟨β, hβ, fun α hα hβα ↦ ⟨hr, ht, hl', f, stage_mono hG hβ hα hβα hfc,
    hff, fun F hF hFW g hg ↦ ?_⟩⟩
  have hn := I.stage_subset_final hb hbf hα hG
  exact hc F (hn hF) hFW g (hn hg)

end TopologyByExample.Forcing.Tall
