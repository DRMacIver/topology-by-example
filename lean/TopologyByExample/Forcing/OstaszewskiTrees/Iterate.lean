/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Filter
public import TopologyByExample.Forcing.OstaszewskiTrees.Limit
public import TopologyByExample.Forcing.OstaszewskiTrees.TreeExtend
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.NoNewReals.Main
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.ProperPreservation.Iterate
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.SubOstaszewski.Preserve
import TopologyByExample.Forcing.OstaszewskiTrees.TreeKeeps

/-!
# Dense systems of neighbourhoods in countable support iterations

If each iterand of a proper countable support iteration keeps a dense system of neighbourhoods
dense, then so does the whole iteration. In particular a countably compact dense system stays dense
and countably compact in the iteration which destroys all Souslin trees without adding reals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit PartitionForcing NoNewReals

variable {M : CTM.{u}} {κ T : ZFSet.{u}} {S : CSIterSpec M κ}

/-- **Iterations.** A proper countable support iteration keeps a system dense if each iterand does
so over the extension at its stage. -/
theorem isDenseIn_csIteration (hprop : CSIterAllProper M S) (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      IsDenseIn (M.extend _ hK).carrier T → ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        IsDenseIn ((M.extend _ hK).extend _ hH).carrier T) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      IsDenseIn (M.extend _ hG).carrier T := by
  refine stage_induction (fun h0 G hG ↦ ?_) (fun γ hγ hs ih G hG ↦ ?_)
    (fun β hβ hne hl ih G hG ↦ ?_) S
  · have he := ProperPreservation.extend_zero h0 hG
    unfold IsDenseIn
    have h1 := aleph1_stage hprop h0 hG
    have hD := h.2.2.2
    unfold IsDenseIn at hD
    simp only [h1]
    simpa only [he] using hD
  · obtain ⟨hK, H, hH, he⟩ := ProperPreservation.exists_split_restrict hγ hs hG
    have := hS γ hγ _ hK (ih _ hK) H hH
    unfold IsDenseIn at this ⊢
    simpa only [he] using this
  · exact isDenseIn_limit hprop hT h hne hl ih hG

/-- A forcing which adds no countable sets of elements of the model and preserves `ω₁` keeps
countable compactness. -/
theorem IsCompactIn.extend {P : ForcingPoset M.carrier} (hc : IsCompactIn M.carrier T)
    (hP : NoNew P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    IsCompactIn (M.extend P hG).carrier T := by
  intro f hf hff
  have hr : IsCountableIn (M.extend P hG).carrier (ran f) :=
    isCountableIn_of_hasInjectionIn (ran_mem hf) omega_mem
      (hasInjectionIn_ran_of_func omega_mem hf hff) isCountableIn_omega
  have hfr : f ⊆ ZFSet.prod ZFSet.omega (ran f) := fun z hz ↦ by
    obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hz⟩⟩
  have hfc := isCountableIn_of_subset hf (prod_mem omega_mem (ran_mem hf)) hfr
    (isCountableIn_prod omega_mem (ran_mem hf) isCountableIn_omega hr)
  rw [h1] at hff ⊢
  exact hc f (hP G hG _ (prod_mem omega_mem aleph1In_mem) f hf hff.1 hfc) hff

/-- **The iteration which destroys all Souslin trees without adding reals** keeps countably compact
dense systems of neighbourhoods. -/
theorem denseSystem_iterSpec (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T)
    (hc : IsCompactIn M.carrier T) (hκ : κ ∈ M.carrier) (ho : κ.IsOrdinal) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (TreePoset.iterSpec M hκ ho) (ZFSet.mem_insert _ _)) G) :
    IsDenseSystemIn (M.extend _ hG).carrier T ∧ IsCompactIn (M.extend _ hG).carrier T := by
  have hS := treeIter_iterSpec (M := M) hκ ho
  refine ⟨h.mono (subset_genericExtension _ hG.one_mem) (aleph1_stage hS.proper _ hG) ?_,
    hc.extend (hS.noNew _) hG (aleph1_stage hS.proper _ hG)⟩
  refine isDenseIn_csIteration hS.proper hT h (fun γ hγ K hK hd ↦ ?_) _ _ G hG
  have h1 := aleph1_stage hS.proper _ hK
  rw [TreePoset.eval_eq_treePoset rfl _ (csIterStageQ_QP _ hγ) (csIterStageQ_Qle _ hγ)
    (csIterStageQ_Qone _ hγ) hK h1]
  intro H hH
  have hMK := subset_genericExtension _ hK.one_mem hT
  exact isDenseIn_treePoset hMK (h.mono (subset_genericExtension _ hK.one_mem) h1 hd)
    (hc.extend (hS.noNew _) hK h1) hH

end TopologyByExample.Forcing.SubOstaszewski
