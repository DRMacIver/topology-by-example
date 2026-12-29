/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Schedules
public import TopologyByExample.Forcing.FreeHechler.Iteration
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FreeBranches.Filter
import TopologyByExample.Forcing.HereditaryRows.FreeReduction
import TopologyByExample.Forcing.OstaszewskiTrees.Reflect
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Mixing free set orders with other iterands from prepared tables

In the last model of the iteration, each thin relation has a cofinal free set. At its
scheduled stage, pull the free set back along the embedding into the common relation.
If that relation is empty the domain of the embedding already works.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel FreePoset

private theorem freeOrBounded {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
    (hB : B.SchedulesCompanions Carries) (hgood : ∀ α ∈ aleph2In M.carrier, B.Good α)
    (hG : IsGeneric (B.poset B.index_top) G) : FreeOrBoundedIn (M.extend _ hG).carrier := by
  have h1 := B.aleph1_stage B.index_top hG
  refine freeOrBoundedIn_of_thin fun S hS _ ↦ ?_
  have hSs : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := fun p hp ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := hS.sub p hp
    exact h1 ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  obtain ⟨α, hα, hK, hSK, -, hc⟩ := hB.exists_stage hG hS.mem hSs hS.mem hSs
  have hKN := Book.extend_mono B.index_top (B.index_lt hα)
    (isOrdinal_aleph2In.isTransitive _ hα) hG hK
  have h1K := B.aleph1_stage (B.index_lt hα) hK
  have hT : Thin (M.extend _ hK).carrier S := hS.anti hKN (h1.trans h1K.symm) hSK
  obtain ⟨U, hu, huse, e, he, hemb⟩ := hc hT
  suffices ∃ A ∈ (M.extend _ hG).carrier, A ⊆ aleph1In (M.extend _ hK).carrier ∧
      (∀ γ ∈ aleph1In (M.extend _ hK).carrier, ∃ α ∈ A, γ ∈ α) ∧
      ∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ S by
    rw [← h1.trans h1K.symm] at this
    obtain ⟨A, hA, hs, hco, hf⟩ := this
    exact ⟨A, hA, hs, SubOstaszewski.not_isCountableIn_of_unbounded hA hs hco, hf⟩
  obtain rfl | ⟨-, c, hc, hcopy⟩ := huse
  · exact ⟨_, hKN (dom_mem he), hemb.free_of_empty⟩
  obtain ⟨H, hH, hHW, -, hHd, hHm⟩ := Book.exists_stage_filter hG hα (hgood α hα) hK
  rw [← h1K] at hHW hHm
  exact hemb.free_of_filter hKN he hu hc hcopy hH hHW hHd hHm

/-- Prepared tables suffice to mix free set stages with suitable default orders. -/
theorem Prepared.mixes {M : CTM.{u}} (h : Prepared M) (hc : CHIn M.carrier) : Book.Mixes M := by
  intro C a ha Φ hΦ create check free
  obtain ⟨B, D, J, hb, late, hB⟩ := exists_schedule hc h ha hΦ create
  have good := hb.good fun hV hd ↦ (check hV hd).1
  obtain ⟨A, hA⟩ := B.exists_readings C fun α hα G hg ↦
    (hb α hα G hg).cases.elim free fun hd ↦
      (check (V := (M.extend _ hg).carrier) (B.subset_ext _ hg) hd).2
  exact ⟨B, A, hA, good, fun α hα G hg ↦ (hb α hα G hg).cases, late,
    fun _ ↦ freeOrBounded hB good⟩

/-- From CH and prepared decision tables, build an iteration with presentations,
cofinally many Hechler stages and free or bounded sets in every final extension. -/
theorem exists_free_hechler (M : CTM.{u}) (hc : CHIn M.carrier) (h : Prepared M) :
    ∃ (B : Book M) (A : ZFSet.{u}), B.HasPresentations A ∧ (∀ α ∈ aleph2In M.carrier, B.Good α) ∧
      (∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
        Hechler.AlwaysCopy M B.mem B.func (apply B.f α) hα) ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G, FreeOrBoundedIn (M.extend _ hG).carrier :=
  (h.mixes hc).hechler

assert_standard_axioms exists_free_hechler

end TopologyByExample.Forcing.FreeBook
