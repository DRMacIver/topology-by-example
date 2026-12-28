/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Iteration
public import TopologyByExample.Forcing.FanGuides.Instance
public import TopologyByExample.Forcing.PartitionPromise.Poset
import TopologyByExample.Forcing.FanGuides.GuideExists
import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.PartitionPromise.Iterand
import TopologyByExample.Forcing.PartitionPromise.Decisive
import TopologyByExample.Forcing.ProperIteration.Pic
import TopologyByExample.Forcing.Sacks.Fusion

/-!
# Iterations of perfect tree forcings keep guides

We apply the iteration theorem to countable support iterations whose iterands are Sacks forcing or
the forcing with perfect trees and promises, with the widths given by a growth function. For each
countable elementary submodel `N` of the ground model there is one guide which is kept below all
conditions in `N`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PartitionTight
open LaverHitting.Successor (stage)
open RandomGuess (Has)
open PartitionPromise (Widths Guide KeepsGuides promisePoset promisePoset_isPicIn
  keepsGuides_promise keepsGuides_sacks mem_sacksStock sacksStock stock_sacks)

variable {A D N s γ θ κ Λ : ZFSet.{u}}

section Infinite

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Each perfect tree has a smaller perfect subtree. -/
private theorem exists_smaller {T : ZFSet.{u}} (hT : IsSacksTree V T) :
    ∃ S, IsSacksTree V S ∧ S ⊆ T ∧ S ≠ T := by
  have ht := hT.2.2.1
  obtain ⟨u, hu, -, h0, h1⟩ := hT.exists_split ht
  refine ⟨_, hT.subtree h0, ZFSet.sep_subset, fun he ↦ ?_⟩
  have hf := finSeqs_isFunction (hT.subset_finSeqs hu)
  have h := (ZFSet.mem_sep.mp (he.symm ▸ h1 : snoc u (zfNat 1) ∈ subtreeAt T (snoc u ∅))).2
  have key {i j : ZFSet.{u}} (h : snoc u i ⊆ snoc u j) : i = j := by
    rcases mem_snoc.mp (h (mem_snoc.mpr (.inl rfl))) with h' | h'
    · exact (ZFSet.pair_inj.mp h').2
    · exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨_, h'⟩)).elim
  rcases h with h | h
  · exact empty_ne_zfNat_one (key h).symm
  · exact empty_ne_zfNat_one (key h)

/-- There are infinitely many perfect trees. -/
private theorem infinite_trees : ¬{T | IsSacksTree V T}.Finite := by
  intro hfin
  obtain ⟨T, hT, hmin⟩ := hfin.exists_minimal ⟨_, rndBinSeqs_isSacksTree (M := V)⟩
  obtain ⟨S, hS, hST, hne⟩ := exists_smaller hT
  exact hne (ZFSet.ext fun x ↦ ⟨fun h ↦ hST h, fun h ↦ hmin hS hST h⟩)

/-- Sacks forcing is infinite. -/
theorem omega_injects_sacks : HasInjectionIn V ZFSet.omega (sacksPoset V).P :=
  CoherentTree.hasInjectionIn_omega_of_not_finite (sacksPoset V).P_mem fun h ↦
    infinite_trees (h.subset fun _ h ↦ mem_sacksP.mpr h)

/-- The forcing with perfect trees and promises is infinite. -/
theorem omega_injects_promise : HasInjectionIn V ZFSet.omega (promisePoset V).P :=
  CoherentTree.hasInjectionIn_omega_of_not_finite (promisePoset V).P_mem fun h ↦
    infinite_trees (Set.Finite.of_finite_image (f := fun T : ZFSet.{u} ↦ ZFSet.pair T ∅)
      (h.subset (by
        rintro _ ⟨T, hT, rfl⟩
        exact (stock_sacks (V := V)).sub _ (mem_sacksStock.mpr ⟨hT, rfl⟩)))
      fun _ _ _ _ h ↦ (ZFSet.pair_inj.mp h).1)

end Infinite

variable {M : CTM.{u}} {S : CSIterSpec M κ}

/-- The two perfect tree orders used in guide preservation. -/
@[expose] def PerfectStep (M : CTM.{u}) (Q : ForcingPoset M.carrier) : Prop :=
  Q = promisePoset M.carrier ∨ Q = sacksPoset M.carrier

/-- Both perfect tree orders keep guides and are infinite. -/
theorem PerfectStep.keep {Q : ForcingPoset M.carrier} {B K W : ZFSet.{u}}
    (h : PerfectStep M Q) (hW : Widths M.carrier A B K W) :
    KeepsGuides Q A W ∧ HasInjectionIn M.carrier ZFSet.omega Q.P := by
  rcases h with rfl | rfl
  · exact ⟨keepsGuides_promise hW, omega_injects_promise⟩
  · exact ⟨keepsGuides_sacks hW, omega_injects_sacks⟩

/-- Each iterand is Sacks forcing or the forcing with perfect trees and promises. -/
@[expose] def PerfectIterands (S : CSIterSpec M κ) : Prop :=
  ∀ γ (hγ : γ ∈ κ) G (hG : IsGeneric (stage S hγ) G),
    PerfectStep (M.extend _ hG) ((csIterStageQ M S hγ).eval hG)

/-- These iterands are proper. -/
theorem PerfectIterands.allProper (hS : PerfectIterands S) : CSIterAllProper M S := by
  intro β hβ G hG
  rcases hS β hβ G hG with h | h
  · exact h ▸ promisePoset_isPicIn.proper
  · exact h ▸ sacksPoset_isProper

/-- These iterands keep all guides for the widths of a growth function. -/
theorem PerfectIterands.keep (hS : PerfectIterands S) (h : Growth M.carrier A D γ Λ)
    (hA : ∀ β (hβ : β ∈ κ) G (hG : IsGeneric (stage S hβ) G),
      HasInjectionIn (M.extend _ hG).carrier (finSeqs A) ((csIterStageQ M S hβ).eval hG).P) :
    IterandsKeep S A (finSubsetsIn M.carrier D) (markSet A γ) (widthSet M.carrier A D γ Λ) := by
  intro β hβ G hG
  have hV : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hW := (h.up hV).widths
  rw [h.widthSet_eq hV, fins_eq hV h.range] at hW
  obtain ⟨hk, hi⟩ := (hS β hβ G hG).keep hW
  exact ⟨hW, hk, hi, hA β hβ G hG⟩

/-- **Iterations of perfect tree forcings keep guides.** Let `S` be an iteration of limit length
whose iterands are Sacks forcing or the forcing with perfect trees and promises, let a growth
function on finite sequences be given, and let `N` be a countable elementary submodel containing
the data. Suppose the finite words inject into each iterand. There is a guide for `N` with small
sets whose path passes through a given sequence. Below each condition in `N` there is a generic
condition which forces that the same data give a guide for the extension of `N`. -/
theorem exists_guide_perfect (hS : PerfectIterands S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (h : Growth M.carrier A D γ Λ)
    (hA : ∀ β (hβ : β ∈ κ) G (hG : IsGeneric (stage S hβ) G),
      HasInjectionIn (M.extend _ hG).carrier (finSeqs A) ((csIterStageQ M S hβ).eval hG).P)
    (hcD : IsCountableIn M.carrier D) (hm : Model M.carrier θ N)
    (hθ : powersetIn M.carrier (csIterPoset M S (ZFSet.mem_insert κ κ)).P ∈
      heredCardLtIn M.carrier θ) (hSN : Has N (csIterPoset M S (ZFSet.mem_insert κ κ)))
    (hN : InN N A (finSubsetsIn M.carrier D) (markSet A γ) (widthSet M.carrier A D γ Λ))
    (hγN : γ ∈ N) (hs : s ∈ finSeqs A) (hsN : s ∈ N) :
    ∃ b v : ℕ → ZFSet.{u}, Guide M.carrier N A (widthSet M.carrier A D γ Λ) b v ∧
      (∃ n, b n = s) ∧ (∀ n (c : ℕ), ZFSet.pair (b n) (zfNat c) ∈ γ →
        ZFSet.pair (zfNat (c + 1)) (ZFSet.pair (b n) (v n)) ∈ widthSet M.carrier A D γ Λ) ∧
      ∀ p ∈ (csIterPoset M S (ZFSet.mem_insert κ κ)).P, p ∈ N →
        ∃ r, (csIterPoset M S (ZFSet.mem_insert κ κ)).Le r p ∧
          IsNGenericIn M.carrier (csIterPoset M S (ZFSet.mem_insert κ κ)) N r ∧
            ∀ G (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert κ κ)) G), r ∈ G →
              Guide (M.extend _ hG).carrier
                (genericSubmodel (csIterPoset M S (ZFSet.mem_insert κ κ)) N G)
                A (widthSet M.carrier A D γ Λ) b v := by
  obtain ⟨b, v, hg, h1, h2⟩ := h.exists_guide hm hN.base hN.seqs hγN hs hsN
  exact ⟨b, v, hg, h1, h2, fun p hp hpN ↦ exists_guide_extend hS.allProper hlim (hS.keep h hA)
    (isCountableIn_fins h.range hcD) ⟨hm, hθ, hSN, h.widths, fun t ht ↦ h.empty_width ht 0, hN, hg⟩
      hp hpN⟩

end TopologyByExample.Forcing.FanIteration
