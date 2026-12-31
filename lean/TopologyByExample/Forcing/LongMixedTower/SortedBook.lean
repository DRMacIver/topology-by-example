/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongMixedTower.SortedCohen
public import TopologyByExample.Forcing.LongMixedTower.SortedSchedule
import TopologyByExample.Forcing.CoherentTree.Iteration
import TopologyByExample.Forcing.IndependentSplitting.Reals

/-!
# Refined splitting in the wide mixed iteration

In a sorted schedule, the countable traces or the avoiding order preserve old column
covers at each step. At limit indices we reserve the same Cohen order. Its acceptance is
absolute as long as the product argument keeps the auxiliary tree ccc. This verifies the
hypotheses for the branch construction on a frame of width `ω₂`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree HechlerSouslin EfimovSpace IndependentSplitting LongMixedTower

/-- The frame for a wide iteration, with an external proof of the chain condition. -/
noncomputable abbrev BookFrame.wide (M : CTM.{u}) : BookFrame M :=
  ⟨FSFrame.wide M.carrier, rfl, FSFrame.aleph1In_subset_wide, fun _ h ↦ h,
    (FSFrame.wide M.carrier).eval, rfl⟩

namespace FSFrame.IsMixed

variable {M : CTM.{u}} {book : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names book}
  {raw B : ZFSet.{u}} {T : ForcingPoset M.carrier} (h : IsMixed hb hbf raw B T.P .sorted)
  (hrf : ZFSet.IsFunc (aleph2In M.carrier) (smallNames M.carrier) raw) (hB : B ∈ M.carrier)
  (hTc : ∀ s ∈ T.P, ∀ s' ∈ T.P, (∃ r ∈ T.P, s ⊆ r ∧ s' ⊆ r) → T.Compat s s')
  (hT : HasCCC M.carrier T)
  (ht : ∀ s ∈ T.P, ∀ s' ∈ T.P, T.Compat s s' → ∃ t ∈ T.P, s ⊆ t ∧ s' ⊆ t)
include h hB in
/-- Empty proposals give the order for avoiding finite sets of values. Its generic stems
yield a dominating real and a Cohen real. -/
theorem addsReals {β : ZFSet.{u}} (hβ : β ∈ (wide M.carrier).L)
    (h0 : apply raw β = ZFSet.prod (ZFSet.prod (wide M.carrier).W (wide M.carrier).W) {∅}) :
    (wide M.carrier).AddsDominatingAndCohen hb hbf hβ := by
  let I := wide M.carrier
  refine addsReals_of_stems (h.good hβ) ?_
  intro K hK R N X _ hNX H hH
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hR := I.eval_mem_ext (N := N) hsub (apply_mem_codomain hbf hβ)
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  have hM := (h β hβ).2 K hK
  rw [eval_empty (wide M.carrier) h0] at hM
  rcases hM with ⟨h, -⟩ | ⟨-, hA, -⟩ | ⟨-, -, e, he, hc⟩
  · exact False.elim h
  · exact (ZFSet.notMem_empty _ ((Admission.sorted.admissible hA).refl _
      (omega_subset_aleph1In ZFSet.omega_zero))).elim
  · exact exists_stems_copy hc (proposalRows_mem (hsub hB) (empty_mem _)) hR
      (hsub I.W_mem) he hNX hH

include h hrf hB hTc hT ht

/-- The sorted schedule produces refined splitting in the final extension. -/
theorem refinedSplittingIn (S : Setup M) {R : ZFSet.{u}} (hR : R ∈ M.carrier)
    (hRs : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hr : IsCohenOrder M S.c R)
    (hlim : ∀ β ∈ aleph2In M.carrier, IsLim β →
      ∀ g, ∅ ∈ g → (wide M.carrier).eval (apply raw β) g = R)
    {G : Set ZFSet.{u}} (hG : IsGeneric ((wide M.carrier).poset book hb hbf (wide M.carrier).L
      (ZFSet.mem_insert _ _)) G) : RefinedSplittingIn (M.extend _ hG).carrier := by
  have hrf' : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names raw :=
    isFunc_mono_right hrf fun _ hF ↦ (ZFSet.mem_sep.mp hF).1
  let A : Book M (.wide M) := ⟨book, hb, hbf⟩
  have hg : ∀ β ∈ aleph2In M.carrier, A.Good β := fun _ hβ ↦ h.good hβ
  let _ : A.Ccc := ⟨h.ccc hrf' hB rfl hTc hT⟩
  have hG' : IsGeneric (A.poset A.index_top) G := hG
  have step (β) (hβ : β ∈ aleph2In M.carrier) :
      Sorted.SortedAt hG' hβ ∧ PreservesColumns (St hG' (A.index_lt hβ))
        (St hG' (A.index_succ hβ)) := by
    have hi := A.index_lt hβ
    have hK := res_gen hG' hi
    have hSN := eval_apply_mem (wide M.carrier) hb hbf hrf' hβ hK
    have hM := (h β hβ).2 _ hK
    have hSs := smallName_subset (g := genericSet (A.poset hi) (A.res G β))
      (apply_mem_codomain hrf hβ)
    rw [← aleph1_st hG' hi] at hM hSs
    exact step_of_sorted hM (ground_subset hG' hi hB) hSN hSs
      ((aleph1_st hG' hi).symm ▸ aleph1In_subset_wide) (isGenExt_step hG' hβ (hg β hβ))
      (exists_filter_step hG' hβ)
  obtain ⟨c, hc, hcm⟩ := exists_wide_code S
  refine EfimovSpace.refinedSplittingIn_of_stages hG' S.indexing S.e_mem S.blocks hc hg
    (fun β hβ ↦ (step β hβ).1) ?_ (fun β hβ _ ↦ (step β hβ).2)
  intro β hβ hl K hK ξ hξ η hη p hp q hq hξp hηq
  have h1 := ccc_aleph1In_eq M _ (h β hβ).1 hK
  have hN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hTt := thinIn_of_prod_hasCCC (h β hβ).1
    (prod_hasCCC_comm (h.prod_ccc hrf' hB rfl hTc hT β (ZFSet.mem_insert_of_mem _ hβ))) hK
  have hTL : HasCCC (M.extend _ hK).carrier (T.lift hN) :=
    fun X hX hx ↦ hTt X hX hx.1 hx.2
  have ha := cohen_accepted hR hRs hr hN h1 (T.lift hN) hTL ht
  have hM := (h β hβ).2 K hK
  have hK' : IsGeneric ((wide M.carrier).before hb hbf hβ) K := hK
  rw [hlim β hβ hl _ ((mem_genericSet hK'.subset).mpr hK'.one_mem)] at hM
  rcases hM with ⟨h, -⟩ | ⟨-, -, he⟩ | ⟨-, hn, -⟩
  · exact False.elim h
  · change A.rel hβ K = _ at he
    rw [he, pair_mem_pad (omega_subset_aleph1In ZFSet.omega_zero)]
    exact (and_iff_right hξ).trans ((and_iff_right hη).trans
      (hr.le_iff (ret_mem (omega_subset_aleph1In ZFSet.omega_zero))
        (ret_mem (omega_subset_aleph1In ZFSet.omega_zero)) hp hq
        ((hcm _ hξ _ hp).mp hξp) ((hcm _ hη _ hq).mp hηq)))
  · exact (hn ha).elim

end FSFrame.IsMixed

end TopologyByExample.Forcing
