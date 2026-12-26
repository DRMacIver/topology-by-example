/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tall.Cardinals
public import TopologyByExample.Forcing.LongMixedTower.WideQSet
import TopologyByExample.Forcing.CoherentTree.ProductChain
import TopologyByExample.Forcing.LongMixedTower.WideParam
import TopologyByExample.Forcing.LongMixedTower.WidePad
import TopologyByExample.Forcing.Sacks.Luzin
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# Testing the proposed orders in a long iteration

Read a proposed order on ω₂ in the stage extension. Use it if it is a preorder with top zero
and has no antichain admitting an injection from ω₁. Otherwise use the indiscrete preorder.
The test passes to smaller models having the same ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel CoherentTree Frame

/-- A preorder with top zero and no antichain as large as `c`. -/
def Accept (N : Set ZFSet.{u}) (c W R : ZFSet.{u}) : Prop :=
  (∀ x ∈ W, ZFSet.pair x x ∈ R) ∧
  (∀ x ∈ W, ∀ e ∈ W, e = ∅ → ZFSet.pair x e ∈ R) ∧
  (∀ x ∈ W, ∀ y ∈ W, ∀ z ∈ W, ZFSet.pair x y ∈ R → ZFSet.pair y z ∈ R →
    ZFSet.pair x z ∈ R) ∧
  ∀ A ∈ N, A ⊆ W → (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ Meets W R x y) →
    ∀ f ∈ N, ¬ IsInjection c A f

/-- Acceptable orders in a larger model were already acceptable in the smaller one. -/
theorem Accept.restrict {M N : Set ZFSet.{u}} {c W R : ZFSet.{u}} (h : Accept N c W R)
    (hs : M ⊆ N) : Accept M c W R :=
  ⟨h.1, h.2.1, h.2.2.1, fun A hA h1 h2 f hf ↦ h.2.2.2 A (hs hA) h1 h2 f (hs hf)⟩

/-- The relation actually used by the iteration and the proposed relation. -/
def Uses (N : Set ZFSet.{u}) (c W R S : ZFSet.{u}) : Prop :=
  (Accept N c W S ∧ R = S) ∨ (¬ Accept N c W S ∧ ∀ x ∈ W, ∀ y ∈ W, ZFSet.pair x y ∈ R)

/-- The chain condition and preorder test is first-order. -/
theorem accept_formula : PureFormula.{u}
    (fun N ρ ↦ Accept N (ρ 3) (ρ 2) (ρ 1)) := by
  have hr := PureDelta0.ball.{u} 2 (PureDelta0.pair_mem 0 0 2)
  have ht := PureDelta0.ball.{u} 2 (PureDelta0.ball 3 ((PureDelta0.isEmpty 0).imp
    (PureDelta0.pair_mem 1 0 3)))
  have hl := PureDelta0.ball.{u} 2 (PureDelta0.ball 3 (PureDelta0.ball 4
    ((PureDelta0.pair_mem 2 1 4).imp ((PureDelta0.pair_mem 1 0 4).imp
      (PureDelta0.pair_mem 2 0 4)))))
  have ha := PureDelta0.ball.{u} 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
    (pureDelta0_meets 5 4 1 0).not))
  have hc := ((PureDelta0.subset.{u} 0 3).toPureFormula.imp (ha.toPureFormula.imp
    (PureDelta0.isInjection 5 1 0).not.toPureFormula.all)).all
  exact hr.toPureFormula.and (ht.toPureFormula.and (hl.toPureFormula.and hc))

private theorem formula : PureFormula.{u}
    (fun N ρ ↦ Uses N (ρ 3) (ρ 2) (ρ 0) (ρ 1)) := by
  have h := accept_formula.{u}
  exact (h.and (PureDelta0.eq 0 1).toPureFormula).or (h.not.and
    (PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 2))).toPureFormula)

private theorem Uses.ccc {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset N}
    {S : ZFSet.{u}} (h : Uses N (aleph1In N) Q.P Q.le S) : HasCCC N Q := by
  intro A hA ha
  rcases h with ⟨ht, rfl⟩ | ⟨-, ht⟩
  · by_contra hu
    obtain ⟨f, hf, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
    exact ht.2.2.2 A hA ha.1 ha.2 f hf hi
  · rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨x, hx⟩
    · exact isCountableIn_empty
    refine isCountableIn_of_subset hA (singleton_mem (trans hA hx)) (fun y hy ↦ ?_)
      (isCountableIn_singleton (trans hA hx))
    refine ZFSet.mem_singleton.mpr (by_contra fun hne ↦ ha.2 y hy x hx hne ?_)
    exact ⟨y, ha.1 hy, Q.le_refl _ (ha.1 hy), ht y (ha.1 hy) x (ha.1 hx)⟩

