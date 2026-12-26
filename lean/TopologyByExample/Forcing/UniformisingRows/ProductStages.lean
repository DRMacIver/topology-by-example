/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Stages
import TopologyByExample.Forcing.SouslinPair.Coherent
import all TopologyByExample.Forcing.CoherentTree.Iteration
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerSouslin.Stages
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Products of the stages of an iteration with a fixed ccc poset

Let `T` be a ccc poset. Suppose that for each stage `β` of a finite support iteration whose product
with `T` is ccc, the product of the iterand with `T` is ccc in the extension by this stage. Then the
products of all stages with `T` are ccc. The assumption on the iterand may use that `T` is ccc in
the extension, which is the case for example if the iterand is `σ`-centred.

We also show that the chain condition is reflected by maps which reflect compatibility.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree HechlerSouslin

section Reflect

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- If a relation from `P` to `Q` reflects compatibility and `Q` is ccc, then `P` is ccc. -/
theorem hasCCC_of_reflects {P Q : ForcingPoset N} (hQ : HasCCC N Q)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (ht : ∀ p ∈ P.P, ∃ q ∈ Q.P, R p q)
    (hc : ∀ p ∈ P.P, ∀ p' ∈ P.P, ∀ q ∈ Q.P, ∀ q' ∈ Q.P, R p q → R p' q' → Q.Compat q q' →
      P.Compat p p') : HasCCC N P := by
  intro A hA hanti
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable P.P_mem Q.P_mem hR ht
  have hFF := isFunction_of_isFunc hFf
  have hv {p : ZFSet.{u}} (hp : p ∈ P.P) : apply F p ∈ Q.P := apply_mem_codomain hFf hp
  have hB : ZFSet.sep (fun q ↦ ∃ p ∈ A, ZFSet.pair p q ∈ F) Q.P ∈ N :=
    sep_mem_of_definable (((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1 (M := N)
      [A, F] (by simp [hA, hF])).of_iff fun _ _ ↦ Iff.rfl) Q.P_mem
  have hm {p q : ZFSet.{u}} (h : ZFSet.pair p q ∈ F) : apply F p = q := apply_eq_of_mem hFF h
  refine SouslinPair.countable_of_relation hA hB (hQ _ hB ⟨ZFSet.sep_subset,
    fun x hx y hy hne hxy ↦ hne ?_⟩) (R := fun p q ↦ ZFSet.pair p q ∈ F)
      (((PureDelta0.pair_mem 0 1 2).toDefinable2 (M := N) [F] (by simp [hF])).of_iff
        fun _ _ ↦ Iff.rfl) (fun p hp ↦ ?_) fun p hp p' hp' q hq h h' ↦ ?_
  · obtain ⟨-, p, hp, hpx⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨-, p', hp', hpy⟩ := ZFSet.mem_sep.mp hy
    obtain rfl := hm hpx
    obtain rfl := hm hpy
    have h := hc p (hanti.1 hp) p' (hanti.1 hp') _ (hv (hanti.1 hp)) _ (hv (hanti.1 hp'))
      (hFR p (hanti.1 hp)) (hFR p' (hanti.1 hp')) hxy
    by_contra hne
    exact hanti.2 p hp p' hp' (fun he ↦ hne (he ▸ rfl)) h
  · have hpF := pair_apply_mem hFF (dom_eq_of_isFunc hFf ▸ hanti.1 hp)
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hv (hanti.1 hp), p, hp, hpF⟩, hpF⟩
  · by_contra hne
    have hqQ := (ZFSet.mem_sep.mp hq).1
    refine hanti.2 p hp p' hp' hne (hc p (hanti.1 hp) p' (hanti.1 hp') q hqQ q hqQ
      (hm h ▸ hFR p (hanti.1 hp)) (hm h' ▸ hFR p' (hanti.1 hp')) ⟨q, hqQ, ?_, ?_⟩) <;>
      exact Q.le_refl q hqQ

end Reflect

variable {M : CTM.{u}} {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- **Products of the stages with a ccc poset.** The chain condition for the product of an iterand
with `T` may be proved from the one for the product of the previous stage with `T`. -/
theorem fsIter_prod_hasCCC_of_step {T : ForcingPoset M.carrier} (hT : HasCCC M.carrier T)
    (hstep : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      HasCCC M.carrier (b3ProdPoset (FSBook.before M hb hbf hβ) T) →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K)
        (Q : ForcingPoset (M.extend _ hK).carrier), Q.P = aleph1In M.carrier →
        Q.le = fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K) →
        HasCCC (M.extend _ hK).carrier
          (b3ProdPoset Q (T.lift (subset_genericExtension _ hK.one_mem))))
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasCCC M.carrier (b3ProdPoset (fsIterPoset M.carrier book hb hbf α hα) T) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    exacts [aleph2In_mem, trans aleph2In_mem h]
  have hαo : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    exacts [isOrdinal_aleph2In, isOrdinal_aleph2In.mem h]
  have hst : StagesProdCCC (trunc_mem hb hαM) (trunc_func (α := α) hbf) T := by
    intro β hβ hg K hK
    have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
    by_cases hβα : β ∈ α
    · have h : ProdAt T (FSBook.before M hb hbf hβ) (apply book β) := hstep β hβ (ih β hβα hβ')
      have h' : ProdAt T (fsIterPoset M.carrier
          (trunc M.carrier book α) (trunc_mem hb hαM) (trunc_func hbf) β hβ')
            (apply (trunc M.carrier book α) β) := by
        rw [poset_trunc hb hαM hbf β hβ' (hαo.isTransitive _ hβα), apply_trunc hbf hβ hβα]
        exact h
      exact h' K hK _ rfl rfl
    · let P := fsIterPoset M.carrier (trunc M.carrier book α) (trunc_mem hb hαM)
        (trunc_func hbf) β hβ'
      have hp := hg.1
      rw [apply_trunc_of_notMem hbf hβ hβα] at hp
      exact (b3_not_fsIsPreorder_fBad P.one_mem_P (P.le_refl ∅ P.one_mem_P) hp).elim
  have h := fsIter_prod_hasCCC _ _ hT hst α hα
  rwa [poset_trunc hb hαM hbf α hα fun _ h ↦ h] at h

/-- If the product of a ccc poset with `T` is ccc, then `T` is ccc in the extensions. -/
theorem lift_hasCCC_of_prod {P T : ForcingPoset M.carrier} (hP : HasCCC M.carrier P)
    (h : HasCCC M.carrier (b3ProdPoset P T)) {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    HasCCC (M.extend P hK).carrier (T.lift (subset_genericExtension _ hK.one_mem)) :=
  fun A hA h' ↦ thinIn_of_prod_hasCCC hP (prod_hasCCC_comm h) hK A hA h'.1 h'.2

end TopologyByExample.Forcing
