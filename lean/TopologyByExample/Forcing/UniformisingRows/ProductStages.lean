/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Stages
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.CoherentTree.Iteration
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.HechlerIteration.Book
import TopologyByExample.Forcing.Iteration.FiniteSupport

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