variable {M : CTM.{u}} {I : Frame M.carrier} {book raw : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}

/-- At every stage the proposal has been tested in the corresponding extension. -/
def Book (I : Frame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) (raw : ZFSet.{u}) : Prop :=
  ∀ α, ∀ hα : α ∈ I.L, HasCCC M.carrier (I.before hb hbf hα) ∧
    ∀ K, ∀ hK : IsGeneric (I.before hb hbf hα) K, Uses (M.extend _ hK).carrier
      (aleph1In M.carrier) I.W (I.eval (apply book α) (genericSet (I.before hb hbf hα) K))
        (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K))

theorem stage {α : ZFSet.{u}} (hα : α ∈ I.L)
    (hc : HasCCC M.carrier (I.before hb hbf hα))
    (h : ∀ K, ∀ hK : IsGeneric (I.before hb hbf hα) K, Uses (M.extend _ hK).carrier
      (aleph1In M.carrier) I.W (I.eval (apply book α) (genericSet (I.before hb hbf hα) K))
        (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K))) :
    I.StageCCC hb hbf (pointPoset M.carrier) hα := by
  refine I.stageCCC_of_prod hb hbf _ hα fun hg K hK ↦ ?_
  have hm := h K hK
  rw [← ccc_aleph1In_eq M _ hc hK] at hm
  have hQ := hm.ccc (Q := I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hα)
    (apply_mem_codomain hbf hα) hg hK)
  refine prod_hasCCC_comm (b3_prod_hasCCC_of_sigmaCentred _ _ ⟨{{∅}}, singleton_mem (singleton_mem
    (empty_mem _)), isCountableIn_singleton (singleton_mem (empty_mem _)), fun C hC ↦ ?_,
      fun p hp ↦ ⟨{∅}, ZFSet.mem_singleton.mpr rfl, hp⟩⟩ hQ)
  rw [ZFSet.mem_singleton.mp hC]
  refine ⟨subset_rfl, fun F _ hF _ ↦ ⟨∅, ZFSet.mem_singleton.mpr rfl, fun p hp ↦ ?_⟩⟩
  rw [ZFSet.mem_singleton.mp (hF hp)]
  exact ForcingPoset.le_refl _ _ (ZFSet.mem_singleton.mpr rfl)

/-- The iteration built from the listing. -/
theorem exists_book (I : Frame M.carrier) (hr : raw ∈ M.carrier)
    (hrf : ZFSet.IsFunc I.L I.names raw) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      Book I hb hbf raw := by
  refine I.exists_param_book formula aleph1In_mem hr hrf
    (fun book hb hbf α hα hc h ↦ stage (raw := raw) hα hc h) ?_
  intro book hb hbf α hα _ K hK
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  let S := I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)
  have hS : S ∈ (M.extend _ hK).carrier := I.eval_mem_ext hs (apply_mem_codomain hrf hα)
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  by_cases h : Accept (M.extend _ hK).carrier (aleph1In M.carrier) I.W S
  · exact ⟨S, hS, ZFSet.sep_subset, Or.inl ⟨h, rfl⟩⟩
  exact ⟨_, prod_mem (hs I.W_mem) (hs I.W_mem), subset_rfl,
    Or.inr ⟨h, fun x hx y hy ↦ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩⟩

/-- The full iteration is ccc. -/
theorem Book.ccc (h : Book I hb hbf raw) :
    HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) :=
  I.ccc hb hbf _ _ fun β hβ _ ↦ stage hβ (h β hβ).1 (h β hβ).2

/-- Every stage uses a preorder. -/
theorem Book.good (h : Book I hb hbf raw) {α : ZFSet.{u}} (hα : α ∈ I.L) :
    I.Good α (I.le book α) (apply book α) := by
  refine (I.iter_isPreorder_iff hb hbf (ZFSet.mem_insert_of_mem _ hα)
    (apply_mem_codomain hbf hα)).mpr fun K hK ↦ ?_
  let R := I.eval (apply book α) (genericSet (I.before hb hbf hα) K)
  have hits {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ R) := (I.mem_eval.mp h)
  have hh := (h α hα).2 K hK
  rcases hh with ⟨ht, he⟩ | ⟨-, ht⟩
  · rw [← he] at ht
    exact ⟨ht.1, fun x hx ↦ ht.2.1 x hx _ I.zero rfl, fun x y z a b ↦
      ht.2.2.1 x (hits a).1 y (hits a).2.1 z (hits b).2.1 a b⟩
  exact ⟨fun x hx ↦ ht x hx x hx, fun x hx ↦ ht x hx _ I.zero, fun x y z a b ↦
    ht x (hits a).1 z (hits b).2.1⟩

end TopologyByExample.Forcing.Tall
